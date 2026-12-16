# nvarray full benchmark (arm64, windows)

**2026-12-15 19:38 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.45× faster** · Average nvarray vs NumPy: **4.15× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 83.0 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.0 | 1.07× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 80.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| Array method: tolist **NumPy wins** | 3 elements | 101.8 | 103.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.2 | 51.3 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 470.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.2 | 194.4 | 1.01× faster |
| Array method: tobytes | 3 elements | 81.2 | 77.9 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 208.1 | 191.1 | 1.09× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,022.5 | 45,031.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Output reuse: isnan | 512 × 3, float64 | 445.0 | 400.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,057.0 | 49,736.5 | 1.13× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 1,100.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.5 | 137.5 | 1.14× faster |
| Output reuse: right shift | 512 × 3, int64 | 675.0 | 590.0 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 114.5 | 99.5 | 1.15× faster |
| Output reuse: left shift | 512 × 3, int64 | 680.0 | 590.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 169.0 | 146.0 | 1.16× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,650.0 | 10,057.0 | 1.16× faster |
| Array method: transpose | 3 elements | 171.0 | 145.5 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,080.0 | 2,600.0 | 1.18× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 250.0 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,410.4 | 1,171.9 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,520.0 | 3,750.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,300.0 | 2,730.0 | 1.21× faster |
| integer remainder | 1,024 elements, int64 | 1,421.9 | 1,176.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,434.1 | 1,173.0 | 1.22× faster |
| hypot | 1,024 elements | 3,081.2 | 2,519.8 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,417.9 | 1,159.2 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,100.0 | 3,300.0 | 1.24× faster |
| Array method: ravel | 3 elements | 97.9 | 78.5 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.9 | 78.4 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,900.0 | 1.26× faster |
| ceil | 1,024 elements | 435.2 | 344.5 | 1.26× faster |
| Array method: reshape | 1,024 elements | 139.0 | 109.8 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,704.0 | 1,337.5 | 1.27× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,100.0 | 3,200.0 | 1.28× faster |
| pow | 3 elements | 271.6 | 211.7 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.0 | 4,520.0 | 1.29× faster |
| power | 3 elements | 272.3 | 211.3 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,855.0 | 4,525.0 | 1.29× faster |
| integer negative | 1,024 elements, int64 | 423.7 | 325.7 | 1.30× faster |
| fromiter | 1,024 elements | 13,608.5 | 10,449.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,318.5 | 39,361.0 | 1.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 2,100.0 | 1.31× faster |
| subtract | 3 elements | 248.9 | 189.9 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.5 | 1,025.7 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 595.0 | 1.31× faster |
| invert | 1,024 elements | 450.6 | 343.5 | 1.31× faster |
| add | 3 elements | 250.3 | 190.6 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,180.0 | 35,876.0 | 1.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,900.0 | 1.32× faster |
| float64 | scalar 3 | 103.5 | 78.5 | 1.32× faster |
| integer add | 1,024 elements, int64 | 485.1 | 367.7 | 1.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,800.0 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,050.0 | 5,335.0 | 1.32× faster |
| operator.divmod | 1,024 elements | 1,926.6 | 1,456.7 | 1.32× faster |
| bincount | 1,024 elements | 1,534.0 | 1,158.0 | 1.32× faster |
| integer divmod | 1,024 elements, int64 | 1,911.8 | 1,439.8 | 1.33× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 760.0 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,750.0 | 2,800.0 | 1.34× faster |
| multiply | 3 elements | 251.7 | 187.8 | 1.34× faster |
| integer abs | 1,024 elements, int64 | 436.5 | 325.6 | 1.34× faster |
| bitwise invert | 1,024 elements | 436.0 | 325.2 | 1.34× faster |
| bitwise not | 1,024 elements | 441.0 | 328.5 | 1.34× faster |
| true divide | 1,024 elements | 499.2 | 371.0 | 1.35× faster |
| integer absolute | 1,024 elements, int64 | 436.7 | 324.3 | 1.35× faster |
| zeros | 1,024 elements | 231.5 | 171.4 | 1.35× faster |
| Output reuse: divmod | 8 × 3, float64 | 880.0 | 650.0 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 620.0 | 1.35× faster |
| left shift | 1,024 elements | 515.2 | 379.2 | 1.36× faster |
| right shift | 1,024 elements | 545.7 | 401.0 | 1.36× faster |
| divide | 1,024 elements | 504.3 | 370.3 | 1.36× faster |
| mod | 3 elements | 275.6 | 202.1 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,850.0 | 11,610.0 | 1.37× faster |
| iterable | 3 elements | 106.5 | 78.0 | 1.37× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 315.0 | 230.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 275.0 | 200.0 | 1.38× faster |
| iterable | 1,024 elements | 107.5 | 78.0 | 1.38× faster |
| nvarray | 3 elements | 119.8 | 86.5 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,627.9 | 1,172.3 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,800.0 | 1.39× faster |
| zeros | 3 elements | 119.5 | 85.8 | 1.39× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 330.0 | 1.39× faster |
| frombuffer.writable | 3 elements | 164.5 | 118.0 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 760.0 | 1.39× faster |
| isinf | 1,024 elements | 427.5 | 306.5 | 1.39× faster |
| nvarray | 1,024 elements | 233.2 | 166.5 | 1.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 855.0 | 610.0 | 1.40× faster |
| integer operator.negative | 1,024 elements, int64 | 447.0 | 318.9 | 1.40× faster |
| remainder | 3 elements | 284.0 | 202.3 | 1.40× faster |
| Arguments: fromiter count | 8 Python integers | 485.0 | 345.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,420.5 | 1,008.3 | 1.41× faster |
| isnan | 1,024 elements | 431.0 | 305.5 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 166.5 | 118.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 457.7 | 321.9 | 1.42× faster |
| Array method: reshape | 3 elements | 137.1 | 96.4 | 1.42× faster |
| operator.left shift | 1,024 elements | 527.2 | 370.3 | 1.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,665.0 | 11,000.0 | 1.42× faster |
| operator.right shift | 1,024 elements | 552.8 | 388.1 | 1.42× faster |
| integer operator.invert | 1,024 elements, int64 | 453.6 | 317.9 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| frombuffer | 3 elements | 165.0 | 115.5 | 1.43× faster |
| frombuffer | 1,024 elements | 165.0 | 115.5 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 530.0 | 369.9 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 600.0 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 528.3 | 368.3 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 3,120.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| operator.floordiv | 1,024 elements | 1,434.3 | 991.2 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 690.0 | 1.45× faster |
| empty | 3 elements | 120.5 | 83.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,655.0 | 10,730.0 | 1.46× faster |
| minimum | 1,024 elements | 504.6 | 343.7 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,350.0 | 1,600.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| integer not equal | 1,024 elements, int64 | 470.8 | 319.2 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,700.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| integer operator.add | 1,024 elements, int64 | 505.9 | 340.8 | 1.48× faster |
| maximum | 1,024 elements | 512.5 | 344.3 | 1.49× faster |
| true divide | 3 elements | 242.9 | 163.0 | 1.49× faster |
| divide | 3 elements | 242.6 | 162.4 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 899.9 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 450.0 | 300.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 499.9 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 399.9 | 1.50× faster |
| fromiter | 3 elements | 384.5 | 255.5 | 1.50× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 305.0 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 261.7 | 173.2 | 1.51× faster |
| fmin | 1,024 elements | 540.5 | 357.0 | 1.51× faster |
| fmax | 1,024 elements | 539.0 | 356.0 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 1,510.0 | 1.52× faster |
| concatenate | 3 elements | 416.5 | 274.0 | 1.52× faster |
| fmin.different | 1,024 elements | 505.5 | 332.5 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 8,600.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D vector subtraction | pre-existing rows | 261.4 | 171.5 | 1.52× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.9 | 171.1 | 1.52× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| interp | 1,024 elements | 4,808.0 | 3,145.5 | 1.53× faster |
| pow | 1,024 elements | 6,843.9 | 4,472.3 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,450.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.0 | 300.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,745.0 | 2,440.0 | 1.53× faster |
| 3D vector addition | pre-existing rows | 261.0 | 170.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,224.1 | 1,443.1 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.6 | 167.8 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 8,200.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,200.0 | 1.55× faster |
| 2D vector addition | pre-existing rows | 260.9 | 168.2 | 1.55× faster |
| integer less | 1,024 elements, int64 | 449.3 | 289.6 | 1.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 265.0 | 170.0 | 1.56× faster |
| square | 3 elements | 255.0 | 163.5 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,200.0 | 1.56× faster |
| ndim | 1,024 elements | 151.0 | 96.5 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,232.5 | 16,117.5 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 7,900.0 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 444.8 | 283.3 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,350.0 | 8,500.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 445.0 | 283.1 | 1.57× faster |
| where(condition): 2d | 8 × 2 | 425.0 | 270.0 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 447.2 | 283.9 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 8,500.0 | 1.58× faster |
| copysign | 3 elements | 272.0 | 172.5 | 1.58× faster |
| trunc | 3 elements | 261.0 | 165.5 | 1.58× faster |
| var | 3 elements | 4,615.5 | 2,926.5 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,250.0 | 8,400.0 | 1.58× faster |
| floor divide | 3 elements | 281.9 | 178.6 | 1.58× faster |
| power | 1,024 elements | 6,852.1 | 4,335.3 | 1.58× faster |
| var | 1,024 elements | 5,566.0 | 3,521.0 | 1.58× faster |
| empty | 1,024 elements | 142.8 | 90.3 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 7,900.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,200.0 | 1.59× faster |
| ndim | 3 elements | 153.0 | 96.5 | 1.59× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.0 | 290.0 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 447.8 | 282.3 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 8,100.0 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,350.0 | 1.59× faster |
| array | 3 elements | 223.2 | 140.1 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| vecdot | 1,024 elements | 888.5 | 554.5 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 890.0 | 555.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 8,100.0 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 305.0 | 190.0 | 1.61× faster |
| around.decimals | 1,024 elements | 2,122.5 | 1,322.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| fmin | 3 elements | 275.5 | 170.5 | 1.62× faster |
| integer operator.not equal | 1,024 elements, int64 | 490.6 | 303.4 | 1.62× faster |
| sqrt | 1,024 elements | 630.8 | 390.1 | 1.62× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.0 | 1,125.0 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 680.0 | 420.0 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 680.0 | 420.0 | 1.62× faster |
| floor | 1,024 elements | 435.4 | 268.4 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,853.4 | 2,372.5 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 215.0 | 1.63× faster |
| abs | 1,024 elements | 429.4 | 263.0 | 1.63× faster |
| round.decimals | 1,024 elements | 2,159.5 | 1,322.5 | 1.63× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 8,000.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 7,800.0 | 1.64× faster |
| absolute | 1,024 elements | 431.3 | 262.8 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 7,850.0 | 1.64× faster |
| squeeze | 1 × 3 | 247.5 | 150.5 | 1.64× faster |
| Output reuse: clip | 512 × 3, float64 | 2,255.0 | 1,370.0 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| trunc | 1,024 elements | 455.5 | 276.5 | 1.65× faster |
| prod | 1,024 elements | 2,159.0 | 1,310.5 | 1.65× faster |
| fabs | 3 elements | 253.5 | 153.5 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 315.0 | 190.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 8,000.0 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: take | 8 × 3, float64 | 985.0 | 590.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 545.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,050.0 | 1.67× faster |
| fmax | 3 elements | 284.5 | 169.5 | 1.68× faster |
| sqrt out | 512 elements | 470.0 | 280.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| Array method: copy | 3 elements | 162.9 | 96.7 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 540.0 | 1.69× faster |
| add | 1,024 elements | 497.0 | 294.7 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 2,100.0 | 1.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 260.0 | 1.69× faster |
| Array method: flatten | 3 elements | 162.6 | 96.0 | 1.69× faster |
| arange | 1,024 elements | 448.9 | 265.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 5,900.0 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,390.0 | 820.0 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 248.6 | 146.5 | 1.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 455.8 | 268.4 | 1.70× faster |
| subtract | 1,024 elements | 501.2 | 294.5 | 1.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.0 | 730.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 464.5 | 271.4 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,900.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| atleast 1d | 3 elements | 228.0 | 133.0 | 1.71× faster |
| atleast 1d | 1,024 elements | 229.0 | 133.5 | 1.72× faster |
| multiply | 1,024 elements | 510.3 | 297.3 | 1.72× faster |
| empty like | 3 elements | 206.5 | 120.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,450.0 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 462.5 | 267.5 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,300.0 | 1.73× faster |
| negative | 1,024 elements | 464.6 | 268.4 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 465.2 | 268.4 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,590.0 | 17,070.0 | 1.73× faster |
| logical not | 1,024 elements | 691.5 | 398.9 | 1.73× faster |
| rint | 3 elements | 245.5 | 141.5 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| ones | 1,024 elements | 725.6 | 417.9 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,340.0 | 770.0 | 1.74× faster |
| arcsinh | 3 elements | 268.5 | 154.0 | 1.74× faster |
| Arguments: take wrap | 8 × 3, float64 | 715.0 | 410.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 399.9 | 1.75× faster |
| flip | 1,024 elements | 352.0 | 201.0 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 468.8 | 267.1 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,972.1 | 1,117.6 | 1.76× faster |
| integer greater | 3 elements, int64 | 250.4 | 141.9 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 6,000.0 | 1.77× faster |
| sinh | 3 elements | 263.5 | 149.0 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| flip | 3 elements | 351.5 | 198.5 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,270.0 | 17,080.0 | 1.77× faster |
| fmin.different | 3 elements | 256.5 | 144.5 | 1.78× faster |
| concatenate | 1,024 elements | 847.0 | 477.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,725.0 | 8,845.0 | 1.78× faster |
| logical xor | 3 elements | 250.2 | 140.6 | 1.78× faster |
| integer less | 3 elements, int64 | 249.9 | 140.3 | 1.78× faster |
| integer power | 3 elements, int64 | 249.8 | 140.2 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,570.0 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,570.0 | 880.0 | 1.78× faster |
| arcsin | 3 elements | 260.5 | 146.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| diagonal | 32 × 32 | 481.0 | 269.5 | 1.78× faster |
| size | 3 elements | 178.5 | 100.0 | 1.78× faster |
| Output reuse: amax | 512 × 3, float64 | 9,390.0 | 5,260.0 | 1.79× faster |
| integer not equal | 3 elements, int64 | 249.8 | 139.9 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| integer less equal | 3 elements, int64 | 249.3 | 139.6 | 1.79× faster |
| arctan | 3 elements | 263.5 | 147.5 | 1.79× faster |
| deg2rad | 3 elements | 229.7 | 128.5 | 1.79× faster |
| Output reuse: abs | 512 × 3, float64 | 465.0 | 260.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 465.0 | 260.0 | 1.79× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| exp | 3 elements | 249.5 | 139.0 | 1.79× faster |
| rad2deg | 3 elements | 229.6 | 127.8 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,900.0 | 1.80× faster |
| degrees | 3 elements | 228.8 | 127.2 | 1.80× faster |
| integer pow | 3 elements, int64 | 247.9 | 137.8 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,500.0 | 1.80× faster |
| right shift | 3 elements | 247.5 | 137.5 | 1.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 256.0 | 142.1 | 1.80× faster |
| integer equal | 3 elements, int64 | 252.5 | 140.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| log1p | 3 elements | 268.5 | 148.5 | 1.81× faster |
| integer greater equal | 3 elements, int64 | 252.1 | 139.4 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| copysign | 1,024 elements | 711.0 | 391.5 | 1.82× faster |
| integer remainder | 3 elements, int64 | 249.6 | 137.4 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 550.0 | 1.82× faster |
| integer mod | 3 elements, int64 | 249.3 | 137.1 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,800.0 | 1.82× faster |
| equal | 3 elements | 256.2 | 140.6 | 1.82× faster |
| left shift | 3 elements | 247.4 | 135.7 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 170.0 | 1.82× faster |
| size | 1,024 elements | 181.5 | 99.5 | 1.82× faster |
| less equal | 3 elements | 256.2 | 140.2 | 1.83× faster |
| radians | 3 elements | 230.3 | 125.8 | 1.83× faster |
| greater | 3 elements | 259.9 | 141.8 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| expm1 | 3 elements | 264.0 | 144.0 | 1.83× faster |
| integer add | 3 elements, int64 | 248.4 | 135.4 | 1.83× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,520.0 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| full | 1,024 elements | 663.5 | 361.5 | 1.84× faster |
| bitwise and | 3 elements | 251.1 | 136.7 | 1.84× faster |
| less | 3 elements | 259.0 | 140.9 | 1.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,510.0 | 820.0 | 1.84× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| bitwise xor | 3 elements | 248.9 | 135.1 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 195.0 | 1.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 2,300.0 | 1.85× faster |
| 2D vector component-wise division | pre-existing rows | 257.5 | 139.3 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 6,000.0 | 1.85× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 555.0 | 300.0 | 1.85× faster |
| logical or | 3 elements | 259.7 | 140.1 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 350.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Array method: astype | 3 elements | 201.7 | 108.6 | 1.86× faster |
| not equal | 3 elements | 260.4 | 140.2 | 1.86× faster |
| unique: return counts | 512 elements | 7,195.0 | 3,870.0 | 1.86× faster |
| log10 | 3 elements | 263.5 | 141.5 | 1.86× faster |
| isfinite | 1,024 elements | 430.0 | 230.5 | 1.87× faster |
| bitwise or | 3 elements | 252.7 | 135.3 | 1.87× faster |
| square | 1,024 elements | 459.5 | 246.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,100.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| sign | 1,024 elements | 963.1 | 513.4 | 1.88× faster |
| isscalar | 3 elements | 437.5 | 233.0 | 1.88× faster |
| greater equal | 3 elements | 263.1 | 139.9 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 5,900.0 | 1.88× faster |
| bitwise and | 1,024 elements | 484.2 | 257.2 | 1.88× faster |
| not equal | 1,024 elements | 600.8 | 318.8 | 1.88× faster |
| Array method: flatten | 1,024 elements | 344.9 | 182.9 | 1.89× faster |
| arctan2 | 3 elements | 270.1 | 143.2 | 1.89× faster |
| Output reuse: sqrt | 8 × 3, float64 | 255.0 | 135.0 | 1.89× faster |
| Array method: copy | 1,024 elements | 344.2 | 181.9 | 1.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| bitwise or | 1,024 elements | 486.5 | 256.7 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,325.0 | 4,390.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,300.0 | 4,900.0 | 1.90× faster |
| Output reuse: amin | 512 × 3, float64 | 9,440.0 | 4,970.0 | 1.90× faster |
| integer multiply | 3 elements, int64 | 250.0 | 131.4 | 1.90× faster |
| diagonal | 1 × 3 | 478.5 | 251.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,764.0 | 924.0 | 1.91× faster |
| integer divmod | 3 elements, int64 | 549.4 | 287.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,000.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| bitwise xor | 1,024 elements | 489.5 | 254.7 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| signbit | 3 elements | 255.0 | 132.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| bincount | 3 elements | 271.0 | 140.5 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| logical and | 3 elements | 255.1 | 131.5 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| divmod | 1,024 elements | 7,889.5 | 4,061.1 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| log2 | 3 elements | 267.5 | 137.5 | 1.95× faster |
| integer subtract | 3 elements, int64 | 256.2 | 131.6 | 1.95× faster |
| Output reuse: concatenate | 8 × 3, float64 | 555.0 | 285.0 | 1.95× faster |
| signbit | 1,024 elements | 409.0 | 210.0 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 489.2 | 251.1 | 1.95× faster |
| log | 3 elements | 264.0 | 135.5 | 1.95× faster |
| operator.divmod | 3 elements | 589.7 | 302.6 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,250.0 | 17,055.0 | 1.95× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,100.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| ceil | 3 elements | 230.5 | 117.9 | 1.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 120.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,820.5 | 927.5 | 1.96× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,350.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,750.0 | 1.96× faster |
| isscalar | 1,024 elements | 435.0 | 221.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| unique | 1,024 elements | 12,357.0 | 6,289.3 | 1.96× faster |
| floor | 3 elements | 233.6 | 118.6 | 1.97× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,400.0 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,580.0 | 17,035.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,750.0 | 1,900.0 | 1.97× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,200.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,550.0 | 2,800.0 | 1.98× faster |
| logical and | 1,024 elements | 1,016.8 | 512.4 | 1.98× faster |
| isnan | 3 elements | 255.5 | 128.5 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,550.0 | 4,800.0 | 1.99× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,455.0 | 1,735.0 | 1.99× faster |
| isfinite | 3 elements | 258.0 | 129.5 | 1.99× faster |
| round.decimals | 3 elements | 1,429.0 | 716.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 350.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| arange | 3 elements | 265.9 | 132.9 | 2.00× faster |
| hypot | 3 elements | 252.6 | 125.9 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 119.5 | 2.01× faster |
| floor divide | 1,024 elements | 7,524.4 | 3,733.8 | 2.02× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 620.0 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,310.1 | 649.5 | 2.02× faster |
| integer power | 1,024 elements, int64 | 1,309.8 | 649.3 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 495.4 | 245.5 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 5,000.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,950.0 | 2.02× faster |
| operator.floordiv | 3 elements | 260.0 | 128.7 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,800.0 | 2.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 480.0 | 2.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| full like | 1,024 elements | 813.5 | 400.0 | 2.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 1,180.0 | 2.03× faster |
| around.decimals | 3 elements | 1,444.0 | 709.0 | 2.04× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| operator.xor | 1,024 elements | 498.2 | 244.1 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 502.8 | 245.6 | 2.05× faster |
| rint | 1,024 elements | 445.5 | 217.5 | 2.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,810.0 | 6,250.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| isinf | 3 elements | 269.0 | 130.5 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 935.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: sin | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,499.9 | 4,100.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| operator.right shift | 3 elements | 259.5 | 124.9 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,190.0 | 3,940.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,505.0 | 2,645.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.greater | 3 elements, int64 | 263.1 | 126.2 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 470.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,610.0 | 2.09× faster |
| result type | 1,024 elements | 143.6 | 68.8 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.equal | 3 elements, int64 | 262.5 | 125.5 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 258.6 | 123.6 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,880.0 | 1,375.0 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 263.4 | 125.7 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| atleast 2d | 3 elements | 400.5 | 191.0 | 2.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,330.9 | 634.3 | 2.10× faster |
| linspace: dtype=float64 | 512 samples | 3,295.0 | 1,570.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| atleast 2d | 1,024 elements | 399.0 | 190.0 | 2.10× faster |
| integer operator.less equal | 3 elements, int64 | 265.6 | 126.1 | 2.11× faster |
| integer operator.not equal | 3 elements, int64 | 264.7 | 125.5 | 2.11× faster |
| operator.left shift | 3 elements | 259.7 | 123.1 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 3,176.7 | 1,505.7 | 2.11× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 540.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| shape | 3 elements | 169.0 | 80.0 | 2.11× faster |
| equal | 1,024 elements | 595.4 | 281.8 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,650.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,150.0 | 4,800.0 | 2.11× faster |
| copy | 1,024 elements | 506.0 | 239.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.9 | 114.7 | 2.12× faster |
| shape | 1,024 elements | 169.5 | 80.0 | 2.12× faster |
| copy | 3 elements | 321.0 | 151.5 | 2.12× faster |
| integer operator.less | 3 elements, int64 | 267.5 | 126.2 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.8 | 124.4 | 2.12× faster |
| operator.xor | 3 elements | 261.5 | 123.3 | 2.12× faster |
| normalize | 1,024 elements | 1,922.3 | 905.4 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,520.0 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,450.0 | 2.13× faster |
| less equal | 1,024 elements | 600.3 | 282.0 | 2.13× faster |
| result type | 3 elements | 146.4 | 68.7 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,300.0 | 2.13× faster |
| integer operator.subtract | 1,024 elements, int64 | 502.8 | 235.7 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| less | 1,024 elements | 604.9 | 283.5 | 2.13× faster |
| repeat | 1,024 elements | 1,747.5 | 819.0 | 2.13× faster |
| Array method: max | 1,024 elements | 508.1 | 238.1 | 2.13× faster |
| integer multiply | 1,024 elements, int64 | 789.9 | 369.7 | 2.14× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,265.0 | 1,060.0 | 2.14× faster |
| greater | 1,024 elements | 607.0 | 283.6 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| integer operator.remainder | 3 elements, int64 | 260.9 | 121.7 | 2.14× faster |
| greater equal | 1,024 elements | 601.7 | 280.4 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| sin | 3 elements | 236.8 | 109.8 | 2.16× faster |
| Array method: min | 1,024 elements | 512.5 | 237.6 | 2.16× faster |
| maximum | 3 elements | 255.0 | 118.2 | 2.16× faster |
| expm1 | 1,024 elements | 2,964.0 | 1,372.0 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 271.2 | 125.5 | 2.16× faster |
| minimum | 3 elements | 256.3 | 118.4 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| cos | 3 elements | 233.1 | 107.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| tan | 3 elements | 236.9 | 108.6 | 2.18× faster |
| tan | 1,024 elements | 3,758.4 | 1,722.1 | 2.18× faster |
| linalg.norm | 1,024 elements | 1,214.5 | 555.9 | 2.18× faster |
| ones like | 1,024 elements | 969.5 | 443.0 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,530.0 | 5,720.0 | 2.19× faster |
| integer abs | 3 elements, int64 | 233.4 | 106.4 | 2.19× faster |
| integer absolute | 3 elements, int64 | 233.2 | 106.3 | 2.19× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 1,990.0 | 2.20× faster |
| exp | 1,024 elements | 2,313.0 | 1,051.5 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: sum | 512 × 3, float64 | 4,030.0 | 1,820.0 | 2.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| arccos | 3 elements | 246.3 | 111.1 | 2.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| Output reuse: multiply | 512 × 3, float64 | 645.0 | 290.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 455.0 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 261.5 | 116.5 | 2.24× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,310.0 | 2.25× faster |
| sign | 3 elements | 237.6 | 105.7 | 2.25× faster |
| integer operator.subtract | 3 elements, int64 | 264.0 | 117.4 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| integer operator.multiply | 3 elements, int64 | 260.1 | 115.5 | 2.25× faster |
| integer negative | 3 elements, int64 | 235.4 | 104.4 | 2.25× faster |
| invert | 3 elements | 234.1 | 103.7 | 2.26× faster |
| integer operator.multiply | 1,024 elements, int64 | 795.5 | 352.1 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 265.0 | 2.26× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 294.5 | 130.0 | 2.27× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| bitwise invert | 3 elements | 236.0 | 103.9 | 2.27× faster |
| logical not | 3 elements | 234.9 | 103.4 | 2.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,000.0 | 440.0 | 2.27× faster |
| arctan | 1,024 elements | 3,598.0 | 1,582.5 | 2.27× faster |
| bitwise not | 3 elements | 236.8 | 104.1 | 2.27× faster |
| transpose | 1 × 3 | 278.5 | 122.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 249.9 | 109.4 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,185.0 | 1,830.0 | 2.29× faster |
| linspace: retstep=True | 512 samples | 3,020.0 | 1,320.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,780.0 | 4,710.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 248.1 | 108.2 | 2.29× faster |
| positive | 3 elements | 234.9 | 102.4 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,350.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| integer positive | 3 elements, int64 | 235.8 | 102.4 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| count nonzero | 3 elements | 217.0 | 94.0 | 2.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,850.0 | 2,100.0 | 2.31× faster |
| cos | 1,024 elements | 2,848.6 | 1,230.8 | 2.31× faster |
| indices | 32 × 32 | 2,312.0 | 998.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,050.0 | 5,200.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| Array method: all | 1,024 elements | 1,128.3 | 485.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 435.0 | 186.4 | 2.33× faster |
| transpose | 16 × 64 | 287.5 | 122.5 | 2.35× faster |
| bool | scalar 1,024 | 181.0 | 77.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,450.0 | 6,550.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 710.0 | 300.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,500.0 | 2.37× faster |
| bool | scalar 3 | 184.0 | 77.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,525.0 | 5,270.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,700.0 | 2.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 560.0 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,500.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| linspace: dtype=bool | 512 samples | 3,710.0 | 1,540.0 | 2.41× faster |
| absolute | 3 elements | 235.4 | 97.7 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| abs | 3 elements | 236.3 | 97.9 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 235.4 | 97.4 | 2.42× faster |
| sqrt | 3 elements | 226.7 | 93.8 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| unravel index | 3 elements | 516.0 | 213.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 1,500.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 6,200.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,200.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| frombuffer.offset | 1,024 elements | 322.0 | 132.0 | 2.44× faster |
| 2D vector absolute value | pre-existing rows | 236.7 | 97.0 | 2.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,375.0 | 3,020.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| frombuffer.offset | 3 elements | 324.0 | 132.5 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 7,000.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,520.0 | 2.45× faster |
| arcsin | 1,024 elements | 4,226.0 | 1,724.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 6,400.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,400.0 | 2.45× faster |
| where | 1,024 elements | 1,122.1 | 457.2 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Array method: max | 3 elements | 380.0 | 153.5 | 2.48× faster |
| isclose | 1,024 elements | 10,680.0 | 4,305.5 | 2.48× faster |
| Array method: min | 3 elements | 376.3 | 151.3 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,150.0 | 2.49× faster |
| column stack | 1,024 elements | 2,267.0 | 911.0 | 2.49× faster |
| nonzero | 3 elements | 387.0 | 155.5 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,315.0 | 930.0 | 2.49× faster |
| fliplr | 3 elements | 263.5 | 105.5 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,750.0 | 6,300.0 | 2.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| 3D vector unary plus | pre-existing rows | 241.1 | 96.1 | 2.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,550.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,450.0 | 6,150.0 | 2.51× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,620.0 | 2.52× faster |
| integer operator.positive | 1,024 elements, int64 | 456.4 | 180.6 | 2.53× faster |
| Output reuse: fmin | 8 × 3, float64 | 405.0 | 160.0 | 2.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,520.0 | 995.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| integer operator.positive | 3 elements, int64 | 242.5 | 95.6 | 2.54× faster |
| mod | 1,024 elements | 7,526.1 | 2,965.4 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.2 | 209.9 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| take | 1,024 elements | 2,445.5 | 962.5 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 6,100.0 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,850.0 | 2,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 6,200.0 | 2.55× faster |
| remainder | 1,024 elements | 7,511.6 | 2,947.5 | 2.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,350.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.1 | 2,700.0 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 244.1 | 95.5 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 140.0 | 2.57× faster |
| fliplr | 1,024 elements | 270.0 | 105.0 | 2.57× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,300.0 | 2.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,705.0 | 4,520.0 | 2.59× faster |
| arccos | 1,024 elements | 4,577.2 | 1,767.4 | 2.59× faster |
| logical or | 1,024 elements | 1,017.9 | 392.7 | 2.59× faster |
| intp | scalar 1,024 | 198.5 | 76.5 | 2.59× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,500.0 | 2.60× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 508.5 | 195.2 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,735.0 | 2.62× faster |
| Output reuse: copysign | 8 × 3, float64 | 380.0 | 145.0 | 2.62× faster |
| logical xor | 1,024 elements | 928.4 | 354.2 | 2.62× faster |
| intp | scalar 3 | 204.5 | 78.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 244.1 | 92.6 | 2.64× faster |
| reshape | 1,024 elements | 443.0 | 168.0 | 2.64× faster |
| integer operator.invert | 3 elements, int64 | 248.1 | 94.0 | 2.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 700.0 | 2.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 555.0 | 210.0 | 2.64× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,677.0 | 7,427.0 | 2.65× faster |
| Array protocol: iter | 1,024 int64 elements | 19,507.0 | 7,355.1 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,850.0 | 2,200.0 | 2.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 510.2 | 191.3 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,950.0 | 5,600.0 | 2.67× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,670.0 | 2.68× faster |
| integer operator.negative | 3 elements, int64 | 253.8 | 94.6 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 505.6 | 187.4 | 2.70× faster |
| 3D vector addition | existing row, tuple as left operand | 455.5 | 168.3 | 2.71× faster |
| sinh | 1,024 elements | 4,935.5 | 1,823.5 | 2.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| integer true divide | 1,024 elements, int64 | 1,709.2 | 629.9 | 2.71× faster |
| Array method: prod | 3 elements | 441.0 | 162.5 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| integer divide | 1,024 elements, int64 | 1,744.8 | 642.8 | 2.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,400.0 | 2.72× faster |
| array equiv | 3 elements | 1,055.0 | 387.5 | 2.72× faster |
| diag | 32 elements | 960.0 | 352.5 | 2.72× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| int64 | scalar 3 | 205.0 | 75.0 | 2.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.7 | 184.2 | 2.73× faster |
| empty like | 1,024 elements | 323.0 | 118.0 | 2.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.1 | 198.8 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 200.0 | 2.75× faster |
| in-place right shift | 3 elements | 550.0 | 200.0 | 2.75× faster |
| divmod | 3 elements | 581.3 | 211.3 | 2.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 515.2 | 187.2 | 2.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 518.5 | 188.3 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| int64 | scalar 1,024 | 205.5 | 74.5 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.1 | 2,500.0 | 2.76× faster |
| unravel index | 1,024 elements | 1,938.5 | 702.0 | 2.76× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,100.0 | 2.77× faster |
| linspace: endpoint=False | 512 samples | 2,810.0 | 1,015.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 414.7 | 149.6 | 2.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,210.0 | 4,760.0 | 2.78× faster |
| Array method: sum | 1,024 elements | 591.3 | 212.6 | 2.78× faster |
| allclose | 1,024 elements | 11,734.5 | 4,214.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 522.1 | 187.3 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 500.0 | 2.80× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 250.0 | 2.80× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.8 | 184.2 | 2.80× faster |
| matmul | 1,024 elements | 912.9 | 325.6 | 2.80× faster |
| negative | 3 elements | 265.7 | 94.7 | 2.81× faster |
| squared distance | 1,024 elements | 1,367.9 | 486.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.5 | 189.2 | 2.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| where(condition): 2d | 512 × 2 | 4,270.0 | 1,510.0 | 2.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,724.8 | 609.6 | 2.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 542.3 | 191.6 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 3D vector negation | pre-existing rows | 248.1 | 87.5 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 545.2 | 192.1 | 2.84× faster |
| array equal | 3 elements | 897.5 | 316.0 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 537.0 | 189.0 | 2.84× faster |
| 2D vector addition | existing row, tuple as left operand | 439.0 | 154.2 | 2.85× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 2,050.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: var | 512 × 3, float64 | 13,290.0 | 4,640.0 | 2.86× faster |
| array equiv | 1,024 elements | 1,517.0 | 529.5 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| Array method: any | 3 elements | 727.0 | 253.0 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 2,050.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.0 | 90.5 | 2.88× faster |
| 2D vector negation | pre-existing rows | 250.7 | 86.9 | 2.88× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,550.0 | 2.90× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 4,900.0 | 2.90× faster |
| log2 | 1,024 elements | 3,131.0 | 1,079.5 | 2.90× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,075.0 | 370.0 | 2.91× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.2 | 187.9 | 2.91× faster |
| array equal | 1,024 elements | 1,336.5 | 459.5 | 2.91× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 532.2 | 182.8 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,544.0 | 3,953.0 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,550.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 574.5 | 196.5 | 2.92× faster |
| diag | 3 elements | 749.0 | 256.0 | 2.93× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 540.0 | 2.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 760.0 | 2.93× faster |
| eye | 32 × 32 | 1,020.5 | 348.5 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| log | 1,024 elements | 3,158.0 | 1,076.0 | 2.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,295.0 | 780.0 | 2.94× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,390.0 | 2.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,225.0 | 4,470.0 | 2.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| log1p | 1,024 elements | 4,866.0 | 1,640.0 | 2.97× faster |
| Array method: astype | 1,024 elements | 634.0 | 213.3 | 2.97× faster |
| vstack | 1,024 elements | 1,885.5 | 632.5 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,360.0 | 4,480.0 | 2.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 610.0 | 2.98× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 315.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,440.0 | 4,500.0 | 2.99× faster |
| clip | 1,024 elements | 1,941.9 | 649.3 | 2.99× faster |
| eye | 2 × 2 | 733.0 | 245.0 | 2.99× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 750.0 | 2.99× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,690.0 | 560.0 | 3.02× faster |
| outer | 1,024 elements | 7,427.5 | 2,461.0 | 3.02× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 500.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,680.2 | 2,867.0 | 3.03× faster |
| reshape | 3 elements | 465.5 | 153.5 | 3.03× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 600.0 | 3.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 421.5 | 138.7 | 3.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 416.4 | 136.1 | 3.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| random.rand | 3 elements | 392.0 | 128.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| column stack | 3 elements | 1,304.0 | 424.0 | 3.08× faster |
| trace | 32 × 32 | 704.5 | 229.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| matmul | 3 elements | 481.6 | 156.3 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| random.rand | 1,024 elements | 3,792.5 | 1,223.5 | 3.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 500.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.0 | 1,500.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 500.0 | 3.12× faster |
| integer true divide | 3 elements, int64 | 542.2 | 173.6 | 3.12× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,680.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: std | 512 × 3, float64 | 14,070.0 | 4,490.0 | 3.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 740.0 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,180.0 | 3.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| integer divide | 3 elements, int64 | 526.4 | 167.4 | 3.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.2 | 140.5 | 3.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| operator.matmul | 1,024 elements | 924.5 | 291.5 | 3.17× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.6 | 132.3 | 3.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 438.3 | 137.8 | 3.18× faster |
| isneginf | 1,024 elements | 1,318.5 | 414.5 | 3.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.5 | 139.3 | 3.19× faster |
| 3D vector subtraction | existing row, tuple as left operand | 450.2 | 140.8 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,750.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,895.0 | 4,320.0 | 3.22× faster |
| 3D vector addition | existing row, tuple as right operand | 446.7 | 138.7 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| trace | 1 × 3 | 693.0 | 215.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,940.0 | 4,320.0 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 390.0 | 3.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,400.0 | 1,360.0 | 3.24× faster |
| vstack | 3 elements | 1,360.5 | 420.5 | 3.24× faster |
| diff | 1,024 elements | 1,600.0 | 493.0 | 3.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 650.0 | 200.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 650.0 | 200.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,075.0 | 4,330.0 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| count nonzero | 1,024 elements | 578.5 | 176.0 | 3.29× faster |
| diff | 3 elements | 1,277.0 | 387.5 | 3.30× faster |
| Array protocol: iter | 3 int64 elements | 391.8 | 118.7 | 3.30× faster |
| linalg.det | 32 × 32 | 6,470.4 | 1,957.8 | 3.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 800.0 | 3.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 6,000.0 | 3.32× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 421.1 | 126.8 | 3.32× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.0 | 560.0 | 3.32× faster |
| determinant | 32 × 32 | 6,451.6 | 1,941.8 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 441.7 | 132.8 | 3.33× faster |
| random.uniform | 1,024 elements | 4,580.5 | 1,376.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 424.7 | 127.4 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 850.0 | 3.35× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 480.0 | 3.35× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 330.0 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,308.6 | 1,275.5 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 510.0 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 250.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,570.0 | 1,340.0 | 3.41× faster |
| dot | 1,024 elements | 820.5 | 240.3 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,250.0 | 2,700.0 | 3.43× faster |
| 2D vector addition | existing row, tuple as right operand | 471.8 | 137.4 | 3.43× faster |
| integer operator.matmul | 3 elements, int64 | 468.0 | 135.8 | 3.45× faster |
| Arguments: unique equal nan | 512 elements | 7,760.0 | 2,250.0 | 3.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 490.0 | 3.45× faster |
| inner | 1,024 elements | 953.0 | 276.0 | 3.45× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.3 | 128.6 | 3.46× faster |
| meshgrid | two 32-element vectors | 7,032.0 | 2,028.0 | 3.47× faster |
| positive | 1,024 elements | 648.0 | 186.2 | 3.48× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,450.0 | 3,000.0 | 3.48× faster |
| rollaxis | 16 × 64 | 513.5 | 147.0 | 3.49× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,650.0 | 1,330.0 | 3.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,850.0 | 3,100.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,050.0 | 300.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| rollaxis | 1 × 3 | 514.5 | 147.0 | 3.50× faster |
| broadcast arrays | 3 elements | 825.0 | 235.5 | 3.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,130.0 | 3.50× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,095.0 | 2,020.0 | 3.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,200.0 | 3.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 635.0 | 180.0 | 3.53× faster |
| Output reuse: argmax | 8 × 3, float64 | 635.0 | 180.0 | 3.53× faster |
| stack | 1,024 elements | 1,873.9 | 530.9 | 3.53× faster |
| sin | 1,024 elements | 4,115.9 | 1,163.2 | 3.54× faster |
| distance | 1,024 elements | 1,824.1 | 515.3 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,100.0 | 310.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| all | 1,024 elements | 1,568.7 | 439.5 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,820.0 | 1,070.0 | 3.57× faster |
| moveaxis | 1 × 3 | 1,693.0 | 473.5 | 3.58× faster |
| broadcast arrays | 1,024 elements | 838.0 | 234.0 | 3.58× faster |
| take | 3 elements | 620.0 | 173.0 | 3.58× faster |
| identity | 32 × 32 | 1,360.5 | 379.0 | 3.59× faster |
| moveaxis | 16 × 64 | 1,687.5 | 469.0 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| ravel multi index | 3 elements | 644.5 | 178.5 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 950.0 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| where | 3 elements | 481.5 | 132.4 | 3.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,530.0 | 420.0 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,650.0 | 3.66× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 2,680.0 | 3.66× faster |
| arcsinh | 1,024 elements | 6,721.5 | 1,834.0 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,700.0 | 3.67× faster |
| vecdot | 3 elements | 450.0 | 122.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| squared length | 1,024 elements | 855.1 | 230.2 | 3.71× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| flatnonzero | 3 elements | 770.0 | 206.5 | 3.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| cross | 1,024 × 3 | 16,764.0 | 4,481.6 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,520.0 | 1,470.0 | 3.76× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 215.0 | 3.77× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 430.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,655.0 | 1,230.0 | 3.78× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,590.0 | 420.0 | 3.79× faster |
| argmax | 1,024 elements | 1,191.0 | 313.0 | 3.81× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 340.0 | 3.82× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 490.0 | 3.84× faster |
| full like | 3 elements | 626.5 | 163.0 | 3.84× faster |
| full | 3 elements | 479.0 | 124.5 | 3.85× faster |
| integer operator.true divide | 3 elements, int64 | 546.3 | 141.7 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| identity | 2 × 2 | 1,050.0 | 271.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,520.0 | 1,680.0 | 3.88× faster |
| operator.matmul | 3 elements | 475.0 | 122.0 | 3.89× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,935.0 | 750.0 | 3.91× faster |
| Array protocol: repr | 1,024 int64 elements | 15,887.0 | 4,052.9 | 3.92× faster |
| degrees | 1,024 elements | 1,221.8 | 310.9 | 3.93× faster |
| rad2deg | 1,024 elements | 1,225.8 | 311.8 | 3.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 530.0 | 3.94× faster |
| interp.unordered | 3 elements | 634.0 | 160.5 | 3.95× faster |
| stack | 3 elements | 1,346.4 | 339.9 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 546.4 | 137.6 | 3.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 450.0 | 3.98× faster |
| unique: return index | 512 elements | 13,200.0 | 3,315.0 | 3.98× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,340.0 | 3.99× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| broadcast shapes | 1,024 elements | 821.0 | 205.0 | 4.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 540.0 | 4.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 440.0 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,420.0 | 1,340.0 | 4.04× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| isposinf | 1,024 elements | 1,678.5 | 413.0 | 4.06× faster |
| searchsorted | 3 elements | 593.5 | 145.5 | 4.08× faster |
| ptp | 1,024 elements | 1,586.0 | 387.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,115.0 | 270.0 | 4.13× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| Array method: sum | 3 elements | 372.8 | 90.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,740.0 | 420.0 | 4.14× faster |
| interp.unordered | 1,024 elements | 44,614.0 | 10,757.5 | 4.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,140.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,750.0 | 3,300.0 | 4.17× faster |
| around | 1,024 elements | 884.0 | 212.0 | 4.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 500.0 | 4.18× faster |
| broadcast shapes | 3 elements | 854.5 | 203.5 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,232.0 | 1,006.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| Array method: all | 3 elements | 639.4 | 151.7 | 4.21× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,380.0 | 800.0 | 4.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,360.0 | 795.0 | 4.23× faster |
| repeat | 3 elements | 589.5 | 139.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 200.0 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,589.0 | 371.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| ix  | 1,024 elements | 1,464.7 | 340.8 | 4.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 500.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| interp | 3 elements | 655.5 | 151.0 | 4.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| log10 | 1,024 elements | 4,711.0 | 1,075.5 | 4.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| broadcast to | 3 elements | 1,463.0 | 331.5 | 4.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,850.0 | 1,550.0 | 4.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,050.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| broadcast to | 1,024 elements | 1,477.0 | 332.0 | 4.45× faster |
| 2D vector cross product | pre-existing rows | 313.7 | 70.3 | 4.46× faster |
| Array protocol: contains | 1,024 int64 elements | 1,168.6 | 260.4 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,090.0 | 6,925.0 | 4.49× faster |
| ix  | 3 elements | 1,465.9 | 326.3 | 4.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| expand dims | 3 elements | 1,038.0 | 230.5 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 490.0 | 4.51× faster |
| expand dims | 1,024 elements | 1,038.0 | 230.0 | 4.51× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 350.0 | 4.57× faster |
| hstack | 1,024 elements | 1,482.8 | 324.3 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,460.0 | 6,880.0 | 4.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.0 | 320.0 | 4.59× faster |
| round | 1,024 elements | 844.3 | 183.6 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,475.0 | 320.0 | 4.61× faster |
| nansum | 1,024 elements, finite/NaN | 4,449.5 | 957.5 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 330.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| argmin | 3 elements | 665.5 | 142.0 | 4.69× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,905.0 | 5,950.0 | 4.69× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| argmax | 3 elements | 666.5 | 141.5 | 4.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 610.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,693.5 | 776.5 | 4.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 700.0 | 4.76× faster |
| Array method: any | 1,024 elements | 1,211.5 | 254.0 | 4.77× faster |
| std | 1,024 elements | 5,957.0 | 1,240.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,955.0 | 2,070.0 | 4.81× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.0 | 320.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,540.0 | 5,895.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,930.0 | 2,040.0 | 4.87× faster |
| meshgrid | two 3-element vectors | 6,329.5 | 1,298.0 | 4.88× faster |
| fabs | 1,024 elements | 1,556.0 | 318.0 | 4.89× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,615.0 | 330.0 | 4.89× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 150.0 | 4.93× faster |
| around | 3 elements | 666.5 | 135.0 | 4.94× faster |
| array split | 1,024 elements | 3,912.5 | 788.5 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| split | 1,024 elements | 4,277.0 | 860.5 | 4.97× faster |
| array split | 3 elements | 3,253.0 | 653.0 | 4.98× faster |
| inner | 3 elements | 527.0 | 105.5 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,350.0 | 470.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,360.0 | 5,040.0 | 5.03× faster |
| split | 3 elements | 3,679.5 | 731.0 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,340.0 | 5,030.0 | 5.04× faster |
| Output reuse: amax | 8 × 3, float64 | 1,260.0 | 250.0 | 5.04× faster |
| zeros like | 1,024 elements | 871.4 | 172.7 | 5.05× faster |
| amin | 1,024 elements | 988.1 | 195.2 | 5.06× faster |
| Output reuse: amin | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| sum | 1,024 elements | 1,127.0 | 219.9 | 5.13× faster |
| argsort | 3 elements, non-monotonic | 784.5 | 153.0 | 5.13× faster |
| amax | 1,024 elements | 1,000.6 | 195.1 | 5.13× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,800.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,890.0 | 5,000.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,860.0 | 4,990.0 | 5.18× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,920.0 | 560.0 | 5.21× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,550.0 | 1,060.0 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 14,400.0 | 2,750.0 | 5.24× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,150.0 | 2,700.0 | 5.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,585.0 | 5,070.0 | 5.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 2,800.0 | 5.29× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 140.0 | 5.29× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 140.0 | 5.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,705.0 | 5,050.0 | 5.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,650.0 | 499.9 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 150.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 2,700.0 | 5.33× faster |
| nonzero | 1,024 elements | 2,966.0 | 554.5 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,890.0 | 5,020.0 | 5.36× faster |
| array | 1,024 elements | 21,803.0 | 4,059.5 | 5.37× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,210.0 | 410.0 | 5.39× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,080.0 | 5,000.0 | 5.42× faster |
| Array method: mean | 3 elements | 1,364.5 | 251.5 | 5.43× faster |
| 3D vector dot product | pre-existing rows | 391.0 | 71.9 | 5.44× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 170.0 | 5.47× faster |
| dot | 3 elements | 394.3 | 71.7 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,200.0 | 400.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 450.0 | 5.56× faster |
| 2D vector dot product | pre-existing rows | 391.7 | 70.5 | 5.56× faster |
| flatnonzero | 1,024 elements | 3,372.0 | 606.0 | 5.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| argwhere | 1,024 elements | 4,038.9 | 711.7 | 5.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 1,000.0 | 5.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,310.0 | 580.0 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,050.0 | 5.71× faster |
| deg2rad | 1,024 elements | 1,216.0 | 212.2 | 5.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,525.0 | 440.0 | 5.74× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| radians | 1,024 elements | 1,220.7 | 212.1 | 5.76× faster |
| unique: return index | 8 elements | 2,710.0 | 470.0 | 5.77× faster |
| round | 3 elements | 613.1 | 105.7 | 5.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,055.0 | 3,605.0 | 5.84× faster |
| argmin | 1,024 elements | 1,183.5 | 201.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,605.0 | 440.0 | 5.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 900.0 | 5.94× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 200.0 | 5.95× faster |
| Output reuse: prod | 8 × 3, float64 | 1,135.0 | 190.0 | 5.97× faster |
| Arguments: interp period | 8 elements | 5,825.0 | 975.0 | 5.97× faster |
| ones like | 3 elements | 753.0 | 126.0 | 5.98× faster |
| Arguments: unique options | 512 elements | 20,635.0 | 3,445.0 | 5.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 350.0 | 6.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,100.0 | 350.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| searchsorted | 1,024 elements | 9,625.0 | 1,581.5 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| ones | 3 elements | 531.4 | 87.1 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| diagflat | 32 elements | 2,532.5 | 406.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,695.0 | 430.0 | 6.27× faster |
| random.randint | 1,024 elements | 8,168.0 | 1,278.5 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| ptp | 3 elements | 1,373.5 | 214.5 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| random.uniform | 3 elements | 1,116.5 | 171.0 | 6.53× faster |
| outer | 3 elements | 1,183.5 | 181.0 | 6.54× faster |
| prod | 3 elements | 891.0 | 135.5 | 6.58× faster |
| Output reuse: isneginf | 8 × 3, float64 | 855.0 | 130.0 | 6.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: any | 8 × 3, float64 | 1,190.0 | 180.0 | 6.61× faster |
| cumsum | 3 elements | 879.5 | 133.0 | 6.61× faster |
| linspace: dtype=int64 | 8 samples | 3,210.0 | 485.0 | 6.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,820.0 | 270.0 | 6.74× faster |
| mean | 1,024 elements | 1,865.0 | 276.5 | 6.75× faster |
| tile | 1,024 elements | 2,191.5 | 319.5 | 6.86× faster |
| 3D vector squared length | pre-existing rows | 425.4 | 61.9 | 6.87× faster |
| isneginf | 3 elements | 856.5 | 124.5 | 6.88× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 140.0 | 6.93× faster |
| squared length | 3 elements | 429.0 | 61.9 | 6.93× faster |
| hstack | 3 elements | 972.2 | 140.1 | 6.94× faster |
| interp.periodic | 3 elements | 5,565.5 | 799.5 | 6.96× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,909.5 | 1,989.5 | 6.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| clip | 3 elements | 1,212.7 | 171.8 | 7.06× faster |
| 2D vector squared length | pre-existing rows | 428.1 | 60.5 | 7.08× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,550.0 | 360.0 | 7.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,560.0 | 360.0 | 7.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| zeros like | 3 elements | 684.1 | 96.1 | 7.12× faster |
| any | 3 elements | 1,173.5 | 163.5 | 7.18× faster |
| diagflat | 3 elements | 2,229.0 | 308.5 | 7.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,715.0 | 1,710.0 | 7.44× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,470.0 | 1,675.0 | 7.44× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| linspace: dtype=float64 | 8 samples | 2,775.0 | 370.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,430.0 | 1,645.0 | 7.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 300.0 | 7.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,170.0 | 150.0 | 7.80× faster |
| cumprod | 3 elements | 811.5 | 103.7 | 7.83× faster |
| amax | 3 elements | 858.0 | 109.5 | 7.84× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 130.0 | 7.85× faster |
| amin | 3 elements | 855.2 | 108.6 | 7.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| indices | 2 × 2 | 1,581.5 | 195.5 | 8.09× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,295.0 | 160.0 | 8.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 650.0 | 8.15× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,120.0 | 260.0 | 8.15× faster |
| linspace: dtype=bool | 8 samples | 2,950.0 | 360.0 | 8.19× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 125.0 | 8.48× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,710.0 | 200.0 | 8.55× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| sum | 3 elements | 875.0 | 101.7 | 8.60× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 140.0 | 8.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| roll | 1,024 elements | 3,887.5 | 444.5 | 8.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| linspace: retstep=True | 8 samples | 2,560.0 | 290.0 | 8.83× faster |
| isposinf | 3 elements | 1,096.5 | 124.0 | 8.84× faster |
| linspace: endpoint=False | 8 samples | 2,400.0 | 270.0 | 8.89× faster |
| 3D vector squared distance | pre-existing rows | 673.7 | 75.6 | 8.91× faster |
| squared distance | 3 elements | 673.9 | 75.4 | 8.94× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| linspace | 1,024 elements | 3,233.2 | 352.7 | 9.17× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 470.0 | 9.23× faster |
| 2D vector squared distance | pre-existing rows | 674.0 | 72.3 | 9.32× faster |
| 3D vector distance | pre-existing rows | 1,080.1 | 115.6 | 9.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,860.0 | 840.0 | 9.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| distance | 3 elements | 1,084.5 | 114.6 | 9.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,185.0 | 230.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| 2D vector distance | pre-existing rows | 1,089.0 | 113.2 | 9.62× faster |
| nansum | 3 elements, finite/NaN | 2,242.5 | 231.0 | 9.71× faster |
| Output reuse: all | 512 × 3, float64 | 4,715.0 | 480.0 | 9.82× faster |
| mean | 3 elements | 1,559.5 | 158.5 | 9.84× faster |
| all | 3 elements | 1,062.9 | 107.7 | 9.87× faster |
| 3D vector length (norm) | pre-existing rows | 781.9 | 78.5 | 9.96× faster |
| any | 1,024 elements | 1,625.0 | 163.0 | 9.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 250.0 | 10.00× faster |
| linalg.norm | 3 elements | 788.4 | 78.4 | 10.06× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,840.0 | 180.0 | 10.22× faster |
| 2D vector length (norm) | pre-existing rows | 788.1 | 77.0 | 10.24× faster |
| determinant | 3 × 3 | 1,392.8 | 135.8 | 10.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,445.0 | 1,300.0 | 10.34× faster |
| linalg.det | 3 × 3 | 1,409.0 | 136.1 | 10.35× faster |
| random.randint | 3 elements | 2,363.5 | 227.0 | 10.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,800.0 | 170.0 | 10.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 650.0 | 10.62× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 200.0 | 11.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 140.0 | 11.14× faster |
| Output reuse: var | 8 × 3, float64 | 5,190.0 | 455.0 | 11.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 600.0 | 11.58× faster |
| tile | 3 elements | 1,676.5 | 142.5 | 11.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 500.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 500.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,050.0 | 500.0 | 12.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,050.0 | 500.0 | 12.10× faster |
| unique: return counts | 8 elements | 4,730.0 | 390.0 | 12.13× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,895.0 | 150.0 | 12.63× faster |
| argwhere | 3 elements | 1,339.1 | 104.9 | 12.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,305.0 | 650.0 | 12.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,950.0 | 2,120.0 | 13.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 200.0 | 13.20× faster |
| normalize | 3 elements | 1,206.6 | 91.4 | 13.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,555.0 | 420.0 | 13.23× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,125.0 | 2,125.0 | 13.24× faster |
| nanmax | 3 elements, finite/NaN | 1,623.5 | 122.0 | 13.31× faster |
| nanmin | 3 elements, finite/NaN | 1,650.0 | 123.5 | 13.36× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,135.0 | 2,090.0 | 13.46× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| roll | 3 elements | 3,523.5 | 260.5 | 13.53× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,100.0 | 450.0 | 13.56× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,335.0 | 2,080.0 | 13.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,220.0 | 530.0 | 13.62× faster |
| 3D vector normalization | pre-existing rows | 1,260.3 | 91.7 | 13.74× faster |
| 2D vector normalization | pre-existing rows | 1,252.5 | 89.9 | 13.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| linspace | 3 elements | 2,453.3 | 174.1 | 14.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 400.0 | 14.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,650.0 | 400.0 | 14.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: unique equal nan | 8 elements | 4,675.0 | 310.0 | 15.08× faster |
| Array protocol: contains | 3 int64 elements | 901.8 | 59.6 | 15.13× faster |
| random.seed | seed value | 1,428.5 | 93.0 | 15.36× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 400.0 | 15.37× faster |
| Arguments: unique options | 8 elements | 8,340.0 | 540.0 | 15.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,405.0 | 340.0 | 15.90× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,145.0 | 1,620.0 | 16.14× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,315.0 | 1,600.0 | 16.45× faster |
| Arguments: var correction | 8 × 3, float64 | 5,235.0 | 310.0 | 16.89× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,770.0 | 1,585.0 | 16.89× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,985.0 | 1,580.0 | 17.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,270.0 | 300.0 | 17.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 310.0 | 18.42× faster |
| Arguments: std correction | 8 × 3, float64 | 5,580.0 | 300.0 | 18.60× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,565.0 | 290.0 | 19.19× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,540.0 | 830.0 | 22.34× faster |
| std | 3 elements | 5,036.5 | 206.5 | 24.39× faster |
| unique | 3 elements | 4,800.0 | 193.7 | 24.78× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,320.0 | 660.0 | 26.24× faster |
| isclose | 3 elements | 7,962.5 | 264.0 | 30.16× faster |
| unique: axis=0, return index | 8 × 2 | 14,015.0 | 405.0 | 34.60× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,530.0 | 550.0 | 35.51× faster |
| unique: axis=0, return counts | 512 × 2 | 137,125.0 | 3,840.0 | 35.71× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 189,895.0 | 5,245.0 | 36.20× faster |
| unique: axis=0, return counts | 8 × 2 | 15,970.0 | 420.0 | 38.02× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,525.0 | 3,800.0 | 40.66× faster |
| unique: axis=0, return index | 512 × 2 | 146,585.0 | 3,510.0 | 41.76× faster |
| allclose | 3 elements | 8,918.0 | 182.0 | 49.00× faster |
| 3D vector cross product | pre-existing rows | 9,720.5 | 98.4 | 98.79× faster |
| cross | 3 elements | 9,857.0 | 97.3 | 101.31× faster |
| Array protocol: repr | 3 int64 elements | 11,267.0 | 86.3 | 130.56× faster |
| coplanar | 4 points | 12,234.5 | 67.0 | 182.60× faster |
| coplanar | 1,024 points | 752,816.0 | 990.0 | 760.42× faster |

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
