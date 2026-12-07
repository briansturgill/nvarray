# nvarray full benchmark (amd64, windows)

**2026-12-07 11:44 Pacific Standard Time** · **3410 benchmark measurements** · **1705 NumPy comparisons**

nvarray faster than NumPy: **1616/1705**
Median nvarray vs NumPy: **2.43× faster** · Average nvarray vs NumPy: **3.48× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,099.9 | 40,249.9 | 1.74× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 24,400.0 | 41,600.1 | 1.70× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 23,800.2 | 39,700.2 | 1.67× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 4,000.0 | 1.67× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 25,299.8 | 41,800.1 | 1.65× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 24,249.9 | 39,950.0 | 1.65× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 25,400.2 | 41,800.1 | 1.65× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,200.0 | 39,600.1 | 1.64× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 3,899.9 | 1.62× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 23,465.5 | 38,123.5 | 1.62× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,799.9 | 37,800.1 | 1.59× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,100.1 | 36,499.9 | 1.58× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,099.9 | 36,400.0 | 1.58× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,900.1 | 42,300.0 | 1.57× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 23,900.1 | 37,200.1 | 1.56× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 24,049.9 | 37,100.0 | 1.54× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,400.2 | 36,950.0 | 1.51× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 23,999.9 | 36,299.9 | 1.51× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,500.1 | 36,699.9 | 1.50× slower |
| bincount **NumPy wins** | 1,024 elements | 2,099.5 | 3,009.5 | 1.43× slower |
| arctan **NumPy wins** | 1,024 elements | 5,961.0 | 8,522.5 | 1.43× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,100.0 | 27,300.1 | 1.43× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,600.0 | 3,699.9 | 1.42× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,700.0 | 3,800.0 | 1.41× slower |
| argsort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 26,406.0 | 36,586.5 | 1.39× slower |
| 2D Boolean mask assignment **NumPy wins** | 8 × 12, int64, reversed | 800.0 | 1,099.9 | 1.37× slower |
| 2D Boolean mask assignment **NumPy wins** | 8 × 12, bool, reversed | 800.0 | 1,099.9 | 1.37× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,599.9 | 25,350.0 | 1.29× slower |
| arcsin **NumPy wins** | 1,024 elements | 7,253.5 | 9,178.0 | 1.27× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,900.0 | 21,099.8 | 1.25× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,900.1 | 4,850.0 | 1.24× slower |
| subtract **NumPy wins** | 1,024 elements | 898.9 | 1,111.7 | 1.24× slower |
| 2D Boolean mask assignment **NumPy wins** | 8 × 12, float64, reversed | 899.9 | 1,100.1 | 1.22× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,300.0 | 18,700.0 | 1.22× slower |
| searchsorted **NumPy wins** | 1,024 elements | 21,514.5 | 26,292.0 | 1.22× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 27,800.0 | 33,299.9 | 1.20× slower |
| 2D divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 10,999.9 | 12,999.9 | 1.18× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,566.0 | 10,079.0 | 1.18× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,575.5 | 10,087.5 | 1.18× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 4,899.9 | 1.17× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 11,100.0 | 12,900.0 | 1.16× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,683.5 | 10,060.0 | 1.16× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 4,400.0 | 1.16× slower |
| isfinite **NumPy wins** | 1,024 elements | 785.0 | 899.0 | 1.15× slower |
| vecdot **NumPy wins** | 1,024 elements | 1,075.0 | 1,230.0 | 1.14× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 26,300.1 | 29,950.1 | 1.14× slower |
| exp **NumPy wins** | 1,024 elements | 5,658.5 | 6,380.5 | 1.13× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.0 | 1,800.0 | 1.12× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 11,450.0 | 12,850.0 | 1.12× slower |
| sinh **NumPy wins** | 1,024 elements | 9,058.5 | 10,098.5 | 1.11× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,499.9 | 5,000.0 | 1.11× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,550.0 | 23,900.1 | 1.11× slower |
| 2D divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 11,799.9 | 13,050.0 | 1.11× slower |
| expm1 **NumPy wins** | 1,024 elements | 6,844.5 | 7,544.0 | 1.10× slower |
| in-place mod **NumPy wins** | 1,024 elements | 9,800.1 | 10,700.0 | 1.09× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 2,400.0 | 1.09× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,200.0 | 1.09× slower |
| unique: return index **NumPy wins** | 512 elements | 17,360.0 | 18,855.0 | 1.09× slower |
| true divide **NumPy wins** | 1,024 elements | 1,165.5 | 1,257.4 | 1.08× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 4,000.0 | 4,300.0 | 1.07× slower |
| divmod **NumPy wins** | 1,024 elements | 15,552.5 | 16,711.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 97.5 | 104.5 | 1.07× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 79,275.0 | 84,845.0 | 1.07× slower |
| divide **NumPy wins** | 1,024 elements | 1,114.1 | 1,190.3 | 1.07× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,500.0 | 11,200.0 | 1.07× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 4,899.9 | 1.07× slower |
| equal **NumPy wins** | 1,024 elements | 762.9 | 812.3 | 1.06× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,700.0 | 11,250.0 | 1.05× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, contiguous | 2,100.1 | 2,200.0 | 1.05× slower |
| not equal **NumPy wins** | 1,024 elements | 771.6 | 805.3 | 1.04× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 11,799.9 | 12,199.9 | 1.03× slower |
| less **NumPy wins** | 1,024 elements | 766.5 | 790.8 | 1.03× slower |
| power **NumPy wins** | 1,024 elements | 19,843.0 | 20,375.0 | 1.03× slower |
| copysign **NumPy wins** | 1,024 elements | 3,175.5 | 3,259.5 | 1.03× slower |
| log1p **NumPy wins** | 1,024 elements | 8,356.5 | 8,573.5 | 1.03× slower |
| greater **NumPy wins** | 1,024 elements | 765.3 | 784.9 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 58,600.0 | 60,000.0 | 1.02× slower |
| greater equal **NumPy wins** | 1,024 elements | 771.7 | 789.2 | 1.02× slower |
| 2D power with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 2,250.0 | 2,299.9 | 1.02× slower |
| 2D divide with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 12,149.9 | 12,399.9 | 1.02× slower |
| 2D logical xor with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,250.0 | 13,449.9 | 1.02× slower |
| less equal **NumPy wins** | 1,024 elements | 765.6 | 777.0 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,150.1 | 4,199.9 | 1.01× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 28,000.0 | 28,300.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 107.0 | 107.5 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,299.9 | 4,299.9 | same speed |
| 2D power with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 2,200.0 | same speed |
| asarray | 1,024 elements | 106.5 | 106.5 | same speed |
| ascontiguousarray | 1,024 elements | 106.5 | 106.5 | same speed |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,550.1 | 10,550.0 | 1.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,299.9 | 1.00× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.1 | 899.9 | 1.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 82,155.0 | 81,880.0 | 1.00× faster |
| integer pow | 1,024 elements, int64 | 2,235.0 | 2,210.9 | 1.01× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,099.9 | 7,000.1 | 1.01× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,099.9 | 7,000.1 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 780.9 | 769.5 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,250.0 | 10,100.0 | 1.01× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 13,400.0 | 13,199.9 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,000.1 | 18,599.9 | 1.02× faster |
| pow | 1,024 elements | 19,360.0 | 18,913.0 | 1.02× faster |
| 2D remainder with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,150.1 | 2,099.9 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,350.0 | 16,900.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,299.8 | 21,700.0 | 1.03× faster |
| isinf | 1,024 elements | 763.0 | 741.5 | 1.03× faster |
| logical not | 1,024 elements | 1,285.0 | 1,247.8 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,499.9 | 27,650.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 13,000.1 | 12,600.1 | 1.03× faster |
| tan | 1,024 elements | 6,652.6 | 6,443.8 | 1.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 87,305.0 | 84,220.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,900.0 | 17,200.0 | 1.04× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,800.0 | 26,700.1 | 1.04× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/float64, contiguous | 13,700.0 | 13,149.9 | 1.04× faster |
| 2D power with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,400.0 | 2,299.9 | 1.04× faster |
| add | 1,024 elements | 867.8 | 831.1 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,200.0 | 15,500.0 | 1.05× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,299.9 | 2,200.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,200.0 | 1.05× faster |
| 2D power with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,300.1 | 2,200.0 | 1.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,850.0 | 23,750.0 | 1.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,499.9 | 4,299.9 | 1.05× faster |
| 2D remainder with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 2,100.1 | 1.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,099.9 | 1,049.9 | 1.05× faster |
| 2D mod with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 2,099.9 | 1.05× faster |
| random.rand | 1,024 elements | 7,761.5 | 7,405.5 | 1.05× faster |
| log2 | 1,024 elements | 10,606.5 | 10,116.0 | 1.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 88,330.0 | 84,175.0 | 1.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 59,500.0 | 56,550.0 | 1.05× faster |
| integer divmod | 1,024 elements, int64 | 9,751.0 | 9,261.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,799.9 | 16,900.0 | 1.05× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 3,600.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,800.1 | 15,900.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,399.9 | 19,299.9 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 15,700.0 | 1.06× faster |
| arcsinh | 1,024 elements | 21,039.0 | 19,876.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,800.1 | 13,000.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,999.8 | 9,400.1 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,799.9 | 18,599.9 | 1.06× faster |
| operator.divmod | 1,024 elements | 9,877.5 | 9,271.1 | 1.07× faster |
| 2D logical xor with masked broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 13,400.0 | 1.07× faster |
| integer operator.power | 1,024 elements, int64 | 2,350.1 | 2,201.0 | 1.07× faster |
| integer not equal | 1,024 elements, int64 | 855.7 | 800.6 | 1.07× faster |
| 2D mod with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,250.0 | 2,100.1 | 1.07× faster |
| integer power | 1,024 elements, int64 | 2,331.2 | 2,166.1 | 1.08× faster |
| integer greater equal | 1,024 elements, int64 | 832.2 | 766.7 | 1.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,799.9 | 18,200.1 | 1.09× faster |
| arccos | 1,024 elements | 7,083.9 | 6,504.3 | 1.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 6,099.9 | 5,600.0 | 1.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 6,099.9 | 5,600.0 | 1.09× faster |
| integer greater | 1,024 elements, int64 | 830.0 | 760.4 | 1.09× faster |
| arctan2 | 1,024 elements | 15,699.0 | 14,353.5 | 1.09× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,300.0 | 2,100.1 | 1.10× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,299.9 | 2,099.9 | 1.10× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,300.1 | 2,099.9 | 1.10× faster |
| integer less | 1,024 elements, int64 | 828.2 | 755.2 | 1.10× faster |
| integer less equal | 1,024 elements, int64 | 831.1 | 757.2 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,099.9 | 3,700.1 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 899.9 | 1.11× faster |
| sin out | 512 elements | 3,190.0 | 2,870.0 | 1.11× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 29,200.0 | 26,200.0 | 1.11× faster |
| hypot | 1,024 elements | 5,776.7 | 5,182.0 | 1.11× faster |
| log10 | 1,024 elements | 6,871.0 | 6,155.0 | 1.12× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,350.1 | 2,100.1 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 94,274.0 | 84,201.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 80,979.0 | 71,897.5 | 1.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,900.1 | 1.13× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,299.9 | 1,150.1 | 1.13× faster |
| multiply | 1,024 elements | 841.5 | 741.0 | 1.14× faster |
| 2D true divide with masked broadcast output | 512 × 3, float64/int64, contiguous | 10,599.8 | 9,300.0 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 284.0 | 248.8 | 1.14× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 13,700.0 | 12,000.0 | 1.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,750.0 | 20,800.0 | 1.14× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,400.0 | 2,100.1 | 1.14× faster |
| fmax | 1,024 elements | 972.5 | 849.0 | 1.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,550.1 | 20,500.0 | 1.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,799.8 | 9,400.1 | 1.15× faster |
| 2D divide with masked broadcast output | 512 × 3, float64/int64, contiguous | 10,700.0 | 9,300.0 | 1.15× faster |
| transpose | 16 × 64 | 425.0 | 369.0 | 1.15× faster |
| cos | 1,024 elements | 4,766.1 | 4,124.2 | 1.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,050.0 | 3,500.1 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 230.5 | 199.0 | 1.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 5,000.0 | 1.16× faster |
| integer minimum | 1,024 elements, int64 | 836.4 | 721.0 | 1.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,950.0 | 3,399.9 | 1.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,050.0 | 5,200.0 | 1.16× faster |
| 2D logical or with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,200.1 | 12,199.9 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,204.0 | 50,856.0 | 1.16× faster |
| Array method: tolist | 3 elements | 146.9 | 126.0 | 1.17× faster |
| Array method: tobytes | 3 elements | 105.4 | 90.3 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,692.0 | 62,140.0 | 1.17× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,050.0 | 12,000.1 | 1.17× faster |
| 2D logical and with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,999.9 | 11,949.9 | 1.17× faster |
| diagonal | 32 × 32 | 766.5 | 653.0 | 1.17× faster |
| zeros | 1,024 elements | 346.4 | 294.5 | 1.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,750.0 | 20,150.1 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,900.1 | 1.18× faster |
| log | 1,024 elements | 6,786.5 | 5,751.0 | 1.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 4,900.0 | 1.18× faster |
| integer operator.less | 1,024 elements, int64 | 894.3 | 755.1 | 1.18× faster |
| Array method: tolist | 1,024 elements | 17,307.5 | 14,610.0 | 1.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,450.0 | 20,599.9 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,119.6 | 2,628.2 | 1.19× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/float64, contiguous | 15,199.9 | 12,800.0 | 1.19× faster |
| fmin | 1,024 elements | 1,000.5 | 841.5 | 1.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,100.0 | 21,100.0 | 1.19× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,799.9 | 14,900.0 | 1.19× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,799.9 | 14,900.0 | 1.19× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/int64, contiguous | 17,700.0 | 14,800.1 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| integer operator.equal | 1,024 elements, int64 | 899.1 | 748.4 | 1.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,900.1 | 20,650.0 | 1.21× faster |
| logical and | 1,024 elements | 1,735.0 | 1,438.8 | 1.21× faster |
| 2D multiply with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,000.1 | 9,100.0 | 1.21× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 14,799.9 | 1.21× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,100.0 | 2,560.0 | 1.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,500.1 | 20,999.9 | 1.21× faster |
| minimum | 1,024 elements | 869.2 | 715.8 | 1.21× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,099.9 | 899.9 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.1 | 900.0 | 1.22× faster |
| floor divide | 1,024 elements | 16,273.0 | 13,270.5 | 1.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 3,750.1 | 1.23× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,100.0 | 14,749.9 | 1.23× faster |
| fmin.different | 1,024 elements | 928.5 | 755.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.1 | 8,199.8 | 1.23× faster |
| 2D add with masked broadcast output | 512 × 3, float64/int64, contiguous | 11,349.9 | 9,200.1 | 1.23× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/int64, contiguous | 18,400.0 | 14,900.0 | 1.23× faster |
| integer operator.greater equal | 1,024 elements, int64 | 932.2 | 753.2 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.0 | 139.5 | 1.24× faster |
| 2D multiply with masked broadcast output | 512 × 3, float64/int64, contiguous | 11,199.9 | 9,000.1 | 1.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,599.8 | 4,499.9 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,650.0 | 8,550.0 | 1.25× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 9,549.9 | 1.25× faster |
| 2D subtract with masked broadcast output | 512 × 3, float64/int64, contiguous | 11,600.1 | 9,300.0 | 1.25× faster |
| integer operator.less equal | 1,024 elements, int64 | 982.5 | 787.3 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: transpose | 3 elements | 267.5 | 214.0 | 1.25× faster |
| random.uniform | 1,024 elements | 9,703.5 | 7,749.5 | 1.25× faster |
| Array method: transpose | 1,024 elements | 270.0 | 215.5 | 1.25× faster |
| integer operator.not equal | 1,024 elements, int64 | 935.3 | 745.9 | 1.25× faster |
| integer operator.greater | 1,024 elements, int64 | 938.1 | 747.1 | 1.26× faster |
| 2D add with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 9,300.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,800.0 | 1.26× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/float64, contiguous | 15,200.1 | 12,000.0 | 1.27× faster |
| transpose | 1 × 3 | 427.5 | 337.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,100.1 | 8,750.0 | 1.27× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/float64, contiguous | 11,800.1 | 9,300.2 | 1.27× faster |
| 2D subtract with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,800.1 | 9,300.1 | 1.27× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,300.0 | 8,900.2 | 1.27× faster |
| maximum | 1,024 elements | 877.0 | 690.6 | 1.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,700.0 | 16,300.0 | 1.27× faster |
| sin | 1,024 elements | 5,160.2 | 4,059.9 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,920.0 | 11,660.0 | 1.28× faster |
| 2D logical or with masked broadcast output | 512 × 3, float64/int64, contiguous | 15,549.9 | 12,100.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 899.9 | 700.1 | 1.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.2 | 3,499.9 | 1.29× faster |
| rint | 1,024 elements | 868.0 | 673.5 | 1.29× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/float64, contiguous | 11,600.1 | 9,000.1 | 1.29× faster |
| Array method: reshape | 1,024 elements | 222.9 | 172.8 | 1.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,250.0 | 8,699.9 | 1.29× faster |
| 2D logical and with masked broadcast output | 512 × 3, float64/int64, contiguous | 15,399.9 | 11,900.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,399.9 | 8,800.1 | 1.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,199.9 | 14,799.9 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,415.0 | 11,840.0 | 1.30× faster |
| Array method: reshape | 3 elements | 226.1 | 173.4 | 1.30× faster |
| integer maximum | 1,024 elements, int64 | 886.9 | 680.1 | 1.30× faster |
| isnan | 1,024 elements | 743.0 | 568.5 | 1.31× faster |
| 2D add with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,300.0 | 9,400.1 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,900.2 | 4,500.2 | 1.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,650.1 | 15,749.9 | 1.31× faster |
| 3D vector component-wise multiplication | pre-existing rows | 529.5 | 402.8 | 1.31× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,700.0 | 8,900.1 | 1.31× faster |
| 2D add with masked broadcast output | 512 × 3, int64/float64, contiguous | 12,399.9 | 9,399.8 | 1.32× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/int64, contiguous | 11,700.0 | 8,850.0 | 1.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,480.0 | 1,875.0 | 1.32× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,015.0 | 21,135.0 | 1.33× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/float64, contiguous | 12,599.9 | 9,500.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,799.9 | 3,600.0 | 1.33× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,599.9 | 9,450.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,650.0 | 20,700.0 | 1.34× faster |
| left shift | 1,024 elements | 1,728.7 | 1,292.6 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.1 | 7,699.9 | 1.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,800.0 | 14,800.1 | 1.34× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/int64, contiguous | 11,650.0 | 8,700.2 | 1.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,600.1 | 4,899.9 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,700.0 | 7,900.2 | 1.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,500.1 | 16,599.9 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,099.9 | 4,499.9 | 1.36× faster |
| nvarray | 1,024 elements | 361.5 | 266.5 | 1.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,599.9 | 5,600.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,400.0 | 4,699.9 | 1.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,750.0 | 16,699.9 | 1.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,500.2 | 5,500.2 | 1.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,050.1 | 16,149.9 | 1.37× faster |
| conjugate | 3 elements | 547.0 | 400.5 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,600.0 | 1,899.9 | 1.37× faster |
| sqrt | 1,024 elements | 1,350.9 | 984.1 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.1 | 800.0 | 1.38× faster |
| empty | 1,024 elements | 287.6 | 209.1 | 1.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,499.9 | 15,600.1 | 1.38× faster |
| zeros | 3 elements | 194.2 | 140.9 | 1.38× faster |
| empty | 3 elements | 202.0 | 146.4 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,099.9 | 1.38× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,960.0 | 2,140.0 | 1.38× faster |
| trunc | 1,024 elements | 817.5 | 589.0 | 1.39× faster |
| bitwise or | 1,024 elements | 1,157.8 | 833.5 | 1.39× faster |
| interp | 1,024 elements | 9,283.5 | 6,675.0 | 1.39× faster |
| float64 | scalar 3 | 147.5 | 106.0 | 1.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,300.0 | 19,499.8 | 1.40× faster |
| arange | 1,024 elements | 830.9 | 593.4 | 1.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,800.1 | 8,400.1 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,792.9 | 2,684.7 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 28,120.0 | 19,810.0 | 1.42× faster |
| float64 | scalar 1,024 | 145.5 | 102.5 | 1.42× faster |
| integer subtract | 1,024 elements, int64 | 1,198.9 | 843.0 | 1.42× faster |
| absolute | 1,024 elements | 801.8 | 560.0 | 1.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,849.9 | 20,800.0 | 1.44× faster |
| where(condition): 1d | 8 elements | 460.0 | 320.0 | 1.44× faster |
| signbit | 1,024 elements | 736.5 | 512.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,600.0 | 1,800.0 | 1.44× faster |
| operator.left shift | 1,024 elements | 1,813.5 | 1,255.3 | 1.44× faster |
| diagonal | 1 × 3 | 748.5 | 518.0 | 1.44× faster |
| empty like | 1,024 elements | 540.5 | 373.0 | 1.45× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,540.0 | 1,745.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 3,699.9 | 1.46× faster |
| operator.floordiv | 1,024 elements | 8,696.8 | 5,957.8 | 1.46× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,550.0 | 3,800.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,550.1 | 3,800.0 | 1.46× faster |
| squared distance | 1,024 elements | 2,092.5 | 1,432.2 | 1.46× faster |
| 2D divide with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,899.9 | 1,300.1 | 1.46× faster |
| 2D true divide with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.1 | 1,300.1 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.2 | 3,899.9 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 8,653.4 | 5,902.4 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.2 | 3,600.0 | 1.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,140.0 | 21,130.0 | 1.47× faster |
| round.decimals | 1,024 elements | 4,330.0 | 2,924.5 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 2,699.9 | 1.48× faster |
| integer add | 1,024 elements, int64 | 1,151.0 | 776.4 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,799.9 | 3,900.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,799.8 | 3,899.9 | 1.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,299.9 | 4,899.9 | 1.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,500.0 | 18,450.1 | 1.49× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 8,050.0 | 5,400.0 | 1.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,400.0 | 18,999.9 | 1.49× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,499.9 | 1,000.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,199.9 | 2,800.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,699.9 | 3,800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.1 | 2,600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 750.1 | 499.9 | 1.50× faster |
| power | 3 elements | 529.1 | 351.7 | 1.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,449.9 | 18,900.0 | 1.51× faster |
| iterable | 1,024 elements | 141.5 | 94.0 | 1.51× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 12,050.0 | 7,999.9 | 1.51× faster |
| pow | 3 elements | 520.7 | 345.6 | 1.51× faster |
| 2D vector component-wise multiplication | pre-existing rows | 522.8 | 346.7 | 1.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,000.0 | 19,199.9 | 1.51× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,899.9 | 3,899.9 | 1.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,899.9 | 19,100.0 | 1.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,700.1 | 18,300.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,900.1 | 16,450.1 | 1.51× faster |
| integer multiply | 1,024 elements, int64 | 1,209.4 | 798.4 | 1.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,000.0 | 19,100.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,899.8 | 15,700.0 | 1.52× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 12,300.0 | 8,050.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 12,400.1 | 8,099.9 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,500.1 | 16,000.1 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,199.9 | 4,700.2 | 1.53× faster |
| bitwise xor | 1,024 elements | 1,231.9 | 803.4 | 1.53× faster |
| sign | 1,024 elements | 1,707.3 | 1,111.9 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,500.0 | 16,599.9 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 3,350.1 | 1.54× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,299.9 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,850.0 | 3,800.0 | 1.54× faster |
| iterable | 3 elements | 141.0 | 91.5 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,400.0 | 1.54× faster |
| random.seed | seed value | 1,541.5 | 999.5 | 1.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,800.0 | 19,300.0 | 1.54× faster |
| in-place left shift | 1,024 elements | 1,700.1 | 1,100.1 | 1.55× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,109.3 | 717.8 | 1.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 3,800.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,200.0 | 2,700.1 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,200.0 | 2,699.9 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,050.0 | 2,600.0 | 1.56× faster |
| right shift | 1,024 elements | 2,031.1 | 1,303.4 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,299.9 | 3,400.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.2 | 3,400.0 | 1.56× faster |
| around.decimals | 1,024 elements | 4,663.5 | 2,988.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 3,299.9 | 1.56× faster |
| floor | 1,024 elements | 802.4 | 513.5 | 1.56× faster |
| logical xor | 1,024 elements | 2,267.6 | 1,448.8 | 1.57× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,199.6 | 765.8 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 3,700.1 | 1.57× faster |
| integer absolute | 1,024 elements, int64 | 1,112.5 | 709.3 | 1.57× faster |
| fromiter | 1,024 elements | 19,024.0 | 12,121.5 | 1.57× faster |
| ceil | 1,024 elements | 800.6 | 509.9 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,799.9 | 15,100.0 | 1.58× faster |
| imag | 1,024 elements | 525.0 | 333.0 | 1.58× faster |
| Array method: prod | 1,024 elements | 1,945.5 | 1,232.5 | 1.58× faster |
| 3D vector subtraction | pre-existing rows | 523.3 | 331.3 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,950.1 | 2,499.9 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,700.1 | 5,499.9 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,699.9 | 3,600.0 | 1.58× faster |
| 2D divide with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D true divide with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,899.9 | 1,199.9 | 1.58× faster |
| count nonzero | 1,024 elements | 1,754.5 | 1,105.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,599.9 | 13,600.0 | 1.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,700.1 | 18,700.0 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 278.0 | 175.0 | 1.59× faster |
| sqrt out | 512 elements | 890.0 | 560.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,450.0 | 2,800.0 | 1.59× faster |
| frombuffer.writable | 3 elements | 278.0 | 174.5 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,200.1 | 15,800.1 | 1.59× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.1 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.1 | 1.60× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 1,500.1 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 4,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 499.9 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 499.9 | 1.60× faster |
| 2D power with masked broadcast output | 512 × 3, int64/int64, contiguous | 12,100.0 | 7,550.0 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,835.0 | 17,975.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,099.9 | 13,150.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,600.1 | 5,350.0 | 1.61× faster |
| abs | 1,024 elements | 825.3 | 512.7 | 1.61× faster |
| operator.right shift | 1,024 elements | 2,029.8 | 1,260.8 | 1.61× faster |
| 2D equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,800.0 | 9,799.8 | 1.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,450.0 | 3,999.9 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,099.9 | 1.61× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,100.1 | 1,300.0 | 1.62× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,100.1 | 1,300.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,700.0 | 13,400.1 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 770.0 | 475.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,500.0 | 12,600.1 | 1.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 462.3 | 284.1 | 1.63× faster |
| 2D not equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,599.9 | 10,200.1 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 3,800.0 | 1.63× faster |
| random.randint | 1,024 elements | 13,392.0 | 8,190.5 | 1.64× faster |
| Array method: copy | 1,024 elements | 571.1 | 348.9 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,550.0 | 16,200.1 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,250.0 | 3,200.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| mod | 3 elements | 501.5 | 305.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,450.1 | 2,700.1 | 1.65× faster |
| 2D power with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 12,200.1 | 7,400.1 | 1.65× faster |
| integer true divide | 1,024 elements, int64 | 2,756.2 | 1,671.4 | 1.65× faster |
| nvarray | 3 elements | 212.4 | 128.8 | 1.65× faster |
| linalg.norm | 1,024 elements | 1,660.8 | 1,002.2 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,199.8 | 15,199.9 | 1.66× faster |
| Array method: ravel | 1,024 elements | 154.7 | 93.1 | 1.66× faster |
| integer abs | 1,024 elements, int64 | 1,183.1 | 712.0 | 1.66× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 11,300.0 | 6,800.1 | 1.66× faster |
| remainder | 3 elements | 516.8 | 310.7 | 1.66× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.1 | 900.1 | 1.67× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 12,999.9 | 7,800.1 | 1.67× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.2 | 3,300.0 | 1.67× faster |
| flip | 1,024 elements | 489.5 | 293.0 | 1.67× faster |
| 2D less with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,300.0 | 8,550.0 | 1.67× faster |
| frombuffer | 3 elements | 290.0 | 173.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,700.2 | 3,400.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,199.9 | 3,100.1 | 1.68× faster |
| atleast 1d | 3 elements | 320.0 | 190.5 | 1.68× faster |
| flip | 3 elements | 490.5 | 292.0 | 1.68× faster |
| squeeze | 1 × 16 × 64 | 384.0 | 228.5 | 1.68× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 13,300.0 | 7,899.9 | 1.68× faster |
| integer operator.add | 1,024 elements, int64 | 1,293.5 | 768.3 | 1.68× faster |
| frombuffer | 1,024 elements | 291.5 | 173.0 | 1.68× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,699.9 | 1,600.0 | 1.69× faster |
| 2D equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 16,900.0 | 10,000.1 | 1.69× faster |
| concatenate | 1,024 elements | 1,387.5 | 821.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,099.9 | 3,600.0 | 1.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,105.0 | 2,420.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 3,299.9 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 3,150.0 | 1.70× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 30,730.0 | 18,080.0 | 1.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| logical or | 1,024 elements | 1,763.9 | 1,037.0 | 1.70× faster |
| integer divide | 1,024 elements, int64 | 2,889.3 | 1,696.0 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,330.5 | 777.9 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,450.0 | 2,600.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 350.1 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 3,500.1 | 1.71× faster |
| 2D not equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 17,000.0 | 9,900.0 | 1.72× faster |
| concatenate | 3 elements | 808.5 | 470.5 | 1.72× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 12,900.0 | 7,500.1 | 1.72× faster |
| bitwise and | 1,024 elements | 1,269.1 | 737.8 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,650.0 | 2,700.1 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 3,599.9 | 1.72× faster |
| Array method: ravel | 3 elements | 156.2 | 90.6 | 1.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,899.9 | 1,100.1 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,699.9 | 3,300.1 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 3,299.9 | 1.73× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,450.1 | 9,500.0 | 1.73× faster |
| remainder | 1,024 elements | 15,664.0 | 9,037.0 | 1.73× faster |
| subtract | 3 elements | 471.6 | 271.7 | 1.74× faster |
| interp.periodic | 1,024 elements | 53,890.5 | 31,041.0 | 1.74× faster |
| fromiter | 3 elements | 610.5 | 351.0 | 1.74× faster |
| 2D less equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,449.9 | 8,300.1 | 1.74× faster |
| 2D less with masked broadcast output | 512 × 3, float64/int64, contiguous | 14,800.1 | 8,499.9 | 1.74× faster |
| atleast 1d | 1,024 elements | 334.5 | 192.0 | 1.74× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 17,250.1 | 9,900.0 | 1.74× faster |
| true divide | 3 elements | 465.4 | 266.9 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 10,500.1 | 5,999.8 | 1.75× faster |
| in-place right shift | 1,024 elements | 2,100.1 | 1,200.0 | 1.75× faster |
| 2D less with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 11,750.0 | 6,699.9 | 1.75× faster |
| 2D vector subtraction | pre-existing rows | 526.8 | 300.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,050.0 | 1.76× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,950.0 | 20,470.0 | 1.76× faster |
| 3D vector component-wise division | pre-existing rows | 520.4 | 295.7 | 1.76× faster |
| copy | 3 elements | 668.0 | 379.5 | 1.76× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/int64, contiguous | 13,350.0 | 7,550.1 | 1.77× faster |
| 2D greater with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,399.9 | 8,700.2 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,900.1 | 2,200.0 | 1.77× faster |
| mod | 1,024 elements | 15,704.0 | 8,854.7 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,499.9 | 3,100.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.2 | 3,100.1 | 1.77× faster |
| multiply | 3 elements | 478.0 | 269.3 | 1.77× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 13,500.2 | 7,600.1 | 1.78× faster |
| add | 3 elements | 475.9 | 267.2 | 1.78× faster |
| copysign | 3 elements | 496.5 | 278.5 | 1.78× faster |
| diff | 1,024 elements | 2,991.5 | 1,677.0 | 1.78× faster |
| 2D less equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 14,999.9 | 8,400.1 | 1.79× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.1 | 950.1 | 1.79× faster |
| size | 3 elements | 259.5 | 145.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,100.0 | 6,200.0 | 1.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,958.0 | 1,651.9 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,200.0 | 2,899.9 | 1.79× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 11,300.0 | 6,299.9 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,099.9 | 3,400.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,599.9 | 2,000.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 10,800.1 | 6,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.1 | 499.9 | 1.80× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 17,650.0 | 9,799.8 | 1.80× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,949.9 | 8,299.9 | 1.80× faster |
| 2D add with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 11,400.1 | 6,299.9 | 1.81× faster |
| Array method: astype | 1,024 elements | 1,041.0 | 575.0 | 1.81× faster |
| array split | 1,024 elements | 6,994.0 | 3,862.5 | 1.81× faster |
| moveaxis | 16 × 64 | 2,492.0 | 1,375.5 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,899.9 | 3,800.0 | 1.82× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,100.1 | 1.82× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.1 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,099.9 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,100.0 | 6,099.9 | 1.82× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 12,400.1 | 6,800.1 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,299.9 | 1.83× faster |
| 2D greater with masked broadcast output | 512 × 3, float64/int64, contiguous | 15,349.9 | 8,399.8 | 1.83× faster |
| unique | 1,024 elements | 14,957.0 | 8,183.9 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,300.2 | 2,899.9 | 1.83× faster |
| 2D less with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,000.0 | 8,200.1 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.1 | 4,099.9 | 1.83× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 10,800.1 | 5,899.9 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,650.0 | 899.9 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,899.9 | 4,299.9 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,050.0 | 6,000.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,000.1 | 3,800.0 | 1.84× faster |
| squeeze | 1 × 3 | 387.0 | 210.0 | 1.84× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 18,250.1 | 9,900.0 | 1.84× faster |
| operator.xor | 1,024 elements | 1,319.4 | 715.7 | 1.84× faster |
| size | 1,024 elements | 263.0 | 142.5 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.1 | 2,000.0 | 1.85× faster |
| 2D less with masked broadcast output | 512 × 3, int64/int64, contiguous | 12,400.1 | 6,699.9 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,850.1 | 3,700.0 | 1.85× faster |
| square | 1,024 elements | 832.0 | 449.0 | 1.85× faster |
| in-place power | 1,024 elements | 1,300.1 | 700.1 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,800.1 | 4,200.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.1 | 5,899.9 | 1.86× faster |
| empty like | 3 elements | 354.5 | 190.0 | 1.87× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/int64, contiguous | 11,300.0 | 6,050.0 | 1.87× faster |
| where(condition): 1d | 512 elements | 2,130.0 | 1,140.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.1 | 2,299.9 | 1.87× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,499.9 | 800.0 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.1 | 800.0 | 1.88× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.1 | 800.0 | 1.88× faster |
| ndim | 3 elements | 224.5 | 119.5 | 1.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,950.1 | 2,099.9 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.1 | 1.88× faster |
| divide | 3 elements | 471.4 | 249.7 | 1.89× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/int64, contiguous | 11,900.0 | 6,300.0 | 1.89× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.1 | 3,600.0 | 1.89× faster |
| 2D add with masked broadcast output | 512 × 3, int64/int64, contiguous | 11,900.0 | 6,299.9 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 899.9 | 1.89× faster |
| 2D greater equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,500.0 | 8,199.9 | 1.89× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/float64, contiguous | 16,100.0 | 8,499.9 | 1.89× faster |
| normalize | 1,024 elements | 3,481.2 | 1,833.3 | 1.90× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,899.9 | 1,000.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,699.9 | 3,000.0 | 1.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.1 | 1,000.0 | 1.90× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.1 | 1,000.0 | 1.90× faster |
| 2D less with masked broadcast output | 512 × 3, int64/float64, contiguous | 15,600.0 | 8,200.1 | 1.90× faster |
| ndim | 1,024 elements | 225.5 | 118.5 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.2 | 3,100.1 | 1.90× faster |
| fmin | 3 elements | 533.0 | 280.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 521.2 | 273.8 | 1.90× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,000.1 | 8,400.1 | 1.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.2 | 3,199.9 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,099.9 | 1,099.9 | 1.91× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.1 | 1,099.9 | 1.91× faster |
| split | 1,024 elements | 8,005.0 | 4,155.5 | 1.93× faster |
| determinant | 32 × 32 | 11,140.0 | 5,781.5 | 1.93× faster |
| var | 1,024 elements | 13,054.5 | 6,768.5 | 1.93× faster |
| fmax | 3 elements | 523.0 | 271.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,999.9 | 3,099.9 | 1.94× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 15,900.0 | 8,200.1 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,299.9 | 1,700.1 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,599.9 | 10,600.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,499.9 | 1,800.0 | 1.94× faster |
| 2D greater equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 15,999.9 | 8,200.1 | 1.95× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/int64, contiguous | 12,100.0 | 6,200.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,099.9 | 2,100.1 | 1.95× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,315.6 | 671.9 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 714.0 | 363.9 | 1.96× faster |
| 3D vector addition | pre-existing rows | 532.1 | 271.1 | 1.96× faster |
| floor divide | 3 elements | 538.7 | 274.0 | 1.97× faster |
| integer operator.negative | 1,024 elements, int64 | 753.6 | 382.7 | 1.97× faster |
| moveaxis | 1 × 3 | 2,680.5 | 1,360.0 | 1.97× faster |
| imag | 3 elements | 356.0 | 180.0 | 1.98× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,330.9 | 672.6 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 9,700.2 | 1.98× faster |
| fabs | 3 elements | 430.0 | 217.0 | 1.98× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/int64, contiguous | 11,700.0 | 5,899.9 | 1.98× faster |
| isscalar | 1,024 elements | 694.0 | 349.0 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,100.0 | 10,100.0 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,999.9 | 10,550.0 | 1.99× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.1 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 500.1 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 500.1 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,499.9 | 2,250.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,899.9 | 2,950.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,999.9 | 3,000.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,800.1 | 3,900.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 600.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.1 | 3,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,799.9 | 2,899.9 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 499.9 | 2.00× faster |
| isscalar | 3 elements | 699.0 | 347.5 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,700.0 | 14,250.1 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,650.0 | 2,300.0 | 2.02× faster |
| Array method: copy | 3 elements | 287.5 | 142.2 | 2.02× faster |
| array split | 3 elements | 6,381.5 | 3,156.0 | 2.02× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 12,050.0 | 5,950.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,099.9 | 3,499.9 | 2.03× faster |
| split | 3 elements | 6,921.0 | 3,410.0 | 2.03× faster |
| rad2deg | 3 elements | 413.9 | 203.9 | 2.03× faster |
| array | 3 elements | 410.1 | 201.9 | 2.03× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,500.0 | 8,099.9 | 2.04× faster |
| distance | 1,024 elements | 3,006.4 | 1,474.8 | 2.04× faster |
| sin out | 8 elements | 490.0 | 240.0 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.1 | 2,100.1 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,299.9 | 2,099.9 | 2.05× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/int64, contiguous | 12,600.1 | 6,150.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,100.1 | 14,200.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,800.1 | 3,800.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,800.1 | 3,800.0 | 2.05× faster |
| trunc | 3 elements | 439.5 | 214.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.1 | 3,499.9 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,999.8 | 3,400.0 | 2.06× faster |
| atleast 2d | 1,024 elements | 587.5 | 284.0 | 2.07× faster |
| array equal | 1,024 elements | 2,154.0 | 1,040.5 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,850.0 | 13,450.0 | 2.07× faster |
| atleast 2d | 3 elements | 587.5 | 282.0 | 2.08× faster |
| degrees | 3 elements | 419.8 | 201.5 | 2.08× faster |
| bincount | 3 elements | 470.5 | 225.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,300.1 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,699.9 | 13,749.9 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,299.9 | 14,000.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,900.1 | 13,300.0 | 2.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,099.9 | 1,000.0 | 2.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.1 | 1,000.0 | 2.10× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,290.0 | 1,090.0 | 2.10× faster |
| sin where | 512 elements | 4,770.0 | 2,270.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,099.9 | 2,899.9 | 2.10× faster |
| square | 3 elements | 447.0 | 212.5 | 2.10× faster |
| iscomplexobj | 1,024 elements | 284.0 | 135.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,900.1 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,900.0 | 2,800.0 | 2.11× faster |
| arctan | 3 elements | 442.5 | 210.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,900.2 | 2,800.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 900.1 | 2.11× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.1 | 899.9 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.1 | 899.9 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,800.0 | 14,100.0 | 2.11× faster |
| rint | 3 elements | 450.5 | 213.0 | 2.12× faster |
| sinh | 3 elements | 457.0 | 216.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,200.1 | 3,400.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,699.9 | 2.12× faster |
| iscomplexobj | 3 elements | 284.0 | 134.0 | 2.12× faster |
| arcsin | 3 elements | 446.5 | 210.5 | 2.12× faster |
| linalg.det | 32 × 32 | 12,224.5 | 5,761.8 | 2.12× faster |
| isnan | 3 elements | 443.5 | 209.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,699.9 | 800.0 | 2.12× faster |
| var | 3 elements | 11,088.0 | 5,203.0 | 2.13× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 1,410.0 | 2.13× faster |
| rollaxis | 16 × 64 | 751.0 | 351.0 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,499.9 | 700.1 | 2.14× faster |
| logical xor | 3 elements | 479.0 | 222.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,099.9 | 1,899.9 | 2.16× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 17,050.1 | 7,899.9 | 2.16× faster |
| linspace | 1,024 elements | 7,074.8 | 3,277.8 | 2.16× faster |
| log1p | 3 elements | 476.5 | 220.5 | 2.16× faster |
| trace | 1 × 3 | 1,744.0 | 806.0 | 2.16× faster |
| rollaxis | 1 × 3 | 767.5 | 354.5 | 2.17× faster |
| deg2rad | 3 elements | 428.5 | 197.9 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,299.9 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,499.9 | 3,000.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.1 | 1,699.9 | 2.18× faster |
| exp | 3 elements | 476.0 | 218.5 | 2.18× faster |
| log | 3 elements | 462.0 | 212.0 | 2.18× faster |
| log2 | 3 elements | 478.5 | 219.5 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,650.0 | 3,500.1 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,400.0 | 13,900.0 | 2.19× faster |
| isfinite | 3 elements | 443.5 | 202.5 | 2.19× faster |
| fmin.different | 3 elements | 495.0 | 226.0 | 2.19× faster |
| radians | 3 elements | 419.2 | 191.3 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,055.0 | 1,850.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,350.0 | 3,800.0 | 2.20× faster |
| isinf | 3 elements | 445.0 | 202.5 | 2.20× faster |
| expm1 | 3 elements | 456.0 | 207.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.1 | 500.1 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,400.0 | 2,000.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,099.9 | 499.9 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.1 | 499.9 | 2.20× faster |
| sum method: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 3,040.0 | 1,380.0 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 465.8 | 210.8 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 2,800.0 | 2.21× faster |
| negative | 1,024 elements | 939.8 | 424.3 | 2.21× faster |
| sin out where | 512 elements | 4,750.0 | 2,140.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,999.9 | 900.0 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 900.0 | 2.22× faster |
| signbit | 3 elements | 447.0 | 201.0 | 2.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,799.8 | 3,500.0 | 2.23× faster |
| log10 | 3 elements | 477.0 | 214.0 | 2.23× faster |
| vecdot | 3 elements | 929.5 | 417.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,700.1 | 3,450.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,599.8 | 3,400.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,699.9 | 2.24× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,699.9 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.1 | 849.9 | 2.24× faster |
| operator.matmul | 1,024 elements | 1,315.0 | 586.5 | 2.24× faster |
| logical or | 3 elements | 490.1 | 218.4 | 2.24× faster |
| Array method: max | 1,024 elements | 946.7 | 421.1 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 899.9 | 400.0 | 2.25× faster |
| sqrt out | 8 elements | 450.0 | 200.0 | 2.25× faster |
| nanmax | 1,024 elements, finite/NaN | 3,540.5 | 1,573.5 | 2.25× faster |
| dot | 1,024 elements | 903.5 | 400.8 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,800.1 | 3,450.0 | 2.26× faster |
| matmul | 1,024 elements | 1,130.1 | 499.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,600.1 | 3,800.0 | 2.26× faster |
| integer mod | 3 elements, int64 | 471.9 | 208.2 | 2.27× faster |
| integer remainder | 3 elements, int64 | 472.1 | 207.9 | 2.27× faster |
| left shift | 3 elements | 459.3 | 202.2 | 2.27× faster |
| integer not equal | 3 elements, int64 | 434.2 | 191.1 | 2.27× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,499.9 | 1,100.1 | 2.27× faster |
| prod | 1,024 elements | 2,582.0 | 1,136.0 | 2.27× faster |
| 2D vector component-wise division | pre-existing rows | 522.8 | 229.7 | 2.28× faster |
| column stack | 1,024 elements | 3,670.0 | 1,611.5 | 2.28× faster |
| integer greater equal | 3 elements, int64 | 436.6 | 191.4 | 2.28× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,470.0 | 1,520.0 | 2.28× faster |
| integer equal | 3 elements, int64 | 433.3 | 189.7 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,750.0 | 2.29× faster |
| right shift | 3 elements | 457.4 | 199.8 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,650.0 | 2,900.1 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,899.9 | 3,000.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,450.0 | 2,800.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.1 | 1,600.0 | 2.31× faster |
| integer pow | 3 elements, int64 | 434.5 | 187.7 | 2.31× faster |
| not equal | 3 elements | 478.1 | 206.4 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,499.9 | 2,800.0 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,500.2 | 2,800.0 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,299.9 | 1,850.0 | 2.32× faster |
| arctan2 | 3 elements | 509.4 | 218.8 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,499.9 | 1,500.1 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,499.9 | 1,500.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| nanmin | 1,024 elements, finite/NaN | 3,643.5 | 1,561.5 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.1 | 1,500.0 | 2.33× faster |
| integer greater | 3 elements, int64 | 442.8 | 189.7 | 2.33× faster |
| Array method: min | 1,024 elements | 944.7 | 404.6 | 2.33× faster |
| copy | 1,024 elements | 961.0 | 411.5 | 2.34× faster |
| 2D vector negation | pre-existing rows | 485.2 | 207.2 | 2.34× faster |
| integer less equal | 3 elements, int64 | 446.3 | 190.3 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,999.9 | 1,700.1 | 2.35× faster |
| real | 3 elements | 232.0 | 98.5 | 2.36× faster |
| integer less | 3 elements, int64 | 466.0 | 197.8 | 2.36× faster |
| equal | 3 elements | 479.3 | 203.3 | 2.36× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,950.0 | 2.36× faster |
| bitwise xor | 3 elements | 473.0 | 200.4 | 2.36× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,980.0 | 2,100.0 | 2.37× faster |
| array equiv | 1,024 elements | 3,009.5 | 1,269.0 | 2.37× faster |
| integer power | 3 elements, int64 | 439.5 | 185.1 | 2.37× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,899.9 | 800.0 | 2.37× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,899.9 | 800.0 | 2.37× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,900.1 | 800.0 | 2.38× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,900.1 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,900.1 | 800.0 | 2.38× faster |
| arange | 3 elements | 489.9 | 206.1 | 2.38× faster |
| integer subtract | 3 elements, int64 | 431.8 | 181.6 | 2.38× faster |
| less equal | 3 elements | 496.9 | 208.9 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,899.9 | 2,899.9 | 2.38× faster |
| greater | 3 elements | 499.7 | 208.7 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,750.1 | 2,400.0 | 2.40× faster |
| real | 1,024 elements | 232.5 | 97.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 500.1 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.1 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.1 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.1 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.1 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.1 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,280.0 | 950.0 | 2.40× faster |
| greater equal | 3 elements | 490.2 | 204.1 | 2.40× faster |
| integer operator.remainder | 3 elements, int64 | 493.2 | 204.8 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,500.0 | 5,600.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,099.9 | 1,700.1 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,700.1 | 2.41× faster |
| bitwise and | 3 elements | 473.8 | 196.2 | 2.41× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 431.5 | 178.5 | 2.42× faster |
| bitwise or | 3 elements | 483.7 | 199.8 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,699.9 | 700.1 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,699.9 | 699.9 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.1 | 699.9 | 2.43× faster |
| positive | 1,024 elements | 915.9 | 376.8 | 2.43× faster |
| unravel index | 3 elements | 998.0 | 410.5 | 2.43× faster |
| integer divmod | 3 elements, int64 | 1,146.5 | 471.3 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 1,500.0 | 2.43× faster |
| around.decimals | 3 elements | 2,828.0 | 1,161.0 | 2.44× faster |
| less | 3 elements | 488.9 | 200.7 | 2.44× faster |
| integer multiply | 3 elements, int64 | 461.1 | 189.2 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,899.9 | 1,600.0 | 2.44× faster |
| conjugate | 1,024 elements | 944.5 | 385.5 | 2.45× faster |
| sort | 3 elements, non-monotonic | 1,063.0 | 431.5 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,799.9 | 5,600.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,399.9 | 3,000.0 | 2.47× faster |
| iscomplex | 1,024 elements | 804.0 | 325.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,700.1 | 2.47× faster |
| argmax | 1,024 elements | 1,474.0 | 596.5 | 2.47× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,980.0 | 2,820.0 | 2.48× faster |
| logical and | 3 elements | 468.0 | 188.6 | 2.48× faster |
| sign | 3 elements | 468.7 | 187.5 | 2.50× faster |
| integer add | 3 elements, int64 | 449.8 | 178.9 | 2.51× faster |
| hypot | 3 elements | 474.8 | 188.7 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.1 | 750.1 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,700.0 | 5,400.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,250.0 | 2,850.0 | 2.54× faster |
| operator.floordiv | 3 elements | 519.9 | 203.5 | 2.55× faster |
| integer positive | 1,024 elements, int64 | 955.2 | 372.7 | 2.56× faster |
| 3D vector negation | pre-existing rows | 484.5 | 188.9 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.1 | 2.57× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 700.1 | 2.57× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 700.1 | 2.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,520.0 | 980.0 | 2.57× faster |
| 2D power with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 699.9 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 699.9 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 699.9 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 699.9 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 699.9 | 2.57× faster |
| diag | 3 elements | 1,201.0 | 466.0 | 2.58× faster |
| inner | 1,024 elements | 1,208.0 | 467.5 | 2.58× faster |
| Array method: astype | 3 elements | 385.2 | 148.8 | 2.59× faster |
| sum method: where mask | 8 × 4 × 3, float64 | 3,340.0 | 1,290.0 | 2.59× faster |
| operator.right shift | 3 elements | 483.6 | 186.2 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,299.9 | 500.1 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 7,150.0 | 2,750.0 | 2.60× faster |
| logical not | 3 elements | 439.6 | 168.8 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,600.0 | 2,150.1 | 2.60× faster |
| operator.left shift | 3 elements | 481.6 | 184.7 | 2.61× faster |
| operator.divmod | 3 elements | 1,243.6 | 476.3 | 2.61× faster |
| bitwise not | 3 elements | 418.8 | 160.3 | 2.61× faster |
| iscomplex | 3 elements | 668.5 | 255.5 | 2.62× faster |
| shape | 1,024 elements | 246.0 | 94.0 | 2.62× faster |
| minimum | 3 elements | 487.8 | 186.2 | 2.62× faster |
| 2D logical xor with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,099.9 | 800.0 | 2.62× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,099.9 | 800.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,399.8 | 3,200.0 | 2.62× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.1 | 800.0 | 2.63× faster |
| 2D logical xor with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.1 | 800.0 | 2.63× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.1 | 800.0 | 2.63× faster |
| squared length | 1,024 elements | 968.6 | 368.8 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,299.9 | 2,000.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,499.9 | 3,200.0 | 2.66× faster |
| integer operator.greater | 3 elements, int64 | 485.6 | 182.5 | 2.66× faster |
| result type | 1,024 elements | 233.1 | 87.5 | 2.66× faster |
| arcsinh | 3 elements | 631.5 | 237.0 | 2.66× faster |
| integer operator.less equal | 3 elements, int64 | 519.9 | 194.9 | 2.67× faster |
| integer positive | 3 elements, int64 | 400.2 | 150.0 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 484.9 | 181.7 | 2.67× faster |
| bitwise invert | 1,024 elements | 1,128.9 | 422.8 | 2.67× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,250.0 | 1,590.0 | 2.67× faster |
| integer operator.not equal | 3 elements, int64 | 490.4 | 183.4 | 2.67× faster |
| integer operator.power | 3 elements, int64 | 486.4 | 181.6 | 2.68× faster |
| integer operator.greater equal | 3 elements, int64 | 491.1 | 183.3 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,750.0 | 2.69× faster |
| result type | 3 elements | 231.8 | 86.3 | 2.69× faster |
| integer operator.less | 3 elements, int64 | 495.4 | 184.4 | 2.69× faster |
| shape | 3 elements | 248.0 | 92.0 | 2.70× faster |
| eye | 32 × 32 | 1,764.0 | 654.0 | 2.70× faster |
| operator.xor | 3 elements | 493.0 | 182.7 | 2.70× faster |
| maximum | 3 elements | 498.8 | 184.8 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,999.9 | 1,850.1 | 2.70× faster |
| integer operator.bitwise or | 3 elements, int64 | 501.1 | 184.8 | 2.71× faster |
| nonzero | 3 elements | 918.5 | 338.5 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.1 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.2 | 2,100.1 | 2.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,699.9 | 2,099.9 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.1 | 700.0 | 2.71× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,899.9 | 699.9 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,899.9 | 699.9 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,899.9 | 699.9 | 2.71× faster |
| 2D multiply with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.1 | 699.9 | 2.71× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.1 | 699.9 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.1 | 699.9 | 2.71× faster |
| integer operator.equal | 3 elements, int64 | 497.4 | 183.0 | 2.72× faster |
| around | 1,024 elements | 1,770.5 | 646.5 | 2.74× faster |
| invert | 1,024 elements | 1,119.1 | 407.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 800.0 | 2.75× faster |
| 2D logical or with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D logical or with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 800.0 | 2.75× faster |
| nonzero | 1,024 elements | 8,407.0 | 3,054.5 | 2.75× faster |
| bitwise invert | 3 elements | 429.8 | 155.8 | 2.76× faster |
| integer negative | 3 elements, int64 | 411.7 | 149.2 | 2.76× faster |
| sin | 3 elements | 444.6 | 161.1 | 2.76× faster |
| integer operator.add | 3 elements, int64 | 475.8 | 171.9 | 2.77× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 649.9 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 649.9 | 2.77× faster |
| invert | 3 elements | 434.5 | 156.8 | 2.77× faster |
| integer abs | 3 elements, int64 | 415.2 | 149.4 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,050.0 | 2.78× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 499.9 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 499.9 | 2.80× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,472.3 | 525.7 | 2.80× faster |
| where | 1,024 elements | 2,342.6 | 834.7 | 2.81× faster |
| indices | 32 × 32 | 4,646.5 | 1,653.5 | 2.81× faster |
| count nonzero | 3 elements | 583.0 | 207.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,799.9 | 2,050.0 | 2.83× faster |
| in-place bitwise and | 1,024 elements | 1,699.9 | 600.0 | 2.83× faster |
| in-place bitwise or | 1,024 elements | 1,699.9 | 600.0 | 2.83× faster |
| in-place bitwise xor | 1,024 elements | 1,699.9 | 600.0 | 2.83× faster |
| round | 1,024 elements | 1,768.9 | 623.1 | 2.84× faster |
| linspace: dtype=float64 | 512 samples | 6,850.0 | 2,410.0 | 2.84× faster |
| vstack | 1,024 elements | 3,311.0 | 1,163.5 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 517.7 | 181.9 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,699.9 | 2,000.0 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 458.9 | 160.8 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.1 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,999.9 | 699.9 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,049.9 | 2.86× faster |
| 2D add with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 699.9 | 2.86× faster |
| 2D multiply with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 699.9 | 2.86× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 699.9 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 699.9 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 699.9 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 699.9 | 2.86× faster |
| 2D vector unary plus | pre-existing rows | 475.5 | 166.0 | 2.86× faster |
| diag | 32 elements | 1,655.0 | 577.0 | 2.87× faster |
| arccos | 3 elements | 450.3 | 156.8 | 2.87× faster |
| 2D logical and with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,299.9 | 800.0 | 2.87× faster |
| bitwise not | 1,024 elements | 1,117.0 | 388.1 | 2.88× faster |
| isposinf | 1,024 elements | 3,040.5 | 1,056.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,049.9 | 2,100.1 | 2.88× faster |
| random.rand | 3 elements | 694.5 | 239.5 | 2.90× faster |
| frombuffer.offset | 1,024 elements | 609.0 | 210.0 | 2.90× faster |
| cos | 3 elements | 430.2 | 148.0 | 2.91× faster |
| flatnonzero | 1,024 elements | 7,574.0 | 2,604.5 | 2.91× faster |
| positive | 3 elements | 463.5 | 158.7 | 2.92× faster |
| negative | 3 elements | 441.4 | 150.6 | 2.93× faster |
| integer absolute | 3 elements, int64 | 415.0 | 141.5 | 2.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 906.4 | 308.3 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,700.1 | 2.94× faster |
| floor | 3 elements | 443.2 | 150.5 | 2.94× faster |
| tan | 3 elements | 451.8 | 153.0 | 2.95× faster |
| integer minimum | 3 elements, int64 | 453.0 | 152.8 | 2.96× faster |
| integer operator.invert | 1,024 elements, int64 | 1,155.0 | 388.7 | 2.97× faster |
| integer operator.multiply | 3 elements, int64 | 507.7 | 170.8 | 2.97× faster |
| integer operator.positive | 3 elements, int64 | 424.0 | 142.2 | 2.98× faster |
| ceil | 3 elements | 448.0 | 150.1 | 2.98× faster |
| absolute | 3 elements | 438.6 | 146.5 | 2.99× faster |
| 2D subtract with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,099.9 | 700.1 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.1 | 500.1 | 3.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.1 | 700.1 | 3.00× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,099.9 | 700.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D power with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D add with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,099.9 | 699.9 | 3.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 699.9 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 448.5 | 148.4 | 3.02× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,295.0 | 2,730.0 | 3.04× faster |
| integer maximum | 3 elements, int64 | 465.9 | 153.0 | 3.05× faster |
| cumsum | 1,024 elements | 4,285.5 | 1,405.0 | 3.05× faster |
| column stack | 3 elements | 2,349.0 | 768.0 | 3.06× faster |
| diff | 3 elements | 2,091.5 | 683.0 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,500.0 | 4,400.0 | 3.07× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,150.1 | 700.1 | 3.07× faster |
| sqrt | 3 elements | 437.2 | 142.3 | 3.07× faster |
| linspace: retstep=True | 512 samples | 6,375.0 | 2,070.0 | 3.08× faster |
| unique: return counts | 512 elements | 14,825.0 | 4,810.0 | 3.08× faster |
| linspace: dtype=bool | 512 samples | 8,015.0 | 2,600.0 | 3.08× faster |
| linspace: dtype=int64 | 512 samples | 8,680.0 | 2,815.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,200.0 | 5,899.9 | 3.08× faster |
| take | 1,024 elements | 5,088.0 | 1,646.5 | 3.09× faster |
| isneginf | 1,024 elements | 3,050.5 | 984.5 | 3.10× faster |
| interp.unordered | 1,024 elements | 45,435.5 | 14,658.5 | 3.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,000.0 | 3.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 3,099.9 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,650.0 | 4,400.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,700.2 | 4,400.0 | 3.11× faster |
| eye | 2 × 2 | 1,485.0 | 476.0 | 3.12× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,000.0 | 1,280.0 | 3.12× faster |
| round.decimals | 3 elements | 3,505.0 | 1,119.5 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,999.9 | 4,150.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 1,850.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,749.9 | 4,699.9 | 3.14× faster |
| 2D logical and with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 700.1 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.1 | 1,049.9 | 3.14× faster |
| 2D add with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 699.9 | 3.14× faster |
| 2D add with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 699.9 | 3.14× faster |
| broadcast arrays | 3 elements | 1,349.0 | 429.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,549.9 | 4,299.9 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,550.2 | 4,299.9 | 3.15× faster |
| frombuffer.offset | 3 elements | 606.0 | 192.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,900.1 | 4,400.0 | 3.16× faster |
| 3D vector unary plus | pre-existing rows | 485.4 | 153.6 | 3.16× faster |
| 3D vector absolute value | pre-existing rows | 469.7 | 148.4 | 3.17× faster |
| 2D add with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,899.9 | 600.0 | 3.17× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,899.9 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,899.9 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,899.9 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,150.1 | 5,100.2 | 3.17× faster |
| broadcast arrays | 1,024 elements | 1,368.0 | 432.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.1 | 600.0 | 3.17× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.1 | 600.0 | 3.17× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,900.1 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.1 | 600.0 | 3.17× faster |
| sum function: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 4,340.0 | 1,370.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,050.1 | 4,750.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,500.0 | 4,250.0 | 3.18× faster |
| Array method: sum | 1,024 elements | 1,006.6 | 316.7 | 3.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,499.9 | 1,099.9 | 3.18× faster |
| integer operator.absolute | 3 elements, int64 | 428.7 | 134.7 | 3.18× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,700.0 | 5,550.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 500.1 | 3.20× faster |
| Array method: prod | 3 elements | 760.0 | 237.5 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.1 | 4,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,399.9 | 4,800.0 | 3.21× faster |
| 2D vector absolute value | pre-existing rows | 467.6 | 145.2 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,799.8 | 1,800.0 | 3.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,770.0 | 1,170.0 | 3.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,845.0 | 1,190.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,200.0 | 4,700.2 | 3.23× faster |
| bool | scalar 3 | 310.5 | 96.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.2 | 1,700.1 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,900.0 | 4,600.0 | 3.24× faster |
| abs | 3 elements | 463.6 | 143.1 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.1 | 3,950.1 | 3.24× faster |
| stack | 1,024 elements | 3,325.8 | 1,025.9 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,949.9 | 4,299.9 | 3.24× faster |
| identity | 32 × 32 | 2,336.0 | 720.0 | 3.24× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,850.0 | 5,499.9 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,999.9 | 4,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,650.0 | 4,200.0 | 3.25× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,950.0 | 600.0 | 3.25× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,050.1 | 5,550.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,650.1 | 4,499.9 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,999.9 | 4,299.9 | 3.26× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,130.0 | 960.0 | 3.26× faster |
| broadcast shapes | 3 elements | 1,432.0 | 439.0 | 3.26× faster |
| bool | scalar 1,024 | 310.5 | 95.0 | 3.27× faster |
| vstack | 3 elements | 2,565.0 | 784.5 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,400.1 | 4,700.2 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,899.9 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,949.9 | 4,550.0 | 3.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,899.9 | 2,400.0 | 3.29× faster |
| sin where | 8 elements | 1,185.0 | 360.0 | 3.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.1 | 1,000.0 | 3.30× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 385.0 | 116.5 | 3.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,055.0 | 1,525.0 | 3.31× faster |
| fliplr | 3 elements | 419.5 | 126.5 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 3,150.1 | 949.9 | 3.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,650.0 | 1,099.9 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,450.2 | 3,750.0 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,010.7 | 304.0 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.1 | 4,300.0 | 3.33× faster |
| integer operator.positive | 1,024 elements, int64 | 996.6 | 299.0 | 3.33× faster |
| 2D less with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.1 | 2,099.9 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,350.1 | 4,300.1 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,050.1 | 4,500.2 | 3.34× faster |
| broadcast to | 1,024 elements | 2,488.0 | 743.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,250.1 | 4,850.0 | 3.35× faster |
| array equiv | 3 elements | 2,051.5 | 612.0 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,035.3 | 308.0 | 3.36× faster |
| broadcast to | 3 elements | 2,512.5 | 745.5 | 3.37× faster |
| fliplr | 1,024 elements | 418.5 | 124.0 | 3.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.1 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,100.1 | 2,099.9 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,700.1 | 500.1 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,399.8 | 1,000.0 | 3.40× faster |
| linspace: endpoint=False | 512 samples | 5,610.0 | 1,650.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.1 | 2,000.0 | 3.40× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,699.9 | 499.9 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,500.2 | 2,200.0 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 4,099.9 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| ix  | 3 elements | 2,233.7 | 652.7 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 4,200.0 | 3.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,800.0 | 1,400.0 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,875.0 | 1,420.0 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,001.1 | 291.2 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,750.0 | 3,700.1 | 3.45× faster |
| identity | 2 × 2 | 1,769.0 | 513.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,038.2 | 300.7 | 3.45× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.1 | 550.1 | 3.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,800.0 | 1,100.1 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,040.9 | 301.0 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,299.9 | 4,699.9 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,950.1 | 4,299.9 | 3.48× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,032.2 | 296.3 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,750.0 | 4,800.0 | 3.49× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.1 | 500.1 | 3.50× faster |
| 2D less with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,099.9 | 600.0 | 3.50× faster |
| 2D greater equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,099.9 | 600.0 | 3.50× faster |
| 2D not equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,099.9 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D less with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,100.1 | 600.0 | 3.50× faster |
| 2D less equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.1 | 600.0 | 3.50× faster |
| 2D greater equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,100.1 | 600.0 | 3.50× faster |
| 2D not equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.1 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.1 | 899.9 | 3.50× faster |
| reshape | 1,024 elements | 750.5 | 214.0 | 3.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,700.0 | 3,899.9 | 3.51× faster |
| full like | 1,024 elements | 1,549.5 | 441.0 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,400.1 | 2,100.1 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,400.0 | 3,800.0 | 3.53× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,041.7 | 295.4 | 3.53× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,075.8 | 304.6 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,036.0 | 293.0 | 3.54× faster |
| sqrt where | 8 elements | 1,185.0 | 335.0 | 3.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,949.9 | 4,499.9 | 3.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 4,400.0 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,065.2 | 300.4 | 3.55× faster |
| array equal | 3 elements | 1,520.5 | 428.5 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,549.9 | 4,100.1 | 3.55× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,087.2 | 306.2 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,700.0 | 4,700.0 | 3.55× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 63,085.0 | 17,750.0 | 3.55× faster |
| outer | 1,024 elements | 17,926.0 | 5,042.5 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,000.0 | 4,499.9 | 3.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,199.9 | 899.9 | 3.56× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,039.7 | 292.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,750.1 | 4,699.9 | 3.56× faster |
| ptp | 1,024 elements | 3,031.0 | 849.5 | 3.57× faster |
| ix  | 1,024 elements | 2,352.2 | 656.7 | 3.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,600.1 | 2,400.0 | 3.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 63,240.0 | 17,645.0 | 3.58× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,100.0 | 1,420.0 | 3.59× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 500.1 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,200.1 | 4,499.9 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,800.0 | 499.9 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,800.0 | 499.9 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,078.7 | 298.4 | 3.61× faster |
| Array method: all | 1,024 elements | 2,648.2 | 731.8 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.1 | 799.9 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,095.7 | 302.2 | 3.63× faster |
| ravel multi index | 3 elements | 1,241.0 | 342.0 | 3.63× faster |
| argmin | 1,024 elements | 1,600.5 | 441.0 | 3.63× faster |
| full | 1,024 elements | 1,368.0 | 376.5 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,200.0 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,949.9 | 4,099.9 | 3.65× faster |
| reshape | 3 elements | 775.0 | 212.5 | 3.65× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,030.0 | 17,535.0 | 3.65× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.1 | 300.1 | 3.67× faster |
| 2D less with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 600.0 | 3.67× faster |
| 2D greater with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 600.0 | 3.67× faster |
| 2D equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 600.0 | 3.67× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,299.9 | 899.9 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.1 | 299.9 | 3.67× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,086.0 | 295.6 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,799.9 | 4,299.9 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 14,700.0 | 4,000.0 | 3.67× faster |
| expand dims | 3 elements | 1,527.5 | 415.5 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,100.0 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,999.8 | 1,899.9 | 3.68× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 799.9 | 3.69× faster |
| isclose | 1,024 elements | 29,780.0 | 8,070.0 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 4,200.0 | 3.69× faster |
| meshgrid | two 32-element vectors | 15,128.5 | 4,086.5 | 3.70× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,935.0 | 1,330.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,160.0 | 1,390.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 699.9 | 3.71× faster |
| int64 | scalar 3 | 355.0 | 95.5 | 3.72× faster |
| divmod | 3 elements | 1,231.1 | 330.9 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,106.3 | 297.0 | 3.72× faster |
| sum function: where mask | 8 × 4 × 3, float64 | 4,520.0 | 1,210.0 | 3.74× faster |
| intp | scalar 3 | 355.5 | 95.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.1 | 2,000.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.1 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.1 | 400.0 | 3.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 2,999.9 | 799.9 | 3.75× faster |
| take | 3 elements | 1,114.5 | 295.0 | 3.78× faster |
| full | 3 elements | 855.5 | 226.0 | 3.79× faster |
| int64 | scalar 1,024 | 358.0 | 94.5 | 3.79× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 6,700.2 | 3.79× faster |
| 2D add with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,899.9 | 500.1 | 3.80× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,899.9 | 500.1 | 3.80× faster |
| 2D less with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,899.9 | 500.1 | 3.80× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,899.9 | 500.1 | 3.80× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,899.9 | 500.1 | 3.80× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,899.9 | 500.1 | 3.80× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,900.1 | 500.1 | 3.80× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,900.1 | 500.1 | 3.80× faster |
| 2D less with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,899.9 | 500.0 | 3.80× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 35,799.9 | 9,400.1 | 3.81× faster |
| stack | 3 elements | 2,472.1 | 648.8 | 3.81× faster |
| 2D less equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 2,099.9 | 550.1 | 3.82× faster |
| 2D greater with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 550.1 | 3.82× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,750.0 | 17,160.0 | 3.83× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,299.9 | 600.0 | 3.83× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,299.9 | 600.0 | 3.83× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,300.1 | 600.0 | 3.83× faster |
| repeat | 3 elements | 1,063.0 | 277.0 | 3.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,299.9 | 1,899.9 | 3.84× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 81,765.0 | 21,215.0 | 3.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,699.9 | 700.1 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,699.9 | 700.1 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,699.9 | 699.9 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 699.9 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,899.9 | 750.1 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,099.9 | 800.0 | 3.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 800.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.1 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.1 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.1 | 799.9 | 3.88× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,200.0 | 1,850.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.1 | 1,900.1 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,399.9 | 1,899.9 | 3.89× faster |
| full like | 3 elements | 1,224.0 | 313.0 | 3.91× faster |
| amax | 1,024 elements | 1,689.3 | 431.7 | 3.91× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 79,965.0 | 20,385.0 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,899.9 | 1,499.9 | 3.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 3,150.1 | 800.0 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,310.0 | 840.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,099.9 | 1,800.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,099.9 | 1,800.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,500.1 | 1,900.1 | 3.95× faster |
| allclose | 1,024 elements | 26,524.5 | 6,679.5 | 3.97× faster |
| 3D vector subtraction | existing row, tuple as left operand | 840.5 | 210.2 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 350.1 | 4.00× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 500.1 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 2,800.0 | 700.1 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 750.1 | 4.00× faster |
| 2D vector addition | existing row, tuple as left operand | 823.9 | 206.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,400.0 | 1,100.1 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,000.0 | 500.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.1 | 1,800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 699.9 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 699.9 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 699.9 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 699.9 | 4.00× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 499.9 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 299.9 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 299.9 | 4.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,690.0 | 920.0 | 4.01× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 1,800.0 | 4.03× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,050.0 | 1,500.0 | 4.03× faster |
| 2D vector addition | existing row, tuple as right operand | 826.7 | 204.2 | 4.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.1 | 1,800.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.2 | 1,800.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,099.9 | 1,750.1 | 4.06× faster |
| amin | 1,024 elements | 1,685.7 | 413.2 | 4.08× faster |
| broadcast shapes | 1,024 elements | 1,692.5 | 414.5 | 4.08× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 851.6 | 208.5 | 4.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,475.0 | 850.0 | 4.09× faster |
| 2D vector subtraction | existing row, tuple as left operand | 843.8 | 205.9 | 4.10× faster |
| 2D vector subtraction | existing row, tuple as right operand | 833.7 | 203.4 | 4.10× faster |
| sqrt where | 512 elements | 3,780.0 | 920.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,399.9 | 1,800.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.1 | 1,800.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.1 | 1,700.1 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,299.9 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,299.9 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,299.9 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,299.9 | 800.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,299.9 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.1 | 800.0 | 4.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,550.0 | 1,100.1 | 4.14× faster |
| argmin | 3 elements | 1,194.0 | 288.5 | 4.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 835.3 | 201.8 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 841.9 | 203.3 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,899.9 | 700.1 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.1 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.1 | 700.1 | 4.14× faster |
| 3D vector addition | existing row, tuple as right operand | 857.5 | 207.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,899.9 | 699.9 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,899.9 | 699.9 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 699.9 | 4.14× faster |
| argsort | 3 elements, non-monotonic | 1,345.5 | 324.5 | 4.15× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,765.0 | 1,390.0 | 4.15× faster |
| meshgrid | two 3-element vectors | 17,519.5 | 4,222.5 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 843.6 | 202.8 | 4.16× faster |
| 3D vector addition | existing row, tuple as left operand | 863.9 | 207.4 | 4.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,499.9 | 1,800.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 868.8 | 208.2 | 4.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,630.0 | 865.0 | 4.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,615.0 | 860.0 | 4.20× faster |
| 3D vector subtraction | existing row, tuple as right operand | 872.4 | 206.8 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 856.0 | 202.6 | 4.23× faster |
| trace | 32 × 32 | 2,533.5 | 595.5 | 4.25× faster |
| cross | 1,024 × 3 | 28,741.0 | 6,754.2 | 4.26× faster |
| hstack | 1,024 elements | 2,756.1 | 647.3 | 4.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 3,200.0 | 750.1 | 4.27× faster |
| clip | 1,024 elements | 3,310.8 | 775.4 | 4.27× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,095.0 | 1,190.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.1 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.1 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.1 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.1 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.1 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.1 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.1 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,499.9 | 1,750.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 699.9 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 699.9 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 699.9 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 699.9 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 699.9 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 699.9 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 699.9 | 4.29× faster |
| interp.unordered | 3 elements | 1,094.5 | 254.5 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,750.1 | 1,800.0 | 4.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,899.9 | 1,600.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,400.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,349.9 | 1,700.1 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 862.0 | 198.3 | 4.35× faster |
| interp | 3 elements | 1,067.5 | 245.5 | 4.35× faster |
| integer true divide | 3 elements, int64 | 1,012.0 | 232.6 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 897.0 | 205.1 | 4.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,499.9 | 800.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.2 | 1,300.1 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.2 | 1,300.1 | 4.38× faster |
| ones | 1,024 elements | 1,328.0 | 302.4 | 4.39× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 500.1 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,299.9 | 750.1 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,299.9 | 750.1 | 4.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,299.9 | 750.1 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 249.9 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,050.0 | 1,600.0 | 4.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,750.1 | 1,300.1 | 4.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,099.9 | 700.1 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,099.9 | 700.1 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 700.1 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,099.9 | 700.1 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,099.9 | 700.1 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.1 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.1 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.1 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,099.9 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,099.9 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.1 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,099.9 | 699.9 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,099.9 | 699.9 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 699.9 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,099.9 | 699.9 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 699.9 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 699.9 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 699.9 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.1 | 699.9 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.1 | 699.9 | 4.43× faster |
| where | 3 elements | 1,012.4 | 228.2 | 4.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,550.1 | 800.0 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,299.9 | 4.46× faster |
| integer divide | 3 elements, int64 | 1,084.2 | 242.3 | 4.47× faster |
| sin out where | 8 elements | 1,120.0 | 250.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,899.9 | 1,299.9 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,299.9 | 4.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,640.0 | 1,680.0 | 4.55× faster |
| zeros like: dtype=bool | 8 elements | 1,300.0 | 285.0 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,199.9 | 700.1 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.1 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 700.1 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 699.9 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 699.9 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 699.9 | 4.57× faster |
| degrees | 1,024 elements | 2,176.1 | 473.7 | 4.59× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/float64, contiguous | 2,299.9 | 500.1 | 4.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,999.9 | 1,300.1 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,300.1 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 649.9 | 4.62× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,660.0 | 1,225.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,699.9 | 800.0 | 4.62× faster |
| intp | scalar 1,024 | 458.5 | 99.0 | 4.63× faster |
| Array method: any | 3 elements | 1,481.5 | 318.0 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.1 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,799.8 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,799.9 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| zeros like: dtype=int | 8 elements | 1,310.0 | 280.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,099.9 | 1,300.1 | 4.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,695.0 | 1,000.0 | 4.69× faster |
| rad2deg | 1,024 elements | 2,241.7 | 476.8 | 4.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,760.0 | 1,010.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,299.9 | 700.1 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,299.9 | 700.1 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,299.9 | 700.1 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,299.9 | 700.1 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.1 | 700.1 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.1 | 700.1 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.1 | 700.1 | 4.71× faster |
| radians | 1,024 elements | 2,192.6 | 462.5 | 4.74× faster |
| all | 1,024 elements | 3,461.7 | 729.5 | 4.75× faster |
| zeros like: dtype=int | 512 elements | 1,520.0 | 320.0 | 4.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,560.0 | 960.0 | 4.75× faster |
| zeros like: dtype=bool | 512 elements | 1,390.0 | 290.0 | 4.79× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 249.9 | 4.80× faster |
| zeros like: dtype=float | 8 elements | 1,345.0 | 280.0 | 4.80× faster |
| expand dims | 1,024 elements | 2,242.5 | 466.5 | 4.81× faster |
| deg2rad | 1,024 elements | 2,248.8 | 467.3 | 4.81× faster |
| sqrt out where | 8 elements | 1,110.0 | 230.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,899.9 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,899.9 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,899.9 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.1 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.1 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.1 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.1 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 699.9 | 4.86× faster |
| zeros like: dtype=float | 512 elements | 1,540.0 | 315.0 | 4.89× faster |
| ones like | 1,024 elements | 1,730.0 | 353.5 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,850.0 | 1,600.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.1 | 600.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,550.1 | 1,499.9 | 5.03× faster |
| sqrt out where | 512 elements | 3,625.0 | 720.0 | 5.03× faster |
| indices | 2 × 2 | 2,735.5 | 540.5 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,650.0 | 1,500.0 | 5.10× faster |
| Array method: sum | 3 elements | 711.1 | 139.3 | 5.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,800.0 | 940.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.1 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 699.9 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| integer operator.true divide | 3 elements, int64 | 1,094.6 | 211.7 | 5.17× faster |
| matmul | 3 elements | 965.5 | 184.5 | 5.23× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,715.0 | 1,085.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.1 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,699.9 | 699.9 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,199.9 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| repeat | 1,024 elements | 7,315.0 | 1,364.5 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,099.9 | 1,500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,799.9 | 700.1 | 5.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,299.9 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,299.9 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.1 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.1 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.1 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.1 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.1 | 200.0 | 5.50× faster |
| Array method: mean | 1,024 elements | 2,926.0 | 529.5 | 5.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.1 | 1,300.1 | 5.54× faster |
| unique: axis=0, return counts | 512 × 2 | 253,875.0 | 45,745.0 | 5.55× faster |
| flatnonzero | 3 elements | 2,038.5 | 361.5 | 5.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,350.0 | 1,300.1 | 5.65× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.1 | 1,299.9 | 5.69× faster |
| array | 1,024 elements | 38,839.5 | 6,815.8 | 5.70× faster |
| searchsorted | 3 elements | 2,474.0 | 431.5 | 5.73× faster |
| integer operator.matmul | 3 elements, int64 | 955.5 | 165.7 | 5.77× faster |
| ravel multi index | 1,024 elements | 6,926.5 | 1,191.0 | 5.82× faster |
| std | 1,024 elements | 13,901.5 | 2,388.5 | 5.82× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,499.9 | 600.0 | 5.83× faster |
| zeros like | 1,024 elements | 1,544.5 | 264.2 | 5.85× faster |
| around | 3 elements | 1,216.5 | 206.5 | 5.89× faster |
| sum method: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 104,845.0 | 17,520.0 | 5.98× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 72,110.0 | 12,005.0 | 6.01× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 289,295.0 | 48,095.0 | 6.02× faster |
| Array method: min | 3 elements | 713.4 | 118.4 | 6.03× faster |
| Array method: max | 3 elements | 726.8 | 119.8 | 6.07× faster |
| sum function: where mask | 512 × 4 × 3, float64 | 103,965.0 | 17,115.0 | 6.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 60,160.0 | 9,870.0 | 6.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,899.9 | 800.0 | 6.12× faster |
| argwhere | 1,024 elements | 7,966.5 | 1,298.3 | 6.14× faster |
| ones | 3 elements | 988.8 | 160.5 | 6.16× faster |
| tile | 1,024 elements | 3,526.0 | 567.5 | 6.21× faster |
| unique: axis=0, return index | 512 × 2 | 275,420.0 | 44,105.0 | 6.24× faster |
| fabs | 1,024 elements | 3,642.0 | 583.0 | 6.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 800.0 | 6.25× faster |
| sum function: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 105,550.0 | 16,865.0 | 6.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,900.0 | 1,900.1 | 6.26× faster |
| sum method: where mask | 512 × 4 × 3, float64 | 101,480.0 | 16,180.0 | 6.27× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 73,060.0 | 11,645.0 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,199.8 | 1,300.1 | 6.31× faster |
| interp.periodic | 3 elements | 11,283.5 | 1,787.5 | 6.31× faster |
| 2D equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 550.1 | 6.36× faster |
| argmax | 3 elements | 1,180.0 | 184.0 | 6.41× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,950.0 | 9,420.0 | 6.47× faster |
| 2D vector cross product | pre-existing rows | 549.7 | 84.5 | 6.51× faster |
| operator.matmul | 3 elements | 996.5 | 153.0 | 6.51× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,430.0 | 9,325.0 | 6.59× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 63,190.0 | 9,475.0 | 6.67× faster |
| sum | 1,024 elements | 1,864.7 | 278.4 | 6.70× faster |
| hstack | 3 elements | 1,810.8 | 269.1 | 6.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,050.0 | 750.1 | 6.73× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 62,250.0 | 9,185.0 | 6.78× faster |
| random.uniform | 3 elements | 2,088.5 | 307.5 | 6.79× faster |
| ones like | 3 elements | 1,374.5 | 201.0 | 6.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,105.0 | 9,460.0 | 6.88× faster |
| diagflat | 32 elements | 5,843.5 | 847.0 | 6.90× faster |
| outer | 3 elements | 2,518.0 | 362.5 | 6.95× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,410.0 | 9,250.0 | 6.96× faster |
| unique: return index | 8 elements | 5,730.0 | 820.0 | 6.99× faster |
| isneginf | 3 elements | 1,495.5 | 211.5 | 7.07× faster |
| mean function: where mask | 512 × 4 × 3, float64 | 191,325.0 | 27,015.0 | 7.08× faster |
| inner | 3 elements | 1,015.5 | 143.0 | 7.10× faster |
| round | 3 elements | 1,178.1 | 165.1 | 7.14× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,550.0 | 8,690.0 | 7.20× faster |
| mean method: where mask | 512 × 4 × 3, float64 | 189,475.0 | 26,155.0 | 7.24× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 2,900.0 | 400.0 | 7.25× faster |
| cumsum | 3 elements | 1,576.0 | 216.5 | 7.28× faster |
| nansum | 1,024 elements, finite/NaN | 10,547.0 | 1,447.5 | 7.29× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,830.0 | 250.0 | 7.32× faster |
| Array method: mean | 3 elements | 2,555.0 | 348.0 | 7.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,650.0 | 899.9 | 7.39× faster |
| Array method: any | 1,024 elements | 2,637.0 | 320.5 | 8.23× faster |
| linspace: dtype=int64 | 8 samples | 7,005.0 | 850.0 | 8.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,250.0 | 499.9 | 8.50× faster |
| zeros like | 3 elements | 1,226.8 | 143.0 | 8.58× faster |
| mean | 1,024 elements | 3,400.5 | 391.0 | 8.70× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,830.0 | 210.0 | 8.71× faster |
| linspace: dtype=float64 | 8 samples | 6,000.0 | 660.0 | 9.09× faster |
| dot | 3 elements | 776.6 | 83.1 | 9.35× faster |
| mean method: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 15,275.0 | 1,630.0 | 9.37× faster |
| 3D vector dot product | pre-existing rows | 778.2 | 82.9 | 9.39× faster |
| linspace: dtype=bool | 8 samples | 6,595.0 | 700.0 | 9.42× faster |
| 2D vector dot product | pre-existing rows | 775.2 | 81.6 | 9.50× faster |
| coplanar | 1,024 points | 1,530,611.5 | 160,526.0 | 9.53× faster |
| mean function: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 182,190.0 | 18,960.0 | 9.61× faster |
| mean method: where mask | 8 × 4 × 3, float64 | 16,175.0 | 1,660.0 | 9.74× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 23,845.0 | 2,440.0 | 9.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 22,765.0 | 2,320.0 | 9.81× faster |
| any | 3 elements | 2,263.0 | 230.5 | 9.82× faster |
| diagflat | 3 elements | 5,564.0 | 566.0 | 9.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 23,005.0 | 2,320.0 | 9.92× faster |
| mean method: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 181,765.0 | 18,250.0 | 9.96× faster |
| linspace: endpoint=False | 8 samples | 4,795.0 | 480.0 | 9.99× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,270.0 | 225.0 | 10.09× faster |
| mean function: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 16,750.0 | 1,640.0 | 10.21× faster |
| prod | 3 elements | 1,459.0 | 142.5 | 10.24× faster |
| linspace: retstep=True | 8 samples | 5,430.0 | 520.0 | 10.44× faster |
| mean function: where mask | 8 × 4 × 3, float64 | 16,820.0 | 1,570.0 | 10.71× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,905.0 | 1,745.0 | 10.83× faster |
| squared length | 3 elements | 836.6 | 76.6 | 10.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,595.0 | 420.0 | 10.94× faster |
| tile | 3 elements | 2,954.5 | 265.5 | 11.13× faster |
| Array method: all | 3 elements | 1,382.2 | 124.2 | 11.13× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,595.0 | 410.0 | 11.21× faster |
| unravel index | 1,024 elements | 17,383.0 | 1,544.0 | 11.26× faster |
| clip | 3 elements | 2,380.4 | 208.6 | 11.41× faster |
| 2D vector squared length | pre-existing rows | 862.9 | 73.7 | 11.71× faster |
| ptp | 3 elements | 3,077.0 | 257.5 | 11.95× faster |
| 3D vector squared length | pre-existing rows | 885.5 | 74.0 | 11.97× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,820.0 | 230.0 | 12.26× faster |
| argwhere | 3 elements | 2,551.3 | 205.6 | 12.41× faster |
| amax | 3 elements | 1,421.7 | 108.9 | 13.06× faster |
| roll | 1,024 elements | 8,687.0 | 662.0 | 13.12× faster |
| amin | 3 elements | 1,442.5 | 109.0 | 13.23× faster |
| mean | 3 elements | 2,877.5 | 210.5 | 13.67× faster |
| isposinf | 3 elements | 2,941.5 | 210.0 | 14.01× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,430.0 | 1,230.0 | 14.17× faster |
| distance | 3 elements | 2,117.4 | 149.2 | 14.19× faster |
| random.randint | 3 elements | 5,318.0 | 366.5 | 14.51× faster |
| squared distance | 3 elements | 1,383.9 | 92.7 | 14.93× faster |
| sum | 3 elements | 1,515.6 | 101.5 | 14.93× faster |
| linalg.norm | 3 elements | 1,444.2 | 96.5 | 14.97× faster |
| 3D vector distance | pre-existing rows | 2,234.5 | 148.5 | 15.05× faster |
| nansum | 3 elements, finite/NaN | 4,123.0 | 271.0 | 15.21× faster |
| 3D vector length (norm) | pre-existing rows | 1,481.2 | 96.8 | 15.30× faster |
| unique: return counts | 8 elements | 10,600.0 | 690.0 | 15.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,850.0 | 899.9 | 15.39× faster |
| 3D vector squared distance | pre-existing rows | 1,408.6 | 91.1 | 15.46× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,100.0 | 200.0 | 15.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,100.0 | 900.0 | 15.67× faster |
| 2D vector length (norm) | pre-existing rows | 1,513.5 | 95.9 | 15.78× faster |
| 2D vector distance | pre-existing rows | 2,297.5 | 145.4 | 15.80× faster |
| determinant | 3 × 3 | 3,168.9 | 199.3 | 15.90× faster |
| linalg.det | 3 × 3 | 3,190.6 | 198.2 | 16.10× faster |
| normalize | 3 elements | 2,371.8 | 145.4 | 16.31× faster |
| any | 1,024 elements | 3,763.0 | 229.5 | 16.40× faster |
| 2D vector squared distance | pre-existing rows | 1,444.7 | 85.1 | 16.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,300.0 | 899.9 | 17.00× faster |
| 3D vector normalization | pre-existing rows | 2,484.1 | 145.9 | 17.03× faster |
| roll | 3 elements | 7,428.5 | 429.0 | 17.32× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,830.0 | 220.0 | 17.41× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,445.0 | 1,160.0 | 17.62× faster |
| 2D vector normalization | pre-existing rows | 2,578.6 | 144.7 | 17.82× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,200.0 | 899.9 | 18.00× faster |
| linspace | 3 elements | 5,718.6 | 287.0 | 19.93× faster |
| nanmax | 3 elements, finite/NaN | 3,222.5 | 161.0 | 20.02× faster |
| nanmin | 3 elements, finite/NaN | 3,101.0 | 151.5 | 20.47× faster |
| all | 3 elements | 2,349.9 | 110.7 | 21.23× faster |
| unique | 3 elements | 8,399.8 | 306.2 | 27.43× faster |
| unique: axis=0, return index | 8 × 2 | 35,560.0 | 1,080.0 | 32.93× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 55,815.0 | 1,420.0 | 39.31× faster |
| coplanar | 4 points | 25,226.5 | 640.5 | 39.39× faster |
| unique: axis=0, return counts | 8 × 2 | 43,840.0 | 1,110.0 | 39.50× faster |
| isclose | 3 elements | 25,834.5 | 616.5 | 41.91× faster |
| std | 3 elements | 11,169.0 | 245.5 | 45.49× faster |
| allclose | 3 elements | 23,360.5 | 312.0 | 74.87× faster |
| 3D vector cross product | pre-existing rows | 19,993.0 | 154.3 | 129.57× faster |
| cross | 3 elements | 19,637.0 | 150.0 | 130.91× faster |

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
