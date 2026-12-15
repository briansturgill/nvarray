# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 13:29 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1895/1997**
Median nvarray vs NumPy: **2.58× faster** · Average nvarray vs NumPy: **4.53× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| argmin **NumPy wins** | 1,024 elements | 1,339.5 | 5,201.5 | 3.88× slower |
| minimum **NumPy wins** | 1,024 elements | 799.6 | 2,950.0 | 3.69× slower |
| maximum **NumPy wins** | 1,024 elements | 810.3 | 2,930.0 | 3.62× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 810.0 | 2,710.0 | 3.35× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 810.0 | 2,650.0 | 3.27× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,430.0 | 4,430.0 | 3.10× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,450.0 | 4,330.0 | 2.99× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 800.0 | 2,320.0 | 2.90× slower |
| argmax **NumPy wins** | 1,024 elements | 1,315.0 | 3,788.5 | 2.88× slower |
| ceil **NumPy wins** | 1,024 elements | 727.3 | 2,049.0 | 2.82× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 840.0 | 2,350.0 | 2.80× slower |
| rint **NumPy wins** | 1,024 elements | 788.5 | 1,979.0 | 2.51× slower |
| floor **NumPy wins** | 1,024 elements | 732.2 | 1,802.4 | 2.46× slower |
| fmin.different **NumPy wins** | 1,024 elements | 877.0 | 2,096.5 | 2.39× slower |
| fmax **NumPy wins** | 1,024 elements | 917.0 | 2,112.5 | 2.30× slower |
| fmin **NumPy wins** | 1,024 elements | 937.5 | 2,125.0 | 2.27× slower |
| trunc **NumPy wins** | 1,024 elements | 765.0 | 1,717.0 | 2.24× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,000.0 | 4,000.0 | 2.00× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,500.0 | 3,000.0 | 2.00× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,550.0 | 3,080.0 | 1.99× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,940.0 | 1.97× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,460.0 | 2,810.0 | 1.92× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,465.0 | 2,780.0 | 1.90× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 3,900.0 | 1.86× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,683.3 | 4,842.0 | 1.80× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,510.0 | 2,720.0 | 1.80× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 710.0 | 1,250.0 | 1.76× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 660.0 | 1,110.0 | 1.68× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 3,400.0 | 1.62× slower |
| Array method: max **NumPy wins** | 1,024 elements | 967.1 | 1,496.9 | 1.55× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,400.0 | 1.55× slower |
| Array method: min **NumPy wins** | 1,024 elements | 992.3 | 1,504.6 | 1.52× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 700.0 | 1,030.0 | 1.47× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,305.5 | 4,846.2 | 1.47× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,590.0 | 2,310.0 | 1.45× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,530.0 | 6,550.0 | 1.45× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,123.9 | 3,014.3 | 1.42× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 4,950.0 | 6,660.0 | 1.35× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,810.0 | 3,740.0 | 1.33× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,500.0 | 11,250.0 | 1.32× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 660.0 | 870.0 | 1.32× slower |
| logical and **NumPy wins** | 1,024 elements | 1,568.2 | 2,063.9 | 1.32× slower |
| sign **NumPy wins** | 1,024 elements | 1,520.5 | 1,997.6 | 1.31× slower |
| true divide **NumPy wins** | 1,024 elements | 1,103.7 | 1,446.6 | 1.31× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 6,600.0 | 1.27× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,320.0 | 1,670.0 | 1.27× slower |
| equal **NumPy wins** | 1,024 elements | 717.5 | 900.1 | 1.25× slower |
| not equal **NumPy wins** | 1,024 elements | 687.7 | 858.0 | 1.25× slower |
| searchsorted **NumPy wins** | 1,024 elements | 16,684.0 | 20,515.0 | 1.23× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,140.0 | 1,392.6 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 6,800.0 | 1.21× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 5,200.0 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 6,250.0 | 1.20× slower |
| logical or **NumPy wins** | 1,024 elements | 1,551.5 | 1,852.7 | 1.19× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 4,400.0 | 1.19× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 5,200.0 | 1.18× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 22,133.0 | 26,071.0 | 1.18× slower |
| round **NumPy wins** | 1,024 elements | 1,560.7 | 1,814.5 | 1.16× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,340.0 | 5,020.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 24,200.0 | 1.15× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 5,300.0 | 1.15× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 5,400.0 | 1.15× slower |
| around **NumPy wins** | 1,024 elements | 1,684.0 | 1,932.5 | 1.15× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 6,300.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,100.0 | 23,400.0 | 1.11× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,250.0 | 6,825.0 | 1.09× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 238.6 | 260.0 | 1.09× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,800.0 | 1.09× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 6,600.0 | 1.08× slower |
| divide **NumPy wins** | 1,024 elements | 1,019.4 | 1,098.2 | 1.08× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,365.0 | 20,860.0 | 1.08× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,225.0 | 8,830.1 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 23,700.0 | 1.07× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 5,400.0 | 1.07× slower |
| sqrt out **NumPy wins** | 512 elements | 780.0 | 830.0 | 1.06× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,290.2 | 8,816.8 | 1.06× slower |
| log **NumPy wins** | 1,024 elements | 5,887.0 | 6,257.0 | 1.06× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,650.0 | 23,900.0 | 1.06× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,357.0 | 8,785.5 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 4,400.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,505.0 | 22,520.0 | 1.05× slower |
| Arguments: clip aliases **NumPy wins** | 512 × 3, float64 | 3,215.0 | 3,340.0 | 1.04× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,070.0 | 8,340.0 | 1.03× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 920.0 | 950.0 | 1.03× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,100.0 | 3,200.0 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 6,500.0 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 6,168.5 | 6,354.0 | 1.03× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,700.0 | 1.03× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,435.0 | 18,870.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 89.5 | 91.0 | 1.02× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 72,815.0 | 73,930.0 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 6,700.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 90.0 | 91.0 | 1.01× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,330.0 | 8,420.0 | 1.01× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 25,626.5 | 25,699.5 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 3,700.0 | same speed |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,100.0 | 10,100.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 5,200.0 | same speed |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 4,300.0 | same speed |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.2 | 53.2 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.3 | 1.00× faster |
| ascontiguousarray | 3 elements | 91.0 | 90.5 | 1.01× faster |
| Array method: tobytes | 3 elements | 98.5 | 97.7 | 1.01× faster |
| ascontiguousarray | 1,024 elements | 89.5 | 88.5 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,045.0 | 7,950.0 | 1.01× faster |
| random.rand | 1,024 elements | 7,235.5 | 7,145.0 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 6,500.0 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 20,250.0 | 1.02× faster |
| arctan | 1,024 elements | 6,175.5 | 6,063.5 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 5,200.0 | 1.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,870.0 | 73,140.0 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 334.3 | 324.8 | 1.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 3,400.0 | 1.03× faster |
| divmod | 1,024 elements | 14,086.0 | 13,679.0 | 1.03× faster |
| round.decimals | 1,024 elements | 4,124.0 | 4,000.0 | 1.03× faster |
| bincount | 1,024 elements | 1,554.0 | 1,494.5 | 1.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,735.0 | 9,350.0 | 1.04× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 1,410.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 9,300.0 | 1.04× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,680.0 | 1,610.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 9,000.0 | 1.04× faster |
| log1p | 1,024 elements | 7,793.0 | 7,411.5 | 1.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,650.0 | 19,600.0 | 1.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 20,300.0 | 1.05× faster |
| arcsin | 1,024 elements | 6,981.0 | 6,618.0 | 1.05× faster |
| integer divmod | 1,024 elements, int64 | 9,328.7 | 8,835.4 | 1.06× faster |
| around.decimals | 1,024 elements | 4,226.5 | 4,000.0 | 1.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 4,300.0 | 1.06× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| Output reuse: less | 512 × 3, float64 | 890.0 | 840.0 | 1.06× faster |
| Output reuse: greater | 512 × 3, float64 | 890.0 | 840.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,400.0 | 9,800.0 | 1.06× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,480.0 | 9,825.0 | 1.07× faster |
| operator.divmod | 1,024 elements | 9,091.4 | 8,462.0 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 5,300.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,700.0 | 19,150.0 | 1.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,815.0 | 74,655.0 | 1.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 5,900.0 | 1.08× faster |
| integer negative | 1,024 elements, int64 | 690.6 | 636.0 | 1.09× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 5,800.0 | 1.09× faster |
| vecdot | 1,024 elements | 955.5 | 878.5 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,800.0 | 18,150.0 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,250.0 | 8,465.0 | 1.09× faster |
| Array method: tolist | 3 elements | 139.9 | 128.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 20,100.0 | 1.09× faster |
| isinf | 1,024 elements | 1,025.5 | 935.5 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,550.0 | 1.10× faster |
| isnan | 1,024 elements | 887.5 | 806.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,200.0 | 20,100.0 | 1.10× faster |
| exp | 1,024 elements | 5,740.5 | 5,196.0 | 1.10× faster |
| greater | 1,024 elements | 701.0 | 634.3 | 1.11× faster |
| logical not | 1,024 elements | 1,204.9 | 1,089.4 | 1.11× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,650.0 | 3,300.0 | 1.11× faster |
| integer equal | 1,024 elements, int64 | 769.8 | 695.2 | 1.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,700.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,300.0 | 18,300.0 | 1.11× faster |
| less | 1,024 elements | 710.6 | 640.4 | 1.11× faster |
| hypot | 1,024 elements | 5,315.0 | 4,787.4 | 1.11× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,760.0 | 73,320.0 | 1.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 4,100.0 | 1.12× faster |
| integer operator.negative | 1,024 elements, int64 | 708.8 | 631.3 | 1.12× faster |
| Array method: tolist | 1,024 elements | 16,740.0 | 14,892.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: equal | 512 × 3, float64 | 910.0 | 805.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,960.5 | 80,444.5 | 1.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 860.0 | 760.0 | 1.13× faster |
| interp | 1,024 elements | 8,141.5 | 7,164.5 | 1.14× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,390.0 | 6,500.0 | 1.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,655.0 | 20,745.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,661.5 | 67,998.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| arctan2 | 1,024 elements | 13,571.0 | 11,847.0 | 1.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,115.0 | 2,700.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| amin | 1,024 elements | 1,790.3 | 1,531.6 | 1.17× faster |
| integer not equal | 1,024 elements, int64 | 796.2 | 680.8 | 1.17× faster |
| amax | 1,024 elements | 1,719.6 | 1,470.1 | 1.17× faster |
| Output reuse: greater equal | 512 × 3, float64 | 890.0 | 760.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,500.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,079.5 | 59,710.5 | 1.17× faster |
| ptp | 1,024 elements | 3,058.0 | 2,578.5 | 1.19× faster |
| integer less | 1,024 elements, int64 | 800.3 | 674.6 | 1.19× faster |
| integer greater equal | 1,024 elements, int64 | 822.9 | 691.5 | 1.19× faster |
| Output reuse: power | 512 × 3, float64 | 26,940.0 | 22,570.0 | 1.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,600.0 | 1.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,500.0 | 1.20× faster |
| integer greater | 1,024 elements, int64 | 820.1 | 681.9 | 1.20× faster |
| floor divide | 1,024 elements | 14,971.5 | 12,443.0 | 1.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,500.0 | 17,800.0 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,727.0 | 46,916.5 | 1.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,300.0 | 1.21× faster |
| integer less equal | 1,024 elements, int64 | 833.6 | 686.8 | 1.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,310.0 | 5,190.0 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 3,700.0 | 1.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,920.0 | 7,310.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 4,500.0 | 1.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 4,500.0 | 1.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,500.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 266.5 | 218.0 | 1.22× faster |
| greater equal | 1,024 elements | 701.0 | 572.4 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,265.0 | 12,430.0 | 1.23× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,235.0 | 12,390.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,900.0 | 1.23× faster |
| expm1 | 1,024 elements | 6,547.5 | 5,319.5 | 1.23× faster |
| Output reuse: exp | 512 × 3, float64 | 7,880.0 | 6,400.0 | 1.23× faster |
| less equal | 1,024 elements | 711.7 | 576.4 | 1.23× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,940.0 | 2,370.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 216.0 | 174.0 | 1.24× faster |
| copysign | 1,024 elements | 2,821.0 | 2,260.5 | 1.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 750.0 | 600.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 4,300.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 3,500.0 | 1.26× faster |
| isfinite | 1,024 elements | 951.0 | 756.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 18,200.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,850.0 | 18,150.0 | 1.26× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,965.0 | 5,520.0 | 1.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,400.0 | 1.26× faster |
| sin out | 512 elements | 2,970.0 | 2,340.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,350.0 | 17,600.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,300.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,450.0 | 7,400.0 | 1.28× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 125.0 | 1.28× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,755.0 | 4,495.0 | 1.28× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,510.0 | 1,960.0 | 1.28× faster |
| clip | 1,024 elements | 2,928.0 | 2,281.7 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,500.0 | 17,400.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,100.0 | 7,800.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,200.0 | 17,900.0 | 1.30× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 9,100.0 | 1.30× faster |
| random.uniform | 1,024 elements | 9,410.0 | 7,241.5 | 1.30× faster |
| integer operator.not equal | 1,024 elements, int64 | 857.7 | 658.8 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,400.0 | 17,200.0 | 1.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 4,300.0 | 1.30× faster |
| power | 1,024 elements | 18,081.0 | 13,837.5 | 1.31× faster |
| Arguments: array copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,450.0 | 17,900.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,700.0 | 7,400.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,350.0 | 7,100.0 | 1.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,800.0 | 1.32× faster |
| pow | 1,024 elements | 18,242.0 | 13,770.0 | 1.32× faster |
| integer operator.less | 1,024 elements, int64 | 873.2 | 659.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,450.0 | 2,600.0 | 1.33× faster |
| Array method: transpose | 3 elements | 269.0 | 202.5 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.5 | 130.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,300.0 | 1.33× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,700.0 | 8,000.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,100.0 | 7,550.0 | 1.34× faster |
| integer operator.equal | 1,024 elements, int64 | 886.0 | 659.4 | 1.34× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 7,200.0 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 4,300.0 | 1.35× faster |
| Arguments: bincount weights | 512 elements | 1,160.0 | 860.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,800.0 | 8,000.0 | 1.35× faster |
| integer operator.greater | 1,024 elements, int64 | 913.5 | 676.2 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 7,400.0 | 1.35× faster |
| integer floor divide | 1,024 elements, int64 | 8,235.7 | 6,087.3 | 1.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 4,500.0 | 1.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 911.3 | 669.5 | 1.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,300.0 | 1.36× faster |
| remainder | 3 elements | 470.0 | 342.0 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| operator.floordiv | 1,024 elements | 8,136.9 | 5,908.2 | 1.38× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,850.0 | 18,750.0 | 1.38× faster |
| Output reuse: invert | 512 × 3, int64 | 1,200.0 | 870.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 3,400.0 | 1.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,600.0 | 13,450.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 4,700.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 14,550.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 5,000.0 | 1.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,200.0 | 13,700.0 | 1.40× faster |
| signbit | 1,024 elements | 947.0 | 675.5 | 1.40× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,350.0 | 15,200.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.0 | 14,300.0 | 1.41× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,730.0 | 1,930.0 | 1.41× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,300.0 | 4,450.0 | 1.42× faster |
| integer operator.greater equal | 1,024 elements, int64 | 936.5 | 660.2 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,600.0 | 12,400.0 | 1.42× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 8,800.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,300.0 | 1.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,150.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 138.0 | 96.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 3,350.0 | 1.43× faster |
| float64 | scalar 1,024 | 138.5 | 96.5 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 6,400.0 | 1.44× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 360.0 | 1.44× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 360.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,500.0 | 3,800.0 | 1.45× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 380.0 | 1.45× faster |
| iterable | 1,024 elements | 131.0 | 90.5 | 1.45× faster |
| Array method: reshape | 1,024 elements | 215.2 | 148.6 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 12,900.0 | 1.45× faster |
| count nonzero | 1,024 elements | 1,025.5 | 704.5 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,800.0 | 13,600.0 | 1.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,850.0 | 14,300.0 | 1.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 14,550.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,500.0 | 12,600.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 3,200.0 | 1.47× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,470.0 | 1,000.0 | 1.47× faster |
| iterable | 3 elements | 132.5 | 90.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 3,800.0 | 1.47× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,500.0 | 1.49× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 6,500.0 | 1.49× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,950.0 | 1.49× faster |
| integer maximum | 1,024 elements, int64 | 812.5 | 542.9 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 11,800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,160.0 | 770.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,800.0 | 13,800.0 | 1.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,900.0 | 7,200.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,535.0 | 1,670.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,650.0 | 2,400.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,300.0 | 10,000.0 | 1.53× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,225.0 | 800.0 | 1.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,150.0 | 16,300.0 | 1.54× faster |
| random.randint | 1,024 elements | 12,180.0 | 7,881.0 | 1.55× faster |
| Output reuse: log2 | 512 × 3, float64 | 12,975.0 | 8,395.0 | 1.55× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 10,400.0 | 1.55× faster |
| log2 | 1,024 elements | 9,278.5 | 5,993.5 | 1.55× faster |
| random.seed | seed value | 1,471.0 | 947.5 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,800.0 | 1.55× faster |
| bitwise or | 1,024 elements | 1,041.4 | 670.2 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.0 | 12,200.0 | 1.56× faster |
| atleast 1d | 3 elements | 281.5 | 180.5 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,255.0 | 4,010.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,450.0 | 2,850.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,750.0 | 2,400.0 | 1.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 38,340.0 | 24,520.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,850.0 | 3,100.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 4,600.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 429.1 | 274.0 | 1.57× faster |
| pow | 3 elements | 477.5 | 303.8 | 1.57× faster |
| power | 3 elements | 481.8 | 304.9 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,400.0 | 9,100.0 | 1.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,850.0 | 15,700.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 3,600.0 | 1.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 1,460.0 | 920.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,850.0 | 12,500.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,400.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 3,200.0 | 1.59× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 11,500.0 | 1.60× faster |
| fromiter | 1,024 elements | 18,193.0 | 11,365.5 | 1.60× faster |
| Array method: ravel | 1,024 elements | 145.8 | 90.8 | 1.61× faster |
| sinh | 1,024 elements | 8,976.5 | 5,590.0 | 1.61× faster |
| arange | 1,024 elements | 882.3 | 549.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| Array method: reshape | 3 elements | 214.6 | 133.2 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,700.0 | 8,500.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,350.0 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,300.0 | 16,300.0 | 1.61× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,550.0 | 2,200.0 | 1.61× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,535.0 | 2,805.0 | 1.62× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 790.0 | 1.62× faster |
| integer minimum | 1,024 elements, int64 | 863.0 | 532.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,000.0 | 16,000.0 | 1.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,810.0 | 2,340.0 | 1.63× faster |
| bitwise not | 1,024 elements | 1,022.7 | 628.1 | 1.63× faster |
| atleast 1d | 1,024 elements | 294.0 | 180.5 | 1.63× faster |
| diagonal | 1 × 3 | 726.5 | 446.0 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,700.0 | 1.63× faster |
| invert | 1,024 elements | 1,028.0 | 628.9 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,060.0 | 1,870.0 | 1.64× faster |
| right shift | 1,024 elements | 2,270.8 | 1,386.4 | 1.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,540.0 | 940.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 3,200.0 | 1.64× faster |
| multiply | 3 elements | 420.1 | 255.4 | 1.64× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,210.0 | 7,420.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,750.0 | 4,100.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,700.0 | 15,600.0 | 1.65× faster |
| add | 3 elements | 423.2 | 256.8 | 1.65× faster |
| subtract | 3 elements | 456.5 | 277.0 | 1.65× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,335.0 | 810.0 | 1.65× faster |
| arcsin | 3 elements | 541.0 | 328.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 4,300.0 | 1.65× faster |
| bitwise invert | 1,024 elements | 1,040.9 | 629.9 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,700.0 | 15,550.0 | 1.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,300.0 | 15,900.0 | 1.65× faster |
| array equal | 1,024 elements | 2,122.5 | 1,282.5 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,550.0 | 11,800.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,900.0 | 13,800.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 800.0 | 480.0 | 1.67× faster |
| flip | 3 elements | 479.0 | 286.5 | 1.67× faster |
| flip | 1,024 elements | 481.5 | 287.5 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 3,400.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,100.0 | 1.68× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 13,800.0 | 1.68× faster |
| mod | 3 elements | 462.5 | 274.9 | 1.68× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 950.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,250.0 | 13,200.0 | 1.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,400.0 | 12,100.0 | 1.69× faster |
| Arguments: fromiter count | 512 Python integers | 9,140.0 | 5,410.0 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,300.0 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| Array method: prod | 1,024 elements | 1,995.5 | 1,177.5 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,300.0 | 1.70× faster |
| unique | 1,024 elements | 13,311.0 | 7,846.4 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,800.0 | 15,200.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 11,700.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 4,700.0 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 920.0 | 540.0 | 1.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,400.0 | 1.71× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,630.0 | 955.0 | 1.71× faster |
| sin | 1,024 elements | 4,197.8 | 2,459.2 | 1.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,469.4 | 859.5 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 770.0 | 450.0 | 1.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 29,155.0 | 17,020.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,400.0 | 4,900.0 | 1.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,560.0 | 910.0 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 273.5 | 159.5 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,700.0 | 12,650.0 | 1.72× faster |
| floor divide | 3 elements | 468.5 | 272.7 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,774.8 | 3,940.4 | 1.72× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 29,165.0 | 16,960.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,700.0 | 13,200.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,116.7 | 2,392.4 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,200.0 | 12,900.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 740.0 | 430.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,650.0 | 2,700.0 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 1,062.0 | 616.4 | 1.72× faster |
| frombuffer.writable | 3 elements | 271.5 | 157.5 | 1.72× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| operator.right shift | 1,024 elements | 2,097.8 | 1,215.6 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 295.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| nvarray | 3 elements | 190.6 | 109.9 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,900.0 | 13,200.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,100.0 | 1.74× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 750.0 | 430.0 | 1.74× faster |
| diagonal | 32 × 32 | 740.0 | 424.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| frombuffer | 3 elements | 278.5 | 159.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 12,900.0 | 1.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 29,955.0 | 17,070.0 | 1.75× faster |
| multiply | 1,024 elements | 772.2 | 439.7 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,300.0 | 1.76× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,500.0 | 1.76× faster |
| isscalar | 1,024 elements | 657.5 | 373.5 | 1.76× faster |
| var | 1,024 elements | 12,176.0 | 6,911.5 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,350.0 | 1,900.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 3,707.8 | 2,099.6 | 1.77× faster |
| isscalar | 3 elements | 657.0 | 372.0 | 1.77× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,100.0 | 14,200.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 2,800.0 | 1.77× faster |
| integer operator.invert | 1,024 elements, int64 | 1,119.6 | 633.3 | 1.77× faster |
| Array method: ravel | 3 elements | 160.4 | 90.7 | 1.77× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,620.0 | 915.0 | 1.77× faster |
| negative | 1,024 elements | 698.1 | 393.9 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,100.0 | 1.77× faster |
| zeros | 3 elements | 189.6 | 106.8 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 765.0 | 430.0 | 1.78× faster |
| square | 3 elements | 418.5 | 235.0 | 1.78× faster |
| frombuffer | 1,024 elements | 281.5 | 158.0 | 1.78× faster |
| add | 1,024 elements | 756.6 | 424.3 | 1.78× faster |
| integer absolute | 1,024 elements, int64 | 1,102.2 | 616.5 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 3,100.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| ndim | 1,024 elements | 214.5 | 119.0 | 1.80× faster |
| empty | 3 elements | 188.8 | 104.7 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,680.9 | 1,486.6 | 1.80× faster |
| integer divide | 1,024 elements, int64 | 2,681.8 | 1,486.7 | 1.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,870.0 | 1,590.0 | 1.81× faster |
| absolute | 1,024 elements | 718.0 | 396.5 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 590.0 | 1.81× faster |
| ndim | 3 elements | 215.0 | 118.5 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,700.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,900.0 | 1.82× faster |
| subtract | 1,024 elements | 823.9 | 453.4 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| abs | 1,024 elements | 720.5 | 396.0 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,020.0 | 560.0 | 1.82× faster |
| sin out | 8 elements | 420.0 | 230.0 | 1.83× faster |
| zeros | 1,024 elements | 326.7 | 178.9 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 295.0 | 1.83× faster |
| copysign | 3 elements | 461.5 | 252.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 3,600.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 300.0 | 1.83× faster |
| squeeze | 1 × 3 | 386.5 | 210.5 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,100.0 | 10,400.0 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,370.0 | 4,000.0 | 1.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,950.0 | 1,600.0 | 1.84× faster |
| where(condition): 1d | 8 elements | 480.0 | 260.0 | 1.85× faster |
| trunc | 3 elements | 417.5 | 226.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| true divide | 3 elements | 421.7 | 227.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 4,100.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 3,500.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| in-place right shift | 1,024 elements | 1,950.0 | 1,050.0 | 1.86× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 420.0 | 1.86× faster |
| normalize | 1,024 elements | 3,060.4 | 1,646.4 | 1.86× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,750.0 | 940.0 | 1.86× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 440.0 | 1.86× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,263.2 | 677.4 | 1.86× faster |
| array equiv | 1,024 elements | 2,528.5 | 1,353.5 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 7,750.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| fmin | 3 elements | 490.0 | 261.5 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 4,100.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,743.9 | 1,460.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,400.0 | 5,000.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| empty | 1,024 elements | 234.4 | 124.0 | 1.89× faster |
| interp.periodic | 1,024 elements | 50,580.0 | 26,745.5 | 1.89× faster |
| size | 3 elements | 253.5 | 134.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,700.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| fabs | 3 elements | 415.0 | 218.5 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,000.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,850.0 | 5,700.0 | 1.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,215.0 | 6,940.0 | 1.90× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,158.0 | 607.6 | 1.91× faster |
| size | 1,024 elements | 254.5 | 133.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,150.0 | 1.91× faster |
| divide | 3 elements | 418.6 | 219.5 | 1.91× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| var | 3 elements | 9,921.0 | 5,195.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 3,400.0 | 1.91× faster |
| log10 | 3 elements | 418.5 | 218.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,050.0 | 4,200.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 3,600.0 | 1.92× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 650.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,200.0 | 5,300.0 | 1.92× faster |
| fromiter | 3 elements | 661.0 | 343.0 | 1.93× faster |
| concatenate | 3 elements | 735.5 | 381.5 | 1.93× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 420.0 | 1.93× faster |
| bitwise and | 1,024 elements | 1,122.9 | 582.1 | 1.93× faster |
| fmax | 3 elements | 500.5 | 258.5 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| cos | 1,024 elements | 4,268.0 | 2,200.8 | 1.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,400.0 | 14,100.0 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,750.0 | 900.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 1,000.0 | 1.95× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,200.0 | 1.95× faster |
| 3D vector addition | pre-existing rows | 466.9 | 238.6 | 1.96× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,350.0 | 13,950.0 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 474.4 | 241.2 | 1.97× faster |
| nvarray | 1,024 elements | 328.5 | 167.0 | 1.97× faster |
| expm1 | 3 elements | 420.0 | 213.5 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,250.0 | 5,200.0 | 1.97× faster |
| array | 3 elements | 369.5 | 187.4 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 465.2 | 235.9 | 1.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 1,900.0 | 1.97× faster |
| 2D vector addition | pre-existing rows | 462.2 | 234.1 | 1.97× faster |
| square | 1,024 elements | 769.5 | 388.0 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,150.0 | 3,100.0 | 1.98× faster |
| log2 | 3 elements | 425.0 | 214.0 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 476.7 | 239.9 | 1.99× faster |
| sinh | 3 elements | 416.5 | 209.0 | 1.99× faster |
| arctan | 3 elements | 418.0 | 209.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 850.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 680.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 205.0 | 2.00× faster |
| log1p | 3 elements | 423.5 | 211.5 | 2.00× faster |
| bitwise xor | 1,024 elements | 1,099.8 | 548.2 | 2.01× faster |
| left shift | 1,024 elements | 1,669.7 | 827.6 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 5,726.7 | 2,836.7 | 2.02× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,600.0 | 6,720.0 | 2.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,500.0 | 2.03× faster |
| atleast 2d | 1,024 elements | 525.5 | 259.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,400.0 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,700.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,100.0 | 2.03× faster |
| Arguments: take clip | 8 × 3, float64 | 1,210.0 | 595.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 7,500.0 | 2.04× faster |
| log | 3 elements | 443.0 | 217.0 | 2.04× faster |
| exp | 3 elements | 412.0 | 201.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,420.0 | 1,180.0 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 1,095.2 | 534.0 | 2.05× faster |
| mod | 1,024 elements | 14,788.5 | 7,196.5 | 2.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,200.0 | 2,530.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.0 | 3,500.0 | 2.06× faster |
| fmin.different | 3 elements | 448.5 | 218.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: add | 512 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,150.0 | 2,500.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,150.0 | 2,500.0 | 2.06× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,030.0 | 500.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,650.0 | 2.06× faster |
| logical xor | 3 elements | 423.5 | 204.7 | 2.07× faster |
| empty like | 3 elements | 341.5 | 165.0 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,950.0 | 1,900.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,400.0 | 2.08× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,210.0 | 580.0 | 2.09× faster |
| atleast 2d | 3 elements | 540.5 | 259.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.0 | 9,000.0 | 2.09× faster |
| rint | 3 elements | 421.0 | 200.0 | 2.10× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D vector subtraction | pre-existing rows | 500.8 | 237.0 | 2.11× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,705.0 | 11,215.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 3,500.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| rad2deg | 3 elements | 382.6 | 180.1 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,700.0 | 8,800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,850.0 | 1,810.0 | 2.13× faster |
| Output reuse: take | 8 × 3, float64 | 1,790.0 | 840.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,600.0 | 750.0 | 2.13× faster |
| Array method: copy | 3 elements | 301.3 | 140.8 | 2.14× faster |
| arcsinh | 3 elements | 451.0 | 210.5 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| degrees | 3 elements | 386.3 | 180.1 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,050.0 | 2.15× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| matmul | 1,024 elements | 1,006.6 | 466.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 240.0 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| Array method: flatten | 3 elements | 280.1 | 128.6 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,200.0 | 8,350.0 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 500.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,100.0 | 8,300.0 | 2.18× faster |
| concatenate | 1,024 elements | 1,236.5 | 565.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| prod | 1,024 elements | 2,474.5 | 1,130.0 | 2.19× faster |
| logical or | 3 elements | 437.3 | 199.5 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,600.0 | 2.19× faster |
| integer mod | 3 elements, int64 | 453.5 | 206.4 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| Array method: astype | 1,024 elements | 1,092.9 | 496.4 | 2.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 340.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,800.0 | 2.21× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 185.0 | 2.22× faster |
| array split | 1,024 elements | 6,730.5 | 3,036.5 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,600.0 | 12,000.0 | 2.22× faster |
| where(condition): 1d | 512 elements | 2,220.0 | 1,000.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 225.0 | 2.22× faster |
| operator.left shift | 1,024 elements | 1,705.6 | 766.9 | 2.22× faster |
| bincount | 3 elements | 470.5 | 211.5 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.0 | 12,000.0 | 2.23× faster |
| integer remainder | 3 elements, int64 | 455.8 | 204.8 | 2.23× faster |
| isneginf | 1,024 elements | 2,654.0 | 1,187.5 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| sqrt out | 8 elements | 380.0 | 170.0 | 2.24× faster |
| radians | 3 elements | 391.4 | 174.7 | 2.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,990.0 | 1,330.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,550.0 | 3,800.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,550.0 | 3,800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,900.0 | 2.25× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,250.0 | 2,325.0 | 2.26× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,060.0 | 2,240.0 | 2.26× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| arctan2 | 3 elements | 458.4 | 202.3 | 2.27× faster |
| integer floor divide | 3 elements, int64 | 467.5 | 206.3 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,750.0 | 11,800.0 | 2.27× faster |
| Arguments: bincount weights | 8 elements | 590.0 | 260.0 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 550.0 | 2.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.0 | 330.0 | 2.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,000.0 | 2,635.0 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 428.0 | 187.0 | 2.29× faster |
| integer greater | 3 elements, int64 | 437.5 | 191.1 | 2.29× faster |
| deg2rad | 3 elements | 400.3 | 174.5 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| isnan | 3 elements | 394.5 | 171.5 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 438.7 | 190.7 | 2.30× faster |
| cumprod | 1,024 elements | 5,001.0 | 2,170.2 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 11,400.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 650.0 | 2.31× faster |
| integer less | 3 elements, int64 | 444.4 | 192.4 | 2.31× faster |
| dot | 1,024 elements | 814.5 | 352.4 | 2.31× faster |
| integer not equal | 3 elements, int64 | 439.2 | 190.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| isfinite | 3 elements | 429.0 | 185.5 | 2.31× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 6,700.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,450.0 | 11,000.0 | 2.31× faster |
| integer pow | 1,024 elements, int64 | 2,189.4 | 946.3 | 2.31× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,277.4 | 551.2 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,050.0 | 11,200.0 | 2.33× faster |
| integer power | 3 elements, int64 | 435.6 | 186.8 | 2.33× faster |
| integer power | 1,024 elements, int64 | 2,210.5 | 947.4 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| signbit | 3 elements | 432.0 | 185.0 | 2.34× faster |
| integer equal | 3 elements, int64 | 447.3 | 191.3 | 2.34× faster |
| integer add | 3 elements, int64 | 415.0 | 177.2 | 2.34× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,450.0 | 2.34× faster |
| integer less equal | 3 elements, int64 | 444.2 | 189.4 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 7,400.0 | 2.35× faster |
| not equal | 3 elements | 440.9 | 187.2 | 2.36× faster |
| greater equal | 3 elements | 446.6 | 189.6 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| right shift | 3 elements | 465.4 | 196.8 | 2.36× faster |
| operator.xor | 1,024 elements | 1,274.4 | 538.0 | 2.37× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,450.0 | 2,300.0 | 2.37× faster |
| left shift | 3 elements | 439.4 | 185.4 | 2.37× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 7,000.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 7,500.0 | 2.37× faster |
| isinf | 3 elements | 419.0 | 176.5 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,600.0 | 11,200.0 | 2.38× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 400.0 | 2.38× faster |
| column stack | 1,024 elements | 3,399.5 | 1,430.0 | 2.38× faster |
| greater | 3 elements | 439.1 | 184.6 | 2.38× faster |
| split | 1,024 elements | 7,533.5 | 3,165.0 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 463.7 | 194.6 | 2.38× faster |
| operator.matmul | 1,024 elements | 1,042.5 | 437.5 | 2.38× faster |
| bitwise and | 3 elements | 422.3 | 177.2 | 2.38× faster |
| tan | 3 elements | 395.8 | 165.7 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| less | 3 elements | 442.8 | 185.2 | 2.39× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| equal | 3 elements | 444.2 | 184.9 | 2.40× faster |
| around.decimals | 3 elements | 2,635.0 | 1,096.0 | 2.40× faster |
| cos | 3 elements | 395.8 | 164.3 | 2.41× faster |
| less equal | 3 elements | 440.5 | 182.8 | 2.41× faster |
| Array method: astype | 3 elements | 400.7 | 166.0 | 2.41× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| Output reuse: concatenate | 8 × 3, float64 | 920.0 | 380.0 | 2.42× faster |
| sin | 3 elements | 395.9 | 163.5 | 2.42× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| integer subtract | 3 elements, int64 | 435.7 | 179.6 | 2.43× faster |
| 3D vector component-wise division | pre-existing rows | 485.1 | 199.8 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,400.0 | 1,810.0 | 2.43× faster |
| hypot | 3 elements | 430.3 | 176.8 | 2.43× faster |
| indices | 32 × 32 | 4,015.5 | 1,649.5 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,250.0 | 4,600.0 | 2.45× faster |
| array split | 3 elements | 5,889.0 | 2,406.5 | 2.45× faster |
| integer multiply | 3 elements, int64 | 436.5 | 178.0 | 2.45× faster |
| bitwise xor | 3 elements | 432.4 | 176.0 | 2.46× faster |
| arccos | 3 elements | 410.8 | 167.2 | 2.46× faster |
| bitwise or | 3 elements | 436.2 | 177.1 | 2.46× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,282.4 | 926.0 | 2.46× faster |
| copy | 3 elements | 526.5 | 213.5 | 2.47× faster |
| linspace: dtype=int64 | 512 samples | 7,745.0 | 3,140.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,278.1 | 516.7 | 2.47× faster |
| logical and | 3 elements | 431.3 | 173.9 | 2.48× faster |
| ceil | 3 elements | 399.1 | 160.9 | 2.48× faster |
| squeeze | 1 × 16 × 64 | 381.5 | 153.5 | 2.49× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| minimum | 3 elements | 435.6 | 174.8 | 2.49× faster |
| floor | 3 elements | 401.8 | 161.1 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| inner | 1,024 elements | 1,083.5 | 432.5 | 2.51× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,780.0 | 710.0 | 2.51× faster |
| Output reuse: round | 8 × 3, float64 | 1,080.0 | 430.0 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,100.0 | 2.52× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,060.0 | 420.0 | 2.52× faster |
| tan | 1,024 elements | 6,280.6 | 2,487.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 2,850.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| round.decimals | 3 elements | 2,746.5 | 1,084.5 | 2.53× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| maximum | 3 elements | 446.0 | 175.1 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,350.0 | 2,100.0 | 2.55× faster |
| integer divmod | 3 elements, int64 | 1,122.7 | 440.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: hypot | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,150.0 | 2,800.0 | 2.55× faster |
| nanmin | 1,024 elements, finite/NaN | 3,435.0 | 1,344.5 | 2.55× faster |
| transpose | 1 × 3 | 432.0 | 169.0 | 2.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,480.0 | 1,360.0 | 2.56× faster |
| nanmax | 1,024 elements, finite/NaN | 3,365.5 | 1,315.0 | 2.56× faster |
| transpose | 16 × 64 | 426.0 | 166.0 | 2.57× faster |
| Array method: flatten | 1,024 elements | 508.4 | 198.1 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 2,800.0 | 2.57× faster |
| squared length | 1,024 elements | 883.5 | 343.2 | 2.57× faster |
| operator.divmod | 3 elements | 1,126.6 | 436.9 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 7,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,050.0 | 2.59× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,850.0 | 2.59× faster |
| result type | 3 elements | 212.1 | 81.7 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| split | 3 elements | 6,754.5 | 2,594.5 | 2.60× faster |
| squared distance | 1,024 elements | 1,847.3 | 708.0 | 2.61× faster |
| result type | 1,024 elements | 212.1 | 81.1 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,600.0 | 7,100.0 | 2.62× faster |
| integer operator.remainder | 3 elements, int64 | 496.1 | 189.1 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| linspace: dtype=float64 | 512 samples | 6,140.0 | 2,330.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| shape | 1,024 elements | 238.5 | 90.0 | 2.65× faster |
| shape | 3 elements | 239.0 | 90.0 | 2.66× faster |
| remainder | 1,024 elements | 20,593.0 | 7,748.8 | 2.66× faster |
| count nonzero | 3 elements | 297.0 | 111.5 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| isposinf | 1,024 elements | 3,165.0 | 1,186.5 | 2.67× faster |
| nonzero | 1,024 elements | 4,708.0 | 1,763.5 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 2,000.0 | 2.68× faster |
| where(condition): 2d | 512 × 2 | 7,360.0 | 2,750.0 | 2.68× faster |
| integer operator.bitwise or | 3 elements, int64 | 487.8 | 182.0 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 432.0 | 161.0 | 2.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,530.0 | 570.0 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| arange | 3 elements | 517.3 | 192.3 | 2.69× faster |
| operator.floordiv | 3 elements | 487.0 | 180.5 | 2.70× faster |
| nonzero | 3 elements | 600.5 | 222.5 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| reshape | 1,024 elements | 728.0 | 265.5 | 2.74× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,578.0 | 11,868.0 | 2.75× faster |
| integer positive | 3 elements, int64 | 397.5 | 144.7 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| bitwise not | 3 elements | 387.6 | 140.4 | 2.76× faster |
| invert | 3 elements | 387.7 | 140.3 | 2.76× faster |
| bitwise invert | 3 elements | 388.1 | 140.4 | 2.76× faster |
| integer operator.less equal | 3 elements, int64 | 484.4 | 175.1 | 2.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,125.0 | 11,240.0 | 2.77× faster |
| unravel index | 3 elements | 953.0 | 344.0 | 2.77× faster |
| positive | 3 elements | 391.9 | 141.2 | 2.78× faster |
| integer negative | 3 elements, int64 | 402.7 | 145.0 | 2.78× faster |
| integer operator.power | 3 elements, int64 | 471.1 | 169.5 | 2.78× faster |
| sign | 3 elements | 398.0 | 143.1 | 2.78× faster |
| interp.unordered | 1,024 elements | 38,759.5 | 13,918.0 | 2.78× faster |
| Arguments: searchsorted right | 512 elements | 1,170.0 | 420.0 | 2.79× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,510.0 | 900.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Array protocol: iter | 1,024 int64 elements | 32,341.0 | 11,579.5 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,550.0 | 910.0 | 2.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,700.0 | 8,800.0 | 2.81× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 235.0 | 2.81× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,431.6 | 508.6 | 2.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 833.1 | 294.7 | 2.83× faster |
| integer operator.equal | 3 elements, int64 | 490.0 | 173.3 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| integer absolute | 3 elements, int64 | 405.7 | 142.8 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,950.0 | 4,200.0 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 485.5 | 170.6 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| integer operator.greater | 3 elements, int64 | 488.3 | 170.6 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 485.6 | 169.6 | 2.86× faster |
| integer abs | 3 elements, int64 | 408.7 | 142.7 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,050.0 | 5,600.0 | 2.87× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 487.1 | 169.5 | 2.87× faster |
| operator.right shift | 3 elements | 477.6 | 165.8 | 2.88× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,010.0 | 350.0 | 2.89× faster |
| operator.left shift | 3 elements | 477.1 | 165.0 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| integer minimum | 3 elements, int64 | 439.5 | 151.3 | 2.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| Output reuse: amin | 512 × 3, float64 | 15,540.0 | 5,330.0 | 2.92× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 8,400.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| integer maximum | 3 elements, int64 | 441.1 | 151.1 | 2.92× faster |
| Arguments: interp period | 512 elements | 21,755.0 | 7,430.0 | 2.93× faster |
| operator.xor | 3 elements | 477.9 | 163.2 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| integer operator.greater equal | 3 elements, int64 | 498.0 | 170.0 | 2.93× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,090.0 | 710.0 | 2.94× faster |
| empty like | 1,024 elements | 471.5 | 160.0 | 2.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.0 | 220.0 | 2.95× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,550.0 | 5,600.0 | 2.96× faster |
| logical not | 3 elements | 408.7 | 138.2 | 2.96× faster |
| 3D vector absolute value | pre-existing rows | 402.0 | 135.6 | 2.96× faster |
| 2D vector absolute value | pre-existing rows | 400.5 | 134.9 | 2.97× faster |
| Output reuse: amax | 512 × 3, float64 | 15,465.0 | 5,200.0 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,900.0 | 4,000.0 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 2,055.0 | 690.0 | 2.98× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,800.0 | 5,300.0 | 2.98× faster |
| array equal | 3 elements | 1,446.0 | 483.0 | 2.99× faster |
| integer operator.add | 3 elements, int64 | 479.6 | 160.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| integer operator.multiply | 3 elements, int64 | 482.4 | 159.9 | 3.02× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 5,000.0 | 3.02× faster |
| arccos | 1,024 elements | 6,673.3 | 2,208.1 | 3.02× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 225.0 | 3.02× faster |
| Arguments: index range | 512 × 3, float64 | 26,555.0 | 8,775.0 | 3.03× faster |
| Array method: copy | 1,024 elements | 599.8 | 197.9 | 3.03× faster |
| Array method: max | 3 elements | 678.2 | 223.5 | 3.03× faster |
| reshape | 3 elements | 761.0 | 250.0 | 3.04× faster |
| abs | 3 elements | 410.2 | 134.7 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,000.0 | 3.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,600.0 | 3.06× faster |
| linspace: retstep=True | 512 samples | 5,690.0 | 1,850.0 | 3.08× faster |
| bool | scalar 1,024 | 292.5 | 95.0 | 3.08× faster |
| integer operator.subtract | 3 elements, int64 | 497.0 | 160.9 | 3.09× faster |
| absolute | 3 elements | 416.2 | 134.7 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,100.0 | 3.10× faster |
| flatnonzero | 1,024 elements | 5,393.0 | 1,741.0 | 3.10× faster |
| in-place bitwise and | 1,024 elements | 1,550.0 | 500.0 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,400.0 | 3.11× faster |
| array equiv | 3 elements | 1,954.0 | 628.5 | 3.11× faster |
| sqrt | 3 elements | 385.8 | 124.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| negative | 3 elements | 405.3 | 130.0 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,500.0 | 4,000.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| fliplr | 1,024 elements | 411.0 | 131.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: argmin | 8 × 3, float64 | 990.0 | 315.0 | 3.14× faster |
| Array method: prod | 3 elements | 740.5 | 235.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,900.0 | 3.15× faster |
| where | 1,024 elements | 2,183.7 | 690.2 | 3.16× faster |
| unique: return counts | 512 elements | 13,355.0 | 4,220.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| integer subtract | 1,024 elements, int64 | 1,179.6 | 372.5 | 3.17× faster |
| copy | 1,024 elements | 886.5 | 279.0 | 3.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,530.0 | 1,110.0 | 3.18× faster |
| linspace: dtype=bool | 512 samples | 7,255.0 | 2,280.0 | 3.18× faster |
| isclose | 1,024 elements | 19,249.0 | 6,048.5 | 3.18× faster |
| fliplr | 3 elements | 415.5 | 130.5 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 4,300.0 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| Output reuse: argmax | 8 × 3, float64 | 990.0 | 310.0 | 3.19× faster |
| Array method: all | 1,024 elements | 2,447.7 | 765.3 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,900.0 | 3.21× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,020.0 | 630.0 | 3.21× faster |
| diag | 3 elements | 1,198.0 | 373.5 | 3.21× faster |
| bool | scalar 3 | 292.0 | 91.0 | 3.21× faster |
| arcsinh | 1,024 elements | 18,877.0 | 5,876.0 | 3.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,550.0 | 3,900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 567.0 | 175.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,650.0 | 3,900.0 | 3.24× faster |
| 2D vector unary plus | pre-existing rows | 418.3 | 128.9 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| take | 1,024 elements | 4,634.0 | 1,424.0 | 3.25× faster |
| sort | 3 elements, non-monotonic | 999.5 | 307.0 | 3.26× faster |
| linspace: endpoint=False | 512 samples | 4,820.0 | 1,480.0 | 3.26× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,140.0 | 350.0 | 3.26× faster |
| integer operator.positive | 3 elements, int64 | 428.0 | 131.4 | 3.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,300.0 | 3.26× faster |
| 3D vector unary plus | pre-existing rows | 420.7 | 129.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| column stack | 3 elements | 2,087.5 | 638.0 | 3.27× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| integer add | 1,024 elements, int64 | 1,201.4 | 366.8 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,200.0 | 3.29× faster |
| integer operator.negative | 3 elements, int64 | 434.7 | 132.3 | 3.29× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| integer operator.invert | 3 elements, int64 | 430.6 | 131.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| broadcast arrays | 3 elements | 1,303.5 | 394.5 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,050.0 | 4,250.0 | 3.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 3,900.0 | 3.31× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 205.0 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,190.0 | 660.0 | 3.32× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,620.0 | 8,020.0 | 3.32× faster |
| broadcast arrays | 1,024 elements | 1,313.0 | 395.5 | 3.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,610.0 | 4,390.0 | 3.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| frombuffer.offset | 3 elements | 572.0 | 171.5 | 3.34× faster |
| eye | 32 × 32 | 1,561.0 | 466.5 | 3.35× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,705.0 | 2,900.0 | 3.35× faster |
| vstack | 3 elements | 2,217.0 | 662.0 | 3.35× faster |
| vstack | 1,024 elements | 2,947.5 | 879.5 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,900.0 | 7,700.0 | 3.36× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Array method: min | 3 elements | 707.9 | 209.3 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,900.0 | 4,100.0 | 3.39× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 205.0 | 3.41× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 7,500.0 | 3.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 700.0 | 3.43× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,600.0 | 3.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| diff | 1,024 elements | 2,774.5 | 803.5 | 3.45× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.0 | 110.0 | 3.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,645.0 | 1,920.0 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,850.0 | 1,400.0 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,300.0 | 3.47× faster |
| integer operator.absolute | 3 elements, int64 | 439.3 | 126.7 | 3.47× faster |
| allclose | 1,024 elements | 21,304.0 | 6,138.5 | 3.47× faster |
| diag | 32 elements | 1,623.0 | 467.5 | 3.47× faster |
| integer operator.add | 1,024 elements, int64 | 1,232.5 | 352.2 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,600.0 | 740.0 | 3.51× faster |
| distance | 1,024 elements | 2,723.5 | 774.8 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 4,200.0 | 3.52× faster |
| Array method: sum | 1,024 elements | 953.0 | 269.9 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,050.0 | 3,400.0 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 200.0 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,450.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,450.0 | 3.57× faster |
| diff | 3 elements | 2,017.5 | 565.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,510.0 | 700.0 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 969.4 | 269.6 | 3.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,100.0 | 860.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 4,100.0 | 3.61× faster |
| moveaxis | 16 × 64 | 2,489.0 | 689.0 | 3.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 630.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| moveaxis | 1 × 3 | 2,437.0 | 670.5 | 3.63× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 941.7 | 258.8 | 3.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,700.0 | 1,290.0 | 3.64× faster |
| flatnonzero | 3 elements | 1,175.0 | 322.5 | 3.64× faster |
| 2D vector negation | pre-existing rows | 432.2 | 118.6 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,240.0 | 340.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 3,750.0 | 3.65× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,450.0 | 670.0 | 3.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,020.0 | 1,370.0 | 3.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 450.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 974.3 | 265.7 | 3.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,281.1 | 349.1 | 3.67× faster |
| intp | scalar 1,024 | 328.5 | 89.5 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 967.3 | 263.4 | 3.67× faster |
| int64 | scalar 1,024 | 331.0 | 90.0 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 938.6 | 255.2 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 989.4 | 268.9 | 3.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 650.0 | 3.69× faster |
| cumsum | 1,024 elements | 4,059.0 | 1,098.5 | 3.70× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,920.0 | 1,060.0 | 3.70× faster |
| Output reuse: stack | 8 × 3, float64 | 2,520.0 | 680.0 | 3.71× faster |
| 3D vector negation | pre-existing rows | 441.3 | 119.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 977.6 | 263.3 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| int64 | scalar 3 | 331.0 | 89.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,650.0 | 3,400.0 | 3.72× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,465.0 | 930.0 | 3.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,000.0 | 1,340.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,012.8 | 271.4 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,700.0 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 982.7 | 263.0 | 3.74× faster |
| Arguments: index range | 8 × 3, float64 | 2,360.0 | 630.0 | 3.75× faster |
| divmod | 3 elements | 1,147.0 | 305.9 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,012.5 | 270.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 982.7 | 261.8 | 3.75× faster |
| Output reuse: sum | 512 × 3, float64 | 7,210.0 | 1,920.0 | 3.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,630.0 | 700.0 | 3.76× faster |
| trace | 32 × 32 | 1,240.5 | 329.0 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,450.0 | 3,300.0 | 3.77× faster |
| rollaxis | 16 × 64 | 723.5 | 191.5 | 3.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,010.0 | 1,060.0 | 3.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,155.0 | 3,210.0 | 3.79× faster |
| intp | scalar 3 | 341.0 | 90.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,050.0 | 3,700.0 | 3.80× faster |
| Array protocol: iter | 3 int64 elements | 606.5 | 159.6 | 3.80× faster |
| unique: return index | 512 elements | 16,310.0 | 4,290.0 | 3.80× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,635.0 | 430.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,019.0 | 267.9 | 3.80× faster |
| rollaxis | 1 × 3 | 744.0 | 195.5 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,016.7 | 267.0 | 3.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,034.2 | 271.2 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,750.0 | 3,600.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,150.0 | 3,700.0 | 3.82× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,570.0 | 410.0 | 3.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,016.9 | 265.1 | 3.84× faster |
| Array method: any | 3 elements | 1,481.5 | 386.0 | 3.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 650.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 4,100.0 | 3.85× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 997.4 | 258.7 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: take clip | 512 × 3, float64 | 6,550.0 | 1,690.0 | 3.88× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,880.0 | 485.0 | 3.88× faster |
| Arguments: searchsorted right | 8 elements | 1,090.0 | 280.0 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.0 | 3,200.0 | 3.91× faster |
| positive | 1,024 elements | 820.7 | 209.3 | 3.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,575.0 | 1,670.0 | 3.94× faster |
| determinant | 32 × 32 | 10,776.0 | 2,731.7 | 3.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,765.0 | 700.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,700.0 | 3,700.0 | 3.97× faster |
| stack | 1,024 elements | 3,266.5 | 821.0 | 3.98× faster |
| Array protocol: contains | 1,024 int64 elements | 2,218.3 | 556.2 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,650.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,280.0 | 1,820.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| take | 3 elements | 1,055.0 | 263.5 | 4.00× faster |
| Output reuse: take | 512 × 3, float64 | 5,915.0 | 1,470.0 | 4.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,245.0 | 1,300.0 | 4.03× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 3,650.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,315.0 | 570.0 | 4.06× faster |
| ravel multi index | 3 elements | 1,136.0 | 279.5 | 4.06× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| linalg.det | 32 × 32 | 11,130.5 | 2,731.6 | 4.07× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,630.0 | 400.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 3,650.0 | 4.11× faster |
| eye | 2 × 2 | 1,393.5 | 338.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,900.0 | 3,600.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,300.0 | 6,100.0 | 4.15× faster |
| identity | 2 × 2 | 1,599.5 | 385.5 | 4.15× faster |
| random.rand | 3 elements | 824.5 | 198.5 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,250.0 | 4.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,495.0 | 1,795.0 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| expand dims | 1,024 elements | 1,484.5 | 355.0 | 4.18× faster |
| trace | 1 × 3 | 1,261.0 | 301.5 | 4.18× faster |
| meshgrid | two 32-element vectors | 13,370.0 | 3,191.0 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 755.9 | 180.4 | 4.19× faster |
| ix  | 1,024 elements | 2,144.3 | 511.1 | 4.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,725.0 | 410.0 | 4.21× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,540.0 | 840.0 | 4.21× faster |
| cross | 1,024 × 3 | 26,016.0 | 6,128.1 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector addition | existing row, tuple as left operand | 757.4 | 178.2 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 749.0 | 176.1 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as right operand | 759.1 | 178.1 | 4.26× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,750.0 | 410.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 752.0 | 175.9 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 2,900.0 | 4.28× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,940.0 | 1,620.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,905.0 | 1,610.0 | 4.29× faster |
| 2D vector addition | existing row, tuple as right operand | 756.2 | 175.6 | 4.31× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 796.1 | 184.4 | 4.32× faster |
| expand dims | 3 elements | 1,497.5 | 346.5 | 4.32× faster |
| ix  | 3 elements | 2,131.5 | 492.1 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,950.0 | 1,600.0 | 4.34× faster |
| 2D vector subtraction | existing row, tuple as left operand | 788.8 | 181.3 | 4.35× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 798.3 | 183.4 | 4.35× faster |
| 3D vector subtraction | existing row, tuple as right operand | 797.6 | 182.9 | 4.36× faster |
| full | 3 elements | 760.5 | 174.0 | 4.37× faster |
| integer positive | 1,024 elements, int64 | 934.0 | 213.6 | 4.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 2,800.0 | 4.39× faster |
| 3D vector addition | existing row, tuple as left operand | 796.8 | 181.3 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,050.0 | 1,600.0 | 4.41× faster |
| broadcast to | 3 elements | 2,364.5 | 535.5 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 747.9 | 169.1 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,740.0 | 2,425.0 | 4.43× faster |
| degrees | 1,024 elements | 2,021.8 | 455.9 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 791.2 | 178.4 | 4.43× faster |
| rad2deg | 1,024 elements | 2,024.7 | 456.5 | 4.44× faster |
| full like | 3 elements | 1,005.5 | 226.0 | 4.45× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,585.0 | 2,150.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 650.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 3D vector addition | existing row, tuple as right operand | 792.0 | 177.3 | 4.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,395.0 | 310.0 | 4.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,515.0 | 1,670.0 | 4.50× faster |
| all | 1,024 elements | 3,643.4 | 808.6 | 4.51× faster |
| broadcast to | 1,024 elements | 2,373.5 | 526.0 | 4.51× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 5,600.0 | 4.52× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 787.2 | 174.2 | 4.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,190.0 | 705.0 | 4.52× faster |
| identity | 32 × 32 | 2,222.0 | 491.0 | 4.53× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,000.0 | 5,300.0 | 4.53× faster |
| interp.unordered | 3 elements | 934.0 | 206.0 | 4.53× faster |
| 3D vector subtraction | existing row, tuple as left operand | 842.2 | 185.2 | 4.55× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,420.0 | 310.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| interp | 3 elements | 1,042.5 | 226.5 | 4.60× faster |
| broadcast shapes | 3 elements | 1,377.0 | 299.0 | 4.61× faster |
| stack | 3 elements | 2,368.9 | 512.1 | 4.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| integer true divide | 3 elements, int64 | 1,030.8 | 222.0 | 4.64× faster |
| integer divide | 3 elements, int64 | 1,028.7 | 221.3 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,060.0 | 440.0 | 4.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| broadcast shapes | 1,024 elements | 1,373.5 | 291.5 | 4.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,160.0 | 670.0 | 4.72× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 5,000.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| matmul | 3 elements | 900.0 | 188.6 | 4.77× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,060.0 | 430.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,500.0 | 4.80× faster |
| integer operator.positive | 1,024 elements, int64 | 966.4 | 201.1 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| vecdot | 3 elements | 853.0 | 176.5 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| full like | 1,024 elements | 1,326.5 | 273.0 | 4.86× faster |
| full | 1,024 elements | 1,020.5 | 210.0 | 4.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,070.0 | 220.0 | 4.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,680.0 | 750.0 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| Output reuse: std | 512 × 3, float64 | 28,560.0 | 5,770.0 | 4.95× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,775.0 | 1,570.0 | 4.95× faster |
| Output reuse: radians | 512 × 3, float64 | 2,630.0 | 530.0 | 4.96× faster |
| Array method: mean | 1,024 elements | 2,648.5 | 531.0 | 4.99× faster |
| Arguments: var correction | 512 × 3, float64 | 26,350.0 | 5,275.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,000.0 | 400.0 | 5.00× faster |
| searchsorted | 3 elements | 994.5 | 198.5 | 5.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,430.0 | 680.0 | 5.04× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,205.0 | 1,820.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,900.0 | 570.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| Output reuse: var | 512 × 3, float64 | 28,255.0 | 5,530.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,650.0 | 1,300.0 | 5.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,745.0 | 2,100.0 | 5.12× faster |
| repeat | 3 elements | 1,034.5 | 201.5 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: std correction | 512 × 3, float64 | 28,040.0 | 5,450.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,840.0 | 740.0 | 5.19× faster |
| outer | 1,024 elements | 17,083.0 | 3,286.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| where | 3 elements | 939.3 | 179.9 | 5.22× faster |
| Array protocol: repr | 1,024 int64 elements | 34,589.0 | 6,615.5 | 5.23× faster |
| Output reuse: mean | 512 × 3, float64 | 10,010.0 | 1,910.0 | 5.24× faster |
| Arguments: unique equal nan | 512 elements | 13,920.0 | 2,650.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,670.0 | 880.0 | 5.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,175.0 | 5,620.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,450.0 | 1,200.0 | 5.38× faster |
| integer operator.true divide | 3 elements, int64 | 1,082.4 | 201.1 | 5.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| hstack | 1,024 elements | 2,372.1 | 436.4 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,030.0 | 5,510.0 | 5.45× faster |
| integer operator.matmul | 3 elements, int64 | 941.4 | 172.6 | 5.45× faster |
| fabs | 1,024 elements | 2,609.5 | 477.5 | 5.46× faster |
| argmin | 3 elements | 1,086.5 | 198.5 | 5.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,930.0 | 900.0 | 5.48× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,160.0 | 2,200.0 | 5.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,605.0 | 830.0 | 5.55× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,415.0 | 5,300.0 | 5.55× faster |
| nansum | 1,024 elements, finite/NaN | 9,832.0 | 1,771.0 | 5.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| array | 1,024 elements | 36,816.0 | 6,587.9 | 5.59× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| meshgrid | two 3-element vectors | 11,817.5 | 2,108.5 | 5.60× faster |
| argsort | 3 elements, non-monotonic | 1,305.5 | 232.5 | 5.62× faster |
| argmax | 3 elements | 1,035.5 | 183.5 | 5.64× faster |
| Array method: sum | 3 elements | 630.4 | 111.5 | 5.65× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,655.0 | 5,240.0 | 5.66× faster |
| std | 1,024 elements | 12,548.0 | 2,213.5 | 5.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,800.0 | 1,020.0 | 5.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,630.0 | 460.0 | 5.72× faster |
| sum | 1,024 elements | 1,741.9 | 303.1 | 5.75× faster |
| repeat | 1,024 elements | 6,994.0 | 1,216.5 | 5.75× faster |
| zeros like: dtype=bool | 512 elements | 1,500.0 | 260.0 | 5.77× faster |
| 2D vector cross product | pre-existing rows | 486.0 | 84.1 | 5.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,200.0 | 550.0 | 5.82× faster |
| zeros like: dtype=bool | 8 elements | 1,410.0 | 240.0 | 5.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,140.0 | 1,040.0 | 5.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,900.0 | 820.0 | 5.98× faster |
| around | 3 elements | 1,120.5 | 187.5 | 5.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,510.0 | 250.0 | 6.04× faster |
| radians | 1,024 elements | 2,026.8 | 333.1 | 6.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,900.0 | 11,800.0 | 6.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 73,880.0 | 12,105.0 | 6.10× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,710.0 | 770.0 | 6.12× faster |
| deg2rad | 1,024 elements | 2,034.1 | 329.2 | 6.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,395.0 | 10,580.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,095.0 | 500.0 | 6.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,670.0 | 8,970.0 | 6.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,100.0 | 8,935.0 | 6.28× faster |
| zeros like: dtype=int | 8 elements | 1,390.0 | 220.0 | 6.32× faster |
| zeros like: dtype=float | 8 elements | 1,390.0 | 220.0 | 6.32× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,555.0 | 8,570.0 | 6.37× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,650.0 | 730.0 | 6.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,495.0 | 1,015.0 | 6.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,910.0 | 10,360.0 | 6.46× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,745.0 | 9,520.0 | 6.49× faster |
| zeros like: dtype=int | 512 elements | 1,630.0 | 250.0 | 6.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,070.0 | 470.0 | 6.53× faster |
| Array method: mean | 3 elements | 2,265.0 | 346.5 | 6.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,050.0 | 6.57× faster |
| Array method: all | 3 elements | 1,305.2 | 198.5 | 6.58× faster |
| Output reuse: prod | 512 × 3, float64 | 6,400.0 | 970.0 | 6.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,900.0 | 1,500.0 | 6.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,395.0 | 1,120.0 | 6.60× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 53,500.0 | 8,100.0 | 6.60× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,345.0 | 8,970.0 | 6.62× faster |
| zeros like: dtype=float | 512 elements | 1,660.0 | 250.0 | 6.64× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,145.0 | 8,875.0 | 6.66× faster |
| argwhere | 1,024 elements | 7,098.3 | 1,063.4 | 6.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,130.0 | 8,835.0 | 6.69× faster |
| ones | 1,024 elements | 1,205.9 | 179.7 | 6.71× faster |
| ravel multi index | 1,024 elements | 6,426.0 | 955.5 | 6.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,610.0 | 680.0 | 6.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,555.0 | 370.0 | 6.91× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,000.0 | 7,800.0 | 6.92× faster |
| Output reuse: amax | 8 × 3, float64 | 2,160.0 | 310.0 | 6.97× faster |
| prod | 3 elements | 1,315.5 | 188.5 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,650.0 | 4,660.0 | 7.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,910.0 | 700.0 | 7.01× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,965.0 | 8,530.0 | 7.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,825.0 | 2,805.0 | 7.07× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,800.0 | 3,500.0 | 7.09× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,850.0 | 260.0 | 7.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,850.0 | 260.0 | 7.12× faster |
| Output reuse: amin | 8 × 3, float64 | 2,210.0 | 310.0 | 7.13× faster |
| Array method: any | 1,024 elements | 2,783.0 | 390.0 | 7.14× faster |
| indices | 2 × 2 | 2,559.0 | 357.5 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,085.0 | 290.0 | 7.19× faster |
| inner | 3 elements | 967.5 | 134.5 | 7.19× faster |
| Arguments: unique options | 512 elements | 34,120.0 | 4,730.0 | 7.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,405.0 | 2,690.0 | 7.21× faster |
| operator.matmul | 3 elements | 1,032.0 | 143.0 | 7.22× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| ones like | 3 elements | 1,239.5 | 169.5 | 7.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,225.0 | 850.0 | 7.32× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,910.0 | 260.0 | 7.35× faster |
| ones like | 1,024 elements | 1,546.5 | 210.0 | 7.36× faster |
| zeros like | 1,024 elements | 1,352.9 | 183.0 | 7.39× faster |
| Output reuse: prod | 8 × 3, float64 | 1,860.0 | 250.0 | 7.44× faster |
| Output reuse: sum | 8 × 3, float64 | 1,940.0 | 260.0 | 7.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 190.0 | 7.53× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,550.0 | 7,840.0 | 7.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,300.0 | 300.0 | 7.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,990.0 | 390.0 | 7.67× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,350.0 | 3,550.0 | 7.70× faster |
| round | 3 elements | 1,084.6 | 140.3 | 7.73× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,355.0 | 7,655.0 | 7.75× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,235.0 | 7,580.0 | 7.81× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,370.0 | 940.0 | 7.84× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,380.0 | 430.0 | 7.86× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,615.0 | 7,700.0 | 7.87× faster |
| ones | 3 elements | 930.3 | 117.1 | 7.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 324,980.0 | 40,760.0 | 7.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,200.0 | 1,900.0 | 8.00× faster |
| mean | 1,024 elements | 2,975.0 | 370.0 | 8.04× faster |
| random.uniform | 3 elements | 1,980.0 | 244.5 | 8.10× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,690.0 | 575.0 | 8.16× faster |
| cumsum | 3 elements | 1,552.5 | 190.0 | 8.17× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,750.0 | 6,915.0 | 8.21× faster |
| 3D vector dot product | pre-existing rows | 702.7 | 85.0 | 8.27× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,505.0 | 660.0 | 8.34× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,835.0 | 220.0 | 8.34× faster |
| 2D vector dot product | pre-existing rows | 699.9 | 83.9 | 8.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,175.0 | 260.0 | 8.37× faster |
| linspace | 1,024 elements | 6,163.4 | 735.8 | 8.38× faster |
| hstack | 3 elements | 1,649.8 | 196.5 | 8.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| unique: return index | 8 elements | 5,630.0 | 670.0 | 8.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,850.0 | 220.0 | 8.41× faster |
| dot | 3 elements | 708.7 | 82.8 | 8.56× faster |
| linspace: dtype=int64 | 8 samples | 6,250.0 | 730.0 | 8.56× faster |
| outer | 3 elements | 2,276.0 | 265.5 | 8.57× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,115.0 | 6,420.0 | 8.58× faster |
| diagflat | 32 elements | 4,835.0 | 560.5 | 8.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: all | 8 × 3, float64 | 2,080.0 | 240.0 | 8.67× faster |
| isneginf | 3 elements | 1,516.0 | 174.0 | 8.71× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,585.0 | 640.0 | 8.73× faster |
| Arguments: interp period | 8 elements | 11,375.0 | 1,300.0 | 8.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,900.0 | 1,700.0 | 8.76× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,360.0 | 610.0 | 8.79× faster |
| diagflat | 3 elements | 4,134.5 | 462.5 | 8.94× faster |
| zeros like | 3 elements | 1,098.7 | 122.9 | 8.94× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,440.0 | 6,190.0 | 8.96× faster |
| any | 3 elements | 2,078.0 | 231.5 | 8.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| tile | 1,024 elements | 3,321.0 | 369.0 | 9.00× faster |
| Output reuse: any | 8 × 3, float64 | 2,165.0 | 240.0 | 9.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,510.0 | 6,240.0 | 9.06× faster |
| interp.periodic | 3 elements | 10,822.0 | 1,192.5 | 9.08× faster |
| clip | 3 elements | 2,200.4 | 242.1 | 9.09× faster |
| linspace: dtype=float64 | 8 samples | 5,510.0 | 600.0 | 9.18× faster |
| ptp | 3 elements | 2,307.0 | 249.0 | 9.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,995.0 | 1,800.0 | 9.44× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,545.0 | 585.0 | 9.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 8,700.0 | 900.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,840.0 | 190.0 | 9.68× faster |
| amin | 3 elements | 1,427.3 | 144.7 | 9.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 22,780.0 | 2,280.0 | 9.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 23,700.0 | 2,360.0 | 10.04× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,150.0 | 210.0 | 10.24× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,360.0 | 230.0 | 10.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 23,115.0 | 2,250.0 | 10.27× faster |
| linspace: dtype=bool | 8 samples | 5,895.0 | 570.0 | 10.34× faster |
| Output reuse: all | 512 × 3, float64 | 9,430.0 | 900.0 | 10.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,740.0 | 165.0 | 10.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,600.0 | 10.56× faster |
| sum | 3 elements | 1,408.2 | 132.1 | 10.66× faster |
| linspace: retstep=True | 8 samples | 4,810.0 | 450.0 | 10.69× faster |
| cumprod | 3 elements | 1,488.5 | 138.2 | 10.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,200.0 | 1,500.0 | 10.80× faster |
| squared length | 3 elements | 784.1 | 72.5 | 10.82× faster |
| nansum | 3 elements, finite/NaN | 4,027.5 | 372.0 | 10.83× faster |
| 2D vector squared length | pre-existing rows | 787.2 | 72.6 | 10.84× faster |
| 3D vector squared length | pre-existing rows | 791.0 | 72.6 | 10.90× faster |
| isposinf | 3 elements | 1,969.5 | 178.5 | 11.03× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,870.0 | 440.0 | 11.07× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,830.0 | 430.0 | 11.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 1,200.0 | 11.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,750.0 | 1,200.0 | 11.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,880.0 | 250.0 | 11.52× faster |
| mean | 3 elements | 2,405.5 | 208.5 | 11.54× faster |
| unique: axis=0, return counts | 512 × 2 | 255,135.0 | 21,930.0 | 11.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,200.0 | 11.67× faster |
| linspace: endpoint=False | 8 samples | 4,625.0 | 390.0 | 11.86× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,350.0 | 280.0 | 11.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,425.0 | 280.0 | 12.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 1,100.0 | 12.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,200.0 | 1,300.0 | 12.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,350.0 | 12.59× faster |
| unique: axis=0, return index | 512 × 2 | 257,575.0 | 20,200.0 | 12.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| tile | 3 elements | 2,702.0 | 202.5 | 13.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 1,100.0 | 13.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,750.0 | 1,100.0 | 13.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 1,100.0 | 13.64× faster |
| 3D vector distance | pre-existing rows | 1,934.7 | 141.1 | 13.71× faster |
| unravel index | 1,024 elements | 16,151.0 | 1,172.5 | 13.77× faster |
| distance | 3 elements | 1,953.7 | 138.9 | 14.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 400.0 | 14.12× faster |
| 3D vector length (norm) | pre-existing rows | 1,365.3 | 96.2 | 14.19× faster |
| 2D vector length (norm) | pre-existing rows | 1,344.6 | 94.1 | 14.29× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,190.0 | 1,050.0 | 14.47× faster |
| linalg.norm | 3 elements | 1,351.2 | 92.9 | 14.54× faster |
| roll | 1,024 elements | 7,799.0 | 529.5 | 14.73× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,710.0 | 250.0 | 14.84× faster |
| any | 1,024 elements | 3,464.0 | 232.5 | 14.90× faster |
| squared distance | 3 elements | 1,278.3 | 85.7 | 14.92× faster |
| 3D vector squared distance | pre-existing rows | 1,280.3 | 85.7 | 14.94× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 296,375.0 | 19,640.0 | 15.09× faster |
| 2D vector squared distance | pre-existing rows | 1,290.6 | 85.5 | 15.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 900.0 | 15.11× faster |
| all | 3 elements | 2,397.4 | 158.6 | 15.12× faster |
| 2D vector distance | pre-existing rows | 2,067.1 | 136.0 | 15.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,210.0 | 210.0 | 15.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,850.0 | 900.0 | 15.39× faster |
| Output reuse: mean | 8 × 3, float64 | 4,190.0 | 270.0 | 15.52× faster |
| argwhere | 3 elements | 2,541.3 | 162.5 | 15.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,600.0 | 800.0 | 15.75× faster |
| determinant | 3 × 3 | 2,843.5 | 179.4 | 15.85× faster |
| linalg.det | 3 × 3 | 2,865.2 | 178.7 | 16.03× faster |
| random.randint | 3 elements | 4,902.5 | 305.0 | 16.07× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,905.0 | 240.0 | 16.27× faster |
| amax | 3 elements | 2,448.7 | 149.8 | 16.35× faster |
| roll | 3 elements | 6,917.0 | 420.0 | 16.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,550.0 | 800.0 | 16.94× faster |
| nanmin | 3 elements, finite/NaN | 2,944.0 | 170.5 | 17.27× faster |
| Output reuse: var | 8 × 3, float64 | 10,580.0 | 610.0 | 17.34× faster |
| normalize | 3 elements | 2,197.0 | 125.9 | 17.45× faster |
| 3D vector normalization | pre-existing rows | 2,249.8 | 127.9 | 17.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| 2D vector normalization | pre-existing rows | 2,216.7 | 122.7 | 18.07× faster |
| unique: return counts | 8 elements | 9,770.0 | 540.0 | 18.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 800.0 | 18.25× faster |
| Output reuse: std | 8 × 3, float64 | 11,010.0 | 600.0 | 18.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| nanmax | 3 elements, finite/NaN | 3,001.5 | 162.0 | 18.53× faster |
| linspace | 3 elements | 4,833.5 | 258.4 | 18.71× faster |
| Output reuse: any | 512 × 3, float64 | 9,200.0 | 485.0 | 18.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,800.0 | 600.0 | 19.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,550.0 | 230.0 | 19.78× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,575.0 | 270.0 | 20.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,650.0 | 600.0 | 21.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,700.0 | 600.0 | 21.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,750.0 | 600.0 | 21.25× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,715.0 | 880.0 | 21.27× faster |
| Arguments: unique equal nan | 8 elements | 9,910.0 | 440.0 | 22.52× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,800.0 | 600.0 | 23.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,860.0 | 470.0 | 23.11× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,450.0 | 600.0 | 24.08× faster |
| Array protocol: contains | 3 int64 elements | 1,654.9 | 68.7 | 24.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,050.0 | 500.0 | 24.10× faster |
| Arguments: var correction | 8 × 3, float64 | 10,780.0 | 440.0 | 24.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 500.0 | 25.00× faster |
| Arguments: unique options | 8 elements | 18,790.0 | 740.0 | 25.39× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,900.0 | 420.0 | 25.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,670.0 | 440.0 | 26.52× faster |
| unique | 3 elements | 8,700.0 | 305.3 | 28.50× faster |
| Arguments: std correction | 8 × 3, float64 | 11,705.0 | 400.0 | 29.26× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,785.0 | 400.0 | 29.46× faster |
| isclose | 3 elements | 14,862.5 | 438.5 | 33.89× faster |
| std | 3 elements | 10,622.5 | 313.0 | 33.94× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,525.0 | 910.0 | 46.73× faster |
| unique: axis=0, return index | 8 × 2 | 32,780.0 | 640.0 | 51.22× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 57,600.0 | 1,060.0 | 54.34× faster |
| allclose | 3 elements | 16,723.5 | 268.5 | 62.28× faster |
| unique: axis=0, return counts | 8 × 2 | 47,075.0 | 710.0 | 66.30× faster |
| cross | 3 elements | 17,878.0 | 138.0 | 129.55× faster |
| 3D vector cross product | pre-existing rows | 18,579.0 | 135.5 | 137.11× faster |
| Array protocol: repr | 3 int64 elements | 22,713.0 | 106.2 | 213.87× faster |
| coplanar | 4 points | 22,468.0 | 73.5 | 305.69× faster |
| coplanar | 1,024 points | 1,421,387.5 | 2,156.5 | 659.12× faster |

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
