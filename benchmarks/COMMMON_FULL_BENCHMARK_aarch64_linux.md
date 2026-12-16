# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 20:34 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1977/1997**
Median nvarray vs NumPy: **2.22× faster** · Average nvarray vs NumPy: **3.69× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 421.5 | 524.0 | 1.24× slower |
| divide **NumPy wins** | 1,024 elements | 479.9 | 587.4 | 1.22× slower |
| fmax **NumPy wins** | 1,024 elements | 459.5 | 558.0 | 1.21× slower |
| fmin **NumPy wins** | 1,024 elements | 460.0 | 556.0 | 1.21× slower |
| true divide **NumPy wins** | 1,024 elements | 488.6 | 589.6 | 1.21× slower |
| maximum **NumPy wins** | 1,024 elements | 469.6 | 535.7 | 1.14× slower |
| asarray **NumPy wins** | 3 elements | 65.5 | 70.5 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 70.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 70.0 | 1.04× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 7,585.0 | 7,810.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 69.5 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 6,440.0 | 6,600.0 | 1.02× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 7,360.0 | 7,530.0 | 1.02× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 480.0 | 490.0 | 1.02× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 5,530.0 | 5,640.0 | 1.02× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 11,900.0 | 12,000.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.5 | 1.00× slower |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,400.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Output reuse: sin | 512 × 3, float64 | 5,875.0 | 5,870.0 | 1.00× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 5,810.0 | 1.00× faster |
| minimum | 1,024 elements | 486.4 | 485.2 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 16,050.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.6 | 53.3 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,550.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,900.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 16,100.0 | 1.01× faster |
| arctan2 | 1,024 elements | 8,403.3 | 8,282.1 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,400.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 10,350.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,800.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 9,600.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 11,950.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 19,000.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,243.4 | 1,216.3 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,078.6 | 73,441.1 | 1.02× faster |
| sinh | 1,024 elements | 6,406.5 | 6,265.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| arcsinh | 1,024 elements | 6,848.5 | 6,680.0 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 11,800.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,215.0 | 6,060.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,650.0 | 9,400.0 | 1.03× faster |
| log10 | 1,024 elements | 5,246.5 | 5,109.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,850.0 | 5,690.0 | 1.03× faster |
| log1p | 1,024 elements | 4,974.0 | 4,822.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 4,810.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,060.0 | 10,670.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,650.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 13,100.0 | 1.04× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,960.0 | 9,580.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,098.5 | 3,934.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,300.0 | 1.04× faster |
| expm1 | 1,024 elements | 3,850.5 | 3,686.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| arccos | 1,024 elements | 4,305.0 | 4,108.1 | 1.05× faster |
| Array method: tolist | 3 elements | 132.8 | 126.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 212.4 | 202.2 | 1.05× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,305.1 | 68,685.6 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,800.0 | 9,300.0 | 1.05× faster |
| arctan | 1,024 elements | 3,417.5 | 3,229.5 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 9,100.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,200.0 | 11,400.0 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,528.7 | 83,583.6 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,200.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| sin | 1,024 elements | 3,939.0 | 3,672.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,900.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 17,119.5 | 15,917.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| cos | 1,024 elements | 4,282.8 | 3,973.6 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,500.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 10,900.0 | 1.08× faster |
| tan | 1,024 elements | 4,419.6 | 4,078.9 | 1.08× faster |
| sin out | 512 elements | 2,250.0 | 2,075.0 | 1.08× faster |
| Array method: min | 1,024 elements | 504.8 | 462.7 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,500.0 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 8,500.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: sqrt | 512 × 3, float64 | 820.0 | 740.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 282.2 | 253.9 | 1.11× faster |
| bincount | 1,024 elements | 1,316.5 | 1,183.5 | 1.11× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,154.1 | 51,820.1 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: ceil | 512 × 3, float64 | 475.0 | 420.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 218.0 | 192.0 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 11,000.0 | 1.14× faster |
| Array method: tobytes | 3 elements | 98.9 | 87.0 | 1.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 800.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 2,500.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 2,500.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 420.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,300.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,300.0 | 1.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,335.0 | 6,385.0 | 1.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,310.0 | 4,620.0 | 1.15× faster |
| fromiter | 1,024 elements | 13,519.0 | 11,735.5 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 8,500.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,195.1 | 11,415.0 | 1.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,120.0 | 11,340.0 | 1.16× faster |
| sqrt out | 512 elements | 510.0 | 440.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,380.0 | 11,525.0 | 1.16× faster |
| power | 1,024 elements | 6,880.4 | 5,923.8 | 1.16× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 194.5 | 166.5 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,300.0 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.0 | 8,680.0 | 1.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 925.0 | 790.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 8,200.0 | 1.18× faster |
| Array method: max | 1,024 elements | 536.9 | 455.3 | 1.18× faster |
| Arguments: bincount weights | 512 elements | 1,030.0 | 870.0 | 1.18× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 4,460.0 | 1.19× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 420.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 500.0 | 1.20× faster |
| interp | 1,024 elements | 3,388.0 | 2,813.0 | 1.20× faster |
| bitwise xor | 1,024 elements | 519.1 | 430.7 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.0 | 118.5 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| logical and | 1,024 elements | 779.4 | 642.4 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 4,200.0 | 1.21× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,020.0 | 840.0 | 1.21× faster |
| log2 | 1,024 elements | 3,647.5 | 2,993.0 | 1.22× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,800.0 | 8,850.0 | 1.22× faster |
| pow | 1,024 elements | 7,144.7 | 5,852.6 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,600.0 | 1.22× faster |
| sqrt | 1,024 elements | 601.0 | 490.2 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,200.0 | 1.23× faster |
| Array method: transpose | 3 elements | 204.5 | 166.5 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,658.5 | 1,348.5 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 3,900.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| operator.xor | 1,024 elements | 548.0 | 444.1 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,407.3 | 1,137.2 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,130.0 | 1,710.0 | 1.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,505.0 | 21,250.0 | 1.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 3 elements | 113.5 | 90.7 | 1.25× faster |
| Arguments: fromiter count | 512 Python integers | 7,520.0 | 5,990.0 | 1.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,694.9 | 20,230.0 | 1.27× faster |
| log | 1,024 elements | 3,609.0 | 2,834.5 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,720.0 | 20,200.0 | 1.27× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| trunc | 1,024 elements | 388.5 | 304.0 | 1.28× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,075.0 | 840.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| right shift | 1,024 elements | 566.8 | 439.7 | 1.29× faster |
| square | 1,024 elements | 387.5 | 300.0 | 1.29× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,660.0 | 2,830.0 | 1.29× faster |
| hypot | 1,024 elements | 4,265.5 | 3,288.8 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,300.0 | 1.30× faster |
| ptp | 1,024 elements | 1,619.5 | 1,241.0 | 1.30× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 720.0 | 1.31× faster |
| random.rand | 1,024 elements | 4,046.0 | 3,086.0 | 1.31× faster |
| zeros | 1,024 elements | 216.1 | 164.4 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 233.6 | 177.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 2,450.0 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,000.0 | 1.33× faster |
| squeeze | 1 × 3 | 234.5 | 176.5 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 330.0 | 1.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,870.0 | 20,875.0 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,100.0 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 980.0 | 730.0 | 1.34× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 3,435.0 | 1.34× faster |
| unique | 1,024 elements | 8,401.3 | 6,241.0 | 1.35× faster |
| Array method: reshape | 1,024 elements | 179.1 | 132.9 | 1.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,270.0 | 20,230.0 | 1.35× faster |
| concatenate | 3 elements | 401.5 | 297.5 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,383.4 | 1,025.0 | 1.35× faster |
| isinf | 1,024 elements | 393.5 | 291.5 | 1.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 340.0 | 1.35× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 310.0 | 1.35× faster |
| Array method: ravel | 1,024 elements | 119.4 | 88.1 | 1.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,495.0 | 20,240.0 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| atleast 1d | 3 elements | 204.0 | 148.5 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| exp | 1,024 elements | 3,152.5 | 2,292.5 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 940.0 | 1.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,984.9 | 20,220.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| isnan | 1,024 elements | 375.5 | 270.5 | 1.39× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,135.0 | 20,190.0 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,350.0 | 2,400.0 | 1.40× faster |
| rint | 1,024 elements | 398.0 | 285.0 | 1.40× faster |
| flip | 3 elements | 343.0 | 245.5 | 1.40× faster |
| count nonzero | 1,024 elements | 506.5 | 362.5 | 1.40× faster |
| flip | 1,024 elements | 347.0 | 248.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 735.0 | 525.0 | 1.40× faster |
| Output reuse: round | 512 × 3, float64 | 980.0 | 700.0 | 1.40× faster |
| isfinite | 1,024 elements | 369.0 | 262.0 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 385.5 | 273.6 | 1.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,200.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,900.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,900.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| in-place mod | 1,024 elements | 2,400.0 | 1,700.0 | 1.41× faster |
| Output reuse: clip | 512 × 3, float64 | 1,850.0 | 1,310.0 | 1.41× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| multiply | 1,024 elements | 458.9 | 324.5 | 1.41× faster |
| subtract | 1,024 elements | 476.1 | 335.6 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,495.0 | 5,280.0 | 1.42× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 260.0 | 1.42× faster |
| concatenate | 1,024 elements | 708.0 | 496.5 | 1.43× faster |
| logical xor | 1,024 elements | 877.3 | 614.6 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 315.0 | 220.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 8,000.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| arange | 1,024 elements | 662.5 | 459.6 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 7,900.0 | 1.44× faster |
| add | 1,024 elements | 482.8 | 334.4 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| Output reuse: isinf | 512 × 3, float64 | 455.0 | 315.0 | 1.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 740.0 | 1.45× faster |
| floor | 1,024 elements | 397.7 | 274.6 | 1.45× faster |
| ceil | 1,024 elements | 398.8 | 275.1 | 1.45× faster |
| atleast 1d | 1,024 elements | 216.0 | 149.0 | 1.45× faster |
| operator.right shift | 1,024 elements | 626.3 | 432.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 400.0 | 1.45× faster |
| Arguments: take clip | 512 × 3, float64 | 1,900.0 | 1,310.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 590.0 | 1.46× faster |
| nvarray | 3 elements | 141.6 | 97.0 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 7,600.0 | 1.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 260.0 | 1.46× faster |
| var | 1,024 elements | 5,582.0 | 3,812.5 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 280.0 | 1.46× faster |
| negative | 1,024 elements | 402.9 | 274.9 | 1.47× faster |
| random.seed | seed value | 1,471.0 | 1,003.5 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 7,600.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,205.7 | 821.0 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 705.0 | 480.0 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 850.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 645.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Output reuse: arcsin | 8 × 3, float64 | 415.0 | 280.0 | 1.48× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 410.0 | 1.49× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 315.0 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,060.0 | 2,050.0 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 395.0 | 1.49× faster |
| empty | 1,024 elements | 173.4 | 115.9 | 1.50× faster |
| var | 3 elements | 4,893.0 | 3,264.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,445.0 | 1,630.0 | 1.50× faster |
| nvarray | 1,024 elements | 218.7 | 145.7 | 1.50× faster |
| abs | 1,024 elements | 392.6 | 261.4 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,030.0 | 3,340.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,450.0 | 1.51× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,450.0 | 960.0 | 1.51× faster |
| absolute | 1,024 elements | 396.4 | 261.6 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,650.0 | 2,400.0 | 1.52× faster |
| float64 | scalar 1,024 | 122.5 | 80.5 | 1.52× faster |
| argmax | 1,024 elements | 1,167.0 | 766.5 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,254.6 | 822.6 | 1.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 855.0 | 560.0 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 750.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 2,058.9 | 1,341.2 | 1.54× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,169.9 | 4,670.0 | 1.54× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 560.0 | 1.54× faster |
| vecdot | 1,024 elements | 845.5 | 550.5 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,949.2 | 1,916.0 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,649.6 | 1,070.4 | 1.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,110.0 | 720.0 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,280.0 | 830.0 | 1.54× faster |
| frombuffer.writable | 3 elements | 185.0 | 119.5 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 119.0 | 1.55× faster |
| bincount | 3 elements | 255.5 | 164.5 | 1.55× faster |
| Output reuse: fmax | 512 × 3, float64 | 870.0 | 560.0 | 1.55× faster |
| divmod | 1,024 elements | 5,487.5 | 3,528.1 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| around.decimals | 1,024 elements | 2,172.0 | 1,393.5 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| integer divmod | 1,024 elements, int64 | 1,993.8 | 1,277.8 | 1.56× faster |
| zeros | 3 elements | 149.3 | 95.6 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,691.1 | 1,081.1 | 1.56× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| logical not | 1,024 elements | 690.4 | 440.8 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,360.0 | 4,060.0 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,330.0 | 4,040.0 | 1.57× faster |
| Array method: reshape | 3 elements | 178.2 | 113.7 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,800.0 | 3,050.0 | 1.57× faster |
| integer operator.negative | 1,024 elements, int64 | 450.7 | 286.3 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,715.0 | 1,720.0 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 7,700.0 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,095.0 | 4,470.0 | 1.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 800.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| empty | 3 elements | 144.4 | 90.8 | 1.59× faster |
| where(condition): 1d | 8 elements | 350.0 | 220.0 | 1.59× faster |
| indices | 32 × 32 | 2,342.0 | 1,470.5 | 1.59× faster |
| iterable | 3 elements | 111.5 | 70.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,050.0 | 6,300.0 | 1.60× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 420.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 420.0 | 1.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,215.5 | 1,386.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| iterable | 1,024 elements | 112.0 | 70.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,850.0 | 2,400.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,850.0 | 2,400.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 7,600.0 | 1.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 834.9 | 520.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 7,450.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,800.0 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 515.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,200.0 | 1.61× faster |
| integer equal | 1,024 elements, int64 | 417.6 | 258.9 | 1.61× faster |
| integer less equal | 1,024 elements, int64 | 419.5 | 259.7 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 520.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 6,000.0 | 1.62× faster |
| random.uniform | 1,024 elements | 5,105.5 | 3,157.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,050.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,900.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 6,000.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Array method: all | 1,024 elements | 827.7 | 508.6 | 1.63× faster |
| Array method: astype | 1,024 elements | 480.3 | 294.5 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| remainder | 1,024 elements | 4,898.9 | 3,001.4 | 1.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 2,450.0 | 1.63× faster |
| equal | 1,024 elements | 423.2 | 258.9 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 422.0 | 258.1 | 1.64× faster |
| floor divide | 1,024 elements | 4,854.5 | 2,969.0 | 1.64× faster |
| mod | 1,024 elements | 5,191.8 | 3,172.8 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| integer mod | 1,024 elements, int64 | 1,733.8 | 1,057.9 | 1.64× faster |
| array | 3 elements | 246.8 | 150.4 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 7,800.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 424.2 | 257.4 | 1.65× faster |
| integer less | 1,024 elements, int64 | 428.6 | 259.8 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 6,600.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| sign | 1,024 elements | 768.0 | 462.5 | 1.66× faster |
| less equal | 1,024 elements | 431.9 | 259.7 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 750.0 | 1.67× faster |
| integer absolute | 1,024 elements, int64 | 461.6 | 276.7 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 6,700.0 | 1.67× faster |
| greater | 1,024 elements | 432.5 | 258.1 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 6,500.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,970.0 | 4,155.0 | 1.68× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 250.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| trunc | 3 elements | 243.5 | 144.5 | 1.69× faster |
| pow | 3 elements | 289.0 | 171.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,550.0 | 2,700.0 | 1.69× faster |
| Arguments: take clip | 8 × 3, float64 | 860.0 | 510.0 | 1.69× faster |
| Output reuse: take | 8 × 3, float64 | 1,130.0 | 670.0 | 1.69× faster |
| power | 3 elements | 274.5 | 162.7 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 800.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| take | 1,024 elements | 1,337.5 | 790.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,250.0 | 3,100.0 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 474.4 | 280.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.4 | 264.2 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 430.0 | 1.70× faster |
| less | 1,024 elements | 438.2 | 257.8 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 4,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| add | 3 elements | 263.2 | 154.8 | 1.70× faster |
| bitwise and | 1,024 elements | 516.0 | 303.0 | 1.70× faster |
| remainder | 3 elements | 283.9 | 166.7 | 1.70× faster |
| left shift | 1,024 elements | 532.4 | 312.5 | 1.70× faster |
| copysign | 3 elements | 258.0 | 151.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 490.0 | 1.71× faster |
| atleast 2d | 1,024 elements | 369.5 | 215.5 | 1.71× faster |
| degrees | 3 elements | 244.0 | 142.2 | 1.72× faster |
| integer add | 1,024 elements, int64 | 483.2 | 281.6 | 1.72× faster |
| multiply | 3 elements | 271.0 | 157.7 | 1.72× faster |
| rad2deg | 3 elements | 233.5 | 135.8 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,615.0 | 9,660.0 | 1.72× faster |
| deg2rad | 3 elements | 230.7 | 134.1 | 1.72× faster |
| radians | 3 elements | 231.5 | 134.5 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,699.0 | 1,567.2 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,800.0 | 1.72× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 360.0 | 1.72× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| fabs | 3 elements | 237.0 | 137.5 | 1.72× faster |
| Array method: copy | 1,024 elements | 339.1 | 196.7 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 454.1 | 263.4 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| Array method: copy | 3 elements | 182.8 | 105.8 | 1.73× faster |
| atleast 2d | 3 elements | 369.0 | 213.0 | 1.73× faster |
| prod | 1,024 elements | 2,247.0 | 1,296.5 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| mod | 3 elements | 291.5 | 168.0 | 1.74× faster |
| square | 3 elements | 239.5 | 138.0 | 1.74× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| integer operator.greater | 1,024 elements, int64 | 450.0 | 259.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| fmax | 3 elements | 267.0 | 153.5 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 473.2 | 271.9 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 3,100.0 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 482.8 | 277.0 | 1.74× faster |
| invert | 1,024 elements | 492.8 | 282.7 | 1.74× faster |
| subtract | 3 elements | 262.1 | 149.8 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,850.0 | 2,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 240.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,700.0 | 970.0 | 1.75× faster |
| bitwise invert | 1,024 elements | 468.1 | 267.0 | 1.75× faster |
| bitwise not | 1,024 elements | 494.5 | 281.8 | 1.75× faster |
| greater equal | 1,024 elements | 455.3 | 259.2 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 300.0 | 1.77× faster |
| not equal | 1,024 elements | 483.7 | 273.5 | 1.77× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| fmin | 3 elements | 265.5 | 150.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,250.0 | 2,400.0 | 1.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 480.0 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 464.3 | 261.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 535.0 | 300.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| operator.left shift | 1,024 elements | 563.1 | 314.3 | 1.79× faster |
| ndim | 3 elements | 160.5 | 89.5 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 669.6 | 373.3 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| integer multiply | 1,024 elements, int64 | 638.6 | 355.7 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,015.0 | 1,120.0 | 1.80× faster |
| Array method: flatten | 3 elements | 201.5 | 112.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 300.0 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 524.7 | 291.2 | 1.80× faster |
| argmin | 1,024 elements | 1,105.0 | 612.5 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,321.5 | 2,394.4 | 1.80× faster |
| ndim | 1,024 elements | 161.0 | 89.0 | 1.81× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 516.9 | 285.7 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Array method: flatten | 1,024 elements | 357.5 | 196.2 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 509.3 | 278.5 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,975.0 | 4,360.0 | 1.83× faster |
| logical or | 1,024 elements | 771.3 | 421.0 | 1.83× faster |
| 3D vector subtraction | pre-existing rows | 288.8 | 157.6 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 550.0 | 300.0 | 1.83× faster |
| arcsinh | 3 elements | 256.0 | 139.5 | 1.84× faster |
| copy | 1,024 elements | 452.5 | 246.5 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 6,800.0 | 1.84× faster |
| integer operator.add | 1,024 elements, int64 | 513.8 | 279.5 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| integer operator.subtract | 1,024 elements, int64 | 514.1 | 279.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| integer operator.invert | 1,024 elements, int64 | 510.2 | 276.3 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| diagonal | 1 × 3 | 518.5 | 280.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,234.9 | 15,230.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,450.0 | 2,400.0 | 1.85× faster |
| signbit | 1,024 elements | 342.5 | 184.5 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| floor divide | 3 elements | 284.9 | 153.0 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 6,700.0 | 1.87× faster |
| 2D vector subtraction | pre-existing rows | 290.9 | 155.9 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 2,250.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,000.0 | 1.87× faster |
| frombuffer | 1,024 elements | 219.5 | 117.5 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 489.9 | 261.8 | 1.87× faster |
| integer power | 1,024 elements, int64 | 1,507.5 | 804.2 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| diagonal | 32 × 32 | 525.0 | 280.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,350.0 | 6,050.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 6,500.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| 3D vector addition | pre-existing rows | 291.6 | 155.1 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| sinh | 3 elements | 257.0 | 136.5 | 1.88× faster |
| bitwise or | 1,024 elements | 537.7 | 285.3 | 1.88× faster |
| rint | 3 elements | 230.0 | 122.0 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 456.8 | 241.6 | 1.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 3,700.0 | 1.89× faster |
| log10 | 3 elements | 245.0 | 129.5 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,360.0 | 3,880.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 286.9 | 150.5 | 1.91× faster |
| expm1 | 3 elements | 238.5 | 125.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,515.0 | 15,980.0 | 1.91× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 335.0 | 1.91× faster |
| arcsin | 3 elements | 245.5 | 128.5 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| exp | 3 elements | 236.0 | 123.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 1,260.0 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 6,400.0 | 1.92× faster |
| arctan | 3 elements | 240.5 | 125.0 | 1.92× faster |
| Output reuse: greater | 512 × 3, float64 | 635.0 | 330.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 2,800.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 280.0 | 1.93× faster |
| integer divmod | 3 elements, int64 | 581.1 | 300.6 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 3,300.0 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| log1p | 3 elements | 246.0 | 126.5 | 1.94× faster |
| frombuffer | 3 elements | 229.0 | 117.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| log2 | 3 elements | 241.0 | 123.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,400.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 5,650.0 | 1.96× faster |
| integer operator.absolute | 1,024 elements, int64 | 516.1 | 262.6 | 1.97× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,900.0 | 1.97× faster |
| 2D vector addition | pre-existing rows | 303.4 | 154.1 | 1.97× faster |
| interp.periodic | 1,024 elements | 24,849.0 | 12,609.0 | 1.97× faster |
| integer maximum | 1,024 elements, int64 | 469.8 | 238.2 | 1.97× faster |
| integer pow | 1,024 elements, int64 | 1,517.4 | 768.3 | 1.98× faster |
| Output reuse: right shift | 8 × 3, int64 | 535.0 | 270.0 | 1.98× faster |
| Output reuse: less equal | 512 × 3, float64 | 655.0 | 330.0 | 1.98× faster |
| array equal | 3 elements | 836.0 | 421.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 118.0 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 395.5 | 199.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 550.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.0 | 630.0 | 2.00× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 520.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 270.0 | 2.00× faster |
| signbit | 3 elements | 236.0 | 118.0 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 290.2 | 144.7 | 2.01× faster |
| integer operator.power | 1,024 elements, int64 | 1,553.4 | 771.6 | 2.01× faster |
| integer true divide | 1,024 elements, int64 | 1,302.8 | 646.9 | 2.01× faster |
| integer divide | 1,024 elements, int64 | 1,277.9 | 633.7 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,750.0 | 15,205.0 | 2.02× faster |
| true divide | 3 elements | 267.6 | 131.3 | 2.04× faster |
| fmin.different | 3 elements | 240.5 | 118.0 | 2.04× faster |
| column stack | 1,024 elements | 1,708.5 | 834.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,973.8 | 1,938.3 | 2.05× faster |
| logical or | 3 elements | 264.0 | 128.7 | 2.05× faster |
| empty like | 3 elements | 229.0 | 111.5 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,365.0 | 1,150.0 | 2.06× faster |
| linalg.norm | 1,024 elements | 1,218.9 | 591.9 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 330.0 | 2.06× faster |
| fromiter | 3 elements | 590.5 | 286.5 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 6,100.0 | 2.07× faster |
| copy | 3 elements | 312.5 | 151.0 | 2.07× faster |
| Output reuse: take | 512 × 3, float64 | 2,050.0 | 990.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,750.0 | 7,600.0 | 2.07× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,305.9 | 630.1 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,890.0 | 910.0 | 2.08× faster |
| isscalar | 3 elements | 529.0 | 254.0 | 2.08× faster |
| Array method: astype | 3 elements | 245.2 | 117.7 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| where(condition): 1d | 512 elements | 1,230.0 | 590.0 | 2.08× faster |
| divide | 3 elements | 265.7 | 127.3 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 5,700.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,500.0 | 2.09× faster |
| arctan2 | 3 elements | 290.8 | 139.0 | 2.09× faster |
| isnan | 3 elements | 248.0 | 118.5 | 2.09× faster |
| empty like | 1,024 elements | 234.5 | 112.0 | 2.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,834.9 | 15,180.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 200.0 | 2.10× faster |
| normalize | 1,024 elements | 1,944.6 | 925.3 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 5,800.0 | 2.10× faster |
| logical xor | 3 elements | 277.5 | 131.9 | 2.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| isscalar | 1,024 elements | 530.0 | 249.0 | 2.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 695.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| integer less | 3 elements, int64 | 264.8 | 123.5 | 2.14× faster |
| operator.divmod | 3 elements | 643.2 | 299.5 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| minimum | 3 elements | 279.3 | 129.4 | 2.16× faster |
| maximum | 3 elements | 262.8 | 121.6 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 7,100.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 279.7 | 128.2 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 3,300.0 | 2.18× faster |
| less | 3 elements | 271.6 | 124.4 | 2.18× faster |
| integer less equal | 3 elements, int64 | 258.4 | 118.2 | 2.19× faster |
| Output reuse: stack | 512 × 3, float64 | 4,810.0 | 2,200.0 | 2.19× faster |
| where | 1,024 elements | 1,108.0 | 506.7 | 2.19× faster |
| size | 3 elements | 197.0 | 90.0 | 2.19× faster |
| hypot | 3 elements | 267.6 | 122.2 | 2.19× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,790.0 | 1,270.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| bitwise invert | 3 elements | 231.3 | 104.8 | 2.21× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,700.0 | 770.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.0 | 2,100.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 6,900.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 5,900.0 | 2.22× faster |
| isfinite | 3 elements | 262.0 | 118.0 | 2.22× faster |
| ceil | 3 elements | 246.2 | 110.8 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 7,200.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| integer equal | 3 elements, int64 | 259.8 | 116.7 | 2.23× faster |
| size | 1,024 elements | 200.5 | 90.0 | 2.23× faster |
| integer not equal | 3 elements, int64 | 259.6 | 116.5 | 2.23× faster |
| less equal | 3 elements | 265.7 | 119.2 | 2.23× faster |
| equal | 3 elements | 265.3 | 118.7 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| integer power | 3 elements, int64 | 262.1 | 117.1 | 2.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,145.0 | 510.0 | 2.25× faster |
| not equal | 3 elements | 279.7 | 124.4 | 2.25× faster |
| integer greater | 3 elements, int64 | 260.6 | 115.9 | 2.25× faster |
| bitwise or | 3 elements | 277.5 | 123.4 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer positive | 3 elements, int64 | 233.8 | 103.9 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,599.5 | 2.25× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,970.0 | 875.0 | 2.25× faster |
| vstack | 1,024 elements | 1,619.0 | 719.0 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 261.9 | 116.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| bitwise and | 3 elements | 264.9 | 117.0 | 2.26× faster |
| integer multiply | 3 elements, int64 | 259.3 | 114.5 | 2.26× faster |
| logical and | 3 elements | 278.3 | 122.7 | 2.27× faster |
| bitwise xor | 3 elements | 266.6 | 117.5 | 2.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 455.0 | 200.0 | 2.27× faster |
| sqrt | 3 elements | 228.2 | 100.1 | 2.28× faster |
| left shift | 3 elements | 264.0 | 115.7 | 2.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 411.1 | 180.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 259.6 | 113.5 | 2.29× faster |
| sin | 3 elements | 237.9 | 104.0 | 2.29× faster |
| right shift | 3 elements | 266.3 | 116.4 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,200.0 | 2.29× faster |
| cos | 3 elements | 239.6 | 104.5 | 2.29× faster |
| tan | 3 elements | 237.8 | 103.7 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,650.0 | 5,500.0 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,300.0 | 2.30× faster |
| copysign | 1,024 elements | 718.0 | 311.5 | 2.30× faster |
| floor | 3 elements | 245.2 | 106.3 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| greater | 3 elements | 269.3 | 116.5 | 2.31× faster |
| arccos | 3 elements | 238.0 | 102.6 | 2.32× faster |
| bitwise not | 3 elements | 230.4 | 99.2 | 2.32× faster |
| integer pow | 3 elements, int64 | 272.3 | 116.8 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| integer floor divide | 3 elements, int64 | 270.1 | 115.5 | 2.34× faster |
| integer operator.less | 3 elements, int64 | 290.1 | 124.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,300.0 | 2.34× faster |
| Output reuse: hypot | 8 × 3, float64 | 550.0 | 235.0 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 296.8 | 126.6 | 2.34× faster |
| arange | 3 elements | 327.1 | 139.5 | 2.34× faster |
| greater equal | 3 elements | 291.5 | 124.3 | 2.35× faster |
| logical not | 3 elements | 245.8 | 104.8 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| column stack | 3 elements | 1,140.0 | 485.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 195.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| integer negative | 3 elements, int64 | 235.0 | 99.4 | 2.36× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| invert | 3 elements | 249.4 | 105.3 | 2.37× faster |
| integer remainder | 3 elements, int64 | 265.1 | 111.9 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| integer operator.power | 3 elements, int64 | 282.7 | 118.8 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,600.0 | 670.0 | 2.39× faster |
| log | 3 elements | 289.0 | 121.0 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| sign | 3 elements | 237.5 | 99.4 | 2.39× faster |
| integer mod | 3 elements, int64 | 282.4 | 117.8 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| unravel index | 3 elements | 504.0 | 210.0 | 2.40× faster |
| integer operator.greater equal | 3 elements, int64 | 286.4 | 119.3 | 2.40× faster |
| integer maximum | 3 elements, int64 | 273.8 | 114.0 | 2.40× faster |
| amin | 1,024 elements | 1,058.2 | 439.1 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 300.0 | 124.2 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| integer operator.greater | 3 elements, int64 | 285.2 | 117.7 | 2.42× faster |
| 3D vector unary plus | pre-existing rows | 253.3 | 104.5 | 2.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,850.0 | 2,000.0 | 2.43× faster |
| Array method: prod | 3 elements | 434.5 | 179.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,630.0 | 670.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 320.0 | 2.44× faster |
| diag | 32 elements | 946.0 | 388.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 1,470.0 | 2.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,315.0 | 3,380.0 | 2.46× faster |
| integer add | 3 elements, int64 | 275.1 | 111.7 | 2.46× faster |
| array equiv | 1,024 elements | 1,253.5 | 508.5 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| integer absolute | 3 elements, int64 | 234.9 | 95.2 | 2.47× faster |
| operator.floordiv | 3 elements | 290.0 | 117.5 | 2.47× faster |
| searchsorted | 1,024 elements | 9,640.0 | 3,902.5 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| nonzero | 3 elements | 410.5 | 166.0 | 2.47× faster |
| repeat | 1,024 elements | 1,879.5 | 760.0 | 2.47× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,300.0 | 930.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| integer operator.bitwise and | 3 elements, int64 | 300.4 | 121.3 | 2.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| positive | 3 elements | 245.5 | 99.1 | 2.48× faster |
| full | 1,024 elements | 693.5 | 278.0 | 2.49× faster |
| integer operator.bitwise or | 3 elements, int64 | 295.1 | 118.2 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| result type | 1,024 elements | 172.7 | 69.0 | 2.50× faster |
| integer operator.multiply | 3 elements, int64 | 292.2 | 116.7 | 2.50× faster |
| operator.right shift | 3 elements | 307.6 | 122.7 | 2.51× faster |
| integer abs | 3 elements, int64 | 239.2 | 95.3 | 2.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,870.0 | 745.0 | 2.51× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,230.0 | 490.0 | 2.51× faster |
| unravel index | 1,024 elements | 1,817.0 | 722.5 | 2.51× faster |
| negative | 3 elements | 236.4 | 93.8 | 2.52× faster |
| integer operator.equal | 3 elements, int64 | 300.9 | 119.3 | 2.52× faster |
| array equal | 1,024 elements | 1,048.0 | 415.5 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,590.0 | 1,420.0 | 2.53× faster |
| vstack | 3 elements | 1,241.5 | 491.0 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.0 | 850.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,100.0 | 2.54× faster |
| integer operator.remainder | 3 elements, int64 | 286.3 | 112.7 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| integer positive | 1,024 elements, int64 | 484.2 | 190.0 | 2.55× faster |
| round.decimals | 3 elements | 1,611.5 | 631.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.not equal | 3 elements, int64 | 304.8 | 119.2 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,300.0 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 265.7 | 103.8 | 2.56× faster |
| operator.xor | 3 elements | 309.7 | 120.9 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| operator.left shift | 3 elements | 297.3 | 115.8 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| integer subtract | 3 elements, int64 | 284.5 | 110.6 | 2.57× faster |
| reshape | 1,024 elements | 502.5 | 195.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,330.0 | 1,680.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| diag | 3 elements | 749.5 | 290.0 | 2.58× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,250.0 | 870.0 | 2.59× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,070.0 | 800.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| amax | 1,024 elements | 1,113.1 | 428.6 | 2.60× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 685.0 | 2.60× faster |
| around.decimals | 3 elements | 1,606.5 | 618.0 | 2.60× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,705.0 | 1,040.0 | 2.60× faster |
| bool | scalar 3 | 186.5 | 71.5 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,100.0 | 2.61× faster |
| Arguments: unique equal nan | 512 elements | 7,215.0 | 2,760.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,050.0 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,075.0 | 410.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| integer operator.positive | 1,024 elements, int64 | 515.7 | 196.4 | 2.63× faster |
| result type | 3 elements | 181.5 | 69.1 | 2.63× faster |
| abs | 3 elements | 241.7 | 92.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,800.0 | 2.63× faster |
| absolute | 3 elements | 241.0 | 91.5 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| Array method: max | 3 elements | 395.9 | 149.9 | 2.64× faster |
| integer operator.negative | 3 elements, int64 | 256.0 | 96.7 | 2.65× faster |
| integer operator.absolute | 3 elements, int64 | 264.9 | 100.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| bool | scalar 1,024 | 188.5 | 71.0 | 2.65× faster |
| squared distance | 1,024 elements | 1,320.4 | 495.8 | 2.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| integer operator.positive | 3 elements, int64 | 272.6 | 101.9 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,114.9 | 6,360.0 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: positive | 512 × 3, float64 | 835.0 | 310.0 | 2.69× faster |
| Output reuse: greater | 8 × 3, float64 | 485.0 | 180.0 | 2.69× faster |
| integer operator.add | 3 elements, int64 | 303.5 | 112.5 | 2.70× faster |
| 3D vector negation | pre-existing rows | 267.4 | 99.1 | 2.70× faster |
| integer operator.invert | 3 elements, int64 | 263.6 | 97.5 | 2.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 830.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Array method: min | 3 elements | 399.6 | 147.1 | 2.72× faster |
| full like | 1,024 elements | 859.5 | 316.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| Output reuse: equal | 8 × 3, float64 | 490.0 | 180.0 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 289.0 | 106.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| eye | 32 × 32 | 1,024.5 | 374.0 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,375.0 | 500.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| transpose | 1 × 3 | 309.5 | 112.5 | 2.75× faster |
| 3D vector absolute value | pre-existing rows | 253.9 | 92.1 | 2.76× faster |
| integer operator.subtract | 3 elements, int64 | 309.5 | 112.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,730.0 | 1,710.0 | 2.77× faster |
| Output reuse: stack | 8 × 3, float64 | 1,715.0 | 620.0 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 840.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,000.0 | 720.0 | 2.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,020.0 | 1,445.0 | 2.78× faster |
| Array method: any | 3 elements | 720.0 | 258.5 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 253.5 | 90.7 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,600.0 | 4,850.0 | 2.80× faster |
| transpose | 16 × 64 | 314.5 | 112.0 | 2.81× faster |
| array equiv | 3 elements | 1,040.5 | 370.5 | 2.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 810.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,950.0 | 4,600.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,030.0 | 720.0 | 2.82× faster |
| count nonzero | 3 elements | 218.0 | 77.0 | 2.83× faster |
| outer | 1,024 elements | 6,496.5 | 2,293.5 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: not equal | 8 × 3, float64 | 510.0 | 180.0 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| reshape | 3 elements | 502.5 | 176.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,230.0 | 430.0 | 2.86× faster |
| Arguments: reshape copy | 8 × 3, float64 | 875.0 | 305.0 | 2.87× faster |
| diff | 1,024 elements | 1,599.5 | 557.5 | 2.87× faster |
| Output reuse: clip | 8 × 3, float64 | 1,470.0 | 510.0 | 2.88× faster |
| clip | 1,024 elements | 1,774.5 | 615.6 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D vector negation | pre-existing rows | 261.9 | 90.4 | 2.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,767.5 | 609.5 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| isneginf | 1,024 elements | 1,083.0 | 371.5 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,300.0 | 4,549.5 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,802.5 | 616.0 | 2.93× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,300.0 | 2.93× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 730.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 2,250.0 | 2.93× faster |
| divmod | 3 elements | 581.6 | 198.2 | 2.93× faster |
| stack | 1,024 elements | 1,928.2 | 654.6 | 2.95× faster |
| sort | 3 elements, non-monotonic | 563.0 | 190.5 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 720.0 | 2.96× faster |
| ones | 1,024 elements | 842.0 | 284.5 | 2.96× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,960.0 | 660.0 | 2.97× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 900.0 | 300.0 | 3.00× faster |
| trace | 32 × 32 | 753.0 | 250.5 | 3.01× faster |
| intp | scalar 1,024 | 212.0 | 70.5 | 3.01× faster |
| int64 | scalar 3 | 210.5 | 70.0 | 3.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 770.0 | 3.01× faster |
| all | 1,024 elements | 1,333.0 | 441.7 | 3.02× faster |
| Arguments: interp period | 512 elements | 10,610.0 | 3,510.0 | 3.02× faster |
| intp | scalar 3 | 214.5 | 70.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| trace | 1 × 3 | 737.0 | 242.0 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,495.0 | 490.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 950.0 | 3.05× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,404.9 | 5,030.0 | 3.06× faster |
| random.randint | 1,024 elements | 9,728.0 | 3,165.5 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 15,030.0 | 4,890.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| int64 | scalar 1,024 | 215.5 | 70.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| isinf | 3 elements | 385.0 | 124.5 | 3.09× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 200.0 | 3.10× faster |
| fliplr | 3 elements | 275.0 | 88.0 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,150.0 | 3.13× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,099.9 | 350.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,390.0 | 760.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,850.0 | 5,000.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,350.0 | 2,000.0 | 3.17× faster |
| frombuffer.offset | 3 elements | 410.5 | 129.0 | 3.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,910.0 | 600.0 | 3.18× faster |
| Array protocol: iter | 3 int64 elements | 493.3 | 154.6 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,140.0 | 4,725.0 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,700.0 | 5,200.0 | 3.21× faster |
| around | 1,024 elements | 897.5 | 279.0 | 3.22× faster |
| fliplr | 1,024 elements | 283.5 | 88.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 16,014.9 | 4,960.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 417.0 | 129.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,070.0 | 640.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,450.0 | 2,300.0 | 3.24× faster |
| broadcast arrays | 3 elements | 925.5 | 285.5 | 3.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,720.5 | 5,436.7 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 3,705.0 | 1,135.0 | 3.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| random.rand | 3 elements | 447.0 | 136.5 | 3.27× faster |
| Array method: any | 1,024 elements | 883.0 | 269.0 | 3.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| stack | 3 elements | 1,421.1 | 431.4 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| matmul | 3 elements | 490.9 | 148.7 | 3.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 330.0 | 3.30× faster |
| flatnonzero | 3 elements | 753.5 | 228.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 4,700.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 4,700.0 | 3.32× faster |
| positive | 1,024 elements | 629.9 | 189.7 | 3.32× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,999.5 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,300.0 | 3.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,640.0 | 490.0 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,300.0 | 3.35× faster |
| matmul | 1,024 elements | 921.6 | 275.2 | 3.35× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,525.0 | 750.0 | 3.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 640.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,749.5 | 2,000.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,050.0 | 3.38× faster |
| Array method: sum | 1,024 elements | 569.5 | 168.3 | 3.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 650.0 | 3.38× faster |
| broadcast arrays | 1,024 elements | 944.0 | 278.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| cumprod | 1,024 elements | 4,464.5 | 1,312.5 | 3.40× faster |
| moveaxis | 16 × 64 | 2,022.0 | 592.0 | 3.42× faster |
| round | 1,024 elements | 891.0 | 260.5 | 3.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| moveaxis | 1 × 3 | 2,022.0 | 589.0 | 3.43× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 260.0 | 3.46× faster |
| identity | 32 × 32 | 1,380.5 | 398.5 | 3.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| diff | 3 elements | 1,374.5 | 395.0 | 3.48× faster |
| distance | 1,024 elements | 1,857.2 | 532.4 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,960.0 | 560.0 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 610.0 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 6,015.0 | 1,710.0 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,970.0 | 560.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,250.0 | 3.52× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,710.0 | 1,620.0 | 3.52× faster |
| nonzero | 1,024 elements | 2,288.0 | 648.5 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 554.6 | 156.9 | 3.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| ix  | 1,024 elements | 1,718.5 | 481.1 | 3.57× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 260.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 7,858.5 | 2,188.0 | 3.59× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 470.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as left operand | 573.6 | 158.4 | 3.62× faster |
| vecdot | 3 elements | 408.5 | 112.5 | 3.63× faster |
| Array method: sum | 3 elements | 400.9 | 110.4 | 3.63× faster |
| linspace: dtype=int64 | 512 samples | 4,420.0 | 1,215.0 | 3.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| ones like | 1,024 elements | 1,027.5 | 280.5 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,166.5 | 7,381.3 | 3.68× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 220.0 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 538.5 | 145.7 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| take | 3 elements | 662.5 | 179.0 | 3.70× faster |
| isposinf | 1,024 elements | 1,379.0 | 372.5 | 3.70× faster |
| Array protocol: iter | 1,024 int64 elements | 25,864.5 | 6,983.7 | 3.70× faster |
| hstack | 1,024 elements | 1,395.1 | 376.0 | 3.71× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,410.0 | 380.0 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 574.1 | 154.6 | 3.71× faster |
| broadcast shapes | 1,024 elements | 876.0 | 235.5 | 3.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| identity | 2 × 2 | 1,091.5 | 292.0 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 555.5 | 148.5 | 3.74× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,995.0 | 800.0 | 3.74× faster |
| ix  | 3 elements | 1,797.7 | 480.1 | 3.74× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,405.0 | 375.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| ravel multi index | 3 elements | 621.5 | 165.5 | 3.76× faster |
| operator.matmul | 1,024 elements | 922.5 | 245.5 | 3.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 580.0 | 3.76× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,770.0 | 1,260.0 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 555.8 | 146.8 | 3.79× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,790.0 | 1,265.0 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,120.0 | 1,350.0 | 3.79× faster |
| dot | 1,024 elements | 826.5 | 217.6 | 3.80× faster |
| rollaxis | 16 × 64 | 501.5 | 132.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 553.8 | 145.5 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 562.8 | 147.7 | 3.81× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 558.9 | 146.6 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,110.0 | 1,340.0 | 3.81× faster |
| broadcast shapes | 3 elements | 900.5 | 236.0 | 3.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,750.0 | 3.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,800.0 | 730.0 | 3.84× faster |
| rollaxis | 1 × 3 | 502.5 | 131.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 574.6 | 149.7 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 770.0 | 200.0 | 3.85× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| inner | 1,024 elements | 886.5 | 229.0 | 3.87× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,955.0 | 505.0 | 3.87× faster |
| flatnonzero | 1,024 elements | 2,736.0 | 705.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 573.0 | 147.3 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 594.4 | 152.3 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 585.8 | 149.9 | 3.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,084.9 | 2,310.0 | 3.93× faster |
| Output reuse: amax | 512 × 3, float64 | 8,520.0 | 2,160.0 | 3.94× faster |
| integer operator.matmul | 3 elements, int64 | 496.5 | 125.7 | 3.95× faster |
| radians | 1,024 elements | 1,251.1 | 316.6 | 3.95× faster |
| linspace: dtype=bool | 512 samples | 4,000.0 | 1,010.0 | 3.96× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,130.0 | 1,040.0 | 3.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,265.0 | 4,080.0 | 3.99× faster |
| linspace: retstep=True | 512 samples | 3,435.0 | 860.0 | 3.99× faster |
| integer divide | 3 elements, int64 | 549.6 | 137.5 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| deg2rad | 1,024 elements | 1,208.0 | 301.4 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 597.9 | 148.6 | 4.02× faster |
| 2D vector addition | indexed row, tuple as right operand | 587.4 | 145.3 | 4.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 1,000.0 | 4.05× faster |
| integer true divide | 3 elements, int64 | 587.3 | 144.9 | 4.05× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,715.0 | 3,625.0 | 4.06× faster |
| where | 3 elements | 528.3 | 130.0 | 4.06× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,250.0 | 1,045.0 | 4.07× faster |
| expand dims | 1,024 elements | 1,183.5 | 290.5 | 4.07× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 606.6 | 147.9 | 4.10× faster |
| eye | 2 × 2 | 1,111.0 | 270.5 | 4.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,565.0 | 3,545.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| expand dims | 3 elements | 1,187.5 | 288.5 | 4.12× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,930.0 | 710.0 | 4.13× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,400.0 | 1,065.0 | 4.13× faster |
| Output reuse: var | 512 × 3, float64 | 14,490.0 | 3,500.0 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,930.0 | 6,960.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| squared length | 1,024 elements | 860.4 | 205.7 | 4.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| broadcast to | 3 elements | 1,620.5 | 383.5 | 4.23× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 467.9 | 109.6 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,700.0 | 1,100.0 | 4.27× faster |
| full like | 3 elements | 605.0 | 141.5 | 4.28× faster |
| integer operator.true divide | 3 elements, int64 | 582.0 | 135.9 | 4.28× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,290.0 | 300.0 | 4.30× faster |
| split | 1,024 elements | 4,915.0 | 1,137.5 | 4.32× faster |
| operator.matmul | 3 elements | 461.0 | 106.5 | 4.33× faster |
| full | 3 elements | 480.5 | 111.0 | 4.33× faster |
| cumsum | 1,024 elements | 4,373.0 | 1,009.5 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| broadcast to | 1,024 elements | 1,660.0 | 383.0 | 4.33× faster |
| 2D vector addition | existing row, tuple as left operand | 490.2 | 113.1 | 4.33× faster |
| Arguments: var correction | 512 × 3, float64 | 14,615.0 | 3,370.0 | 4.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,090.0 | 6,930.0 | 4.34× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,180.0 | 1,650.0 | 4.35× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 482.3 | 110.7 | 4.36× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,700.0 | 390.0 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,190.0 | 6,000.0 | 4.37× faster |
| zeros like: dtype=bool | 8 elements | 875.0 | 200.0 | 4.38× faster |
| array split | 1,024 elements | 4,412.0 | 1,005.5 | 4.39× faster |
| 3D vector addition | existing row, tuple as left operand | 499.7 | 113.6 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 524.0 | 119.1 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,520.0 | 345.0 | 4.41× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,954.9 | 670.0 | 4.41× faster |
| std | 1,024 elements | 5,960.0 | 1,351.0 | 4.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 503.0 | 113.9 | 4.42× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 540.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D vector addition | existing row, tuple as right operand | 482.8 | 108.7 | 4.44× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,400.0 | 540.0 | 4.44× faster |
| unique: return index | 512 elements | 8,760.0 | 1,970.0 | 4.45× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,425.0 | 770.0 | 4.45× faster |
| 2D vector subtraction | existing row, tuple as left operand | 496.2 | 110.8 | 4.48× faster |
| array split | 3 elements | 3,849.5 | 855.5 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,320.0 | 960.0 | 4.50× faster |
| 3D vector subtraction | existing row, tuple as left operand | 508.4 | 112.9 | 4.50× faster |
| Array method: all | 3 elements | 679.1 | 150.7 | 4.51× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,285.0 | 1,170.0 | 4.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 500.1 | 110.2 | 4.54× faster |
| interp.unordered | 3 elements | 563.0 | 123.0 | 4.58× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 501.8 | 109.5 | 4.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,880.0 | 6,280.0 | 4.60× faster |
| 2D vector subtraction | existing row, tuple as right operand | 505.6 | 109.8 | 4.60× faster |
| split | 3 elements | 4,353.0 | 943.5 | 4.61× faster |
| meshgrid | two 3-element vectors | 7,274.5 | 1,576.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 3D vector addition | existing row, tuple as right operand | 512.4 | 110.1 | 4.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,400.0 | 4.67× faster |
| 3D vector subtraction | existing row, tuple as right operand | 516.6 | 110.5 | 4.68× faster |
| repeat | 3 elements | 641.0 | 137.0 | 4.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,705.0 | 360.0 | 4.74× faster |
| linspace: endpoint=False | 512 samples | 3,185.0 | 670.0 | 4.75× faster |
| interp | 3 elements | 561.0 | 118.0 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 497.5 | 104.6 | 4.76× faster |
| zeros like: dtype=bool | 512 elements | 960.0 | 200.0 | 4.80× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,945.0 | 1,030.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 520.7 | 106.9 | 4.87× faster |
| inner | 3 elements | 449.0 | 92.0 | 4.88× faster |
| zeros like: dtype=float | 8 elements | 880.0 | 180.0 | 4.89× faster |
| degrees | 1,024 elements | 1,216.5 | 248.6 | 4.89× faster |
| rad2deg | 1,024 elements | 1,216.6 | 248.2 | 4.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 210.0 | 4.90× faster |
| array | 1,024 elements | 19,396.0 | 3,948.9 | 4.91× faster |
| zeros like: dtype=int | 8 elements | 890.0 | 180.0 | 4.94× faster |
| argwhere | 1,024 elements | 3,663.8 | 740.3 | 4.95× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,120.0 | 630.0 | 4.95× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,090.0 | 1,025.0 | 4.97× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,815.0 | 365.0 | 4.97× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,590.0 | 5,540.0 | 4.98× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,645.0 | 5,540.0 | 4.99× faster |
| Array method: mean | 1,024 elements | 1,595.5 | 319.5 | 4.99× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 210.0 | 5.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,820.0 | 360.0 | 5.06× faster |
| linalg.det | 32 × 32 | 6,313.8 | 1,247.8 | 5.06× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,640.0 | 5,050.0 | 5.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,844.9 | 5,040.0 | 5.13× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,274.9 | 5,510.0 | 5.13× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,805.0 | 935.0 | 5.14× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,355.0 | 5,510.0 | 5.15× faster |
| 2D vector dot product | pre-existing rows | 404.2 | 77.4 | 5.22× faster |
| 2D vector cross product | pre-existing rows | 399.2 | 76.4 | 5.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,935.0 | 370.0 | 5.23× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 170.0 | 5.24× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,410.0 | 650.0 | 5.25× faster |
| cross | 1,024 × 3 | 16,502.0 | 3,144.2 | 5.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,690.0 | 510.0 | 5.27× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,080.0 | 5,285.0 | 5.31× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 250.0 | 5.32× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,100.0 | 1,710.0 | 5.32× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=float | 512 elements | 1,070.0 | 200.0 | 5.35× faster |
| dot | 3 elements | 417.2 | 77.7 | 5.37× faster |
| zeros like: dtype=int | 512 elements | 1,075.0 | 200.0 | 5.38× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,160.0 | 215.0 | 5.40× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 235.0 | 5.45× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,780.0 | 510.0 | 5.45× faster |
| Output reuse: amin | 512 × 3, float64 | 8,530.0 | 1,550.0 | 5.50× faster |
| determinant | 32 × 32 | 6,630.3 | 1,203.4 | 5.51× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,820.0 | 510.0 | 5.53× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,795.0 | 5,020.0 | 5.54× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,990.0 | 1,260.0 | 5.55× faster |
| 3D vector dot product | pre-existing rows | 410.2 | 73.9 | 5.55× faster |
| diagflat | 32 elements | 2,559.0 | 458.5 | 5.58× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,465.0 | 260.0 | 5.63× faster |
| Output reuse: amax | 8 × 3, float64 | 1,410.0 | 250.0 | 5.64× faster |
| Array method: mean | 3 elements | 1,400.0 | 243.0 | 5.76× faster |
| ravel multi index | 1,024 elements | 3,706.0 | 638.5 | 5.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,150.0 | 1,735.0 | 5.85× faster |
| hstack | 3 elements | 974.8 | 166.1 | 5.87× faster |
| Output reuse: any | 8 × 3, float64 | 1,350.0 | 230.0 | 5.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,155.1 | 1,730.0 | 5.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,985.0 | 1,870.0 | 5.87× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 330.0 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,240.0 | 2,910.0 | 5.92× faster |
| Arguments: unique options | 512 elements | 18,165.0 | 3,050.0 | 5.96× faster |
| Output reuse: all | 8 × 3, float64 | 1,320.0 | 220.0 | 6.00× faster |
| 2D vector squared length | pre-existing rows | 421.9 | 70.1 | 6.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,395.0 | 2,390.0 | 6.02× faster |
| nansum | 1,024 elements, finite/NaN | 4,360.5 | 720.5 | 6.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| squared length | 3 elements | 448.9 | 73.5 | 6.11× faster |
| Output reuse: amin | 8 × 3, float64 | 1,420.0 | 230.0 | 6.17× faster |
| Array protocol: contains | 1,024 int64 elements | 1,282.7 | 207.0 | 6.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,180.0 | 190.0 | 6.21× faster |
| 3D vector squared length | pre-existing rows | 435.7 | 69.8 | 6.24× faster |
| around | 3 elements | 737.0 | 116.5 | 6.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 175.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,860.0 | 290.0 | 6.41× faster |
| isclose | 1,024 elements | 11,342.0 | 1,764.5 | 6.43× faster |
| random.uniform | 3 elements | 1,178.0 | 183.0 | 6.44× faster |
| zeros like | 1,024 elements | 988.5 | 153.5 | 6.44× faster |
| outer | 3 elements | 1,085.5 | 168.0 | 6.46× faster |
| argmin | 3 elements | 830.0 | 127.5 | 6.51× faster |
| ones | 3 elements | 597.9 | 91.5 | 6.53× faster |
| argmax | 3 elements | 846.5 | 129.0 | 6.56× faster |
| linspace: dtype=int64 | 8 samples | 3,675.0 | 560.0 | 6.56× faster |
| diagflat | 3 elements | 2,306.5 | 350.5 | 6.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| unique: return index | 8 elements | 2,930.0 | 440.0 | 6.66× faster |
| allclose | 1,024 elements | 11,685.0 | 1,753.5 | 6.66× faster |
| argsort | 3 elements, non-monotonic | 887.0 | 132.5 | 6.69× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,410.0 | 210.0 | 6.71× faster |
| ones like | 3 elements | 783.0 | 116.5 | 6.72× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,290.0 | 190.0 | 6.79× faster |
| tile | 1,024 elements | 2,254.5 | 331.0 | 6.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| searchsorted | 3 elements | 687.0 | 100.5 | 6.84× faster |
| sum | 1,024 elements | 1,217.7 | 172.9 | 7.04× faster |
| fabs | 1,024 elements | 2,129.5 | 300.0 | 7.10× faster |
| linspace | 1,024 elements | 3,394.7 | 476.6 | 7.12× faster |
| isneginf | 3 elements | 833.5 | 117.0 | 7.12× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| linspace: dtype=float64 | 8 samples | 3,255.0 | 450.0 | 7.23× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,390.0 | 190.0 | 7.32× faster |
| any | 3 elements | 1,200.0 | 164.0 | 7.32× faster |
| Arguments: interp period | 8 elements | 6,150.0 | 840.0 | 7.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 600.0 | 7.33× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,205.0 | 1,800.0 | 7.34× faster |
| interp.unordered | 1,024 elements | 40,670.1 | 5,491.0 | 7.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,860.0 | 250.0 | 7.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| round | 3 elements | 702.3 | 93.3 | 7.53× faster |
| cumsum | 3 elements | 998.0 | 132.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,950.0 | 1,050.0 | 7.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 950.0 | 7.58× faster |
| linspace: retstep=True | 8 samples | 2,960.0 | 390.0 | 7.59× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,905.0 | 250.0 | 7.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,600.0 | 7.62× faster |
| linspace: dtype=bool | 8 samples | 3,440.0 | 450.0 | 7.64× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 400.0 | 7.70× faster |
| ptp | 3 elements | 1,375.5 | 178.5 | 7.71× faster |
| linspace: endpoint=False | 8 samples | 2,750.0 | 350.0 | 7.86× faster |
| prod | 3 elements | 965.0 | 122.0 | 7.91× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,510.0 | 190.0 | 7.95× faster |
| zeros like | 3 elements | 739.8 | 92.9 | 7.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,000.0 | 1,000.0 | 8.00× faster |
| indices | 2 × 2 | 1,681.0 | 207.0 | 8.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,450.0 | 900.0 | 8.28× faster |
| any | 1,024 elements | 1,371.5 | 164.5 | 8.34× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| interp.periodic | 3 elements | 5,693.0 | 674.0 | 8.45× faster |
| cumprod | 3 elements | 970.4 | 114.7 | 8.46× faster |
| isposinf | 3 elements | 1,011.0 | 117.5 | 8.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean | 1,024 elements | 1,888.0 | 218.5 | 8.64× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,990.0 | 230.0 | 8.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,050.0 | 800.0 | 8.81× faster |
| amax | 3 elements | 998.1 | 112.8 | 8.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| amin | 3 elements | 983.4 | 107.8 | 9.12× faster |
| roll | 1,024 elements | 4,533.0 | 493.5 | 9.19× faster |
| 2D vector squared distance | pre-existing rows | 706.9 | 76.7 | 9.22× faster |
| 3D vector squared distance | pre-existing rows | 703.7 | 76.2 | 9.23× faster |
| clip | 3 elements | 1,369.1 | 147.5 | 9.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,450.0 | 800.0 | 9.31× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,880.0 | 200.0 | 9.40× faster |
| squared distance | 3 elements | 710.3 | 75.3 | 9.43× faster |
| sum | 3 elements | 1,032.6 | 109.0 | 9.47× faster |
| Output reuse: mean | 8 × 3, float64 | 2,430.0 | 255.0 | 9.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,590.0 | 270.0 | 9.59× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,595.0 | 270.0 | 9.61× faster |
| Output reuse: any | 512 × 3, float64 | 4,944.9 | 510.0 | 9.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 795.6 | 78.9 | 10.08× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,830.0 | 180.0 | 10.17× faster |
| linalg.norm | 3 elements | 799.4 | 78.6 | 10.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,245.0 | 900.1 | 10.27× faster |
| all | 3 elements | 1,155.8 | 110.6 | 10.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 600.0 | 10.50× faster |
| 3D vector length (norm) | pre-existing rows | 832.0 | 79.1 | 10.52× faster |
| 3D vector distance | pre-existing rows | 1,151.3 | 109.2 | 10.54× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,591.5 | 1,853.5 | 10.57× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,350.0 | 600.0 | 10.58× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,350.0 | 600.0 | 10.58× faster |
| nansum | 3 elements, finite/NaN | 2,312.0 | 217.0 | 10.65× faster |
| 2D vector distance | pre-existing rows | 1,174.5 | 109.5 | 10.73× faster |
| mean | 3 elements | 1,675.0 | 153.5 | 10.91× faster |
| distance | 3 elements | 1,137.5 | 104.0 | 10.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 600.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,811.0 | 1,658.0 | 11.35× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,000.0 | 600.0 | 11.67× faster |
| determinant | 3 × 3 | 1,536.0 | 131.6 | 11.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,225.0 | 190.0 | 11.71× faster |
| 3D vector normalization | pre-existing rows | 1,245.8 | 106.1 | 11.74× faster |
| linalg.det | 3 × 3 | 1,520.7 | 129.5 | 11.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,850.0 | 240.0 | 11.88× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,150.0 | 600.0 | 11.92× faster |
| Output reuse: std | 8 × 3, float64 | 5,820.0 | 485.0 | 12.00× faster |
| Output reuse: all | 512 × 3, float64 | 5,815.0 | 480.0 | 12.11× faster |
| normalize | 3 elements | 1,216.2 | 99.7 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,495.0 | 450.0 | 12.21× faster |
| random.randint | 3 elements | 2,888.0 | 233.5 | 12.37× faster |
| 2D vector normalization | pre-existing rows | 1,231.6 | 98.8 | 12.47× faster |
| Arguments: unique equal nan | 8 elements | 5,160.0 | 410.0 | 12.59× faster |
| unique: axis=0, return counts | 512 × 2 | 139,090.0 | 10,920.0 | 12.74× faster |
| unique: return counts | 8 elements | 5,255.0 | 400.0 | 13.14× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,655.0 | 11,870.0 | 13.28× faster |
| unique: axis=0, return index | 512 × 2 | 141,550.0 | 10,550.0 | 13.42× faster |
| roll | 3 elements | 4,294.5 | 315.5 | 13.61× faster |
| linspace | 3 elements | 2,719.0 | 197.8 | 13.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,540.0 | 610.0 | 14.00× faster |
| tile | 3 elements | 1,966.0 | 140.0 | 14.04× faster |
| argwhere | 3 elements | 1,621.7 | 114.9 | 14.11× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,120.0 | 610.0 | 14.95× faster |
| nanmax | 3 elements, finite/NaN | 1,648.0 | 108.5 | 15.19× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,810.0 | 380.0 | 15.29× faster |
| Arguments: unique options | 8 elements | 9,269.9 | 605.0 | 15.32× faster |
| nanmin | 3 elements, finite/NaN | 1,681.5 | 107.5 | 15.64× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,030.0 | 380.0 | 15.87× faster |
| Arguments: var correction | 8 × 3, float64 | 5,640.0 | 355.0 | 15.89× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,819.8 | 12,085.0 | 16.04× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,865.0 | 360.0 | 16.29× faster |
| Array protocol: contains | 3 int64 elements | 1,096.1 | 64.6 | 16.97× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,610.0 | 330.0 | 17.00× faster |
| Arguments: std correction | 8 × 3, float64 | 6,205.0 | 360.0 | 17.24× faster |
| unique | 3 elements | 4,900.0 | 220.6 | 22.21× faster |
| std | 3 elements | 5,224.0 | 214.0 | 24.41× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,869.9 | 700.0 | 28.39× faster |
| unique: axis=0, return index | 8 × 2 | 16,360.0 | 520.0 | 31.46× faster |
| isclose | 3 elements | 8,618.0 | 267.5 | 32.22× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,580.0 | 690.0 | 32.72× faster |
| unique: axis=0, return counts | 8 × 2 | 18,635.0 | 530.0 | 35.16× faster |
| allclose | 3 elements | 10,357.0 | 152.5 | 67.91× faster |
| 3D vector cross product | pre-existing rows | 11,770.0 | 99.1 | 118.77× faster |
| cross | 3 elements | 11,457.0 | 93.6 | 122.40× faster |
| Array protocol: repr | 3 int64 elements | 13,100.0 | 106.7 | 122.77× faster |
| coplanar | 4 points | 14,698.5 | 53.0 | 277.33× faster |
| coplanar | 1,024 points | 710,736.8 | 978.0 | 726.72× faster |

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
