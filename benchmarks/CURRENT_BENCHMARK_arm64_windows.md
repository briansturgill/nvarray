# nvarray full benchmark (arm64, windows)

**2026-12-16 01:47 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.21× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| Array protocol: len | 3 int64 elements | 51.2 | 51.2 | same speed |
| Array method: tolist | 3 elements | 99.9 | 98.8 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 52.0 | 51.1 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 198.5 | 192.6 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.9 | 1.04× faster |
| Arguments: array copy | 8 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,345.9 | 1,235.3 | 1.09× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 100.5 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,263.5 | 44,995.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 207.0 | 185.3 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,409.5 | 49,518.5 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 137.5 | 1.13× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 580.0 | 1.14× faster |
| Array method: transpose | 3 elements | 169.5 | 147.0 | 1.15× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 580.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,384.5 | 9,841.7 | 1.16× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 170.0 | 146.0 | 1.16× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,230.0 | 2,720.0 | 1.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,080.0 | 2,590.0 | 1.19× faster |
| integer mod | 1,024 elements, int64 | 1,391.2 | 1,169.6 | 1.19× faster |
| ceil | 1,024 elements | 410.6 | 345.1 | 1.19× faster |
| integer remainder | 1,024 elements, int64 | 1,394.1 | 1,169.7 | 1.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,950.0 | 1.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,700.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,400.0 | 1.21× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,404.5 | 1,155.8 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,900.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.1 | 109.9 | 1.25× faster |
| Array method: ravel | 3 elements | 97.6 | 78.2 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 1,000.0 | 1.25× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| integer negative | 1,024 elements, int64 | 413.2 | 328.3 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,554.8 | 1,232.5 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,687.5 | 1,336.5 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 98.8 | 78.2 | 1.26× faster |
| integer absolute | 1,024 elements, int64 | 412.4 | 325.4 | 1.27× faster |
| integer abs | 1,024 elements, int64 | 415.4 | 325.3 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.0 | 4,520.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| pow | 3 elements | 270.7 | 210.5 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,800.0 | 4,510.0 | 1.29× faster |
| power | 3 elements | 270.5 | 210.2 | 1.29× faster |
| integer add | 1,024 elements, int64 | 461.7 | 357.3 | 1.29× faster |
| right shift | 1,024 elements | 517.2 | 399.5 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,001.0 | 39,331.0 | 1.30× faster |
| integer operator.negative | 1,024 elements, int64 | 416.2 | 320.9 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 775.0 | 595.0 | 1.30× faster |
| fromiter | 1,024 elements | 13,610.5 | 10,435.0 | 1.30× faster |
| divide | 1,024 elements | 478.9 | 366.0 | 1.31× faster |
| multiply | 3 elements | 248.6 | 189.6 | 1.31× faster |
| subtract | 3 elements | 248.4 | 188.9 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,050.0 | 5,345.0 | 1.32× faster |
| true divide | 1,024 elements | 483.2 | 366.3 | 1.32× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 235.0 | 1.32× faster |
| float64 | scalar 1,024 | 104.0 | 78.5 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.0 | 1,012.2 | 1.33× faster |
| left shift | 1,024 elements | 506.4 | 381.7 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,188.5 | 35,443.5 | 1.33× faster |
| integer operator.absolute | 1,024 elements, int64 | 422.9 | 317.3 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| frombuffer.writable | 1,024 elements | 160.0 | 119.5 | 1.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 255.0 | 190.0 | 1.34× faster |
| float64 | scalar 3 | 105.5 | 78.5 | 1.34× faster |
| add | 3 elements | 251.8 | 187.0 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 835.0 | 620.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| operator.right shift | 1,024 elements | 526.5 | 389.9 | 1.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| zeros | 1,024 elements | 229.1 | 168.2 | 1.36× faster |
| integer maximum | 1,024 elements, int64 | 504.9 | 368.6 | 1.37× faster |
| mod | 3 elements | 274.2 | 200.0 | 1.37× faster |
| remainder | 3 elements | 273.5 | 199.2 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 506.1 | 368.6 | 1.37× faster |
| integer divmod | 1,024 elements, int64 | 1,902.7 | 1,382.3 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,394.6 | 1,011.2 | 1.38× faster |
| operator.left shift | 1,024 elements | 512.6 | 371.2 | 1.38× faster |
| operator.divmod | 1,024 elements | 1,937.9 | 1,400.8 | 1.38× faster |
| nvarray | 3 elements | 119.7 | 86.5 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| frombuffer.writable | 3 elements | 166.0 | 119.5 | 1.39× faster |
| Output reuse: trunc | 512 × 3, float64 | 445.0 | 320.0 | 1.39× faster |
| isinf | 1,024 elements | 430.5 | 309.5 | 1.39× faster |
| integer operator.add | 1,024 elements, int64 | 474.6 | 340.2 | 1.40× faster |
| zeros | 3 elements | 119.7 | 85.7 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| isnan | 1,024 elements | 433.0 | 307.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,820.0 | 11,210.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| maximum | 1,024 elements | 486.9 | 344.2 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,410.9 | 995.3 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 760.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| Output reuse: stack | 512 × 3, float64 | 4,460.0 | 3,130.0 | 1.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 175.0 | 1.43× faster |
| frombuffer | 3 elements | 166.5 | 116.5 | 1.43× faster |
| frombuffer | 1,024 elements | 166.5 | 116.5 | 1.43× faster |
| minimum | 1,024 elements | 492.6 | 344.4 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| nvarray | 1,024 elements | 229.2 | 159.2 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,660.0 | 10,860.0 | 1.44× faster |
| empty | 3 elements | 120.2 | 83.3 | 1.44× faster |
| Array method: reshape | 3 elements | 137.6 | 95.3 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 620.0 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,950.0 | 10,945.0 | 1.46× faster |
| fmax | 1,024 elements | 519.0 | 356.0 | 1.46× faster |
| integer not equal | 1,024 elements, int64 | 461.0 | 315.9 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 300.0 | 1.47× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 660.0 | 1.48× faster |
| fmin | 1,024 elements | 531.5 | 357.5 | 1.49× faster |
| true divide | 3 elements | 242.0 | 162.7 | 1.49× faster |
| fmin.different | 1,024 elements | 492.0 | 330.5 | 1.49× faster |
| 3D vector subtraction | pre-existing rows | 260.2 | 174.6 | 1.49× faster |
| divide | 3 elements | 243.0 | 162.4 | 1.50× faster |
| concatenate | 3 elements | 410.0 | 274.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: fromiter count | 8 Python integers | 510.0 | 340.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,295.0 | 1,520.0 | 1.51× faster |
| 2D vector subtraction | pre-existing rows | 260.5 | 172.0 | 1.51× faster |
| trunc | 3 elements | 250.0 | 165.0 | 1.52× faster |
| floor | 1,024 elements | 406.3 | 268.1 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 8,300.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.9 | 170.7 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D vector addition | pre-existing rows | 261.8 | 170.3 | 1.54× faster |
| fromiter | 3 elements | 380.5 | 247.5 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.0 | 168.8 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,349.0 | 16,446.0 | 1.54× faster |
| around.decimals | 1,024 elements | 2,066.5 | 1,340.0 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,420.0 | 1.54× faster |
| negative | 1,024 elements | 406.1 | 263.2 | 1.54× faster |
| 3D vector addition | pre-existing rows | 261.9 | 169.6 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,200.0 | 1.55× faster |
| floor divide | 3 elements | 273.4 | 176.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| square | 3 elements | 254.0 | 163.5 | 1.55× faster |
| sin out | 8 elements | 280.0 | 180.0 | 1.56× faster |
| abs | 1,024 elements | 409.8 | 262.9 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 1,700.0 | 1.56× faster |
| absolute | 1,024 elements | 410.2 | 263.1 | 1.56× faster |
| empty | 1,024 elements | 141.3 | 90.6 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 436.0 | 279.4 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 8,000.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 8,500.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| integer less | 1,024 elements, int64 | 437.0 | 278.5 | 1.57× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,284.3 | 1,455.4 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 436.8 | 278.2 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| sqrt | 1,024 elements | 612.0 | 389.0 | 1.57× faster |
| integer operator.not equal | 1,024 elements, int64 | 472.6 | 300.1 | 1.57× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,808.3 | 2,417.5 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,250.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 8,300.0 | 1.58× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 7,900.0 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 441.9 | 278.6 | 1.59× faster |
| copysign | 3 elements | 273.0 | 172.0 | 1.59× faster |
| pow | 1,024 elements | 6,823.5 | 4,298.6 | 1.59× faster |
| power | 1,024 elements | 6,832.0 | 4,302.5 | 1.59× faster |
| round.decimals | 1,024 elements | 2,114.5 | 1,331.5 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 195.0 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 445.5 | 280.2 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 4,090.0 | 2,570.0 | 1.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,130.0 | 1,330.0 | 1.60× faster |
| ndim | 1,024 elements | 153.0 | 95.5 | 1.60× faster |
| fabs | 3 elements | 254.0 | 158.5 | 1.60× faster |
| array | 3 elements | 220.5 | 137.4 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 8,100.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,100.0 | 1.60× faster |
| ndim | 3 elements | 153.0 | 95.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 8,300.0 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 415.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,700.0 | 1.62× faster |
| squeeze | 1 × 3 | 247.0 | 152.5 | 1.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 555.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| prod | 1,024 elements | 2,132.0 | 1,311.5 | 1.63× faster |
| multiply | 1,024 elements | 476.1 | 292.6 | 1.63× faster |
| subtract | 1,024 elements | 478.2 | 292.9 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 550.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 7,800.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 8,100.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| fmax | 3 elements | 278.5 | 169.5 | 1.64× faster |
| add | 1,024 elements | 482.1 | 293.0 | 1.65× faster |
| var | 1,024 elements | 5,537.5 | 3,365.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| vecdot | 1,024 elements | 893.0 | 541.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 7,800.0 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,300.0 | 1.65× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 3,050.0 | 1.66× faster |
| rint | 3 elements | 238.0 | 143.5 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 8,000.0 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 299.9 | 1.67× faster |
| logical not | 1,024 elements | 663.4 | 397.9 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 442.3 | 264.9 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,230.0 | 1,330.0 | 1.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 780.0 | 1.68× faster |
| fmin | 3 elements | 283.0 | 168.5 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,500.0 | 1.68× faster |
| empty like | 3 elements | 205.5 | 122.0 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 445.8 | 264.6 | 1.68× faster |
| var | 3 elements | 4,766.5 | 2,825.5 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.2 | 263.3 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.3 | 265.1 | 1.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: round | 512 × 3, float64 | 880.0 | 520.0 | 1.69× faster |
| Array method: copy | 3 elements | 164.2 | 97.0 | 1.69× faster |
| arange | 1,024 elements | 448.5 | 264.6 | 1.70× faster |
| Array method: flatten | 3 elements | 164.6 | 96.9 | 1.70× faster |
| sinh | 3 elements | 258.5 | 152.0 | 1.70× faster |
| trunc | 1,024 elements | 451.0 | 265.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 1,926.9 | 1,132.2 | 1.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,350.0 | 1.70× faster |
| where(condition): 1d | 8 elements | 290.0 | 170.0 | 1.71× faster |
| ones | 1,024 elements | 714.3 | 417.6 | 1.71× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.0 | 800.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 452.6 | 263.8 | 1.72× faster |
| atleast 1d | 3 elements | 227.5 | 132.5 | 1.72× faster |
| flip | 1,024 elements | 349.0 | 203.0 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 248.0 | 144.1 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,450.0 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 580.0 | 1.72× faster |
| atleast 1d | 1,024 elements | 228.5 | 132.5 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| flip | 3 elements | 346.5 | 200.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 880.0 | 1.74× faster |
| arcsin | 3 elements | 256.0 | 147.0 | 1.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,550.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 5,500.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| Output reuse: floor divide | 8 × 3, float64 | 605.0 | 345.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 205.0 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 370.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,280.0 | 5,265.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 510.0 | 1.76× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 255.0 | 1.76× faster |
| arcsinh | 3 elements | 273.0 | 154.5 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 4,560.0 | 2,580.0 | 1.77× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| arctan | 3 elements | 264.0 | 149.0 | 1.77× faster |
| Output reuse: arcsin | 8 × 3, float64 | 355.0 | 200.0 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 765.0 | 430.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| isfinite | 1,024 elements | 419.0 | 234.5 | 1.79× faster |
| integer mod | 3 elements, int64 | 248.3 | 138.8 | 1.79× faster |
| integer pow | 3 elements, int64 | 246.5 | 137.7 | 1.79× faster |
| left shift | 3 elements | 244.9 | 136.8 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| log1p | 3 elements | 264.5 | 147.5 | 1.79× faster |
| degrees | 3 elements | 225.9 | 125.9 | 1.79× faster |
| integer power | 3 elements, int64 | 246.8 | 137.4 | 1.80× faster |
| concatenate | 1,024 elements | 846.5 | 471.0 | 1.80× faster |
| integer remainder | 3 elements, int64 | 248.8 | 138.4 | 1.80× faster |
| diagonal | 32 × 32 | 466.5 | 259.5 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 256.4 | 142.5 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 250.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| Array method: astype | 3 elements | 202.7 | 112.5 | 1.80× faster |
| fmin.different | 3 elements | 257.0 | 142.5 | 1.80× faster |
| rad2deg | 3 elements | 227.2 | 125.9 | 1.80× faster |
| square | 1,024 elements | 447.0 | 247.0 | 1.81× faster |
| expm1 | 3 elements | 258.0 | 142.5 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 425.0 | 1.81× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| right shift | 3 elements | 245.8 | 135.5 | 1.81× faster |
| size | 1,024 elements | 181.5 | 100.0 | 1.81× faster |
| bitwise or | 1,024 elements | 463.0 | 255.0 | 1.82× faster |
| copysign | 1,024 elements | 711.0 | 391.0 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,960.0 | 8,770.0 | 1.82× faster |
| Output reuse: invert | 512 × 3, int64 | 455.0 | 250.0 | 1.82× faster |
| size | 3 elements | 182.0 | 100.0 | 1.82× faster |
| bitwise and | 1,024 elements | 465.1 | 255.5 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 390.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,800.0 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 365.0 | 200.0 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 255.8 | 140.0 | 1.83× faster |
| exp | 3 elements | 251.5 | 137.5 | 1.83× faster |
| integer greater | 3 elements, int64 | 249.7 | 136.5 | 1.83× faster |
| Array method: copy | 1,024 elements | 333.3 | 182.2 | 1.83× faster |
| integer not equal | 3 elements, int64 | 248.6 | 135.8 | 1.83× faster |
| logical xor | 3 elements | 252.1 | 137.7 | 1.83× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 830.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| arctan2 | 3 elements | 269.3 | 146.8 | 1.83× faster |
| integer less | 3 elements, int64 | 248.1 | 135.2 | 1.84× faster |
| diagonal | 1 × 3 | 474.0 | 258.0 | 1.84× faster |
| bitwise xor | 1,024 elements | 465.9 | 253.5 | 1.84× faster |
| integer less equal | 3 elements, int64 | 248.0 | 134.8 | 1.84× faster |
| integer equal | 3 elements, int64 | 248.2 | 134.8 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| integer subtract | 1,024 elements, int64 | 463.4 | 251.0 | 1.85× faster |
| logical or | 3 elements | 255.7 | 138.4 | 1.85× faster |
| bitwise or | 3 elements | 249.3 | 134.9 | 1.85× faster |
| bitwise and | 3 elements | 248.7 | 134.5 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| log2 | 3 elements | 255.5 | 137.5 | 1.86× faster |
| bitwise xor | 3 elements | 249.0 | 134.0 | 1.86× faster |
| full | 1,024 elements | 671.5 | 361.0 | 1.86× faster |
| integer add | 3 elements, int64 | 248.4 | 133.5 | 1.86× faster |
| operator.divmod | 3 elements | 571.2 | 306.8 | 1.86× faster |
| not equal | 1,024 elements | 585.0 | 314.2 | 1.86× faster |
| deg2rad | 3 elements | 228.7 | 122.7 | 1.86× faster |
| integer subtract | 3 elements, int64 | 247.2 | 132.4 | 1.87× faster |
| log10 | 3 elements | 268.0 | 143.5 | 1.87× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 530.0 | 1.87× faster |
| Output reuse: log10 | 8 × 3, float64 | 355.0 | 190.0 | 1.87× faster |
| radians | 3 elements | 229.5 | 122.7 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,310.0 | 4,970.0 | 1.87× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,220.0 | 3,850.0 | 1.88× faster |
| around.decimals | 3 elements | 1,409.5 | 751.0 | 1.88× faster |
| integer multiply | 3 elements, int64 | 248.4 | 132.2 | 1.88× faster |
| signbit | 3 elements | 249.0 | 132.5 | 1.88× faster |
| integer greater equal | 3 elements, int64 | 252.2 | 134.2 | 1.88× faster |
| not equal | 3 elements | 255.4 | 135.8 | 1.88× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 175.0 | 1.89× faster |
| bincount | 3 elements | 277.5 | 147.0 | 1.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.5 | 128.3 | 1.89× faster |
| less | 3 elements | 256.6 | 135.7 | 1.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: sign | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| equal | 3 elements | 257.8 | 135.7 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,950.0 | 1,550.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,360.0 | 4,390.0 | 1.90× faster |
| signbit | 1,024 elements | 399.0 | 209.5 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,600.0 | 1.91× faster |
| Output reuse: cos | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| log | 3 elements | 259.5 | 136.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| greater | 3 elements | 259.5 | 135.5 | 1.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,778.0 | 928.0 | 1.92× faster |
| less equal | 3 elements | 259.5 | 135.4 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| isscalar | 1,024 elements | 438.0 | 228.5 | 1.92× faster |
| integer divmod | 3 elements, int64 | 550.3 | 286.9 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,115.0 | 5,270.0 | 1.92× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 470.1 | 244.8 | 1.92× faster |
| isfinite | 3 elements | 258.5 | 134.5 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 5,800.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| ceil | 3 elements | 228.2 | 118.3 | 1.93× faster |
| greater equal | 3 elements | 260.3 | 134.9 | 1.93× faster |
| Array protocol: pickle | 3 int64 elements | 3,136.7 | 1,625.4 | 1.93× faster |
| isscalar | 3 elements | 436.5 | 226.0 | 1.93× faster |
| isnan | 3 elements | 257.0 | 133.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| Array method: flatten | 1,024 elements | 352.8 | 182.3 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 490.0 | 1.94× faster |
| isinf | 3 elements | 261.0 | 134.5 | 1.94× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,680.0 | 1,895.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 5,950.0 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 475.7 | 244.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| logical and | 1,024 elements | 1,000.9 | 511.9 | 1.96× faster |
| nanmax | 1,024 elements, finite/NaN | 1,812.0 | 924.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| Output reuse: sqrt | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| divmod | 1,024 elements | 7,894.9 | 4,022.3 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 5,900.0 | 1.97× faster |
| arange | 3 elements | 260.0 | 132.1 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 315.0 | 160.0 | 1.97× faster |
| floor | 3 elements | 231.1 | 117.3 | 1.97× faster |
| hypot | 3 elements | 251.0 | 127.3 | 1.97× faster |
| operator.xor | 1,024 elements | 479.9 | 243.2 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.0 | 5,700.0 | 1.97× faster |
| logical and | 3 elements | 256.2 | 129.6 | 1.98× faster |
| unique | 1,024 elements | 12,340.0 | 6,236.0 | 1.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 1,180.0 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,289.5 | 648.9 | 1.99× faster |
| integer power | 1,024 elements, int64 | 1,289.8 | 649.0 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 350.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 150.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,150.0 | 1,570.0 | 2.01× faster |
| rint | 1,024 elements | 439.5 | 219.0 | 2.01× faster |
| operator.floordiv | 3 elements | 259.8 | 129.4 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 239.0 | 119.0 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 5,300.0 | 2.01× faster |
| Output reuse: fmax | 512 × 3, float64 | 805.0 | 400.0 | 2.01× faster |
| floor divide | 1,024 elements | 7,509.3 | 3,721.3 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,300.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 5,000.0 | 2.02× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,235.0 | 610.0 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| integer operator.subtract | 1,024 elements, int64 | 482.5 | 237.8 | 2.03× faster |
| full like | 1,024 elements | 815.0 | 401.5 | 2.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 945.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| operator.left shift | 3 elements | 259.0 | 127.1 | 2.04× faster |
| operator.right shift | 3 elements | 259.0 | 126.6 | 2.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,150.0 | 2.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 4,100.0 | 2.05× faster |
| Array method: max | 1,024 elements | 487.4 | 237.8 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,550.0 | 2,700.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,303.9 | 633.5 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 165.0 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 757.3 | 367.4 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| copy | 3 elements | 311.5 | 151.0 | 2.06× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,585.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,700.0 | 2.06× faster |
| repeat | 1,024 elements | 1,700.0 | 823.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,900.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,200.0 | 1,060.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,190.0 | 3,940.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,640.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| atleast 2d | 1,024 elements | 402.0 | 193.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,130.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| round.decimals | 3 elements | 1,408.5 | 673.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,610.0 | 2.09× faster |
| shape | 1,024 elements | 164.5 | 78.5 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 4,700.0 | 2.10× faster |
| atleast 2d | 3 elements | 403.5 | 192.5 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| normalize | 1,024 elements | 1,901.6 | 906.1 | 2.10× faster |
| Array method: min | 1,024 elements | 500.6 | 238.5 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| operator.xor | 3 elements | 259.9 | 123.7 | 2.10× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| less | 1,024 elements | 587.3 | 278.7 | 2.11× faster |
| shape | 3 elements | 165.5 | 78.5 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 970.0 | 460.0 | 2.11× faster |
| less equal | 1,024 elements | 587.5 | 278.6 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,500.0 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 258.8 | 122.5 | 2.11× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.0 | 123.5 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,250.0 | 3,900.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| copy | 1,024 elements | 509.5 | 240.5 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.1 | 123.6 | 2.12× faster |
| greater equal | 1,024 elements | 588.1 | 277.1 | 2.12× faster |
| arccos | 3 elements | 235.4 | 110.9 | 2.12× faster |
| integer operator.remainder | 3 elements, int64 | 259.5 | 122.2 | 2.12× faster |
| greater | 1,024 elements | 589.9 | 277.6 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,000.0 | 2.12× faster |
| Output reuse: isfinite | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| Output reuse: signbit | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 799.9 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 399.9 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,600.0 | 2.13× faster |
| result type | 1,024 elements | 144.1 | 67.6 | 2.13× faster |
| Output reuse: exp | 512 × 3, float64 | 3,220.0 | 1,510.0 | 2.13× faster |
| result type | 3 elements | 144.2 | 67.5 | 2.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,350.0 | 1,100.0 | 2.14× faster |
| equal | 1,024 elements | 592.1 | 277.1 | 2.14× faster |
| minimum | 3 elements | 253.0 | 118.1 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,800.0 | 2.15× faster |
| maximum | 3 elements | 252.8 | 117.8 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,750.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| tan | 1,024 elements | 3,703.3 | 1,719.3 | 2.15× faster |
| linalg.norm | 1,024 elements | 1,202.8 | 557.0 | 2.16× faster |
| where(condition): 1d | 512 elements | 1,145.0 | 530.0 | 2.16× faster |
| integer operator.subtract | 3 elements, int64 | 258.7 | 119.7 | 2.16× faster |
| tan | 3 elements | 234.9 | 108.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| cos | 3 elements | 231.0 | 106.6 | 2.17× faster |
| integer operator.less equal | 3 elements, int64 | 261.8 | 120.8 | 2.17× faster |
| integer operator.equal | 3 elements, int64 | 262.7 | 121.2 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 980.0 | 450.0 | 2.18× faster |
| expm1 | 1,024 elements | 3,005.5 | 1,379.0 | 2.18× faster |
| exp | 1,024 elements | 2,290.5 | 1,050.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| logical not | 3 elements | 230.4 | 105.5 | 2.18× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,500.0 | 5,720.0 | 2.19× faster |
| integer operator.less | 3 elements, int64 | 262.6 | 120.1 | 2.19× faster |
| integer operator.multiply | 1,024 elements, int64 | 772.5 | 352.3 | 2.19× faster |
| integer operator.not equal | 3 elements, int64 | 263.9 | 120.3 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| integer operator.greater | 3 elements, int64 | 265.6 | 120.3 | 2.21× faster |
| bitwise invert | 3 elements | 228.2 | 103.3 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| invert | 3 elements | 228.4 | 103.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| integer operator.greater equal | 3 elements, int64 | 266.6 | 120.4 | 2.21× faster |
| integer negative | 3 elements, int64 | 227.9 | 102.9 | 2.21× faster |
| positive | 3 elements | 228.8 | 103.3 | 2.21× faster |
| integer positive | 1,024 elements, int64 | 414.3 | 187.0 | 2.22× faster |
| bitwise not | 3 elements | 229.0 | 103.3 | 2.22× faster |
| ones like | 1,024 elements | 984.5 | 444.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.add | 3 elements, int64 | 261.4 | 117.6 | 2.22× faster |
| integer positive | 3 elements, int64 | 229.7 | 103.2 | 2.23× faster |
| integer operator.multiply | 3 elements, int64 | 260.3 | 116.9 | 2.23× faster |
| bitwise invert | 1,024 elements | 411.6 | 184.7 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 175.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,430.0 | 1,985.0 | 2.23× faster |
| bitwise not | 1,024 elements | 412.2 | 184.6 | 2.23× faster |
| sin | 3 elements | 244.8 | 109.6 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| invert | 1,024 elements | 413.2 | 184.6 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| integer absolute | 3 elements, int64 | 229.2 | 102.0 | 2.25× faster |
| arctan | 1,024 elements | 3,581.5 | 1,593.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,305.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 229.0 | 101.5 | 2.26× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 292.5 | 129.0 | 2.27× faster |
| sign | 3 elements | 235.4 | 103.6 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,160.0 | 1,830.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,750.0 | 4,720.0 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 248.1 | 108.3 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 247.8 | 108.0 | 2.29× faster |
| indices | 32 × 32 | 2,296.0 | 999.5 | 2.30× faster |
| cos | 1,024 elements | 2,833.7 | 1,230.9 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,500.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 1,320.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,600.0 | 2.32× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,000.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,600.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.0 | 6,600.0 | 2.33× faster |
| bool | scalar 1,024 | 178.0 | 76.5 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 6,400.0 | 2.33× faster |
| Array method: all | 1,024 elements | 1,130.2 | 484.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,800.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| transpose | 1 × 3 | 283.0 | 121.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,450.0 | 6,600.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,400.0 | 2.34× faster |
| count nonzero | 3 elements | 218.5 | 93.0 | 2.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,500.0 | 2.35× faster |
| transpose | 16 × 64 | 285.0 | 121.0 | 2.36× faster |
| sqrt | 3 elements | 224.5 | 95.3 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 165.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 165.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,530.0 | 5,270.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 428.3 | 180.1 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| bool | scalar 3 | 183.0 | 76.5 | 2.39× faster |
| abs | 3 elements | 233.4 | 97.3 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| take | 1,024 elements | 2,448.0 | 1,018.5 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 234.8 | 97.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| absolute | 3 elements | 235.4 | 97.3 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,250.0 | 6,300.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| unravel index | 3 elements | 519.0 | 214.0 | 2.43× faster |
| column stack | 1,024 elements | 2,230.5 | 919.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 6,300.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 1,540.0 | 2.43× faster |
| arcsin | 1,024 elements | 4,210.5 | 1,733.5 | 2.43× faster |
| 2D vector absolute value | pre-existing rows | 235.9 | 97.1 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,550.0 | 6,400.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,070.0 | 1,670.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 6,400.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 6,400.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: round | 8 × 3, float64 | 635.0 | 260.0 | 2.44× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,520.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,650.0 | 6,400.0 | 2.45× faster |
| frombuffer.offset | 1,024 elements | 324.5 | 132.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 6,200.0 | 2.45× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,280.0 | 930.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,170.0 | 7,000.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.invert | 1,024 elements, int64 | 426.6 | 173.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| reshape | 1,024 elements | 449.0 | 182.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,200.0 | 2.47× faster |
| Array method: max | 3 elements | 372.8 | 151.0 | 2.47× faster |
| isclose | 1,024 elements | 10,647.0 | 4,310.5 | 2.47× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,800.0 | 2.47× faster |
| negative | 3 elements | 235.2 | 94.9 | 2.48× faster |
| Array method: min | 3 elements | 372.8 | 150.3 | 2.48× faster |
| nonzero | 3 elements | 384.5 | 155.0 | 2.48× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,315.0 | 2,940.0 | 2.49× faster |
| mod | 1,024 elements | 7,474.6 | 3,002.8 | 2.49× faster |
| where | 1,024 elements | 1,104.6 | 442.3 | 2.50× faster |
| fliplr | 1,024 elements | 263.5 | 105.5 | 2.50× faster |
| remainder | 1,024 elements | 7,492.2 | 2,998.5 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 240.9 | 96.2 | 2.50× faster |
| vstack | 1,024 elements | 1,863.0 | 740.0 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 240.7 | 95.6 | 2.52× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,620.0 | 2.52× faster |
| frombuffer.offset | 3 elements | 334.5 | 132.5 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 242.8 | 96.1 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 242.4 | 95.9 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,520.0 | 995.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,350.0 | 2.55× faster |
| integer operator.negative | 3 elements, int64 | 241.9 | 94.6 | 2.56× faster |
| logical or | 1,024 elements | 1,001.8 | 391.7 | 2.56× faster |
| fliplr | 3 elements | 270.0 | 105.5 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| arccos | 1,024 elements | 4,557.0 | 1,770.3 | 2.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.0 | 100.0 | 2.58× faster |
| logical xor | 1,024 elements | 912.7 | 352.8 | 2.59× faster |
| Output reuse: sin | 512 × 3, float64 | 4,520.0 | 1,740.0 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 375.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 244.0 | 93.2 | 2.62× faster |
| reshape | 3 elements | 448.5 | 171.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,945.0 | 4,525.0 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.4 | 190.9 | 2.65× faster |
| integer true divide | 1,024 elements, int64 | 1,667.8 | 628.4 | 2.65× faster |
| integer divide | 1,024 elements, int64 | 1,668.3 | 628.0 | 2.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,250.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Array method: prod | 3 elements | 432.0 | 162.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 4,000.0 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,670.0 | 2.68× faster |
| divmod | 3 elements | 572.7 | 213.8 | 2.68× faster |
| intp | scalar 3 | 201.0 | 75.0 | 2.68× faster |
| sinh | 1,024 elements | 4,926.0 | 1,838.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| array equiv | 3 elements | 1,036.5 | 385.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,100.0 | 5,600.0 | 2.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.9 | 187.8 | 2.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| diag | 32 elements | 972.5 | 358.5 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| Arguments: reshape copy | 512 × 3, float64 | 950.0 | 350.0 | 2.71× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 488.5 | 179.5 | 2.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.8 | 186.4 | 2.72× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.0 | 187.1 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,300.0 | 2.73× faster |
| empty like | 1,024 elements | 328.0 | 120.0 | 2.73× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.7 | 193.2 | 2.74× faster |
| matmul | 1,024 elements | 901.3 | 328.6 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.9 | 185.5 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 2,200.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 506.1 | 184.0 | 2.75× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,680.4 | 610.8 | 2.75× faster |
| Array method: any | 3 elements | 756.0 | 274.5 | 2.75× faster |
| linspace: endpoint=False | 512 samples | 2,810.0 | 1,020.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| intp | scalar 1,024 | 207.0 | 75.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,100.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 574.8 | 207.5 | 2.77× faster |
| sign | 1,024 elements | 939.7 | 338.1 | 2.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.9 | 189.9 | 2.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.2 | 182.4 | 2.78× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| array equiv | 1,024 elements | 1,463.0 | 525.0 | 2.79× faster |
| int64 | scalar 1,024 | 209.0 | 75.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 3,200.0 | 2.80× faster |
| unravel index | 1,024 elements | 1,943.5 | 694.5 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.0 | 450.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 200.0 | 2.80× faster |
| int64 | scalar 3 | 210.0 | 75.0 | 2.80× faster |
| allclose | 1,024 elements | 11,834.5 | 4,222.5 | 2.80× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,100.0 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,300.0 | 2.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,295.0 | 4,730.0 | 2.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.6 | 187.8 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 528.2 | 187.5 | 2.82× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,300.0 | 2.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 533.7 | 189.3 | 2.82× faster |
| squared distance | 1,024 elements | 1,346.7 | 477.0 | 2.82× faster |
| 3D vector negation | pre-existing rows | 246.8 | 87.2 | 2.83× faster |
| Output reuse: var | 512 × 3, float64 | 13,115.0 | 4,630.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.0 | 430.0 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,295.0 | 1,510.0 | 2.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| array equal | 3 elements | 889.0 | 311.5 | 2.85× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.1 | 184.4 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| array equal | 1,024 elements | 1,310.0 | 455.5 | 2.88× faster |
| 2D vector negation | pre-existing rows | 248.5 | 86.4 | 2.88× faster |
| diag | 3 elements | 754.0 | 262.0 | 2.88× faster |
| outer | 1,024 elements | 7,100.5 | 2,461.0 | 2.89× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,550.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,400.0 | 2.90× faster |
| log2 | 1,024 elements | 3,121.0 | 1,077.5 | 2.90× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 4,900.0 | 2.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.3 | 185.5 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| sort | 3 elements, non-monotonic | 570.5 | 196.0 | 2.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 525.9 | 180.6 | 2.91× faster |
| column stack | 3 elements | 1,274.0 | 437.5 | 2.91× faster |
| log | 1,024 elements | 3,139.0 | 1,077.5 | 2.91× faster |
| eye | 2 × 2 | 724.0 | 248.5 | 2.91× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,550.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 250.0 | 2.92× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 315.0 | 2.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,551.5 | 3,949.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 2D vector subtraction | existing row, tuple as right operand | 416.0 | 141.1 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,165.0 | 4,465.0 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,215.0 | 4,480.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,390.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| log1p | 1,024 elements | 4,851.5 | 1,640.0 | 2.96× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,095.0 | 370.0 | 2.96× faster |
| Array method: astype | 1,024 elements | 629.0 | 212.5 | 2.96× faster |
| clip | 1,024 elements | 1,924.9 | 650.1 | 2.96× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 780.0 | 2.96× faster |
| eye | 32 × 32 | 1,039.0 | 350.5 | 2.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,355.0 | 4,495.0 | 2.97× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,000.0 | 1,340.0 | 2.99× faster |
| matmul | 3 elements | 475.3 | 158.8 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 610.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,020.0 | 1,340.0 | 3.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 413.5 | 137.7 | 3.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 610.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,660.3 | 2,870.2 | 3.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 750.0 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,950.0 | 3.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| 3D vector subtraction | existing row, tuple as right operand | 434.5 | 143.0 | 3.04× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 750.0 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 13,695.0 | 4,480.0 | 3.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 418.9 | 137.0 | 3.06× faster |
| 2D vector addition | existing row, tuple as right operand | 417.6 | 136.5 | 3.06× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 500.0 | 3.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,660.0 | 540.0 | 3.07× faster |
| isneginf | 1,024 elements | 1,279.0 | 415.0 | 3.08× faster |
| diff | 1,024 elements | 1,541.5 | 500.0 | 3.08× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 409.9 | 132.7 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector addition | existing row, tuple as left operand | 419.5 | 135.6 | 3.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 421.2 | 136.1 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 400.0 | 3.10× faster |
| vstack | 3 elements | 1,346.5 | 432.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| random.rand | 1,024 elements | 3,856.0 | 1,229.0 | 3.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 438.1 | 139.5 | 3.14× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,225.0 | 390.0 | 3.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,540.0 | 490.0 | 3.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 740.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,000.0 | 3.15× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,170.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,680.0 | 1,480.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.0 | 139.8 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| trace | 32 × 32 | 736.0 | 231.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 13,800.0 | 4,330.0 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,760.0 | 4,310.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,865.0 | 4,330.0 | 3.20× faster |
| operator.matmul | 1,024 elements | 930.5 | 290.5 | 3.20× faster |
| trace | 1 × 3 | 702.5 | 218.5 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| diff | 3 elements | 1,263.5 | 391.5 | 3.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.8 | 137.7 | 3.23× faster |
| 3D vector addition | existing row, tuple as right operand | 448.1 | 138.5 | 3.24× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.1 | 135.0 | 3.24× faster |
| random.rand | 3 elements | 423.5 | 130.5 | 3.25× faster |
| 3D vector addition | existing row, tuple as left operand | 445.7 | 137.2 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,425.0 | 1,360.0 | 3.25× faster |
| linalg.det | 32 × 32 | 6,322.0 | 1,942.3 | 3.25× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.1 | 128.5 | 3.26× faster |
| determinant | 32 × 32 | 6,321.7 | 1,936.8 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| integer divide | 3 elements, int64 | 524.8 | 160.0 | 3.28× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 570.0 | 3.28× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 140.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.0 | 1,850.0 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 434.2 | 130.6 | 3.32× faster |
| integer true divide | 3 elements, int64 | 530.7 | 159.6 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 520.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| stack | 1,024 elements | 1,804.4 | 541.0 | 3.34× faster |
| count nonzero | 1,024 elements | 577.0 | 172.5 | 3.34× faster |
| positive | 1,024 elements | 629.8 | 188.2 | 3.35× faster |
| random.uniform | 1,024 elements | 4,612.5 | 1,376.5 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 3,900.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,274.8 | 1,272.0 | 3.36× faster |
| Arguments: unique equal nan | 512 elements | 7,675.0 | 2,280.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 799.9 | 3.38× faster |
| Output reuse: stack | 8 × 3, float64 | 1,590.0 | 470.0 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 384.7 | 113.6 | 3.39× faster |
| dot | 1,024 elements | 813.3 | 239.9 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 3,850.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 520.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,230.0 | 1,530.0 | 3.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 448.9 | 131.2 | 3.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 490.0 | 3.43× faster |
| integer operator.matmul | 3 elements, int64 | 470.4 | 137.2 | 3.43× faster |
| searchsorted | 1,024 elements | 9,551.0 | 2,774.5 | 3.44× faster |
| rollaxis | 1 × 3 | 512.5 | 148.5 | 3.45× faster |
| meshgrid | two 32-element vectors | 6,966.5 | 2,011.0 | 3.46× faster |
| moveaxis | 1 × 3 | 1,680.5 | 482.5 | 3.48× faster |
| inner | 1,024 elements | 959.0 | 275.0 | 3.49× faster |
| rollaxis | 16 × 64 | 518.5 | 148.5 | 3.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 3,000.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,235.0 | 1,210.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 630.0 | 180.0 | 3.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,125.0 | 3.50× faster |
| broadcast arrays | 3 elements | 839.0 | 239.5 | 3.50× faster |
| sin | 1,024 elements | 4,096.6 | 1,164.2 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,040.0 | 2,000.0 | 3.52× faster |
| distance | 1,024 elements | 1,816.5 | 515.2 | 3.53× faster |
| broadcast arrays | 1,024 elements | 843.5 | 238.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| take | 3 elements | 620.0 | 174.5 | 3.55× faster |
| ravel multi index | 3 elements | 641.5 | 180.5 | 3.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,080.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 899.9 | 3.56× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,950.0 | 3.56× faster |
| identity | 32 × 32 | 1,360.0 | 382.0 | 3.56× faster |
| vecdot | 3 elements | 440.0 | 123.0 | 3.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,600.0 | 5,478.9 | 3.58× faster |
| Array protocol: iter | 1,024 int64 elements | 19,296.0 | 5,388.7 | 3.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| all | 1,024 elements | 1,571.7 | 436.6 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 795.0 | 220.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 240.0 | 3.62× faster |
| moveaxis | 16 × 64 | 1,718.5 | 473.5 | 3.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,700.0 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| flatnonzero | 3 elements | 765.0 | 209.5 | 3.65× faster |
| arcsinh | 1,024 elements | 6,712.5 | 1,832.0 | 3.66× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 940.0 | 3.67× faster |
| cross | 1,024 × 3 | 16,531.0 | 4,502.5 | 3.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,660.0 | 3.69× faster |
| squared length | 1,024 elements | 851.1 | 230.3 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 420.0 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 699.9 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| identity | 2 × 2 | 1,035.5 | 277.5 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| argmax | 1,024 elements | 1,203.5 | 322.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,315.0 | 350.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 700.0 | 3.79× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 430.0 | 3.79× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,375.0 | 1,680.0 | 3.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,785.0 | 470.0 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,565.0 | 1,465.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| integer operator.true divide | 3 elements, int64 | 540.8 | 141.0 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,220.0 | 3.84× faster |
| where | 3 elements | 493.6 | 128.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| degrees | 1,024 elements | 1,196.4 | 309.7 | 3.86× faster |
| rad2deg | 1,024 elements | 1,196.4 | 309.6 | 3.86× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,160.0 | 300.0 | 3.87× faster |
| full | 3 elements | 482.0 | 124.5 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 485.0 | 3.88× faster |
| full like | 3 elements | 630.0 | 162.0 | 3.89× faster |
| Array protocol: repr | 1,024 int64 elements | 15,852.0 | 4,070.0 | 3.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| stack | 3 elements | 1,337.8 | 342.7 | 3.90× faster |
| interp.unordered | 3 elements | 643.0 | 164.0 | 3.92× faster |
| interp.unordered | 1,024 elements | 42,148.5 | 10,729.5 | 3.93× faster |
| isposinf | 1,024 elements | 1,635.0 | 414.5 | 3.94× faster |
| broadcast shapes | 1,024 elements | 820.0 | 207.0 | 3.96× faster |
| broadcast shapes | 3 elements | 823.0 | 207.5 | 3.97× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 550.0 | 3.97× faster |
| unique: return index | 512 elements | 13,150.0 | 3,300.0 | 3.98× faster |
| searchsorted | 3 elements | 586.5 | 147.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 799.9 | 200.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 530.0 | 4.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,615.0 | 400.0 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,375.0 | 1,330.0 | 4.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 435.0 | 4.05× faster |
| around | 1,024 elements | 878.0 | 216.5 | 4.06× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| repeat | 3 elements | 579.5 | 141.5 | 4.10× faster |
| ptp | 1,024 elements | 1,613.5 | 393.0 | 4.11× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,465.0 | 1,330.0 | 4.11× faster |
| operator.matmul | 3 elements | 493.5 | 120.0 | 4.11× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,400.0 | 340.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Array method: sum | 3 elements | 373.3 | 90.2 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 270.0 | 4.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,735.0 | 1,140.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 585.0 | 140.0 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,235.0 | 1,010.5 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| Array method: all | 3 elements | 635.7 | 151.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| hstack | 1,024 elements | 1,410.3 | 332.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| hypot | 1,024 elements | 3,059.5 | 719.4 | 4.25× faster |
| ix  | 1,024 elements | 1,466.8 | 343.2 | 4.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 500.0 | 4.28× faster |
| interp | 3 elements | 659.5 | 154.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| broadcast to | 1,024 elements | 1,475.5 | 342.5 | 4.31× faster |
| broadcast to | 3 elements | 1,475.5 | 341.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,230.0 | 7,205.0 | 4.33× faster |
| Array method: mean | 1,024 elements | 1,589.5 | 366.5 | 4.34× faster |
| Array protocol: contains | 1,024 int64 elements | 1,128.0 | 259.9 | 4.34× faster |
| round | 1,024 elements | 804.6 | 184.7 | 4.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 500.0 | 4.37× faster |
| log10 | 1,024 elements | 4,704.5 | 1,076.5 | 4.37× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,330.0 | 760.0 | 4.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,340.0 | 760.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,380.0 | 7,125.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,540.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| ix  | 3 elements | 1,467.2 | 330.6 | 4.44× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,760.0 | 6,230.0 | 4.46× faster |
| expand dims | 3 elements | 1,032.0 | 231.0 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 314.4 | 70.3 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 799.9 | 4.50× faster |
| argmax | 3 elements | 676.0 | 149.5 | 4.52× faster |
| expand dims | 1,024 elements | 1,047.5 | 231.5 | 4.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 490.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 560.0 | 4.57× faster |
| Array method: any | 1,024 elements | 1,229.0 | 268.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| argmin | 3 elements | 663.0 | 143.0 | 4.64× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,530.0 | 6,140.0 | 4.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| nansum | 1,024 elements, finite/NaN | 4,455.5 | 955.5 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.0 | 310.0 | 4.68× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,865.0 | 610.0 | 4.70× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 330.0 | 4.70× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 330.0 | 4.70× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,673.0 | 779.0 | 4.72× faster |
| std | 1,024 elements | 5,887.5 | 1,247.5 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 550.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,890.0 | 2,080.0 | 4.75× faster |
| fabs | 1,024 elements | 1,539.5 | 323.5 | 4.76× faster |
| array split | 1,024 elements | 3,834.5 | 797.5 | 4.81× faster |
| split | 1,024 elements | 4,230.5 | 879.0 | 4.81× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,050.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| inner | 3 elements | 515.5 | 105.5 | 4.89× faster |
| around | 3 elements | 677.5 | 138.5 | 4.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 190.0 | 4.89× faster |
| argsort | 3 elements, non-monotonic | 754.0 | 153.5 | 4.91× faster |
| sum | 1,024 elements | 1,075.3 | 218.8 | 4.91× faster |
| split | 3 elements | 3,677.0 | 747.5 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,800.0 | 4.93× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| array split | 3 elements | 3,272.0 | 659.0 | 4.97× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,175.0 | 5,050.0 | 4.99× faster |
| meshgrid | two 3-element vectors | 6,282.0 | 1,258.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 370.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| zeros like | 1,024 elements | 858.1 | 171.5 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,245.0 | 5,030.0 | 5.02× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,360.0 | 470.0 | 5.02× faster |
| nonzero | 1,024 elements | 2,939.5 | 583.5 | 5.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,665.0 | 330.0 | 5.05× faster |
| amax | 1,024 elements | 978.6 | 193.8 | 5.05× faster |
| amin | 1,024 elements | 983.3 | 194.6 | 5.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,750.0 | 5.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,200.0 | 2,800.0 | 5.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,200.0 | 2,800.0 | 5.07× faster |
| flatnonzero | 1,024 elements | 3,367.0 | 663.5 | 5.07× faster |
| array | 1,024 elements | 21,008.0 | 4,127.1 | 5.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,860.0 | 560.0 | 5.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| zeros like: dtype=bool | 8 elements | 720.0 | 140.0 | 5.14× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,475.0 | 1,060.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,830.0 | 4,990.0 | 5.18× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,895.0 | 4,980.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 999.9 | 5.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,100.0 | 400.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,565.0 | 5,060.0 | 5.25× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,745.0 | 5,040.0 | 5.31× faster |
| 3D vector dot product | pre-existing rows | 382.3 | 72.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 150.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| dot | 3 elements | 383.7 | 71.7 | 5.35× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 840.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,915.0 | 5,020.0 | 5.36× faster |
| Array method: mean | 3 elements | 1,325.0 | 247.0 | 5.36× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 610.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 2,750.0 | 5.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,145.0 | 5,010.0 | 5.42× faster |
| 2D vector dot product | pre-existing rows | 383.3 | 70.7 | 5.42× faster |
| interp | 1,024 elements | 4,805.5 | 881.0 | 5.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 950.0 | 5.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 300.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| argwhere | 1,024 elements | 3,964.4 | 713.4 | 5.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,245.0 | 400.0 | 5.61× faster |
| zeros like: dtype=int | 8 elements | 730.0 | 130.0 | 5.62× faster |
| zeros like: dtype=float | 8 elements | 730.0 | 130.0 | 5.62× faster |
| bincount | 1,024 elements | 1,543.0 | 274.5 | 5.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 400.0 | 5.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| radians | 1,024 elements | 1,193.9 | 209.9 | 5.69× faster |
| deg2rad | 1,024 elements | 1,195.1 | 209.9 | 5.69× faster |
| round | 3 elements | 604.4 | 105.9 | 5.71× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 440.0 | 5.77× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| argmin | 1,024 elements | 1,201.5 | 205.5 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,575.0 | 440.0 | 5.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 550.0 | 5.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| ones like | 3 elements | 773.5 | 129.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,830.0 | 3,450.0 | 6.04× faster |
| ones | 3 elements | 527.7 | 87.4 | 6.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,450.0 | 240.0 | 6.04× faster |
| diagflat | 32 elements | 2,509.0 | 414.5 | 6.05× faster |
| Output reuse: prod | 8 × 3, float64 | 1,160.0 | 190.0 | 6.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 300.0 | 6.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| Arguments: interp period | 8 elements | 5,810.0 | 940.0 | 6.18× faster |
| ptp | 3 elements | 1,336.0 | 215.5 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| Arguments: unique options | 512 elements | 20,625.0 | 3,290.0 | 6.27× faster |
| random.uniform | 3 elements | 1,076.5 | 171.0 | 6.30× faster |
| cumsum | 3 elements | 861.0 | 136.0 | 6.33× faster |
| random.randint | 1,024 elements | 8,152.5 | 1,285.0 | 6.34× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| unique: return index | 8 elements | 2,715.0 | 420.0 | 6.46× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 420.0 | 6.48× faster |
| prod | 3 elements | 881.5 | 136.0 | 6.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 130.0 | 6.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,650.0 | 400.0 | 6.62× faster |
| outer | 3 elements | 1,196.0 | 180.5 | 6.63× faster |
| mean | 1,024 elements | 1,815.5 | 272.5 | 6.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| isneginf | 3 elements | 855.0 | 126.0 | 6.79× faster |
| squared length | 3 elements | 421.0 | 62.0 | 6.79× faster |
| tile | 1,024 elements | 2,184.0 | 321.5 | 6.79× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,690.0 | 2,011.5 | 6.81× faster |
| linspace: dtype=int64 | 8 samples | 3,210.0 | 470.0 | 6.83× faster |
| hstack | 3 elements | 962.2 | 140.4 | 6.85× faster |
| diagflat | 3 elements | 2,189.5 | 318.5 | 6.87× faster |
| 3D vector squared length | pre-existing rows | 425.6 | 61.9 | 6.88× faster |
| clip | 3 elements | 1,172.5 | 169.4 | 6.92× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 140.0 | 6.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 370.0 | 6.97× faster |
| interp.periodic | 3 elements | 5,592.0 | 801.5 | 6.98× faster |
| 2D vector squared length | pre-existing rows | 424.9 | 60.4 | 7.03× faster |
| zeros like | 3 elements | 678.9 | 96.4 | 7.04× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 410.0 | 7.07× faster |
| any | 3 elements | 1,162.0 | 164.0 | 7.09× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 360.0 | 7.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| Output reuse: any | 8 × 3, float64 | 1,240.0 | 170.0 | 7.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,025.0 | 140.0 | 7.32× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 220.0 | 7.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,455.0 | 1,650.0 | 7.55× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,420.0 | 1,640.0 | 7.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,890.0 | 1,700.0 | 7.58× faster |
| indices | 2 × 2 | 1,507.5 | 198.0 | 7.61× faster |
| linspace: dtype=float64 | 8 samples | 2,820.0 | 370.0 | 7.62× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,600.0 | 7.62× faster |
| amax | 3 elements | 844.7 | 108.2 | 7.81× faster |
| amin | 3 elements | 851.1 | 107.9 | 7.89× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,500.0 | 7.93× faster |
| cumprod | 3 elements | 828.5 | 104.2 | 7.95× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,195.0 | 150.0 | 7.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 450.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 130.0 | 8.08× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| linspace: dtype=bool | 8 samples | 3,000.0 | 365.0 | 8.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 210.0 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| isposinf | 3 elements | 1,075.0 | 127.0 | 8.46× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| sum | 3 elements | 870.9 | 101.1 | 8.61× faster |
| linspace: retstep=True | 8 samples | 2,610.0 | 300.0 | 8.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| roll | 1,024 elements | 3,937.0 | 446.5 | 8.82× faster |
| squared distance | 3 elements | 661.2 | 74.8 | 8.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,965.0 | 900.0 | 8.85× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 370.0 | 8.92× faster |
| 3D vector squared distance | pre-existing rows | 671.7 | 74.8 | 8.98× faster |
| linspace | 1,024 elements | 3,165.9 | 351.7 | 9.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,330.0 | 470.0 | 9.21× faster |
| 3D vector distance | pre-existing rows | 1,070.2 | 116.0 | 9.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 669.5 | 71.9 | 9.31× faster |
| distance | 3 elements | 1,068.3 | 114.5 | 9.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D vector distance | pre-existing rows | 1,074.6 | 113.3 | 9.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 3D vector length (norm) | pre-existing rows | 771.1 | 79.7 | 9.68× faster |
| linalg.norm | 3 elements | 778.7 | 79.7 | 9.77× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| any | 1,024 elements | 1,623.5 | 164.5 | 9.87× faster |
| 2D vector length (norm) | pre-existing rows | 774.4 | 78.3 | 9.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 700.0 | 9.93× faster |
| nansum | 3 elements, finite/NaN | 2,290.0 | 230.0 | 9.96× faster |
| all | 3 elements | 1,071.1 | 106.5 | 10.06× faster |
| determinant | 3 × 3 | 1,379.7 | 136.3 | 10.12× faster |
| mean | 3 elements | 1,582.5 | 155.0 | 10.21× faster |
| random.randint | 3 elements | 2,369.0 | 232.0 | 10.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,845.0 | 180.0 | 10.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,745.0 | 170.0 | 10.26× faster |
| linalg.det | 3 × 3 | 1,411.0 | 136.4 | 10.34× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,330.0 | 1,285.0 | 10.37× faster |
| Output reuse: mean | 8 × 3, float64 | 2,215.0 | 200.0 | 11.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,675.0 | 145.0 | 11.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 600.0 | 11.83× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,540.0 | 130.0 | 11.85× faster |
| unique: return counts | 8 elements | 4,770.0 | 400.0 | 11.92× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 500.0 | 12.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| argwhere | 3 elements | 1,325.5 | 106.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,770.0 | 2,140.0 | 12.51× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,645.0 | 2,130.0 | 12.51× faster |
| Output reuse: var | 8 × 3, float64 | 5,260.0 | 420.0 | 12.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 500.0 | 12.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 500.0 | 12.90× faster |
| normalize | 3 elements | 1,192.4 | 92.4 | 12.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,035.0 | 2,085.0 | 12.97× faster |
| roll | 3 elements | 3,528.0 | 272.0 | 12.97× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,030.0 | 2,080.0 | 13.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,630.0 | 200.0 | 13.15× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 420.0 | 13.21× faster |
| nanmax | 3 elements, finite/NaN | 1,629.0 | 122.5 | 13.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,295.0 | 620.0 | 13.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,880.0 | 140.0 | 13.43× faster |
| 2D vector normalization | pre-existing rows | 1,224.9 | 91.2 | 13.43× faster |
| nanmin | 3 elements, finite/NaN | 1,656.0 | 123.0 | 13.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 500.0 | 13.70× faster |
| 3D vector normalization | pre-existing rows | 1,283.8 | 92.2 | 13.92× faster |
| linspace | 3 elements | 2,443.9 | 175.3 | 13.94× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,295.0 | 520.0 | 14.03× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,650.0 | 400.0 | 14.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| Array protocol: contains | 3 int64 elements | 888.2 | 60.7 | 14.63× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,660.0 | 2,000.0 | 14.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: unique equal nan | 8 elements | 4,705.0 | 310.0 | 15.18× faster |
| random.seed | seed value | 1,425.0 | 93.5 | 15.24× faster |
| Arguments: unique options | 8 elements | 8,270.0 | 540.0 | 15.31× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,150.0 | 400.0 | 15.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,945.0 | 1,615.0 | 15.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,140.0 | 1,620.0 | 15.52× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,305.0 | 1,940.0 | 15.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,550.0 | 1,580.0 | 16.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,690.0 | 1,560.0 | 16.47× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,200.0 | 2,000.0 | 16.60× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,445.0 | 320.0 | 17.02× faster |
| Arguments: var correction | 8 × 3, float64 | 5,300.0 | 310.0 | 17.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,585.0 | 1,950.0 | 17.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,270.0 | 290.0 | 18.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,690.0 | 310.0 | 18.35× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 300.0 | 18.67× faster |
| Arguments: std correction | 8 × 3, float64 | 5,625.0 | 300.0 | 18.75× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,055.0 | 830.0 | 21.75× faster |
| std | 3 elements | 4,950.0 | 215.5 | 22.97× faster |
| unique | 3 elements | 4,800.0 | 191.6 | 25.05× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,180.0 | 660.0 | 26.03× faster |
| isclose | 3 elements | 8,111.5 | 276.0 | 29.39× faster |
| unique: axis=0, return index | 8 × 2 | 13,955.0 | 410.0 | 34.04× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,395.0 | 560.0 | 34.63× faster |
| unique: axis=0, return counts | 512 × 2 | 136,360.0 | 3,820.0 | 35.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,905.0 | 5,220.0 | 35.81× faster |
| unique: axis=0, return counts | 8 × 2 | 16,050.0 | 440.0 | 36.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,005.0 | 3,770.0 | 40.85× faster |
| unique: axis=0, return index | 512 × 2 | 145,145.0 | 3,510.0 | 41.35× faster |
| allclose | 3 elements | 9,083.0 | 189.0 | 48.06× faster |
| 3D vector cross product | pre-existing rows | 9,759.5 | 96.7 | 100.93× faster |
| cross | 3 elements | 9,853.0 | 96.9 | 101.68× faster |
| Array protocol: repr | 3 int64 elements | 11,229.5 | 86.2 | 130.27× faster |
| coplanar | 4 points | 12,316.0 | 65.5 | 188.03× faster |
| coplanar | 1,024 points | 745,708.5 | 987.5 | 755.15× faster |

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
