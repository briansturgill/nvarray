# nvarray full benchmark (arm64, windows)

**2026-12-16 09:02 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.98× faster** · Average nvarray vs NumPy: **4.71× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.0 | 51.2 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 198.6 | 192.2 | 1.03× faster |
| Arguments: asarray copy | 512 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 81.4 | 77.0 | 1.06× faster |
| Array method: tolist | 3 elements | 100.1 | 92.7 | 1.08× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,377.5 | 1,229.3 | 1.12× faster |
| Array method: reshape | 1,024 elements | 137.5 | 121.2 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,390.0 | 48,741.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,165.0 | 43,609.5 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,648.5 | 10,007.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 207.6 | 177.1 | 1.17× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 170.0 | 140.5 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: transpose | 3 elements | 173.5 | 139.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 125.0 | 1.24× faster |
| Array method: reshape | 3 elements | 137.4 | 110.4 | 1.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 340.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.3 | 76.2 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,571.0 | 1,230.0 | 1.28× faster |
| Array method: ravel | 3 elements | 97.4 | 75.9 | 1.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,600.0 | 1.31× faster |
| float64 | scalar 3 | 104.5 | 79.0 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 580.0 | 1.33× faster |
| float64 | scalar 1,024 | 105.0 | 78.5 | 1.34× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,075.5 | 37,799.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 82.0 | 1.36× faster |
| zeros | 1,024 elements | 229.6 | 167.9 | 1.37× faster |
| iterable | 1,024 elements | 110.0 | 78.5 | 1.40× faster |
| iterable | 3 elements | 110.5 | 78.5 | 1.41× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,819.5 | 32,550.5 | 1.44× faster |
| nvarray | 1,024 elements | 229.4 | 156.9 | 1.46× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,965.0 | 1.47× faster |
| nvarray | 3 elements | 119.6 | 81.3 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,825.0 | 3,945.0 | 1.48× faster |
| divide | 3 elements | 243.5 | 164.8 | 1.48× faster |
| true divide | 3 elements | 244.1 | 165.2 | 1.48× faster |
| remainder | 3 elements | 269.2 | 181.2 | 1.49× faster |
| integer add | 1,024 elements, int64 | 466.4 | 313.5 | 1.49× faster |
| mod | 3 elements | 270.1 | 181.4 | 1.49× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| zeros | 3 elements | 119.7 | 79.3 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,286.1 | 1,486.0 | 1.54× faster |
| empty | 3 elements | 120.3 | 77.9 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,428.5 | 16,416.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 430.0 | 276.6 | 1.55× faster |
| integer operator.add | 1,024 elements, int64 | 475.9 | 304.8 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| absolute | 1,024 elements | 409.5 | 260.4 | 1.57× faster |
| sqrt | 1,024 elements | 609.9 | 387.5 | 1.57× faster |
| negative | 1,024 elements | 410.0 | 260.2 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| abs | 1,024 elements | 414.7 | 260.4 | 1.59× faster |
| trunc | 3 elements | 259.0 | 162.5 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,906.0 | 2,417.3 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,610.0 | 9,620.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 275.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 275.0 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.0 | 9,600.0 | 1.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,860.0 | 9,670.0 | 1.64× faster |
| integer maximum | 1,024 elements, int64 | 501.8 | 304.8 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 175.0 | 1.66× faster |
| integer add | 3 elements, int64 | 248.8 | 149.5 | 1.66× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| floor divide | 3 elements | 273.3 | 163.7 | 1.67× faster |
| integer minimum | 1,024 elements, int64 | 507.8 | 303.4 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,220.0 | 1,310.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.2 | 263.1 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| integer multiply | 3 elements, int64 | 248.4 | 145.3 | 1.71× faster |
| fabs | 3 elements | 255.0 | 149.0 | 1.71× faster |
| empty | 1,024 elements | 141.6 | 82.7 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,750.0 | 1.71× faster |
| left shift | 3 elements | 249.4 | 145.3 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 454.4 | 264.2 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 750.0 | 1.72× faster |
| logical not | 1,024 elements | 665.7 | 385.8 | 1.73× faster |
| ndim | 3 elements | 159.5 | 92.0 | 1.73× faster |
| ones | 1,024 elements | 714.6 | 411.9 | 1.73× faster |
| integer greater equal | 1,024 elements, int64 | 427.9 | 246.6 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| ndim | 1,024 elements | 160.0 | 92.0 | 1.74× faster |
| frombuffer.writable | 3 elements | 157.0 | 90.0 | 1.74× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 870.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 280.0 | 1.75× faster |
| integer subtract | 3 elements, int64 | 250.8 | 143.3 | 1.75× faster |
| integer equal | 1,024 elements, int64 | 429.1 | 245.0 | 1.75× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,340.0 | 765.0 | 1.75× faster |
| right shift | 3 elements | 247.9 | 141.5 | 1.75× faster |
| array | 3 elements | 220.4 | 125.4 | 1.76× faster |
| integer less | 1,024 elements, int64 | 432.6 | 246.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 5,260.0 | 1.76× faster |
| empty like | 3 elements | 206.0 | 116.5 | 1.77× faster |
| add | 1,024 elements | 476.4 | 268.9 | 1.77× faster |
| integer greater | 1,024 elements, int64 | 434.1 | 244.9 | 1.77× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 1,996.0 | 1,124.0 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| 3D vector component-wise division | pre-existing rows | 256.1 | 143.8 | 1.78× faster |
| integer floor divide | 3 elements, int64 | 248.8 | 139.6 | 1.78× faster |
| integer subtract | 1,024 elements, int64 | 471.7 | 264.0 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,575.0 | 2,560.0 | 1.79× faster |
| isinf | 1,024 elements | 418.5 | 233.5 | 1.79× faster |
| frombuffer.writable | 1,024 elements | 161.5 | 90.0 | 1.79× faster |
| integer pow | 3 elements, int64 | 249.3 | 138.7 | 1.80× faster |
| integer power | 3 elements, int64 | 247.8 | 137.7 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 499.9 | 1.80× faster |
| bitwise xor | 1,024 elements | 463.9 | 257.3 | 1.80× faster |
| floor divide | 1,024 elements | 7,497.8 | 4,158.5 | 1.80× faster |
| fromiter | 3 elements | 382.5 | 211.5 | 1.81× faster |
| bitwise or | 1,024 elements | 462.7 | 255.7 | 1.81× faster |
| multiply | 1,024 elements | 478.3 | 263.4 | 1.82× faster |
| arcsinh | 3 elements | 269.0 | 148.0 | 1.82× faster |
| size | 1,024 elements | 184.0 | 101.0 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: exp | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| trunc | 1,024 elements | 443.0 | 242.5 | 1.83× faster |
| bitwise and | 1,024 elements | 469.6 | 256.8 | 1.83× faster |
| subtract | 1,024 elements | 480.0 | 262.0 | 1.83× faster |
| in-place floor divide | 1,024 elements | 1,650.0 | 900.0 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 490.0 | 1.84× faster |
| Array method: prod | 1,024 elements | 1,690.0 | 920.0 | 1.84× faster |
| size | 3 elements | 185.0 | 100.5 | 1.84× faster |
| bitwise and | 3 elements | 248.8 | 135.1 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| copysign | 1,024 elements | 716.0 | 388.5 | 1.84× faster |
| bitwise or | 3 elements | 249.8 | 135.5 | 1.84× faster |
| expm1 | 3 elements | 251.0 | 136.0 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| bitwise xor | 3 elements | 250.1 | 135.2 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Array method: copy | 3 elements | 162.9 | 87.6 | 1.86× faster |
| isnan | 1,024 elements | 430.5 | 231.5 | 1.86× faster |
| arcsin | 3 elements | 261.5 | 140.5 | 1.86× faster |
| square | 3 elements | 265.5 | 142.5 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,300.0 | 1.87× faster |
| Output reuse: log1p | 8 × 3, float64 | 355.0 | 190.0 | 1.87× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,310.0 | 4,960.0 | 1.88× faster |
| 2D vector component-wise division | pre-existing rows | 265.3 | 141.3 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,250.0 | 3,860.0 | 1.88× faster |
| arctan | 3 elements | 263.0 | 140.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| sinh | 3 elements | 267.5 | 142.0 | 1.88× faster |
| Output reuse: power | 512 × 3, float64 | 10,155.0 | 5,390.0 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 472.0 | 250.5 | 1.88× faster |
| divide | 1,024 elements | 478.7 | 253.0 | 1.89× faster |
| Array method: flatten | 3 elements | 166.3 | 87.8 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,751.5 | 924.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Array method: copy | 1,024 elements | 333.3 | 175.1 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer remainder | 3 elements, int64 | 251.9 | 131.9 | 1.91× faster |
| true divide | 1,024 elements | 481.1 | 251.9 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,950.0 | 5,200.0 | 1.91× faster |
| integer mod | 3 elements, int64 | 252.7 | 131.9 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer equal | 3 elements, int64 | 249.4 | 130.1 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 476.4 | 248.4 | 1.92× faster |
| rint | 3 elements | 257.0 | 134.0 | 1.92× faster |
| log1p | 3 elements | 267.0 | 139.0 | 1.92× faster |
| logical xor | 3 elements | 252.9 | 131.6 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| integer operator.equal | 1,024 elements, int64 | 444.6 | 231.1 | 1.92× faster |
| integer greater equal | 3 elements, int64 | 252.4 | 131.1 | 1.93× faster |
| divmod | 1,024 elements | 7,826.6 | 4,061.4 | 1.93× faster |
| log2 | 3 elements | 251.5 | 130.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| integer operator.less | 1,024 elements, int64 | 449.6 | 232.8 | 1.93× faster |
| Array method: flatten | 1,024 elements | 339.5 | 175.7 | 1.93× faster |
| isscalar | 3 elements | 432.0 | 223.5 | 1.93× faster |
| integer less | 3 elements, int64 | 250.9 | 129.8 | 1.93× faster |
| integer less equal | 3 elements, int64 | 251.1 | 129.9 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| frombuffer | 3 elements | 166.5 | 86.0 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 470.0 | 1.94× faster |
| radians | 3 elements | 227.4 | 117.4 | 1.94× faster |
| full | 1,024 elements | 681.0 | 351.5 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| integer operator.greater | 1,024 elements, int64 | 448.0 | 231.2 | 1.94× faster |
| log | 3 elements | 251.0 | 129.5 | 1.94× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 510.0 | 1.94× faster |
| frombuffer | 1,024 elements | 167.0 | 86.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,300.0 | 1.94× faster |
| isscalar | 1,024 elements | 435.5 | 224.0 | 1.94× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 780.0 | 1.95× faster |
| equal | 3 elements | 255.1 | 130.8 | 1.95× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.2 | 231.7 | 1.95× faster |
| deg2rad | 3 elements | 229.2 | 117.4 | 1.95× faster |
| integer not equal | 3 elements, int64 | 254.2 | 130.0 | 1.96× faster |
| integer greater | 3 elements, int64 | 253.9 | 129.8 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| less | 3 elements | 255.6 | 130.5 | 1.96× faster |
| operator.xor | 1,024 elements | 477.1 | 243.3 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,200.0 | 1.96× faster |
| operator.divmod | 3 elements | 557.0 | 283.9 | 1.96× faster |
| greater equal | 3 elements | 258.1 | 131.3 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| less equal | 3 elements | 257.4 | 130.8 | 1.97× faster |
| right shift | 1,024 elements | 513.5 | 260.9 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,650.0 | 4,900.0 | 1.97× faster |
| integer operator.add | 3 elements, int64 | 260.5 | 132.2 | 1.97× faster |
| round.decimals | 3 elements | 1,442.5 | 731.5 | 1.97× faster |
| Array method: astype | 3 elements | 204.5 | 103.5 | 1.98× faster |
| logical and | 1,024 elements | 1,001.0 | 506.6 | 1.98× faster |
| not equal | 3 elements | 257.1 | 130.1 | 1.98× faster |
| arctan2 | 3 elements | 268.5 | 135.7 | 1.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,900.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 759.2 | 383.3 | 1.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,823.5 | 920.5 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 479.6 | 241.5 | 1.99× faster |
| greater | 3 elements | 258.5 | 130.1 | 1.99× faster |
| rad2deg | 3 elements | 228.1 | 114.8 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 479.5 | 241.0 | 1.99× faster |
| logical or | 3 elements | 259.3 | 130.2 | 1.99× faster |
| degrees | 3 elements | 228.3 | 114.6 | 1.99× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 150.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 230.0 | 2.00× faster |
| exp | 3 elements | 263.0 | 131.5 | 2.00× faster |
| maximum | 1,024 elements | 493.4 | 245.9 | 2.01× faster |
| minimum | 1,024 elements | 494.7 | 245.9 | 2.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,050.0 | 3,000.0 | 2.02× faster |
| square | 1,024 elements | 448.0 | 221.5 | 2.02× faster |
| operator.left shift | 3 elements | 259.1 | 127.8 | 2.03× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,600.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,184.5 | 1,566.5 | 2.03× faster |
| integer operator.multiply | 3 elements, int64 | 260.6 | 128.0 | 2.04× faster |
| around.decimals | 3 elements | 1,459.0 | 713.5 | 2.04× faster |
| isfinite | 1,024 elements | 417.5 | 204.0 | 2.05× faster |
| left shift | 1,024 elements | 498.7 | 243.5 | 2.05× faster |
| fmin | 1,024 elements | 528.5 | 258.0 | 2.05× faster |
| rint | 1,024 elements | 440.5 | 215.0 | 2.05× faster |
| integer operator.subtract | 3 elements, int64 | 262.3 | 127.7 | 2.05× faster |
| fmax | 1,024 elements | 531.5 | 258.5 | 2.06× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 520.0 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 150.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,960.0 | 940.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: vecdot | 8 × 3, float64 | 565.0 | 270.0 | 2.09× faster |
| operator.right shift | 1,024 elements | 528.6 | 252.5 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,600.0 | 2.09× faster |
| operator.right shift | 3 elements | 261.6 | 124.9 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,599.9 | 4,100.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 5,500.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,550.0 | 2.10× faster |
| integer operator.multiply | 1,024 elements, int64 | 770.1 | 366.1 | 2.10× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,010.0 | 480.0 | 2.10× faster |
| full like | 1,024 elements | 825.0 | 391.5 | 2.11× faster |
| operator.floordiv | 3 elements | 262.3 | 124.4 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 450.0 | 2.11× faster |
| shape | 3 elements | 166.0 | 78.5 | 2.11× faster |
| integer maximum | 3 elements, int64 | 249.6 | 118.0 | 2.12× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,030.0 | 2.12× faster |
| fmin.different | 1,024 elements | 496.5 | 234.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 260.4 | 122.6 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| logical and | 3 elements | 256.7 | 120.7 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,300.0 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,795.0 | 5,990.0 | 2.14× faster |
| isinf | 3 elements | 254.5 | 119.0 | 2.14× faster |
| integer divmod | 3 elements, int64 | 572.3 | 267.4 | 2.14× faster |
| signbit | 1,024 elements | 403.5 | 188.5 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,525.0 | 5,850.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| hypot | 3 elements | 251.4 | 117.1 | 2.15× faster |
| integer minimum | 3 elements, int64 | 247.9 | 115.4 | 2.15× faster |
| operator.xor | 3 elements | 261.3 | 121.4 | 2.15× faster |
| tan | 1,024 elements | 3,701.2 | 1,718.9 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 580.0 | 2.16× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| shape | 1,024 elements | 168.5 | 78.0 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,940.0 | 1,360.0 | 2.16× faster |
| expm1 | 1,024 elements | 2,965.0 | 1,371.5 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 3,900.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 150.0 | 2.17× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| arccos | 3 elements | 236.1 | 108.9 | 2.17× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Array method: max | 1,024 elements | 488.0 | 224.4 | 2.17× faster |
| operator.left shift | 1,024 elements | 508.8 | 233.7 | 2.18× faster |
| result type | 3 elements | 143.7 | 66.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,400.0 | 2.18× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.0 | 119.7 | 2.18× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 110.0 | 2.18× faster |
| Output reuse: exp | 512 × 3, float64 | 3,255.0 | 1,490.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,750.0 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.0 | 119.2 | 2.19× faster |
| result type | 1,024 elements | 143.9 | 65.7 | 2.19× faster |
| Array method: min | 1,024 elements | 495.0 | 225.8 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,600.1 | 3,000.0 | 2.20× faster |
| isnan | 3 elements | 254.5 | 115.5 | 2.20× faster |
| ones like | 1,024 elements | 969.0 | 439.5 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| integer negative | 1,024 elements, int64 | 404.8 | 183.1 | 2.21× faster |
| integer absolute | 1,024 elements, int64 | 413.4 | 186.9 | 2.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.5 | 108.2 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 140.0 | 2.21× faster |
| integer abs | 1,024 elements, int64 | 413.9 | 186.8 | 2.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 870.0 | 2.22× faster |
| isfinite | 3 elements | 257.5 | 116.0 | 2.22× faster |
| exp | 1,024 elements | 2,335.0 | 1,051.5 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,155.0 | 520.0 | 2.22× faster |
| copysign | 3 elements | 281.5 | 126.5 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 108.0 | 2.23× faster |
| fmin | 3 elements | 277.5 | 124.5 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 263.2 | 118.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| tan | 3 elements | 236.0 | 105.7 | 2.23× faster |
| sin | 3 elements | 236.3 | 105.8 | 2.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,900.0 | 2.24× faster |
| minimum | 3 elements | 258.6 | 115.2 | 2.24× faster |
| not equal | 1,024 elements | 583.8 | 259.9 | 2.25× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,430.0 | 1,970.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| where(condition): 1d | 8 elements | 270.0 | 120.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 399.9 | 2.25× faster |
| bitwise not | 1,024 elements | 411.4 | 182.4 | 2.26× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 745.0 | 330.0 | 2.26× faster |
| arctan | 1,024 elements | 3,575.5 | 1,582.5 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 409.2 | 181.1 | 2.26× faster |
| copy | 1,024 elements | 504.0 | 223.0 | 2.26× faster |
| bitwise invert | 3 elements | 228.5 | 101.1 | 2.26× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 190.0 | 2.26× faster |
| cos | 3 elements | 232.3 | 102.6 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 4,100.0 | 2.27× faster |
| bitwise not | 3 elements | 229.4 | 101.1 | 2.27× faster |
| invert | 1,024 elements | 414.0 | 182.4 | 2.27× faster |
| integer negative | 3 elements, int64 | 229.2 | 100.9 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 440.0 | 2.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 110.0 | 2.27× faster |
| log10 | 3 elements | 310.5 | 136.5 | 2.27× faster |
| ceil | 1,024 elements | 408.2 | 179.4 | 2.28× faster |
| bitwise invert | 1,024 elements | 414.8 | 182.3 | 2.28× faster |
| floor | 1,024 elements | 407.7 | 179.0 | 2.28× faster |
| maximum | 3 elements | 263.9 | 115.7 | 2.28× faster |
| invert | 3 elements | 230.8 | 101.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 265.7 | 116.2 | 2.29× faster |
| integer absolute | 3 elements, int64 | 228.9 | 100.1 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 265.4 | 115.8 | 2.29× faster |
| integer abs | 3 elements, int64 | 229.2 | 100.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 265.6 | 115.8 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 264.7 | 115.4 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| signbit | 3 elements | 259.5 | 113.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| concatenate | 3 elements | 423.0 | 183.5 | 2.31× faster |
| cos | 1,024 elements | 2,829.2 | 1,226.9 | 2.31× faster |
| count nonzero | 3 elements | 218.0 | 94.5 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 267.5 | 115.9 | 2.31× faster |
| Arguments: interp period | 512 elements | 10,810.0 | 4,680.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| Output reuse: isnan | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| Output reuse: isinf | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| bool | scalar 3 | 178.5 | 77.0 | 2.32× faster |
| concatenate | 1,024 elements | 861.5 | 371.5 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 268.5 | 115.7 | 2.32× faster |
| fmax | 3 elements | 288.5 | 124.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 299.9 | 2.33× faster |
| linspace: retstep=True | 512 samples | 3,035.0 | 1,300.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,600.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 4,300.0 | 2.35× faster |
| copy | 3 elements | 311.5 | 132.5 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,050.0 | 6,400.0 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,250.0 | 5,200.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,500.0 | 2.37× faster |
| bool | scalar 1,024 | 182.5 | 77.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 4,800.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 799.9 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 6,500.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 6,500.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 6,350.0 | 2.38× faster |
| sign | 3 elements | 235.7 | 99.1 | 2.38× faster |
| around.decimals | 1,024 elements | 2,070.5 | 870.5 | 2.38× faster |
| integer operator.negative | 1,024 elements, int64 | 417.8 | 175.6 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,050.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,535.0 | 5,250.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,850.0 | 2.39× faster |
| indices | 32 × 32 | 2,353.5 | 984.0 | 2.39× faster |
| Array method: all | 1,024 elements | 1,129.0 | 471.5 | 2.39× faster |
| integer operator.absolute | 1,024 elements, int64 | 430.5 | 179.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 250.0 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 250.0 | 2.40× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 600.0 | 250.0 | 2.40× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 150.0 | 2.40× faster |
| round.decimals | 1,024 elements | 2,133.0 | 886.0 | 2.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,650.0 | 2.41× faster |
| arccos | 1,024 elements | 4,257.7 | 1,767.3 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,550.0 | 2,300.0 | 2.41× faster |
| equal | 1,024 elements | 583.3 | 241.6 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,800.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| prod | 1,024 elements | 2,157.0 | 892.0 | 2.42× faster |
| less equal | 1,024 elements | 584.1 | 241.3 | 2.42× faster |
| integer positive | 3 elements, int64 | 231.4 | 95.5 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,950.0 | 4,100.0 | 2.43× faster |
| greater equal | 1,024 elements | 588.4 | 242.4 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,300.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,200.0 | 2.43× faster |
| less | 1,024 elements | 583.5 | 240.1 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 423.0 | 173.9 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,660.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| greater | 1,024 elements | 588.0 | 241.4 | 2.44× faster |
| positive | 3 elements | 232.2 | 95.3 | 2.44× faster |
| linspace: dtype=bool | 512 samples | 3,705.0 | 1,520.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| arange | 1,024 elements | 443.9 | 181.7 | 2.44× faster |
| arcsin | 1,024 elements | 4,215.5 | 1,725.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,300.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| operator.divmod | 1,024 elements | 1,903.7 | 778.2 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| pow | 1,024 elements | 6,817.7 | 2,777.3 | 2.45× faster |
| power | 1,024 elements | 6,825.2 | 2,773.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| Arguments: index range | 512 × 3, float64 | 17,165.0 | 6,970.0 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,270.0 | 920.0 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,500.0 | 2.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| sqrt | 3 elements | 226.4 | 91.1 | 2.49× faster |
| unravel index | 3 elements | 498.5 | 200.5 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 234.3 | 94.1 | 2.49× faster |
| abs | 3 elements | 234.9 | 94.3 | 2.49× faster |
| reshape | 1,024 elements | 451.0 | 181.0 | 2.49× faster |
| isclose | 1,024 elements | 10,658.5 | 4,276.5 | 2.49× faster |
| absolute | 3 elements | 235.1 | 94.3 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 799.9 | 2.50× faster |
| integer operator.invert | 1,024 elements, int64 | 427.4 | 170.8 | 2.50× faster |
| integer divmod | 1,024 elements, int64 | 1,907.5 | 761.7 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 155.0 | 2.52× faster |
| 2D vector absolute value | pre-existing rows | 234.8 | 93.3 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,450.0 | 2.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 405.0 | 2.52× faster |
| where | 1,024 elements | 1,102.2 | 437.2 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| transpose | 16 × 64 | 278.0 | 110.0 | 2.53× faster |
| power | 3 elements | 268.7 | 106.3 | 2.53× faster |
| pow | 3 elements | 268.9 | 106.2 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,550.0 | 2.54× faster |
| mod | 1,024 elements | 7,519.5 | 2,965.6 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| atleast 1d | 3 elements | 225.5 | 88.5 | 2.55× faster |
| remainder | 1,024 elements | 7,520.5 | 2,947.2 | 2.55× faster |
| normalize | 1,024 elements | 1,881.8 | 735.9 | 2.56× faster |
| column stack | 1,024 elements | 2,228.0 | 870.0 | 2.56× faster |
| negative | 3 elements | 233.8 | 91.1 | 2.57× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 565.0 | 220.0 | 2.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| transpose | 1 × 3 | 282.0 | 109.5 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 990.0 | 2.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| bincount | 3 elements | 271.0 | 105.0 | 2.58× faster |
| atleast 1d | 1,024 elements | 228.5 | 88.5 | 2.58× faster |
| fmin.different | 3 elements | 257.0 | 99.5 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| add | 3 elements | 250.3 | 96.8 | 2.59× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,080.0 | 1,190.0 | 2.59× faster |
| linspace: dtype=int64 | 512 samples | 4,030.0 | 1,555.0 | 2.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,220.0 | 1,240.0 | 2.60× faster |
| intp | scalar 3 | 200.0 | 77.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 250.0 | 2.60× faster |
| integer power | 1,024 elements, int64 | 1,292.0 | 496.4 | 2.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 665.0 | 255.0 | 2.61× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| Array method: prod | 3 elements | 440.0 | 168.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,520.0 | 1,720.0 | 2.63× faster |
| integer operator.invert | 3 elements, int64 | 243.6 | 92.3 | 2.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 250.0 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 326.5 | 123.5 | 2.64× faster |
| integer operator.negative | 3 elements, int64 | 244.5 | 92.4 | 2.65× faster |
| intp | scalar 1,024 | 202.5 | 76.5 | 2.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 955.0 | 360.0 | 2.65× faster |
| integer pow | 1,024 elements, int64 | 1,290.5 | 485.6 | 2.66× faster |
| integer operator.absolute | 3 elements, int64 | 243.0 | 91.4 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 600.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 600.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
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
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| ceil | 3 elements | 230.2 | 86.3 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 306.5 | 114.5 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| reshape | 3 elements | 454.5 | 169.5 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| frombuffer.offset | 3 elements | 331.5 | 123.5 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,450.0 | 2.69× faster |
| sinh | 1,024 elements | 4,922.0 | 1,826.5 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| integer floor divide | 1,024 elements, int64 | 1,389.6 | 515.0 | 2.70× faster |
| floor | 3 elements | 232.1 | 86.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 360.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: copysign | 8 × 3, float64 | 380.0 | 140.0 | 2.71× faster |
| subtract | 3 elements | 248.6 | 91.2 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,400.0 | 2.73× faster |
| logical not | 3 elements | 235.0 | 86.1 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| nonzero | 3 elements | 389.5 | 142.5 | 2.73× faster |
| Array method: max | 3 elements | 378.1 | 138.1 | 2.74× faster |
| multiply | 3 elements | 249.3 | 90.8 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 5,700.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| integer remainder | 1,024 elements, int64 | 1,397.5 | 506.4 | 2.76× faster |
| integer operator.power | 1,024 elements, int64 | 1,305.8 | 473.1 | 2.76× faster |
| arange | 3 elements | 260.8 | 94.4 | 2.76× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| integer mod | 1,024 elements, int64 | 1,394.6 | 502.7 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Array method: min | 3 elements | 386.6 | 139.1 | 2.78× faster |
| 3D vector unary plus | pre-existing rows | 245.0 | 88.1 | 2.78× faster |
| allclose | 1,024 elements | 11,699.5 | 4,205.0 | 2.78× faster |
| Array method: sum | 1,024 elements | 571.0 | 205.1 | 2.78× faster |
| 2D vector unary plus | pre-existing rows | 245.1 | 88.0 | 2.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| sign | 1,024 elements | 942.0 | 337.7 | 2.79× faster |
| operator.floordiv | 1,024 elements | 1,412.6 | 506.0 | 2.79× faster |
| integer operator.positive | 3 elements, int64 | 244.3 | 87.3 | 2.80× faster |
| int64 | scalar 3 | 208.5 | 74.5 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,050.0 | 2.80× faster |
| int64 | scalar 1,024 | 210.0 | 75.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 5,600.0 | 2.80× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,050.0 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.3 | 179.8 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,000.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 5,600.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: var | 512 × 3, float64 | 13,090.0 | 4,630.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.1 | 2,400.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,450.0 | 5,450.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,150.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D vector addition | indexed row, tuple as right operand | 516.3 | 180.6 | 2.86× faster |
| empty like | 1,024 elements | 329.0 | 115.0 | 2.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.5 | 180.1 | 2.86× faster |
| unravel index | 1,024 elements | 1,957.0 | 683.5 | 2.86× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 524.4 | 182.8 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 4,900.0 | 2.88× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,406.5 | 488.4 | 2.88× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 3,100.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,500.0 | 2.89× faster |
| log2 | 1,024 elements | 3,113.0 | 1,076.5 | 2.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.9 | 175.9 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,400.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| fliplr | 3 elements | 264.0 | 91.0 | 2.90× faster |
| log | 1,024 elements | 3,129.5 | 1,077.0 | 2.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.3 | 182.2 | 2.91× faster |
| diag | 32 elements | 972.5 | 334.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.1 | 174.8 | 2.92× faster |
| matmul | 1,024 elements | 910.2 | 311.5 | 2.92× faster |
| outer | 1,024 elements | 7,194.5 | 2,460.0 | 2.92× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.9 | 182.2 | 2.92× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 810.0 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,530.0 | 2.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.3 | 174.6 | 2.93× faster |
| atleast 2d | 3 elements | 396.0 | 135.0 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 800.0 | 2.94× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.8 | 172.1 | 2.94× faster |
| fliplr | 1,024 elements | 267.5 | 91.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| atleast 2d | 1,024 elements | 398.0 | 135.0 | 2.95× faster |
| divmod | 3 elements | 590.9 | 200.4 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,950.0 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,240.0 | 4,490.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,530.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| linalg.norm | 1,024 elements | 1,205.2 | 407.9 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,155.0 | 4,450.0 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,290.0 | 4,490.0 | 2.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| log1p | 1,024 elements | 4,852.0 | 1,635.5 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 4,400.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| where(condition): 2d | 512 × 2 | 4,485.0 | 1,505.0 | 2.98× faster |
| diagonal | 32 × 32 | 459.5 | 154.0 | 2.98× faster |
| array equiv | 3 elements | 1,073.0 | 359.0 | 2.99× faster |
| clip | 1,024 elements | 1,909.8 | 637.2 | 3.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 599.9 | 200.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 410.0 | 3.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| 3D vector negation | pre-existing rows | 253.8 | 84.3 | 3.01× faster |
| arctan2 | 1,024 elements | 8,658.6 | 2,870.9 | 3.02× faster |
| flip | 3 elements | 344.0 | 114.0 | 3.02× faster |
| 2D vector negation | pre-existing rows | 252.6 | 83.5 | 3.03× faster |
| 3D vector addition | pre-existing rows | 261.4 | 86.4 | 3.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,900.0 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,030.0 | 1,330.0 | 3.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,050.0 | 4,300.0 | 3.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 4,250.0 | 3.04× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 140.0 | 3.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.7 | 177.3 | 3.04× faster |
| Output reuse: not equal | 8 × 3, float64 | 395.0 | 130.0 | 3.04× faster |
| flip | 1,024 elements | 345.0 | 113.5 | 3.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.4 | 177.1 | 3.04× faster |
| sort | 1,024 elements, non-monotonic, repeated | 12,000.0 | 3,947.0 | 3.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.1 | 176.9 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 4,300.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,610.0 | 4,465.0 | 3.05× faster |
| logical or | 1,024 elements | 1,002.0 | 328.7 | 3.05× faster |
| diagonal | 1 × 3 | 468.0 | 153.5 | 3.05× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.0 | 400.0 | 3.05× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 531.1 | 174.1 | 3.05× faster |
| Array method: astype | 1,024 elements | 633.3 | 207.6 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| squeeze | 1 × 3 | 249.5 | 81.5 | 3.06× faster |
| array equal | 3 elements | 918.5 | 299.5 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| squared distance | 1,024 elements | 1,340.0 | 435.3 | 3.08× faster |
| 2D vector addition | pre-existing rows | 261.7 | 85.0 | 3.08× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 522.8 | 169.2 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,050.0 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 4,200.0 | 3.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,610.0 | 520.0 | 3.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,100.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Array method: any | 3 elements | 740.5 | 238.5 | 3.10× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.0 | 220.0 | 3.11× faster |
| vstack | 1,024 elements | 1,898.0 | 609.5 | 3.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,550.0 | 4,350.0 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 537.9 | 172.3 | 3.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 720.0 | 3.12× faster |
| random.rand | 1,024 elements | 3,922.0 | 1,254.0 | 3.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 416.0 | 133.0 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 740.0 | 3.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,250.0 | 3.13× faster |
| logical xor | 1,024 elements | 911.8 | 290.9 | 3.13× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 785.0 | 250.0 | 3.14× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 710.0 | 3.15× faster |
| 3D vector subtraction | pre-existing rows | 260.4 | 82.5 | 3.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,800.0 | 570.0 | 3.16× faster |
| array equal | 1,024 elements | 1,297.0 | 410.5 | 3.16× faster |
| sort | 3 elements, non-monotonic | 583.5 | 184.5 | 3.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,190.0 | 690.0 | 3.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,645.0 | 1,460.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| integer true divide | 1,024 elements, int64 | 1,682.3 | 528.6 | 3.18× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 270.0 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,740.0 | 4,310.0 | 3.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 4,200.0 | 3.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 4,200.0 | 3.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 570.0 | 3.19× faster |
| diag | 3 elements | 736.0 | 230.5 | 3.19× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,195.0 | 3.20× faster |
| integer divide | 1,024 elements, int64 | 1,687.8 | 527.5 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 499.9 | 3.20× faster |
| 2D vector subtraction | pre-existing rows | 261.0 | 81.4 | 3.21× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.1 | 81.6 | 3.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 4,200.0 | 3.21× faster |
| 2D vector addition | existing row, tuple as right operand | 430.2 | 133.8 | 3.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,200.0 | 4,100.0 | 3.22× faster |
| 3D vector subtraction | existing row, tuple as right operand | 436.2 | 135.4 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,890.0 | 4,310.0 | 3.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 425.3 | 131.8 | 3.23× faster |
| random.rand | 3 elements | 397.0 | 123.0 | 3.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 421.7 | 130.6 | 3.23× faster |
| eye | 32 × 32 | 1,030.5 | 319.0 | 3.23× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| determinant | 32 × 32 | 6,356.3 | 1,966.0 | 3.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,940.0 | 4,310.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| array equiv | 1,024 elements | 1,518.0 | 468.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,850.0 | 1,800.0 | 3.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,600.0 | 800.0 | 3.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 800.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 650.0 | 200.0 | 3.25× faster |
| linalg.det | 32 × 32 | 6,443.3 | 1,981.2 | 3.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.3 | 80.0 | 3.25× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 470.0 | 3.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 423.8 | 129.9 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 6,200.0 | 3.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 330.0 | 3.27× faster |
| random.uniform | 1,024 elements | 4,552.0 | 1,390.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,340.0 | 3.29× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 480.0 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D vector addition | existing row, tuple as left operand | 423.4 | 128.6 | 3.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 440.9 | 133.8 | 3.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 4,000.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 190.0 | 3.32× faster |
| 3D vector addition | existing row, tuple as right operand | 449.3 | 135.4 | 3.32× faster |
| column stack | 3 elements | 1,283.5 | 386.5 | 3.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.5 | 126.0 | 3.32× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 700.0 | 3.33× faster |
| fromiter | 1,024 elements | 13,608.0 | 4,087.5 | 3.33× faster |
| matmul | 3 elements | 473.5 | 142.2 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 441.0 | 132.2 | 3.34× faster |
| count nonzero | 1,024 elements | 588.5 | 176.0 | 3.34× faster |
| trace | 32 × 32 | 719.5 | 215.0 | 3.35× faster |
| operator.matmul | 1,024 elements | 932.0 | 278.0 | 3.35× faster |
| Arguments: take clip | 8 × 3, float64 | 705.0 | 210.0 | 3.36× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.0 | 2,100.0 | 3.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 418.0 | 124.5 | 3.36× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 5,950.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| integer divide | 3 elements, int64 | 537.4 | 159.6 | 3.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 3,800.0 | 3.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 3,800.0 | 3.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,708.1 | 507.0 | 3.37× faster |
| 3D vector addition | existing row, tuple as left operand | 438.2 | 130.0 | 3.37× faster |
| dot | 1,024 elements | 809.9 | 240.2 | 3.37× faster |
| integer true divide | 3 elements, int64 | 538.5 | 159.7 | 3.37× faster |
| cumprod | 1,024 elements | 4,269.1 | 1,265.9 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.0 | 280.0 | 3.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.9 | 131.9 | 3.39× faster |
| repeat | 1,024 elements | 1,726.0 | 508.5 | 3.39× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| eye | 2 × 2 | 738.0 | 215.5 | 3.42× faster |
| vstack | 3 elements | 1,380.5 | 402.5 | 3.43× faster |
| inner | 1,024 elements | 942.5 | 274.5 | 3.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,750.0 | 800.0 | 3.44× faster |
| Arguments: unique equal nan | 512 elements | 7,745.0 | 2,250.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,150.0 | 1,200.0 | 3.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 540.0 | 3.46× faster |
| vecdot | 3 elements | 440.0 | 127.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 750.0 | 3.47× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.1 | 126.7 | 3.47× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 480.0 | 3.48× faster |
| diff | 1,024 elements | 1,509.0 | 433.0 | 3.48× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,255.0 | 360.0 | 3.49× faster |
| positive | 1,024 elements | 629.5 | 180.5 | 3.49× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 445.3 | 127.5 | 3.49× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,615.0 | 1,320.0 | 3.50× faster |
| Output reuse: mean | 512 × 3, float64 | 5,280.0 | 1,510.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 699.9 | 200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| sin | 1,024 elements | 4,095.4 | 1,162.1 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,200.0 | 3.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 130.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| trace | 1 × 3 | 694.0 | 195.5 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,600.0 | 3.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,925.0 | 1,100.0 | 3.57× faster |
| all | 1,024 elements | 1,547.5 | 433.4 | 3.57× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 355.0 | 3.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,600.0 | 3.59× faster |
| diff | 3 elements | 1,272.5 | 353.5 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 250.0 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 250.0 | 3.60× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 125.0 | 3.60× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 125.0 | 3.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,550.0 | 3.61× faster |
| Output reuse: prod | 512 × 3, float64 | 3,830.0 | 1,060.0 | 3.61× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,850.0 | 3,000.0 | 3.62× faster |
| meshgrid | two 32-element vectors | 6,970.0 | 1,923.5 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,700.0 | 2,950.0 | 3.63× faster |
| stack | 1,024 elements | 1,826.9 | 503.0 | 3.63× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.0 | 71.0 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| in-place left shift | 3 elements | 550.0 | 150.0 | 3.67× faster |
| ravel multi index | 3 elements | 634.0 | 172.5 | 3.68× faster |
| cross | 1,024 × 3 | 16,723.0 | 4,547.6 | 3.68× faster |
| arcsinh | 1,024 elements | 6,715.0 | 1,826.0 | 3.68× faster |
| squared length | 1,024 elements | 850.6 | 231.1 | 3.68× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 470.0 | 3.68× faster |
| Array protocol: iter | 1,024 int64 elements | 19,280.0 | 5,229.9 | 3.69× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 1,300.0 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,602.0 | 5,303.2 | 3.70× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,650.0 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 240.0 | 3.71× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,600.0 | 970.0 | 3.71× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 441.2 | 118.8 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 2,500.0 | 3.72× faster |
| isneginf | 1,024 elements | 1,289.0 | 346.5 | 3.72× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 750.0 | 3.73× faster |
| take | 3 elements | 625.0 | 167.0 | 3.74× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.3 | 360.9 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| rollaxis | 1 × 3 | 507.5 | 135.0 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,950.0 | 1,050.0 | 3.76× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 340.0 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,500.0 | 1,460.0 | 3.77× faster |
| distance | 1,024 elements | 1,784.4 | 473.5 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 899.9 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 392.5 | 103.1 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| rollaxis | 16 × 64 | 517.0 | 135.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,375.0 | 1,660.0 | 3.84× faster |
| integer operator.matmul | 3 elements, int64 | 471.0 | 122.6 | 3.84× faster |
| Output reuse: argmin | 8 × 3, float64 | 655.0 | 170.0 | 3.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,100.0 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,675.0 | 1,210.0 | 3.86× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 955.0 | 3.86× faster |
| integer operator.true divide | 3 elements, int64 | 549.2 | 142.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 799.9 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,330.0 | 340.0 | 3.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 900.0 | 3.94× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,105.0 | 280.0 | 3.95× faster |
| broadcast arrays | 1,024 elements | 825.5 | 209.0 | 3.95× faster |
| interp.unordered | 1,024 elements | 44,063.5 | 11,151.5 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| broadcast arrays | 3 elements | 829.0 | 209.0 | 3.97× faster |
| identity | 32 × 32 | 1,365.5 | 342.5 | 3.99× faster |
| argmax | 1,024 elements | 1,209.5 | 302.5 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 799.9 | 200.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 950.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,605.0 | 400.0 | 4.01× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 410.0 | 4.02× faster |
| rad2deg | 1,024 elements | 1,198.8 | 296.5 | 4.04× faster |
| degrees | 1,024 elements | 1,199.1 | 296.5 | 4.04× faster |
| unique: return index | 512 elements | 13,190.0 | 3,260.0 | 4.05× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 850.0 | 210.0 | 4.05× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| interp.unordered | 3 elements | 640.5 | 158.0 | 4.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,565.0 | 385.0 | 4.06× faster |
| moveaxis | 1 × 3 | 1,699.5 | 418.0 | 4.07× faster |
| moveaxis | 16 × 64 | 1,707.0 | 419.0 | 4.07× faster |
| flatnonzero | 3 elements | 766.5 | 188.0 | 4.08× faster |
| ix  | 1,024 elements | 1,477.1 | 362.1 | 4.08× faster |
| Array protocol: repr | 1,024 int64 elements | 16,072.0 | 3,938.3 | 4.08× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,310.0 | 4.12× faster |
| full like | 3 elements | 639.5 | 155.0 | 4.13× faster |
| sin out | 512 elements | 2,725.0 | 660.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| where | 3 elements | 487.0 | 117.7 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 350.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| ix  | 3 elements | 1,468.1 | 351.6 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 850.0 | 4.18× faster |
| searchsorted | 3 elements | 585.0 | 140.0 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,070.0 | 7,410.0 | 4.19× faster |
| broadcast shapes | 3 elements | 822.0 | 196.0 | 4.19× faster |
| broadcast shapes | 1,024 elements | 820.0 | 195.5 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| vecdot | 1,024 elements | 884.0 | 208.5 | 4.24× faster |
| cumsum | 1,024 elements | 4,261.5 | 1,003.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 850.0 | 200.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 200.0 | 4.25× faster |
| hypot | 1,024 elements | 3,032.6 | 713.0 | 4.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 490.0 | 4.27× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 180.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,560.0 | 7,345.0 | 4.30× faster |
| around | 1,024 elements | 897.5 | 208.5 | 4.30× faster |
| identity | 2 × 2 | 1,042.5 | 242.0 | 4.31× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,795.0 | 415.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| ptp | 1,024 elements | 1,586.5 | 366.0 | 4.33× faster |
| stack | 3 elements | 1,350.6 | 310.3 | 4.35× faster |
| Array method: sum | 3 elements | 376.1 | 86.4 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 500.0 | 4.38× faster |
| interp | 3 elements | 661.5 | 151.0 | 4.38× faster |
| full | 3 elements | 504.0 | 115.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 400.0 | 4.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array protocol: contains | 1,024 int64 elements | 1,149.9 | 259.5 | 4.43× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 370.0 | 4.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 312.9 | 70.5 | 4.44× faster |
| round | 1,024 elements | 809.6 | 182.4 | 4.44× faster |
| operator.matmul | 3 elements | 488.0 | 109.5 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,825.0 | 1,530.0 | 4.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,740.0 | 390.0 | 4.46× faster |
| Array method: mean | 1,024 elements | 1,559.5 | 347.5 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 100.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| hstack | 1,024 elements | 1,417.6 | 313.0 | 4.53× faster |
| Array method: all | 3 elements | 636.5 | 140.5 | 4.53× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 300.0 | 4.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 460.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| repeat | 3 elements | 587.5 | 128.5 | 4.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| isposinf | 1,024 elements | 1,619.5 | 349.0 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,915.0 | 6,000.0 | 4.65× faster |
| nansum | 1,024 elements, finite/NaN | 4,405.0 | 946.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 460.0 | 4.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,550.0 | 540.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 540.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 950.0 | 200.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 950.0 | 200.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,661.5 | 769.5 | 4.76× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 130.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,060.0 | 4.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,100.0 | 850.0 | 4.82× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 340.0 | 4.82× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,545.0 | 320.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| inner | 3 elements | 512.5 | 105.5 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,910.0 | 2,030.0 | 4.88× faster |
| fabs | 1,024 elements | 1,534.0 | 314.0 | 4.89× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,085.0 | 5,950.0 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 330.0 | 4.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,450.0 | 1,100.0 | 4.95× faster |
| zeros like | 1,024 elements | 861.2 | 173.0 | 4.98× faster |
| take | 1,024 elements | 2,453.0 | 492.5 | 4.98× faster |
| Output reuse: stack | 512 × 3, float64 | 4,490.0 | 900.0 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 310.0 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,900.0 | 580.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 800.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum | 1,024 elements | 1,075.7 | 214.4 | 5.02× faster |
| expand dims | 1,024 elements | 1,040.0 | 207.0 | 5.02× faster |
| expand dims | 3 elements | 1,038.0 | 206.5 | 5.03× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 940.0 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,170.0 | 5,000.0 | 5.03× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 290.0 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,265.0 | 4,990.0 | 5.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,240.0 | 440.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| broadcast to | 3 elements | 1,473.0 | 288.0 | 5.11× faster |
| argmin | 3 elements | 661.5 | 128.5 | 5.15× faster |
| broadcast to | 1,024 elements | 1,481.0 | 287.5 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,455.0 | 280.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| nonzero | 1,024 elements | 2,964.5 | 568.5 | 5.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,480.0 | 1,050.0 | 5.22× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,050.0 | 5.24× faster |
| Array method: any | 1,024 elements | 1,216.5 | 232.0 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,650.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| argmax | 3 elements | 672.5 | 127.5 | 5.27× faster |
| array | 1,024 elements | 21,049.0 | 3,988.3 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 140.0 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,540.0 | 5,020.0 | 5.29× faster |
| dot | 3 elements | 384.6 | 72.7 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,355.0 | 630.0 | 5.33× faster |
| 3D vector dot product | pre-existing rows | 387.2 | 72.7 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 630.0 | 5.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| meshgrid | two 3-element vectors | 6,281.5 | 1,177.0 | 5.34× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| amin | 1,024 elements | 978.4 | 182.4 | 5.36× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,625.0 | 4,960.0 | 5.37× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,895.0 | 5,005.0 | 5.37× faster |
| 2D vector dot product | pre-existing rows | 383.6 | 71.3 | 5.38× faster |
| amax | 1,024 elements | 985.3 | 182.8 | 5.39× faster |
| around | 3 elements | 674.0 | 125.0 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,890.0 | 4,980.0 | 5.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| argsort | 3 elements, non-monotonic | 789.0 | 145.5 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 2,600.0 | 5.42× faster |
| Output reuse: amin | 8 × 3, float64 | 1,305.0 | 240.0 | 5.44× faster |
| flatnonzero | 1,024 elements | 3,389.5 | 622.5 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,090.0 | 4,970.0 | 5.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,500.0 | 2,650.0 | 5.47× faster |
| interp | 1,024 elements | 4,790.5 | 875.5 | 5.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,180.0 | 4,960.0 | 5.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 820.0 | 5.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,790.0 | 690.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.1 | 2,600.0 | 5.50× faster |
| radians | 1,024 elements | 1,195.4 | 216.1 | 5.53× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| deg2rad | 1,024 elements | 1,196.3 | 215.9 | 5.54× faster |
| split | 3 elements | 3,674.0 | 660.0 | 5.57× faster |
| Array method: mean | 3 elements | 1,335.5 | 239.5 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 15,100.0 | 2,700.0 | 5.59× faster |
| array split | 1,024 elements | 3,856.5 | 688.5 | 5.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 330.0 | 5.61× faster |
| split | 1,024 elements | 4,261.0 | 757.5 | 5.63× faster |
| Output reuse: radians | 512 × 3, float64 | 1,640.0 | 290.0 | 5.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 2,600.0 | 5.69× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| argwhere | 1,024 elements | 3,996.9 | 701.5 | 5.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,315.0 | 580.0 | 5.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,405.0 | 420.0 | 5.73× faster |
| Output reuse: logical and | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| array split | 3 elements | 3,286.5 | 569.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,860.0 | 490.0 | 5.84× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 140.0 | 5.86× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,585.0 | 440.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 550.0 | 5.91× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 125.0 | 5.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 850.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 600.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,562.0 | 1,583.5 | 6.04× faster |
| round | 3 elements | 599.1 | 99.2 | 6.04× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 7,995.0 | 1,320.0 | 6.06× faster |
| Output reuse: sum | 8 × 3, float64 | 1,160.0 | 190.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 850.0 | 6.12× faster |
| random.randint | 1,024 elements | 8,148.5 | 1,325.5 | 6.15× faster |
| argmin | 1,024 elements | 1,186.5 | 193.0 | 6.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,995.0 | 3,415.0 | 6.15× faster |
| ones like | 3 elements | 757.0 | 123.0 | 6.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 250.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,300.0 | 370.0 | 6.22× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,255.0 | 360.0 | 6.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,525.0 | 400.0 | 6.31× faster |
| Arguments: unique options | 512 elements | 20,535.0 | 3,250.0 | 6.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,085.0 | 170.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: logical xor | 8 × 3, float64 | 910.0 | 140.0 | 6.50× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| Output reuse: logical or | 8 × 3, float64 | 915.0 | 140.0 | 6.54× faster |
| bincount | 1,024 elements | 1,546.5 | 235.0 | 6.58× faster |
| ones | 3 elements | 540.5 | 81.9 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| unique: return index | 8 elements | 2,715.0 | 410.0 | 6.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,460.0 | 220.0 | 6.64× faster |
| Arguments: interp period | 8 elements | 5,905.0 | 880.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| diagflat | 32 elements | 2,559.5 | 379.0 | 6.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,180.0 | 1,210.0 | 6.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,885.0 | 2,340.0 | 6.79× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,370.0 | 1,225.0 | 6.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 600.0 | 6.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 700.0 | 6.86× faster |
| Output reuse: prod | 8 × 3, float64 | 1,170.0 | 170.0 | 6.88× faster |
| squared length | 3 elements | 427.1 | 62.0 | 6.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,695.0 | 1,985.0 | 6.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,105.0 | 160.0 | 6.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,150.0 | 600.0 | 6.92× faster |
| random.uniform | 3 elements | 1,055.5 | 152.5 | 6.92× faster |
| 3D vector squared length | pre-existing rows | 428.4 | 61.8 | 6.93× faster |
| 2D vector squared length | pre-existing rows | 424.2 | 60.6 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,730.0 | 390.0 | 7.00× faster |
| outer | 3 elements | 1,183.5 | 168.0 | 7.04× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| mean | 1,024 elements | 1,849.5 | 262.0 | 7.06× faster |
| tile | 1,024 elements | 2,186.0 | 309.0 | 7.07× faster |
| prod | 3 elements | 907.0 | 128.0 | 7.09× faster |
| cumsum | 3 elements | 884.5 | 124.0 | 7.13× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 140.0 | 7.14× faster |
| ptp | 3 elements | 1,379.0 | 193.0 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 250.0 | 7.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 160.0 | 7.44× faster |
| any | 3 elements | 1,165.5 | 156.5 | 7.45× faster |
| isneginf | 3 elements | 837.0 | 112.0 | 7.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,600.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| zeros like | 3 elements | 687.4 | 91.4 | 7.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 130.0 | 7.54× faster |
| var | 1,024 elements | 5,548.5 | 731.0 | 7.59× faster |
| interp.periodic | 3 elements | 5,579.5 | 733.5 | 7.61× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 160.0 | 7.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,295.0 | 300.0 | 7.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,675.0 | 1,655.0 | 7.66× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,620.0 | 340.0 | 7.71× faster |
| std | 1,024 elements | 5,908.5 | 765.5 | 7.72× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,375.0 | 1,600.0 | 7.73× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 330.0 | 7.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,520.0 | 1,610.0 | 7.78× faster |
| hstack | 3 elements | 960.3 | 123.4 | 7.78× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 110.0 | 7.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 130.0 | 7.85× faster |
| clip | 3 elements | 1,170.4 | 148.1 | 7.90× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 370.0 | 7.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,500.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| linspace: dtype=int64 | 8 samples | 3,205.0 | 400.0 | 8.01× faster |
| linspace: dtype=float64 | 8 samples | 2,805.0 | 350.0 | 8.01× faster |
| diagflat | 3 elements | 2,263.5 | 275.0 | 8.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 410.0 | 8.41× faster |
| indices | 2 × 2 | 1,519.0 | 180.5 | 8.42× faster |
| cumprod | 3 elements | 799.7 | 94.5 | 8.46× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 140.0 | 8.57× faster |
| amin | 3 elements | 853.3 | 98.7 | 8.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 750.0 | 8.67× faster |
| amax | 3 elements | 861.9 | 99.0 | 8.71× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 150.0 | 8.73× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| linspace: dtype=bool | 8 samples | 2,990.0 | 340.0 | 8.79× faster |
| squared distance | 3 elements | 661.9 | 74.8 | 8.85× faster |
| 3D vector squared distance | pre-existing rows | 671.2 | 74.9 | 8.96× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 200.0 | 9.00× faster |
| roll | 1,024 elements | 3,852.5 | 426.5 | 9.03× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,735.0 | 190.0 | 9.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 190.0 | 9.16× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 470.0 | 9.17× faster |
| sum | 3 elements | 876.9 | 95.5 | 9.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 250.0 | 9.20× faster |
| 2D vector squared distance | pre-existing rows | 668.9 | 71.9 | 9.30× faster |
| linspace | 1,024 elements | 3,139.6 | 337.3 | 9.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| isposinf | 3 elements | 1,046.5 | 111.0 | 9.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,685.0 | 1,445.0 | 9.47× faster |
| linspace: retstep=True | 8 samples | 2,575.0 | 270.0 | 9.54× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,195.0 | 230.0 | 9.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,195.0 | 230.0 | 9.54× faster |
| linspace: endpoint=False | 8 samples | 2,400.0 | 250.0 | 9.60× faster |
| 3D vector distance | pre-existing rows | 1,068.1 | 110.4 | 9.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 110.0 | 9.73× faster |
| distance | 3 elements | 1,075.2 | 110.4 | 9.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 700.0 | 9.93× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 330.0 | 9.94× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 460.0 | 10.02× faster |
| 2D vector distance | pre-existing rows | 1,081.3 | 107.0 | 10.11× faster |
| linalg.norm | 3 elements | 774.3 | 76.1 | 10.17× faster |
| 3D vector length (norm) | pre-existing rows | 779.7 | 76.3 | 10.22× faster |
| nansum | 3 elements, finite/NaN | 2,242.0 | 218.0 | 10.28× faster |
| all | 3 elements | 1,056.6 | 102.3 | 10.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 600.0 | 10.33× faster |
| 2D vector length (norm) | pre-existing rows | 773.9 | 74.6 | 10.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| determinant | 3 × 3 | 1,398.2 | 133.1 | 10.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,795.0 | 170.0 | 10.56× faster |
| any | 1,024 elements | 1,632.0 | 154.5 | 10.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| linalg.det | 3 × 3 | 1,426.1 | 133.3 | 10.70× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,720.0 | 160.0 | 10.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,450.0 | 500.0 | 10.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 200.0 | 11.00× faster |
| mean | 3 elements | 1,600.5 | 144.0 | 11.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,910.0 | 710.0 | 11.14× faster |
| random.randint | 3 elements | 2,408.0 | 212.5 | 11.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 160.0 | 11.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 300.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,225.0 | 190.0 | 11.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 130.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,410.0 | 1,090.0 | 12.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 500.0 | 12.50× faster |
| unique: return counts | 8 elements | 4,815.0 | 380.0 | 12.67× faster |
| Output reuse: var | 8 × 3, float64 | 5,200.0 | 410.0 | 12.68× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,625.0 | 2,080.0 | 12.80× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,650.0 | 2,080.0 | 12.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| tile | 3 elements | 1,683.5 | 129.5 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,060.0 | 2,065.0 | 13.10× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,160.0 | 2,050.0 | 13.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| normalize | 3 elements | 1,183.7 | 88.0 | 13.45× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 450.0 | 13.56× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 140.0 | 13.57× faster |
| nanmax | 3 elements, finite/NaN | 1,639.0 | 120.0 | 13.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,170.0 | 890.0 | 13.67× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,290.0 | 600.0 | 13.82× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,550.0 | 400.0 | 13.88× faster |
| 3D vector normalization | pre-existing rows | 1,223.6 | 87.7 | 13.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,660.0 | 190.0 | 14.00× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 390.0 | 14.10× faster |
| argwhere | 3 elements | 1,339.9 | 94.4 | 14.19× faster |
| 2D vector normalization | pre-existing rows | 1,219.1 | 85.8 | 14.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| nanmin | 3 elements, finite/NaN | 1,683.5 | 118.0 | 14.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 400.0 | 14.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,415.0 | 505.0 | 14.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,640.0 | 1,960.0 | 15.12× faster |
| roll | 3 elements | 3,542.5 | 234.0 | 15.14× faster |
| Array protocol: contains | 3 int64 elements | 904.4 | 59.1 | 15.30× faster |
| linspace | 3 elements | 2,424.0 | 157.8 | 15.36× faster |
| random.seed | seed value | 1,435.5 | 92.5 | 15.52× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 160.0 | 15.62× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,885.0 | 1,580.0 | 15.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,035.0 | 1,580.0 | 15.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,350.0 | 400.0 | 15.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,030.0 | 1,910.0 | 16.25× faster |
| Arguments: unique equal nan | 8 elements | 4,750.0 | 290.0 | 16.38× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,250.0 | 440.0 | 16.48× faster |
| Arguments: unique options | 8 elements | 8,240.0 | 500.0 | 16.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 330.0 | 16.48× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,265.0 | 1,960.0 | 16.97× faster |
| Arguments: var correction | 8 × 3, float64 | 5,275.0 | 310.0 | 17.02× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,695.0 | 1,550.0 | 17.22× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,685.0 | 1,920.0 | 17.54× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,115.0 | 1,530.0 | 17.72× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,625.0 | 300.0 | 18.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,265.0 | 280.0 | 18.80× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,565.0 | 290.0 | 19.19× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 290.0 | 19.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,000.0 | 820.0 | 21.95× faster |
| log10 | 1,024 elements | 25,255.5 | 1,077.5 | 23.44× faster |
| unique | 3 elements | 4,900.0 | 180.1 | 27.21× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,270.0 | 620.0 | 27.85× faster |
| unique | 1,024 elements | 12,315.0 | 425.7 | 28.93× faster |
| std | 3 elements | 5,008.5 | 151.5 | 33.06× faster |
| isclose | 3 elements | 8,081.0 | 243.0 | 33.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,035.0 | 5,220.0 | 35.64× faster |
| unique: axis=0, return counts | 512 × 2 | 136,295.0 | 3,820.0 | 35.68× faster |
| unique: axis=0, return index | 8 × 2 | 14,010.0 | 380.0 | 36.87× faster |
| unique: axis=0, return counts | 8 × 2 | 15,845.0 | 420.0 | 37.73× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,755.0 | 520.0 | 37.99× faster |
| var | 3 elements | 4,655.0 | 122.5 | 38.00× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,295.0 | 3,745.0 | 40.93× faster |
| unique: axis=0, return index | 512 × 2 | 144,830.0 | 3,460.0 | 41.86× faster |
| allclose | 3 elements | 9,061.0 | 167.5 | 54.10× faster |
| 3D vector cross product | pre-existing rows | 9,689.0 | 92.4 | 104.86× faster |
| cross | 3 elements | 9,783.5 | 92.5 | 105.77× faster |
| Array protocol: repr | 3 int64 elements | 11,517.0 | 81.7 | 140.97× faster |
| coplanar | 4 points | 12,260.0 | 64.0 | 191.56× faster |
| coplanar | 1,024 points | 747,196.0 | 985.5 | 758.19× faster |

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
