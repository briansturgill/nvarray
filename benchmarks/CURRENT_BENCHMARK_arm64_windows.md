# nvarray full benchmark (arm64, windows)

**2026-12-16 09:12 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1985/1997**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.77× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 450.0 | 1,370.0 | 3.04× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 412.7 | 894.0 | 2.17× slower |
| invert **NumPy wins** | 1,024 elements | 413.8 | 891.2 | 2.15× slower |
| bitwise not **NumPy wins** | 1,024 elements | 414.1 | 890.2 | 2.15× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 428.4 | 882.4 | 2.06× slower |
| asarray **NumPy wins** | 3 elements | 76.5 | 87.5 | 1.14× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 87.5 | 1.14× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.3 | 51.2 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.2 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 197.4 | 191.2 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.3 | 1.05× faster |
| Array method: tolist | 3 elements | 100.2 | 92.3 | 1.09× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,400.0 | 48,374.5 | 1.15× faster |
| Array method: reshape | 1,024 elements | 137.0 | 119.1 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,423.0 | 43,539.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 207.5 | 178.5 | 1.16× faster |
| Array method: transpose | 3 elements | 170.5 | 146.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,430.0 | 1,219.6 | 1.17× faster |
| Array method: tolist | 1,024 elements | 11,636.0 | 9,918.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 172.5 | 146.5 | 1.18× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 410.0 | 340.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 125.0 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 340.0 | 1.26× faster |
| Array method: reshape | 3 elements | 136.9 | 108.1 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.5 | 76.7 | 1.27× faster |
| Array method: ravel | 3 elements | 99.1 | 76.9 | 1.29× faster |
| float64 | scalar 3 | 104.0 | 78.5 | 1.32× faster |
| float64 | scalar 1,024 | 105.0 | 79.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,640.6 | 1,223.7 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 81.5 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,052.5 | 37,313.5 | 1.37× faster |
| zeros | 1,024 elements | 229.7 | 162.6 | 1.41× faster |
| iterable | 3 elements | 110.5 | 78.0 | 1.42× faster |
| iterable | 1,024 elements | 110.0 | 77.5 | 1.42× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,700.0 | 32,636.0 | 1.43× faster |
| true divide | 3 elements | 243.1 | 165.6 | 1.47× faster |
| divide | 3 elements | 242.7 | 165.3 | 1.47× faster |
| integer add | 1,024 elements, int64 | 461.5 | 314.1 | 1.47× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,950.0 | 1.48× faster |
| nvarray | 1,024 elements | 229.6 | 155.5 | 1.48× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 3,950.0 | 1.48× faster |
| nvarray | 3 elements | 119.7 | 80.1 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,233.0 | 1,492.8 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| zeros | 3 elements | 119.7 | 79.3 | 1.51× faster |
| mod | 3 elements | 276.8 | 182.7 | 1.52× faster |
| remainder | 3 elements | 278.4 | 182.9 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| empty | 3 elements | 120.3 | 77.9 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,398.5 | 16,407.5 | 1.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 800.0 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| integer operator.add | 1,024 elements, int64 | 475.0 | 303.2 | 1.57× faster |
| trunc | 3 elements | 251.5 | 160.5 | 1.57× faster |
| sqrt | 1,024 elements | 611.3 | 386.6 | 1.58× faster |
| negative | 1,024 elements | 412.2 | 258.3 | 1.60× faster |
| abs | 1,024 elements | 413.0 | 258.6 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| absolute | 1,024 elements | 418.2 | 258.6 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,715.0 | 9,680.0 | 1.62× faster |
| ndim | 1,024 elements | 152.5 | 93.5 | 1.63× faster |
| ndim | 3 elements | 152.0 | 93.0 | 1.63× faster |
| integer add | 3 elements, int64 | 247.8 | 151.3 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,800.0 | 9,605.0 | 1.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,965.0 | 9,690.0 | 1.65× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| integer maximum | 1,024 elements, int64 | 506.2 | 303.2 | 1.67× faster |
| empty | 1,024 elements | 140.9 | 84.3 | 1.67× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,920.8 | 2,334.6 | 1.68× faster |
| floor divide | 3 elements | 276.8 | 164.3 | 1.68× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| integer minimum | 1,024 elements, int64 | 516.3 | 303.7 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 453.7 | 266.6 | 1.70× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Output reuse: clip | 512 × 3, float64 | 2,240.0 | 1,310.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 175.0 | 1.71× faster |
| logical not | 1,024 elements | 661.5 | 385.5 | 1.72× faster |
| ones | 1,024 elements | 709.1 | 411.5 | 1.72× faster |
| fabs | 3 elements | 257.0 | 149.0 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 1,923.5 | 1,110.5 | 1.73× faster |
| integer less equal | 1,024 elements, int64 | 426.7 | 246.3 | 1.73× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| frombuffer.writable | 3 elements | 156.0 | 90.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| integer subtract | 3 elements, int64 | 250.0 | 143.9 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,305.0 | 750.0 | 1.74× faster |
| integer multiply | 3 elements, int64 | 252.3 | 145.0 | 1.74× faster |
| integer less | 1,024 elements, int64 | 428.4 | 246.2 | 1.74× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,515.0 | 870.0 | 1.74× faster |
| integer equal | 1,024 elements, int64 | 432.4 | 247.4 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| empty like | 3 elements | 210.0 | 120.0 | 1.75× faster |
| integer greater | 1,024 elements, int64 | 431.5 | 246.3 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| integer greater equal | 1,024 elements, int64 | 430.9 | 245.3 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 370.0 | 1.76× faster |
| array | 3 elements | 218.7 | 124.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 5,250.0 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 466.9 | 264.2 | 1.77× faster |
| 3D vector component-wise division | pre-existing rows | 256.9 | 145.3 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 4,560.0 | 2,570.0 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 270.0 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| integer floor divide | 3 elements, int64 | 248.5 | 139.5 | 1.78× faster |
| 2D vector component-wise division | pre-existing rows | 256.5 | 143.0 | 1.79× faster |
| left shift | 3 elements | 252.6 | 140.8 | 1.79× faster |
| add | 1,024 elements | 483.6 | 269.3 | 1.80× faster |
| integer power | 3 elements, int64 | 247.5 | 137.8 | 1.80× faster |
| fromiter | 3 elements | 379.5 | 211.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| arcsinh | 3 elements | 266.5 | 148.0 | 1.80× faster |
| integer pow | 3 elements, int64 | 247.5 | 137.4 | 1.80× faster |
| trunc | 1,024 elements | 438.0 | 242.5 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,691.0 | 935.0 | 1.81× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,380.0 | 760.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| square | 3 elements | 258.5 | 141.5 | 1.83× faster |
| floor divide | 1,024 elements | 7,513.8 | 4,106.1 | 1.83× faster |
| multiply | 1,024 elements | 483.0 | 263.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| bitwise or | 1,024 elements | 470.9 | 256.6 | 1.84× faster |
| subtract | 1,024 elements | 485.0 | 263.8 | 1.84× faster |
| right shift | 3 elements | 255.4 | 138.7 | 1.84× faster |
| size | 1,024 elements | 180.5 | 98.0 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 471.4 | 255.8 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 166.0 | 90.0 | 1.84× faster |
| size | 3 elements | 181.0 | 98.0 | 1.85× faster |
| bitwise and | 1,024 elements | 471.7 | 254.9 | 1.85× faster |
| isinf | 1,024 elements | 427.5 | 231.0 | 1.85× faster |
| arcsin | 3 elements | 263.0 | 142.0 | 1.85× faster |
| bitwise xor | 1,024 elements | 471.6 | 254.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: divmod | 8 × 3, float64 | 910.0 | 490.0 | 1.86× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| copysign | 1,024 elements | 727.0 | 389.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,205.0 | 3,850.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,270.0 | 4,950.0 | 1.87× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,080.0 | 1,110.0 | 1.87× faster |
| logical xor | 3 elements | 248.9 | 132.8 | 1.87× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Array method: copy | 3 elements | 163.6 | 87.2 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 415.0 | 1.88× faster |
| rint | 3 elements | 250.5 | 133.0 | 1.88× faster |
| Array method: flatten | 3 elements | 164.9 | 87.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,450.0 | 1,300.0 | 1.88× faster |
| isnan | 1,024 elements | 423.5 | 224.5 | 1.89× faster |
| arctan | 3 elements | 265.5 | 140.5 | 1.89× faster |
| integer operator.greater equal | 1,024 elements, int64 | 442.4 | 233.6 | 1.89× faster |
| true divide | 1,024 elements | 478.8 | 252.7 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| integer operator.greater | 1,024 elements, int64 | 443.2 | 233.8 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| integer equal | 3 elements, int64 | 248.6 | 130.8 | 1.90× faster |
| integer operator.equal | 1,024 elements, int64 | 443.7 | 233.4 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| sinh | 3 elements | 269.5 | 141.5 | 1.90× faster |
| bitwise or | 3 elements | 255.6 | 134.2 | 1.90× faster |
| Array method: copy | 1,024 elements | 332.6 | 174.6 | 1.90× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.8 | 234.4 | 1.91× faster |
| integer less equal | 3 elements, int64 | 248.7 | 130.4 | 1.91× faster |
| integer remainder | 3 elements, int64 | 251.3 | 131.7 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer operator.less | 1,024 elements, int64 | 447.7 | 234.4 | 1.91× faster |
| expm1 | 3 elements | 256.0 | 134.0 | 1.91× faster |
| divide | 1,024 elements | 482.4 | 252.3 | 1.91× faster |
| integer not equal | 3 elements, int64 | 249.2 | 130.3 | 1.91× faster |
| integer mod | 3 elements, int64 | 251.1 | 131.2 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 785.0 | 410.0 | 1.91× faster |
| integer greater equal | 3 elements, int64 | 249.9 | 130.4 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| full | 1,024 elements | 671.0 | 350.0 | 1.92× faster |
| integer less | 3 elements, int64 | 249.3 | 129.9 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 515.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| bitwise and | 3 elements | 254.6 | 132.2 | 1.93× faster |
| logical or | 3 elements | 253.0 | 131.3 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| integer greater | 3 elements, int64 | 250.9 | 130.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,135.0 | 5,250.0 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 480.5 | 248.6 | 1.93× faster |
| divmod | 1,024 elements | 7,894.1 | 4,080.8 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 470.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,100.0 | 1.94× faster |
| bitwise xor | 3 elements | 257.1 | 132.4 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| exp | 3 elements | 255.5 | 131.5 | 1.94× faster |
| deg2rad | 3 elements | 227.1 | 116.8 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,400.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,500.0 | 1.95× faster |
| log10 | 3 elements | 262.0 | 134.5 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,550.0 | 4,900.0 | 1.95× faster |
| round.decimals | 3 elements | 1,458.5 | 747.5 | 1.95× faster |
| integer operator.add | 3 elements, int64 | 260.5 | 133.5 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,150.0 | 5,200.0 | 1.95× faster |
| less equal | 3 elements | 256.5 | 131.3 | 1.95× faster |
| not equal | 3 elements | 255.2 | 130.6 | 1.95× faster |
| radians | 3 elements | 225.8 | 115.4 | 1.96× faster |
| frombuffer | 1,024 elements | 166.5 | 85.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,200.0 | 1.96× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 780.0 | 1.96× faster |
| maximum | 1,024 elements | 485.1 | 247.3 | 1.96× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| log1p | 3 elements | 269.5 | 137.0 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| nanmax | 1,024 elements, finite/NaN | 1,821.5 | 924.5 | 1.97× faster |
| Array method: astype | 3 elements | 202.5 | 102.7 | 1.97× faster |
| logical and | 1,024 elements | 998.2 | 506.1 | 1.97× faster |
| greater equal | 3 elements | 257.4 | 130.5 | 1.97× faster |
| minimum | 1,024 elements | 485.6 | 246.1 | 1.97× faster |
| operator.xor | 1,024 elements | 484.1 | 245.0 | 1.98× faster |
| greater | 3 elements | 257.7 | 130.4 | 1.98× faster |
| arctan2 | 3 elements | 269.4 | 136.3 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,800.0 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 482.9 | 242.7 | 1.99× faster |
| equal | 3 elements | 260.8 | 131.0 | 1.99× faster |
| log | 3 elements | 255.0 | 128.0 | 1.99× faster |
| square | 1,024 elements | 443.5 | 222.5 | 1.99× faster |
| frombuffer | 3 elements | 170.5 | 85.5 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 762.0 | 382.0 | 1.99× faster |
| right shift | 1,024 elements | 521.1 | 261.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 850.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| less | 3 elements | 261.5 | 130.4 | 2.01× faster |
| nanmin | 1,024 elements, finite/NaN | 1,848.0 | 919.5 | 2.01× faster |
| Array method: flatten | 1,024 elements | 352.2 | 175.2 | 2.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,450.0 | 4,200.0 | 2.01× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 490.1 | 243.3 | 2.01× faster |
| log2 | 3 elements | 264.5 | 131.0 | 2.02× faster |
| operator.divmod | 3 elements | 566.7 | 280.4 | 2.02× faster |
| integer operator.subtract | 3 elements, int64 | 261.1 | 129.0 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| rint | 1,024 elements | 442.5 | 218.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,110.0 | 1,530.0 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,700.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,250.0 | 2.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 245.0 | 120.0 | 2.04× faster |
| degrees | 3 elements | 226.9 | 110.9 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 262.7 | 128.3 | 2.05× faster |
| Arguments: bincount weights | 512 elements | 1,065.0 | 520.0 | 2.05× faster |
| isscalar | 1,024 elements | 449.5 | 219.0 | 2.05× faster |
| isscalar | 3 elements | 457.0 | 222.5 | 2.05× faster |
| isfinite | 1,024 elements | 415.0 | 202.0 | 2.05× faster |
| operator.floordiv | 3 elements | 260.1 | 126.5 | 2.06× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 170.0 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| rad2deg | 3 elements | 228.8 | 110.5 | 2.07× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,450.0 | 2.07× faster |
| integer divmod | 3 elements, int64 | 548.0 | 264.3 | 2.07× faster |
| left shift | 1,024 elements | 502.2 | 242.1 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| operator.left shift | 3 elements | 264.8 | 127.5 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| fmin | 1,024 elements | 539.0 | 259.5 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 480.0 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,480.0 | 2,630.0 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 590.0 | 2.08× faster |
| fmax | 1,024 elements | 543.5 | 260.5 | 2.09× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 815.0 | 390.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 3,133.3 | 1,494.2 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,600.0 | 2.10× faster |
| signbit | 1,024 elements | 397.0 | 189.0 | 2.10× faster |
| logical and | 3 elements | 253.6 | 120.5 | 2.10× faster |
| full like | 1,024 elements | 822.0 | 390.5 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 773.8 | 365.5 | 2.12× faster |
| shape | 1,024 elements | 166.5 | 78.5 | 2.12× faster |
| operator.right shift | 3 elements | 264.9 | 124.8 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| operator.right shift | 1,024 elements | 537.5 | 252.4 | 2.13× faster |
| integer minimum | 3 elements, int64 | 247.6 | 116.2 | 2.13× faster |
| shape | 3 elements | 167.5 | 78.5 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,810.0 | 6,000.0 | 2.13× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 110.0 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,530.0 | 5,865.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 259.8 | 121.3 | 2.14× faster |
| integer maximum | 3 elements, int64 | 248.9 | 116.2 | 2.14× faster |
| tan | 1,024 elements | 3,711.2 | 1,727.7 | 2.15× faster |
| Array method: min | 1,024 elements | 496.7 | 231.2 | 2.15× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,540.0 | 2.15× faster |
| fmin.different | 1,024 elements | 502.5 | 233.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,040.0 | 2.15× faster |
| ones like | 1,024 elements | 953.5 | 441.5 | 2.16× faster |
| hypot | 3 elements | 251.5 | 116.4 | 2.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 3,900.0 | 2.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 325.0 | 150.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,490.0 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| where(condition): 2d | 8 × 2 | 435.0 | 200.0 | 2.17× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| exp | 1,024 elements | 2,297.0 | 1,051.0 | 2.19× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,750.0 | 2.19× faster |
| Array method: max | 1,024 elements | 491.1 | 224.5 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.7 | 109.9 | 2.19× faster |
| expm1 | 1,024 elements | 3,011.5 | 1,372.5 | 2.19× faster |
| integer negative | 1,024 elements, int64 | 403.1 | 183.6 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| maximum | 3 elements | 253.6 | 115.2 | 2.20× faster |
| copysign | 3 elements | 278.5 | 126.5 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 880.0 | 2.20× faster |
| copy | 1,024 elements | 509.5 | 231.0 | 2.21× faster |
| operator.left shift | 1,024 elements | 515.1 | 233.4 | 2.21× faster |
| around.decimals | 3 elements | 1,457.0 | 659.0 | 2.21× faster |
| isnan | 3 elements | 256.5 | 116.0 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 520.0 | 2.21× faster |
| operator.xor | 3 elements | 266.8 | 120.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| result type | 1,024 elements | 143.8 | 64.9 | 2.22× faster |
| integer operator.remainder | 3 elements, int64 | 263.5 | 118.9 | 2.22× faster |
| isinf | 3 elements | 256.0 | 115.5 | 2.22× faster |
| tan | 3 elements | 235.0 | 106.0 | 2.22× faster |
| result type | 3 elements | 143.6 | 64.7 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| signbit | 3 elements | 254.5 | 114.5 | 2.22× faster |
| arccos | 3 elements | 236.3 | 106.2 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.5 | 119.1 | 2.23× faster |
| isfinite | 3 elements | 256.5 | 115.0 | 2.23× faster |
| integer abs | 1,024 elements, int64 | 414.9 | 186.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| minimum | 3 elements | 253.9 | 113.8 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| not equal | 1,024 elements | 585.3 | 261.6 | 2.24× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.8 | 119.2 | 2.24× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,410.0 | 1,970.0 | 2.24× faster |
| integer absolute | 1,024 elements, int64 | 416.8 | 186.1 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| integer operator.equal | 3 elements, int64 | 263.4 | 117.4 | 2.24× faster |
| sin | 3 elements | 235.6 | 104.9 | 2.25× faster |
| integer operator.less equal | 3 elements, int64 | 262.3 | 116.7 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| where(condition): 1d | 8 elements | 270.0 | 120.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| integer operator.not equal | 3 elements, int64 | 263.0 | 116.8 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 264.6 | 117.3 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,300.0 | 2.26× faster |
| integer operator.greater equal | 3 elements, int64 | 264.9 | 117.1 | 2.26× faster |
| concatenate | 3 elements | 417.5 | 184.5 | 2.26× faster |
| fmin | 3 elements | 282.0 | 124.5 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| arctan | 1,024 elements | 3,594.5 | 1,585.5 | 2.27× faster |
| ceil | 1,024 elements | 407.9 | 179.5 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 408.1 | 179.5 | 2.27× faster |
| floor | 1,024 elements | 409.2 | 179.7 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 266.0 | 116.8 | 2.28× faster |
| squeeze | 1 × 16 × 64 | 246.0 | 108.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 140.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 445.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,690.0 | 4,660.0 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| cos | 3 elements | 231.8 | 101.0 | 2.30× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| fmax | 3 elements | 288.5 | 125.5 | 2.30× faster |
| bool | scalar 3 | 179.0 | 77.5 | 2.31× faster |
| cos | 1,024 elements | 2,831.6 | 1,225.5 | 2.31× faster |
| bitwise invert | 3 elements | 228.1 | 98.7 | 2.31× faster |
| bool | scalar 1,024 | 178.0 | 77.0 | 2.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.0 | 430.0 | 2.31× faster |
| concatenate | 1,024 elements | 853.0 | 368.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,400.0 | 2.32× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| Output reuse: isnan | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| integer negative | 3 elements, int64 | 228.6 | 98.6 | 2.32× faster |
| invert | 3 elements | 229.4 | 98.6 | 2.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,200.0 | 2.33× faster |
| bitwise not | 3 elements | 230.6 | 98.9 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,250.0 | 5,250.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 770.0 | 330.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| integer operator.negative | 1,024 elements, int64 | 415.0 | 177.4 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,150.0 | 2.35× faster |
| integer absolute | 3 elements, int64 | 230.0 | 97.9 | 2.35× faster |
| integer operator.absolute | 1,024 elements, int64 | 423.0 | 179.8 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,650.0 | 2,400.0 | 2.35× faster |
| integer abs | 3 elements, int64 | 230.8 | 98.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| sign | 3 elements | 234.2 | 99.1 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| count nonzero | 3 elements | 219.0 | 92.5 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,500.0 | 2.37× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 1,300.0 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Array method: all | 1,024 elements | 1,126.3 | 473.3 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,150.0 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,530.0 | 5,250.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| around.decimals | 1,024 elements | 2,111.0 | 882.0 | 2.39× faster |
| integer positive | 3 elements, int64 | 229.3 | 95.8 | 2.39× faster |
| prod | 1,024 elements | 2,137.5 | 893.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,800.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,300.0 | 2.40× faster |
| positive | 3 elements | 228.3 | 95.2 | 2.40× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 150.0 | 2.40× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| less equal | 1,024 elements | 581.2 | 242.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,450.0 | 2.40× faster |
| round.decimals | 1,024 elements | 2,182.0 | 907.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 4,800.0 | 2.41× faster |
| arccos | 1,024 elements | 4,251.2 | 1,766.3 | 2.41× faster |
| greater | 1,024 elements | 582.8 | 242.1 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,600.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 4,200.0 | 2.42× faster |
| greater equal | 1,024 elements | 582.8 | 241.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| less | 1,024 elements | 587.1 | 242.1 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,670.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,350.0 | 2.43× faster |
| arcsin | 1,024 elements | 4,213.0 | 1,735.0 | 2.43× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 365.0 | 150.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 6,200.0 | 2.44× faster |
| equal | 1,024 elements | 587.8 | 241.2 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,135.0 | 7,000.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,450.0 | 1,000.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,510.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 425.0 | 172.8 | 2.46× faster |
| operator.divmod | 1,024 elements | 1,920.0 | 780.6 | 2.46× faster |
| arange | 1,024 elements | 447.1 | 181.5 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| linspace: dtype=bool | 512 samples | 3,750.0 | 1,520.0 | 2.47× faster |
| power | 1,024 elements | 6,832.0 | 2,769.2 | 2.47× faster |
| pow | 1,024 elements | 6,836.4 | 2,767.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,300.0 | 2.48× faster |
| isclose | 1,024 elements | 10,658.5 | 4,287.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,500.0 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 920.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 1,024 elements | 750.0 | 300.0 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 220.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer divmod | 1,024 elements, int64 | 1,903.1 | 760.8 | 2.50× faster |
| unravel index | 3 elements | 508.0 | 203.0 | 2.50× faster |
| reshape | 1,024 elements | 452.5 | 180.5 | 2.51× faster |
| normalize | 1,024 elements | 1,866.1 | 738.5 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 265.0 | 2.53× faster |
| copy | 3 elements | 351.5 | 139.0 | 2.53× faster |
| 3D vector absolute value | pre-existing rows | 232.4 | 91.9 | 2.53× faster |
| where | 1,024 elements | 1,102.9 | 434.9 | 2.54× faster |
| sqrt | 3 elements | 225.8 | 89.0 | 2.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| mod | 1,024 elements | 7,497.4 | 2,939.9 | 2.55× faster |
| abs | 3 elements | 233.9 | 91.7 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| remainder | 1,024 elements | 7,491.4 | 2,929.2 | 2.56× faster |
| absolute | 3 elements | 234.9 | 91.7 | 2.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,540.0 | 990.0 | 2.57× faster |
| Arguments: reshape copy | 512 × 3, float64 | 975.0 | 380.0 | 2.57× faster |
| power | 3 elements | 274.8 | 106.9 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 350.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 2,600.0 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| pow | 3 elements | 275.2 | 106.7 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 235.6 | 91.1 | 2.59× faster |
| atleast 1d | 1,024 elements | 228.0 | 88.0 | 2.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,350.0 | 2.59× faster |
| add | 3 elements | 252.2 | 97.2 | 2.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| atleast 1d | 3 elements | 230.5 | 88.5 | 2.60× faster |
| bincount | 3 elements | 271.0 | 104.0 | 2.61× faster |
| transpose | 1 × 3 | 282.0 | 108.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| transpose | 16 × 64 | 285.5 | 109.0 | 2.62× faster |
| column stack | 1,024 elements | 2,277.5 | 868.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,520.0 | 1,720.0 | 2.63× faster |
| integer pow | 1,024 elements, int64 | 1,291.0 | 490.4 | 2.63× faster |
| Output reuse: maximum | 8 × 3, float64 | 395.0 | 150.0 | 2.63× faster |
| negative | 3 elements | 236.0 | 89.6 | 2.63× faster |
| frombuffer.offset | 3 elements | 325.5 | 123.5 | 2.64× faster |
| integer operator.negative | 3 elements, int64 | 239.8 | 90.9 | 2.64× faster |
| linspace: dtype=int64 | 512 samples | 4,090.0 | 1,550.0 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| int64 | scalar 3 | 198.0 | 75.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| logical not | 3 elements | 229.4 | 86.8 | 2.64× faster |
| integer power | 1,024 elements, int64 | 1,291.3 | 488.3 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 303.5 | 114.5 | 2.65× faster |
| nonzero | 3 elements | 378.0 | 142.5 | 2.65× faster |
| int64 | scalar 1,024 | 199.0 | 75.0 | 2.65× faster |
| reshape | 3 elements | 450.5 | 169.5 | 2.66× faster |
| fmin.different | 3 elements | 262.0 | 98.5 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 600.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| ceil | 3 elements | 230.7 | 86.4 | 2.67× faster |
| integer operator.absolute | 3 elements, int64 | 240.3 | 89.9 | 2.67× faster |
| floor | 3 elements | 232.2 | 86.8 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Array method: prod | 3 elements | 438.5 | 163.5 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| integer operator.invert | 3 elements, int64 | 243.1 | 90.6 | 2.68× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 145.0 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,500.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,600.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| Output reuse: remainder | 8 × 3, float64 | 620.0 | 230.0 | 2.70× faster |
| integer operator.power | 1,024 elements, int64 | 1,302.6 | 483.2 | 2.70× faster |
| sinh | 1,024 elements | 4,929.5 | 1,827.5 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| Array method: max | 3 elements | 373.8 | 138.1 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| integer floor divide | 1,024 elements, int64 | 1,393.4 | 514.2 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 950.0 | 350.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| Array method: min | 3 elements | 380.8 | 139.3 | 2.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 950.0 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| intp | scalar 1,024 | 205.5 | 75.0 | 2.74× faster |
| sum method: out | 8 × 4 × 3, float64 | 975.0 | 355.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,200.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| arange | 3 elements | 259.5 | 94.3 | 2.75× faster |
| diagonal | 1 × 3 | 464.0 | 168.5 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,300.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| intp | scalar 3 | 207.5 | 75.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 5,700.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 5,700.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| multiply | 3 elements | 252.8 | 91.1 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 450.0 | 2.78× faster |
| frombuffer.offset | 1,024 elements | 342.0 | 123.0 | 2.78× faster |
| integer mod | 1,024 elements, int64 | 1,400.3 | 503.2 | 2.78× faster |
| integer remainder | 1,024 elements, int64 | 1,396.7 | 501.4 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 5,600.0 | 2.79× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| subtract | 3 elements | 255.6 | 91.7 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 330.0 | 2.79× faster |
| operator.floordiv | 1,024 elements | 1,407.8 | 504.8 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 2,200.0 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 250.0 | 2.80× faster |
| allclose | 1,024 elements | 11,788.0 | 4,207.5 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,600.0 | 2.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.0 | 180.7 | 2.81× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,040.0 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,275.0 | 1,520.0 | 2.81× faster |
| Array method: sum | 1,024 elements | 576.1 | 204.6 | 2.82× faster |
| integer operator.positive | 3 elements, int64 | 241.7 | 85.8 | 2.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,500.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| sign | 1,024 elements | 940.6 | 332.5 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.7 | 180.8 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 243.4 | 85.8 | 2.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,250.0 | 2,200.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,350.0 | 5,400.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,350.0 | 5,400.0 | 2.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,070.0 | 1,080.0 | 2.84× faster |
| empty like | 1,024 elements | 337.0 | 118.5 | 2.84× faster |
| unravel index | 1,024 elements | 1,960.5 | 689.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 5,400.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.3 | 179.5 | 2.86× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,260.0 | 1,140.0 | 2.86× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 1,000.0 | 2.86× faster |
| divmod | 3 elements | 574.4 | 200.7 | 2.86× faster |
| 3D vector unary plus | pre-existing rows | 244.9 | 85.5 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,400.0 | 2.87× faster |
| Output reuse: var | 512 × 3, float64 | 13,235.0 | 4,610.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,406.6 | 488.7 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| log2 | 1,024 elements | 3,121.5 | 1,080.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 190.0 | 2.89× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,375.0 | 820.0 | 2.90× faster |
| matmul | 1,024 elements | 902.5 | 311.4 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| fliplr | 3 elements | 265.5 | 91.5 | 2.90× faster |
| log | 1,024 elements | 3,130.0 | 1,077.5 | 2.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,750.0 | 2.91× faster |
| log1p | 1,024 elements | 4,859.5 | 1,667.0 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,800.0 | 2.92× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.0 | 170.9 | 2.92× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,470.0 | 1,530.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,850.0 | 2,000.0 | 2.92× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 537.3 | 183.3 | 2.93× faster |
| fliplr | 1,024 elements | 267.0 | 91.0 | 2.93× faster |
| linalg.norm | 1,024 elements | 1,199.8 | 408.9 | 2.93× faster |
| diag | 32 elements | 983.5 | 335.0 | 2.94× faster |
| atleast 2d | 1,024 elements | 392.0 | 133.5 | 2.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.5 | 173.8 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.7 | 173.1 | 2.94× faster |
| diagonal | 32 × 32 | 498.0 | 169.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,510.0 | 1,530.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| outer | 1,024 elements | 7,230.5 | 2,448.5 | 2.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.8 | 173.3 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,330.0 | 4,480.0 | 2.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 539.6 | 181.3 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.0 | 230.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| array equal | 3 elements | 900.0 | 302.0 | 2.98× faster |
| array equiv | 3 elements | 1,076.0 | 361.0 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,280.0 | 4,455.0 | 2.98× faster |
| 3D vector addition | indexed row, tuple as right operand | 540.9 | 181.4 | 2.98× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.3 | 169.2 | 2.99× faster |
| atleast 2d | 3 elements | 401.5 | 134.0 | 3.00× faster |
| 3D vector negation | pre-existing rows | 248.8 | 83.0 | 3.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,495.0 | 4,500.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,000.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 350.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,601.5 | 3,862.5 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,025.0 | 1,340.0 | 3.00× faster |
| Array method: any | 3 elements | 750.5 | 249.5 | 3.01× faster |
| 2D vector negation | pre-existing rows | 246.9 | 81.9 | 3.01× faster |
| random.rand | 1,024 elements | 3,781.5 | 1,253.0 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 531.2 | 176.0 | 3.02× faster |
| clip | 1,024 elements | 1,927.0 | 638.2 | 3.02× faster |
| logical or | 1,024 elements | 994.9 | 329.3 | 3.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 534.5 | 176.8 | 3.02× faster |
| arctan2 | 1,024 elements | 8,660.8 | 2,864.0 | 3.02× faster |
| Array method: astype | 1,024 elements | 627.9 | 207.4 | 3.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 725.0 | 3.03× faster |
| array equiv | 1,024 elements | 1,480.5 | 487.5 | 3.04× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,610.0 | 530.0 | 3.04× faster |
| 2D vector addition | existing row, tuple as right operand | 415.0 | 136.4 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 3D vector addition | pre-existing rows | 262.5 | 85.9 | 3.06× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 526.6 | 172.2 | 3.06× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.3 | 175.0 | 3.06× faster |
| squared distance | 1,024 elements | 1,348.4 | 439.6 | 3.07× faster |
| 3D vector subtraction | pre-existing rows | 255.0 | 83.1 | 3.07× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 280.0 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 400.0 | 3.08× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,650.0 | 4,100.0 | 3.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 415.7 | 134.6 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 4,200.0 | 3.10× faster |
| flip | 3 elements | 351.5 | 113.5 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 915.0 | 295.0 | 3.10× faster |
| squeeze | 1 × 3 | 256.5 | 82.5 | 3.11× faster |
| Output reuse: std | 512 × 3, float64 | 13,900.0 | 4,470.0 | 3.11× faster |
| logical xor | 1,024 elements | 906.8 | 291.6 | 3.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,750.0 | 4,100.0 | 3.11× faster |
| flip | 1,024 elements | 353.0 | 113.5 | 3.11× faster |
| eye | 32 × 32 | 1,030.0 | 331.0 | 3.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,335.0 | 750.0 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 421.6 | 135.4 | 3.11× faster |
| 2D vector addition | pre-existing rows | 263.9 | 84.7 | 3.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.0 | 170.8 | 3.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 580.0 | 3.12× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,195.0 | 700.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 350.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 135.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,000.0 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 730.0 | 3.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,400.0 | 4,250.0 | 3.15× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 580.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 3D vector subtraction | existing row, tuple as right operand | 436.6 | 137.9 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D vector subtraction | existing row, tuple as left operand | 414.9 | 131.0 | 3.17× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 290.0 | 3.17× faster |
| integer true divide | 1,024 elements, int64 | 1,668.8 | 525.8 | 3.17× faster |
| integer divide | 1,024 elements, int64 | 1,670.3 | 525.6 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,950.0 | 3.18× faster |
| vstack | 1,024 elements | 1,914.5 | 602.0 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 710.0 | 3.18× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.2 | 81.8 | 3.19× faster |
| 2D vector addition | existing row, tuple as left operand | 414.7 | 129.8 | 3.19× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| diag | 3 elements | 748.0 | 233.5 | 3.20× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,190.0 | 3.21× faster |
| 2D vector subtraction | pre-existing rows | 260.9 | 81.3 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 419.1 | 130.1 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 480.0 | 3.23× faster |
| array equal | 1,024 elements | 1,345.0 | 416.5 | 3.23× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 130.0 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,930.0 | 4,310.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 650.0 | 200.0 | 3.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.7 | 80.1 | 3.25× faster |
| matmul | 3 elements | 465.9 | 143.0 | 3.26× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 460.0 | 3.26× faster |
| Arguments: std correction | 512 × 3, float64 | 14,075.0 | 4,310.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 6,200.0 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,125.0 | 4,320.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 330.0 | 3.27× faster |
| 3D vector addition | existing row, tuple as right operand | 452.4 | 138.1 | 3.28× faster |
| integer true divide | 3 elements, int64 | 523.5 | 159.8 | 3.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 899.9 | 3.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.2 | 136.6 | 3.28× faster |
| sort | 3 elements, non-monotonic | 599.0 | 182.5 | 3.28× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.0 | 127.0 | 3.28× faster |
| determinant | 32 × 32 | 6,419.2 | 1,954.8 | 3.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| random.uniform | 1,024 elements | 4,613.5 | 1,401.5 | 3.29× faster |
| linalg.det | 32 × 32 | 6,423.7 | 1,950.6 | 3.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 417.3 | 126.7 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,340.0 | 3.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| eye | 2 × 2 | 726.0 | 220.0 | 3.30× faster |
| random.rand | 3 elements | 399.5 | 121.0 | 3.30× faster |
| column stack | 3 elements | 1,263.5 | 382.0 | 3.31× faster |
| integer divide | 3 elements, int64 | 530.1 | 159.9 | 3.32× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 190.0 | 3.32× faster |
| Output reuse: argmax | 8 × 3, float64 | 630.0 | 190.0 | 3.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,950.0 | 3,900.0 | 3.32× faster |
| fromiter | 1,024 elements | 13,610.5 | 4,092.5 | 3.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 441.9 | 132.8 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,699.3 | 506.9 | 3.35× faster |
| count nonzero | 1,024 elements | 581.5 | 173.0 | 3.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.5 | 132.2 | 3.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| repeat | 1,024 elements | 1,730.5 | 514.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,270.9 | 1,268.0 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,075.0 | 2,100.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,720.0 | 1,100.0 | 3.38× faster |
| operator.matmul | 1,024 elements | 935.5 | 276.5 | 3.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,900.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 650.0 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| 3D vector addition | existing row, tuple as left operand | 446.3 | 131.7 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| dot | 1,024 elements | 817.3 | 240.1 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| Arguments: unique equal nan | 512 elements | 7,685.0 | 2,250.0 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| trace | 32 × 32 | 735.5 | 215.0 | 3.42× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.0 | 128.9 | 3.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,650.0 | 1,650.0 | 3.42× faster |
| vstack | 3 elements | 1,346.0 | 392.5 | 3.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.2 | 129.1 | 3.43× faster |
| inner | 1,024 elements | 954.5 | 278.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 360.0 | 3.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,800.0 | 3.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,800.0 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,000.0 | 3.45× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 185.0 | 3.46× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,200.0 | 3,800.0 | 3.47× faster |
| diff | 1,024 elements | 1,548.5 | 445.0 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,280.0 | 1,515.0 | 3.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 3,900.0 | 3.49× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 699.9 | 200.0 | 3.50× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 3,000.0 | 3.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 200.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 3,800.0 | 3.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,650.0 | 3.52× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,550.0 | 3,000.0 | 3.52× faster |
| positive | 1,024 elements | 631.1 | 179.3 | 3.52× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| sin | 1,024 elements | 4,097.3 | 1,162.2 | 3.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 3,800.0 | 3.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 3,800.0 | 3.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,200.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 350.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| all | 1,024 elements | 1,552.5 | 434.2 | 3.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,100.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 600.0 | 3.58× faster |
| diff | 3 elements | 1,281.5 | 357.5 | 3.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,850.0 | 1,350.0 | 3.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,700.0 | 3.59× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,070.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 125.0 | 3.60× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 480.0 | 3.60× faster |
| vecdot | 3 elements | 442.5 | 122.5 | 3.61× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 438.9 | 120.5 | 3.64× faster |
| meshgrid | two 32-element vectors | 6,993.5 | 1,912.5 | 3.66× faster |
| arcsinh | 1,024 elements | 6,715.5 | 1,835.5 | 3.66× faster |
| cross | 1,024 × 3 | 16,323.0 | 4,459.0 | 3.66× faster |
| take | 3 elements | 626.5 | 171.0 | 3.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 120.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,500.0 | 3.68× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.6 | 365.6 | 3.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 950.0 | 3.68× faster |
| squared length | 1,024 elements | 849.1 | 230.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,655.0 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,653.0 | 5,308.2 | 3.70× faster |
| Array protocol: iter | 1,024 int64 elements | 19,379.0 | 5,231.5 | 3.70× faster |
| isneginf | 1,024 elements | 1,285.5 | 346.0 | 3.72× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 264.5 | 71.0 | 3.73× faster |
| Array protocol: iter | 3 int64 elements | 385.3 | 103.2 | 3.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| in-place right shift | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| distance | 1,024 elements | 1,780.0 | 473.3 | 3.76× faster |
| stack | 1,024 elements | 1,890.2 | 502.5 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 900.0 | 3.78× faster |
| trace | 1 × 3 | 735.0 | 194.0 | 3.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 950.0 | 3.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 950.0 | 3.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| ravel multi index | 3 elements | 645.0 | 169.5 | 3.81× faster |
| indices | 32 × 32 | 3,722.0 | 977.0 | 3.81× faster |
| integer operator.matmul | 3 elements, int64 | 470.2 | 122.9 | 3.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,395.0 | 1,670.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 900.0 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,560.0 | 1,450.0 | 3.83× faster |
| identity | 32 × 32 | 1,352.0 | 352.5 | 3.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,305.0 | 340.0 | 3.84× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 330.0 | 3.85× faster |
| integer operator.true divide | 3 elements, int64 | 542.9 | 140.9 | 3.85× faster |
| rollaxis | 1 × 3 | 512.5 | 133.0 | 3.85× faster |
| Output reuse: stack | 8 × 3, float64 | 1,580.0 | 410.0 | 3.85× faster |
| rollaxis | 16 × 64 | 513.5 | 133.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 450.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 940.0 | 3.93× faster |
| broadcast arrays | 1,024 elements | 827.5 | 210.5 | 3.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 900.0 | 3.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 900.0 | 3.94× faster |
| ix  | 1,024 elements | 1,469.9 | 372.4 | 3.95× faster |
| Array protocol: repr | 1,024 int64 elements | 15,849.0 | 4,011.8 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| broadcast arrays | 3 elements | 829.0 | 207.5 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| argmax | 1,024 elements | 1,216.5 | 304.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 410.0 | 4.02× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 390.0 | 4.03× faster |
| moveaxis | 1 × 3 | 1,690.5 | 418.5 | 4.04× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| full like | 3 elements | 629.5 | 155.0 | 4.06× faster |
| unique: return index | 512 elements | 13,290.0 | 3,265.0 | 4.07× faster |
| flatnonzero | 3 elements | 774.5 | 190.0 | 4.08× faster |
| ix  | 3 elements | 1,473.2 | 359.9 | 4.09× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| interp.unordered | 3 elements | 646.0 | 157.5 | 4.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| degrees | 1,024 elements | 1,195.2 | 290.7 | 4.11× faster |
| sin out | 512 elements | 2,720.0 | 660.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| moveaxis | 16 × 64 | 1,712.5 | 415.0 | 4.13× faster |
| around | 1,024 elements | 884.5 | 214.0 | 4.13× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| rad2deg | 1,024 elements | 1,200.5 | 290.4 | 4.13× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| where | 3 elements | 486.2 | 116.9 | 4.16× faster |
| ptp | 1,024 elements | 1,563.0 | 375.5 | 4.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 495.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| broadcast shapes | 3 elements | 827.5 | 196.5 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| broadcast shapes | 1,024 elements | 827.0 | 196.0 | 4.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 900.0 | 4.22× faster |
| cumsum | 1,024 elements | 4,253.0 | 1,005.0 | 4.23× faster |
| hypot | 1,024 elements | 3,026.0 | 713.1 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 850.0 | 200.0 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,175.0 | 510.0 | 4.26× faster |
| interp.unordered | 1,024 elements | 45,635.5 | 10,687.0 | 4.27× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 380.0 | 4.29× faster |
| vecdot | 1,024 elements | 884.5 | 206.0 | 4.29× faster |
| stack | 3 elements | 1,328.5 | 308.8 | 4.30× faster |
| identity | 2 × 2 | 1,039.0 | 241.5 | 4.30× faster |
| Array method: sum | 3 elements | 373.9 | 86.6 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| searchsorted | 3 elements | 600.0 | 138.0 | 4.35× faster |
| Array method: mean | 1,024 elements | 1,533.5 | 352.5 | 4.35× faster |
| log10 | 1,024 elements | 4,708.0 | 1,077.0 | 4.37× faster |
| interp | 3 elements | 656.0 | 150.0 | 4.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 400.0 | 4.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,795.0 | 410.0 | 4.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,460.0 | 7,180.0 | 4.38× faster |
| full | 3 elements | 495.0 | 112.5 | 4.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,145.1 | 259.4 | 4.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 350.0 | 4.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,730.0 | 390.0 | 4.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,550.0 | 3,050.0 | 4.44× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,855.0 | 6,260.0 | 4.45× faster |
| hstack | 1,024 elements | 1,385.8 | 310.9 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,820.0 | 1,530.0 | 4.46× faster |
| round | 1,024 elements | 813.4 | 181.8 | 4.47× faster |
| Array method: all | 3 elements | 636.1 | 142.1 | 4.48× faster |
| 2D vector cross product | pre-existing rows | 314.7 | 70.3 | 4.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 300.0 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 470.0 | 4.51× faster |
| operator.matmul | 3 elements | 491.5 | 108.5 | 4.53× faster |
| isposinf | 1,024 elements | 1,583.5 | 348.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,280.0 | 280.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 4,010.0 | 870.0 | 4.61× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 330.0 | 4.64× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,300.0 | 280.0 | 4.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,640.0 | 6,145.0 | 4.66× faster |
| nansum | 1,024 elements, finite/NaN | 4,416.0 | 946.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 460.0 | 4.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 950.0 | 200.0 | 4.75× faster |
| repeat | 3 elements | 608.5 | 128.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,664.5 | 766.0 | 4.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 340.0 | 4.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,900.0 | 2,065.0 | 4.79× faster |
| inner | 3 elements | 522.0 | 108.5 | 4.81× faster |
| fabs | 1,024 elements | 1,525.0 | 316.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,890.0 | 2,030.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 315.0 | 4.92× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 330.0 | 4.97× faster |
| expand dims | 1,024 elements | 1,027.5 | 206.0 | 4.99× faster |
| Output reuse: stack | 512 × 3, float64 | 4,440.0 | 890.0 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| Array method: any | 1,024 elements | 1,241.5 | 247.5 | 5.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,155.0 | 5,000.0 | 5.03× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 36,305.0 | 7,215.0 | 5.03× faster |
| sum | 1,024 elements | 1,091.0 | 216.3 | 5.04× faster |
| take | 1,024 elements | 2,479.0 | 491.0 | 5.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,175.0 | 4,985.0 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,980.0 | 590.0 | 5.05× faster |
| expand dims | 3 elements | 1,046.5 | 206.0 | 5.08× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 930.0 | 5.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,250.0 | 440.0 | 5.11× faster |
| argmin | 3 elements | 670.5 | 130.5 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| zeros like | 1,024 elements | 861.4 | 167.0 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 599.9 | 5.17× faster |
| amin | 1,024 elements | 969.1 | 187.5 | 5.17× faster |
| broadcast to | 1,024 elements | 1,485.5 | 287.0 | 5.18× faster |
| amax | 1,024 elements | 958.6 | 185.1 | 5.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,060.0 | 5.19× faster |
| nonzero | 1,024 elements | 2,955.5 | 568.5 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,830.0 | 4,960.0 | 5.21× faster |
| broadcast to | 3 elements | 1,498.5 | 287.5 | 5.21× faster |
| around | 3 elements | 674.0 | 129.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,880.0 | 4,950.0 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| Output reuse: amax | 8 × 3, float64 | 1,260.0 | 240.0 | 5.25× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 120.0 | 5.25× faster |
| meshgrid | two 3-element vectors | 6,308.0 | 1,200.5 | 5.25× faster |
| argsort | 3 elements, non-monotonic | 782.0 | 148.5 | 5.27× faster |
| Output reuse: amin | 8 × 3, float64 | 1,265.0 | 240.0 | 5.27× faster |
| argmax | 3 elements | 673.5 | 127.5 | 5.28× faster |
| array | 1,024 elements | 20,995.5 | 3,971.1 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,630.0 | 5,020.0 | 5.30× faster |
| zeros like: dtype=float | 512 elements | 905.0 | 170.0 | 5.32× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,355.0 | 630.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,100.0 | 5.36× faster |
| dot | 3 elements | 385.3 | 71.8 | 5.37× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,860.0 | 5,005.0 | 5.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,610.0 | 300.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,350.0 | 620.0 | 5.40× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,655.0 | 305.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| zeros like: dtype=bool | 8 elements | 760.0 | 140.0 | 5.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 825.0 | 5.45× faster |
| flatnonzero | 1,024 elements | 3,384.5 | 620.0 | 5.46× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,210.0 | 4,980.0 | 5.46× faster |
| array split | 1,024 elements | 3,842.0 | 702.5 | 5.47× faster |
| split | 1,024 elements | 4,199.0 | 767.0 | 5.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,240.0 | 4,970.0 | 5.48× faster |
| 2D vector dot product | pre-existing rows | 387.0 | 70.6 | 5.48× faster |
| 3D vector dot product | pre-existing rows | 392.1 | 71.5 | 5.48× faster |
| interp | 1,024 elements | 4,807.0 | 875.5 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| in-place right shift | 3 elements | 550.0 | 100.0 | 5.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,820.0 | 330.0 | 5.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,615.0 | 290.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 950.0 | 5.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,600.0 | 5.62× faster |
| array split | 3 elements | 3,263.5 | 579.0 | 5.64× faster |
| Array method: mean | 3 elements | 1,315.5 | 233.0 | 5.65× faster |
| argwhere | 1,024 elements | 3,973.7 | 703.2 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| split | 3 elements | 3,679.0 | 650.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 420.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 950.0 | 5.68× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,860.0 | 500.0 | 5.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| zeros like: dtype=int | 8 elements | 755.0 | 130.0 | 5.81× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| deg2rad | 1,024 elements | 1,192.8 | 204.1 | 5.84× faster |
| radians | 1,024 elements | 1,197.4 | 204.5 | 5.86× faster |
| round | 3 elements | 596.9 | 101.8 | 5.86× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 440.0 | 5.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 280.0 | 5.89× faster |
| zeros like: dtype=float | 8 elements | 770.0 | 130.0 | 5.92× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 140.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| in-place floor divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,340.0 | 550.0 | 6.07× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,065.0 | 3,460.0 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| searchsorted | 1,024 elements | 9,663.5 | 1,581.0 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| ones like | 3 elements | 748.5 | 122.0 | 6.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,290.0 | 370.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,235.0 | 360.0 | 6.21× faster |
| argmin | 1,024 elements | 1,210.0 | 193.5 | 6.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,440.0 | 230.0 | 6.26× faster |
| Arguments: unique options | 512 elements | 20,550.0 | 3,280.0 | 6.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 350.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| random.randint | 1,024 elements | 8,104.0 | 1,279.0 | 6.34× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.0 | 170.0 | 6.47× faster |
| ones | 3 elements | 529.7 | 81.8 | 6.48× faster |
| Arguments: interp period | 8 elements | 5,775.0 | 890.0 | 6.49× faster |
| unique: return index | 8 elements | 2,695.0 | 415.0 | 6.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,610.0 | 400.0 | 6.53× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 180.0 | 6.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| bincount | 1,024 elements | 1,548.5 | 234.5 | 6.60× faster |
| diagflat | 32 elements | 2,549.5 | 385.0 | 6.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 140.0 | 6.64× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 150.0 | 6.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 935.0 | 140.0 | 6.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,350.0 | 500.0 | 6.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 200.0 | 6.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| 3D vector squared length | pre-existing rows | 418.6 | 61.9 | 6.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,200.0 | 1,210.0 | 6.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,280.0 | 1,220.0 | 6.79× faster |
| squared length | 3 elements | 421.5 | 61.9 | 6.81× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,598.5 | 1,995.0 | 6.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,945.0 | 2,330.0 | 6.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 700.0 | 6.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 700.0 | 6.86× faster |
| mean | 1,024 elements | 1,801.5 | 262.5 | 6.86× faster |
| prod | 3 elements | 887.0 | 129.0 | 6.88× faster |
| ptp | 3 elements | 1,330.5 | 192.5 | 6.91× faster |
| 2D vector squared length | pre-existing rows | 422.4 | 61.0 | 6.92× faster |
| tile | 1,024 elements | 2,197.0 | 314.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 300.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| outer | 3 elements | 1,187.0 | 169.0 | 7.02× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 385.0 | 7.06× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,240.0 | 175.0 | 7.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 600.0 | 7.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 600.0 | 7.17× faster |
| cumsum | 3 elements | 898.0 | 124.5 | 7.21× faster |
| random.uniform | 3 elements | 1,090.0 | 150.5 | 7.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 160.0 | 7.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 160.0 | 7.50× faster |
| isneginf | 3 elements | 840.5 | 112.0 | 7.50× faster |
| var | 1,024 elements | 5,484.5 | 730.0 | 7.51× faster |
| zeros like | 3 elements | 686.3 | 91.0 | 7.54× faster |
| any | 3 elements | 1,222.0 | 161.5 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| interp.periodic | 3 elements | 5,630.5 | 740.0 | 7.61× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 160.0 | 7.62× faster |
| Arguments: index memoryview | 8 × 3, float64 | 995.0 | 130.0 | 7.65× faster |
| std | 1,024 elements | 5,820.0 | 757.0 | 7.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 300.0 | 7.70× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,845.0 | 1,660.0 | 7.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,470.0 | 1,610.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,535.0 | 1,610.0 | 7.79× faster |
| hstack | 3 elements | 965.8 | 123.2 | 7.84× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,025.0 | 130.0 | 7.88× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,185.0 | 150.0 | 7.90× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,590.0 | 325.0 | 7.97× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| clip | 3 elements | 1,181.7 | 147.5 | 8.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,650.0 | 330.0 | 8.03× faster |
| diagflat | 3 elements | 2,254.5 | 280.5 | 8.04× faster |
| linspace: dtype=int64 | 8 samples | 3,245.0 | 400.0 | 8.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| linspace: dtype=float64 | 8 samples | 2,830.0 | 340.0 | 8.32× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,005.0 | 360.0 | 8.35× faster |
| amin | 3 elements | 844.4 | 100.5 | 8.40× faster |
| amax | 3 elements | 845.0 | 100.1 | 8.44× faster |
| cumprod | 3 elements | 800.7 | 94.6 | 8.46× faster |
| Output reuse: take | 512 × 3, float64 | 3,430.0 | 405.0 | 8.47× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,190.0 | 140.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,550.0 | 300.0 | 8.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,220.0 | 260.0 | 8.54× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,725.0 | 200.0 | 8.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 150.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| 3D vector squared distance | pre-existing rows | 664.6 | 75.7 | 8.78× faster |
| squared distance | 3 elements | 667.4 | 75.0 | 8.90× faster |
| indices | 2 × 2 | 1,575.0 | 176.5 | 8.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 200.0 | 9.00× faster |
| linspace: dtype=bool | 8 samples | 3,025.0 | 335.0 | 9.03× faster |
| sum | 3 elements | 874.3 | 96.8 | 9.03× faster |
| roll | 1,024 elements | 3,866.0 | 425.5 | 9.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,735.0 | 190.0 | 9.13× faster |
| 2D vector squared distance | pre-existing rows | 660.2 | 72.1 | 9.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| linspace: endpoint=False | 8 samples | 2,420.0 | 260.0 | 9.31× faster |
| linspace | 1,024 elements | 3,152.3 | 337.5 | 9.34× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,455.0 | 1,440.0 | 9.34× faster |
| linspace: retstep=True | 8 samples | 2,620.0 | 280.0 | 9.36× faster |
| isposinf | 3 elements | 1,044.0 | 111.5 | 9.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 460.0 | 9.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,650.0 | 700.0 | 9.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 110.0 | 9.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 250.0 | 9.60× faster |
| 3D vector distance | pre-existing rows | 1,071.8 | 110.5 | 9.70× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,245.0 | 230.0 | 9.76× faster |
| distance | 3 elements | 1,080.6 | 110.4 | 9.79× faster |
| any | 1,024 elements | 1,612.5 | 162.0 | 9.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.1 | 700.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,620.0 | 460.0 | 10.04× faster |
| 2D vector distance | pre-existing rows | 1,073.9 | 106.9 | 10.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.0 | 330.0 | 10.08× faster |
| linalg.norm | 3 elements | 772.7 | 76.3 | 10.13× faster |
| 3D vector length (norm) | pre-existing rows | 773.9 | 76.4 | 10.13× faster |
| all | 3 elements | 1,055.6 | 102.9 | 10.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| determinant | 3 × 3 | 1,375.9 | 133.4 | 10.31× faster |
| 2D vector length (norm) | pre-existing rows | 772.4 | 74.5 | 10.37× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,780.0 | 170.0 | 10.47× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 165.0 | 10.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 600.0 | 10.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| Output reuse: cumsum | 512 × 3, float64 | 15,470.0 | 1,470.0 | 10.52× faster |
| linalg.det | 3 × 3 | 1,411.8 | 133.2 | 10.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| nansum | 3 elements, finite/NaN | 2,274.0 | 212.5 | 10.70× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,835.0 | 170.0 | 10.79× faster |
| mean | 3 elements | 1,572.0 | 143.5 | 10.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 16,285.0 | 1,480.0 | 11.00× faster |
| random.randint | 3 elements | 2,376.0 | 211.5 | 11.23× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 500.0 | 11.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 300.0 | 11.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,230.0 | 190.0 | 11.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,535.0 | 130.0 | 11.81× faster |
| Output reuse: cumprod | 512 × 3, float64 | 15,630.0 | 1,310.0 | 11.93× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,955.0 | 660.0 | 12.05× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,350.0 | 1,090.0 | 12.25× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 16,330.0 | 1,320.0 | 12.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,250.0 | 500.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,715.0 | 2,100.0 | 12.72× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 15,470.0 | 1,210.0 | 12.79× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,725.0 | 2,090.0 | 12.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| Output reuse: var | 8 × 3, float64 | 5,275.0 | 410.0 | 12.87× faster |
| tile | 3 elements | 1,668.5 | 129.5 | 12.88× faster |
| unique: return counts | 8 elements | 4,760.0 | 365.0 | 13.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,070.0 | 2,050.0 | 13.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,075.0 | 2,050.0 | 13.21× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,800.0 | 890.0 | 13.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,650.0 | 500.0 | 13.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,280.0 | 620.0 | 13.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| normalize | 3 elements | 1,185.3 | 88.2 | 13.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,750.0 | 500.0 | 13.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,450.0 | 400.0 | 13.62× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 140.0 | 13.64× faster |
| argwhere | 3 elements | 1,322.9 | 95.8 | 13.81× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,630.0 | 190.0 | 13.84× faster |
| nanmax | 3 elements, finite/NaN | 1,691.5 | 122.0 | 13.86× faster |
| Output reuse: std | 8 × 3, float64 | 5,580.0 | 400.0 | 13.95× faster |
| 3D vector normalization | pre-existing rows | 1,237.7 | 88.1 | 14.05× faster |
| nanmin | 3 elements, finite/NaN | 1,714.5 | 119.5 | 14.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 400.0 | 14.38× faster |
| 2D vector normalization | pre-existing rows | 1,242.5 | 86.3 | 14.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,000.0 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 400.0 | 15.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,650.0 | 1,960.0 | 15.13× faster |
| Array protocol: contains | 3 int64 elements | 900.2 | 59.4 | 15.15× faster |
| roll | 3 elements | 3,532.5 | 233.0 | 15.16× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,340.0 | 480.0 | 15.29× faster |
| random.seed | seed value | 1,436.5 | 93.0 | 15.45× faster |
| linspace | 3 elements | 2,439.4 | 157.6 | 15.48× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,860.0 | 1,580.0 | 15.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,280.0 | 1,920.0 | 15.77× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,100.0 | 1,590.0 | 15.79× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,530.0 | 1,545.0 | 16.52× faster |
| Arguments: unique equal nan | 8 elements | 4,630.0 | 280.0 | 16.54× faster |
| Arguments: unique options | 8 elements | 8,280.0 | 500.0 | 16.56× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,305.0 | 440.0 | 16.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,780.0 | 1,545.0 | 16.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,505.0 | 150.0 | 16.70× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,540.0 | 325.0 | 17.05× faster |
| Arguments: var correction | 8 × 3, float64 | 5,370.0 | 310.0 | 17.32× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,590.0 | 1,920.0 | 17.49× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,370.0 | 280.0 | 19.18× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 37,945.0 | 1,970.0 | 19.26× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,710.0 | 290.0 | 19.69× faster |
| Arguments: std correction | 8 × 3, float64 | 5,725.0 | 290.0 | 19.74× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,775.0 | 290.0 | 19.91× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 820.0 | 21.99× faster |
| unique | 3 elements | 4,900.0 | 180.3 | 27.18× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,305.0 | 635.0 | 27.25× faster |
| unique | 1,024 elements | 12,296.0 | 422.0 | 29.14× faster |
| std | 3 elements | 4,911.5 | 150.0 | 32.74× faster |
| isclose | 3 elements | 8,065.5 | 245.0 | 32.92× faster |
| unique: axis=0, return counts | 512 × 2 | 138,390.0 | 3,810.0 | 36.32× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,840.0 | 5,250.0 | 36.54× faster |
| unique: axis=0, return index | 8 × 2 | 14,295.0 | 385.0 | 37.13× faster |
| var | 3 elements | 4,561.0 | 121.5 | 37.54× faster |
| unique: axis=0, return counts | 8 × 2 | 16,275.0 | 430.0 | 37.85× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,670.0 | 510.0 | 38.57× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,035.0 | 3,755.0 | 41.29× faster |
| unique: axis=0, return index | 512 × 2 | 151,820.0 | 3,470.0 | 43.75× faster |
| allclose | 3 elements | 9,043.0 | 172.5 | 52.42× faster |
| 3D vector cross product | pre-existing rows | 9,705.5 | 92.6 | 104.81× faster |
| cross | 3 elements | 9,747.5 | 93.0 | 104.81× faster |
| Array protocol: repr | 3 int64 elements | 11,296.0 | 82.0 | 137.76× faster |
| coplanar | 4 points | 12,215.5 | 63.5 | 192.37× faster |
| coplanar | 1,024 points | 753,269.0 | 985.5 | 764.35× faster |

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
