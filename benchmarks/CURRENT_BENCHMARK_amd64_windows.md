# nvarray full benchmark (amd64, windows)

**2026-12-09 11:31 Pacific Standard Time** · **4018 benchmark measurements** · **2009 NumPy comparisons**

nvarray faster than NumPy: **1905/2009**
Median nvarray vs NumPy: **2.40× faster** · Average nvarray vs NumPy: **3.77× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,900.0 | 52,750.0 | 1.89× slower |
| Output reuse: trace **NumPy wins** | 512 × 3 × 3, float64 | 8,935.0 | 15,905.0 | 1.78× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,950.0 | 36,700.0 | 1.75× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 62,250.0 | 106,700.0 | 1.71× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 9,040.0 | 14,350.0 | 1.59× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 12,058.5 | 18,704.0 | 1.55× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,650.0 | 33,450.0 | 1.55× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 815.0 | 1,240.0 | 1.52× slower |
| Output reuse: prod **NumPy wins** | 512 × 3, float64 | 8,950.0 | 13,545.0 | 1.51× slower |
| Arguments: prod dtype **NumPy wins** | 512 × 3, float64 | 9,915.0 | 14,270.0 | 1.44× slower |
| Output reuse: all **NumPy wins** | 512 × 3, float64 | 10,785.0 | 15,505.0 | 1.44× slower |
| arctan **NumPy wins** | 1,024 elements | 6,696.0 | 9,479.5 | 1.42× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 16,100.0 | 1.40× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 6,900.0 | 1.39× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 65.1 | 89.3 | 1.37× slower |
| sum method: dtype=bool **NumPy wins** | 8 × 4 × 3, float64 | 3,105.0 | 4,195.0 | 1.35× slower |
| Arguments: count nonzero keepdims **NumPy wins** | 512 × 3, float64 | 11,715.0 | 15,735.0 | 1.34× slower |
| arcsin **NumPy wins** | 1,024 elements | 7,612.0 | 10,168.0 | 1.34× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,800.0 | 23,300.0 | 1.31× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,200.0 | 21,000.0 | 1.30× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,525.0 | 1,970.0 | 1.29× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 23,000.0 | 29,700.0 | 1.29× slower |
| greater **NumPy wins** | 1,024 elements | 797.3 | 1,014.3 | 1.27× slower |
| Output reuse: any **NumPy wins** | 512 × 3, float64 | 10,510.0 | 13,340.0 | 1.27× slower |
| Output reuse: ptp **NumPy wins** | 512 × 3, float64 | 34,025.0 | 42,430.0 | 1.25× slower |
| Output reuse: amin **NumPy wins** | 512 × 3, float64 | 17,215.0 | 21,410.0 | 1.24× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 11,935.0 | 14,740.0 | 1.24× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 22,490.0 | 27,445.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 24,400.0 | 29,500.0 | 1.21× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,680.0 | 5,640.0 | 1.21× slower |
| bincount **NumPy wins** | 1,024 elements | 1,647.0 | 1,983.0 | 1.20× slower |
| Output reuse: amax **NumPy wins** | 512 × 3, float64 | 19,055.0 | 22,640.0 | 1.19× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 1,705.0 | 2,025.0 | 1.19× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 13,930.0 | 16,540.0 | 1.19× slower |
| greater equal **NumPy wins** | 1,024 elements | 832.6 | 987.8 | 1.19× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,300.0 | 1.18× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 24,764.0 | 29,253.5 | 1.18× slower |
| isfinite **NumPy wins** | 1,024 elements | 861.0 | 1,013.5 | 1.18× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 4,650.0 | 5,400.0 | 1.16× slower |
| searchsorted **NumPy wins** | 1,024 elements | 18,729.5 | 21,749.0 | 1.16× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 11,395.0 | 13,205.0 | 1.16× slower |
| less **NumPy wins** | 1,024 elements | 847.1 | 977.5 | 1.15× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 24,465.0 | 28,135.0 | 1.15× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 512 elements | 15,685.0 | 17,980.0 | 1.15× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 25,800.0 | 29,500.0 | 1.14× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 4,800.0 | 1.14× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 810.0 | 925.0 | 1.14× slower |
| equal **NumPy wins** | 1,024 elements | 804.1 | 916.6 | 1.14× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 11,110.0 | 12,650.0 | 1.14× slower |
| in-place mod **NumPy wins** | 1,024 elements | 10,300.0 | 11,700.0 | 1.14× slower |
| divide **NumPy wins** | 1,024 elements | 1,168.9 | 1,319.9 | 1.13× slower |
| divmod **NumPy wins** | 1,024 elements | 15,737.0 | 17,669.0 | 1.12× slower |
| not equal **NumPy wins** | 1,024 elements | 827.8 | 929.4 | 1.12× slower |
| sinh **NumPy wins** | 1,024 elements | 9,759.0 | 10,907.5 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 44,400.0 | 49,400.0 | 1.11× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 9,945.0 | 10,979.0 | 1.10× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 5,600.0 | 1.10× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 5,050.0 | 1.10× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 4,500.0 | 1.10× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,800.0 | 25,000.0 | 1.10× slower |
| expm1 **NumPy wins** | 1,024 elements | 7,880.0 | 8,638.0 | 1.10× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,600.0 | 16,000.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,400.0 | 28,900.0 | 1.09× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 10,350.0 | 11,295.0 | 1.09× slower |
| true divide **NumPy wins** | 1,024 elements | 1,235.5 | 1,343.8 | 1.09× slower |
| less equal **NumPy wins** | 1,024 elements | 855.8 | 930.4 | 1.09× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 4,550.0 | 1.08× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 15,490.0 | 16,730.0 | 1.08× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,670.0 | 1,800.0 | 1.08× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,300.0 | 1,400.0 | 1.08× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 82,720.0 | 88,210.0 | 1.07× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,822.0 | 8,324.5 | 1.06× slower |
| Output reuse: arccos **NumPy wins** | 8 × 3, float64 | 630.0 | 670.0 | 1.06× slower |
| 2D reflected divmod **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 29,150.0 | 30,800.0 | 1.06× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 79,765.0 | 84,060.0 | 1.05× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 4,600.0 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 2,300.0 | 2,400.0 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 25,050.0 | 26,100.0 | 1.04× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,200.0 | 1,250.0 | 1.04× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,650.0 | 12,100.0 | 1.04× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 2,600.0 | 2,700.0 | 1.04× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 29,050.0 | 30,150.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 97.0 | 100.5 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 60.6 | 62.6 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 21,811.5 | 22,494.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,000.0 | 18,550.0 | 1.03× slower |
| 2D all reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 3,600.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 97.5 | 100.0 | 1.03× slower |
| Output reuse: dot **NumPy wins** | 512 × 3, float64 and 3 × 1 | 1,400.0 | 1,430.0 | 1.02× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 5,670.0 | 5,760.0 | 1.02× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 26,400.0 | 26,750.0 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,500.0 | 19,750.0 | 1.01× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,050.0 | 12,200.0 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 3,390.0 | 3,430.0 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 4,850.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 96.5 | 97.5 | 1.01× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,915.0 | 5,970.0 | 1.01× slower |
| Output reuse: tan **NumPy wins** | 8 × 3, float64 | 580.0 | 585.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 97.0 | 97.5 | 1.01× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 32,105.0 | 32,255.0 | 1.00× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 122.4 | 122.6 | 1.00× slower |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 56,500.0 | 56,500.0 | same speed |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 900.0 | same speed |
| operator.divmod | 1,024 elements | 10,440.0 | 10,406.0 | 1.00× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 26,200.0 | 26,100.0 | 1.00× faster |
| integer not equal | 1,024 elements, int64 | 877.9 | 872.8 | 1.01× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,660.0 | 1,650.0 | 1.01× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 23,400.0 | 23,200.0 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 17,150.0 | 1.01× faster |
| integer operator.remainder | 1,024 elements, int64 | 11,092.3 | 10,973.0 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,500.0 | 17,300.0 | 1.01× faster |
| log1p | 1,024 elements | 10,394.5 | 10,270.5 | 1.01× faster |
| integer maximum | 1,024 elements, int64 | 937.8 | 925.2 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 943.2 | 929.1 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 11,800.0 | 1.02× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 8,300.0 | 8,150.0 | 1.02× faster |
| arctan2 | 1,024 elements | 15,403.0 | 15,075.5 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 23,200.0 | 22,700.0 | 1.02× faster |
| exp | 1,024 elements | 7,391.0 | 7,201.0 | 1.03× faster |
| tan | 1,024 elements | 7,112.3 | 6,909.5 | 1.03× faster |
| logical not | 1,024 elements | 1,337.6 | 1,296.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,600.0 | 18,000.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,600.0 | 17,000.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,000.0 | 10,600.0 | 1.04× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,350.0 | 1,300.0 | 1.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 770.0 | 740.0 | 1.04× faster |
| hypot | 1,024 elements | 6,120.6 | 5,874.6 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,720.0 | 3,550.0 | 1.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,380.0 | 3,220.0 | 1.05× faster |
| integer greater | 1,024 elements, int64 | 898.2 | 854.2 | 1.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,975.0 | 1,870.0 | 1.06× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 88,785.0 | 83,760.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 170.0 | 160.0 | 1.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 89,010.0 | 83,650.0 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,600.0 | 1.07× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 30,190.0 | 28,290.5 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 9,800.0 | 1.07× faster |
| pow | 1,024 elements | 21,050.5 | 19,557.0 | 1.08× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,705.0 | 9,000.0 | 1.08× faster |
| power | 1,024 elements | 22,161.0 | 20,541.0 | 1.08× faster |
| log10 | 3 elements | 481.0 | 444.5 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 106,631.5 | 97,797.5 | 1.09× faster |
| Output reuse: degrees | 8 × 3, float64 | 535.0 | 490.0 | 1.09× faster |
| Output reuse: less | 512 × 3, float64 | 1,070.0 | 980.0 | 1.09× faster |
| interp | 1,024 elements | 9,266.5 | 8,476.5 | 1.09× faster |
| arccos | 1,024 elements | 7,196.5 | 6,575.0 | 1.09× faster |
| integer divmod | 1,024 elements, int64 | 11,245.0 | 10,267.0 | 1.10× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 4,100.0 | 1.10× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 32,350.0 | 29,400.0 | 1.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 4,900.0 | 1.10× faster |
| cos | 1,024 elements | 4,678.7 | 4,239.6 | 1.10× faster |
| Array method: tolist | 3 elements | 157.3 | 142.0 | 1.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 4,600.0 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 20,350.0 | 18,350.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 366.8 | 330.5 | 1.11× faster |
| Output reuse: floor divide | 512 × 3, float64 | 25,750.0 | 23,185.0 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 25,500.0 | 22,950.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| integer less | 1,024 elements, int64 | 921.6 | 829.1 | 1.11× faster |
| log2 | 1,024 elements | 12,272.5 | 11,036.0 | 1.11× faster |
| integer less equal | 1,024 elements, int64 | 960.3 | 861.1 | 1.12× faster |
| Output reuse: greater | 512 × 3, float64 | 1,110.0 | 995.0 | 1.12× faster |
| Output reuse: exp | 512 × 3, float64 | 10,825.0 | 9,695.0 | 1.12× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 13,500.0 | 1.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,300.0 | 7,400.0 | 1.12× faster |
| isinf | 1,024 elements | 797.5 | 711.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,800.0 | 21,200.0 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 347.6 | 309.5 | 1.12× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 31,600.0 | 28,100.0 | 1.12× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 13,450.0 | 11,900.0 | 1.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 1,065.6 | 942.7 | 1.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 23,200.0 | 20,500.0 | 1.13× faster |
| Output reuse: equal | 512 × 3, float64 | 1,160.0 | 1,025.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 91,718.0 | 81,034.0 | 1.13× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 56,400.0 | 49,800.0 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 150.0 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.0 | 150.0 | 1.13× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 5,450.0 | 4,800.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,279.5 | 2,884.0 | 1.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,700.0 | 22,600.0 | 1.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 978.6 | 859.9 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 8,150.0 | 7,150.0 | 1.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 5,000.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 24,300.0 | 21,300.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 65,856.0 | 57,652.0 | 1.14× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 1,400.0 | 1.14× faster |
| integer operator.less | 1,024 elements, int64 | 960.2 | 838.8 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,600.0 | 4,000.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 84,862.0 | 73,604.5 | 1.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,150.0 | 21,800.0 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 185.0 | 160.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 26,700.0 | 23,000.0 | 1.16× faster |
| logical and | 1,024 elements | 1,844.4 | 1,588.4 | 1.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,400.0 | 5,500.0 | 1.16× faster |
| integer multiply | 1,024 elements, int64 | 1,295.2 | 1,110.7 | 1.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 4,500.0 | 1.17× faster |
| vecdot | 1,024 elements | 1,271.5 | 1,088.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,500.0 | 20,950.0 | 1.17× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,500.0 | 6,390.0 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 10,400.0 | 1.18× faster |
| integer minimum | 1,024 elements, int64 | 1,024.6 | 864.5 | 1.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,500.0 | 9,700.0 | 1.19× faster |
| Output reuse: sign | 512 × 3, float64 | 1,740.0 | 1,465.0 | 1.19× faster |
| fmin | 1,024 elements | 995.5 | 836.5 | 1.19× faster |
| integer operator.equal | 1,024 elements, int64 | 985.1 | 827.2 | 1.19× faster |
| integer equal | 1,024 elements, int64 | 1,027.3 | 860.4 | 1.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 4,600.0 | 1.20× faster |
| Array method: prod | 1,024 elements | 2,058.0 | 1,720.0 | 1.20× faster |
| Array method: tolist | 1,024 elements | 21,179.0 | 17,692.0 | 1.20× faster |
| sin | 1,024 elements | 4,811.0 | 4,010.8 | 1.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,400.0 | 2,000.0 | 1.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 150.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 180.0 | 150.0 | 1.20× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,060.0 | 880.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 9,200.0 | 1.21× faster |
| log | 1,024 elements | 7,484.5 | 6,190.5 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 3,800.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,780.0 | 1,470.0 | 1.21× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,760.0 | 13,000.0 | 1.21× faster |
| fmax | 1,024 elements | 1,072.5 | 883.0 | 1.21× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,680.0 | 1,380.0 | 1.22× faster |
| Array method: transpose | 1,024 elements | 276.5 | 227.0 | 1.22× faster |
| integer pow | 1,024 elements, int64 | 2,829.5 | 2,319.3 | 1.22× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,900.0 | 21,200.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,600.0 | 5,400.0 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 8,000.0 | 6,500.0 | 1.23× faster |
| integer operator.power | 1,024 elements, int64 | 2,708.4 | 2,199.8 | 1.23× faster |
| integer operator.greater | 1,024 elements, int64 | 1,036.0 | 841.2 | 1.23× faster |
| Array method: transpose | 3 elements | 276.5 | 224.5 | 1.23× faster |
| Output reuse: log | 512 × 3, float64 | 10,620.0 | 8,620.0 | 1.23× faster |
| Output reuse: rint | 512 × 3, float64 | 1,025.0 | 830.0 | 1.23× faster |
| log10 | 1,024 elements | 8,270.5 | 6,687.5 | 1.24× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1,067.3 | 862.3 | 1.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,100.0 | 20,250.0 | 1.24× faster |
| minimum | 1,024 elements | 946.6 | 762.2 | 1.24× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: arctan | 8 × 3, float64 | 650.0 | 520.0 | 1.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,900.0 | 4,700.0 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,590.0 | 1,265.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,700.0 | 8,500.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 4,200.0 | 1.26× faster |
| floor divide | 1,024 elements | 17,271.0 | 13,674.5 | 1.26× faster |
| Output reuse: log2 | 8 × 3, float64 | 670.0 | 530.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,500.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 5,100.0 | 1.27× faster |
| zeros | 1,024 elements | 389.9 | 305.9 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,900.0 | 5,400.0 | 1.28× faster |
| squeeze | 1 × 3 | 430.5 | 336.0 | 1.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,900.0 | 20,200.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,300.0 | 8,800.0 | 1.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,650.0 | 16,850.0 | 1.28× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,200.0 | 8,700.0 | 1.29× faster |
| empty | 1,024 elements | 276.4 | 214.7 | 1.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,050.0 | 20,950.0 | 1.29× faster |
| maximum | 1,024 elements | 954.1 | 738.7 | 1.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,500.0 | 18,150.0 | 1.29× faster |
| Arguments: empty like shape | 8 × 3, float64 | 520.0 | 400.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 189.0 | 145.0 | 1.30× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 650.0 | 1.31× faster |
| floor | 1,024 elements | 782.9 | 597.2 | 1.31× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,800.0 | 1,370.0 | 1.31× faster |
| isnan | 1,024 elements | 775.5 | 590.0 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 4,100.0 | 1.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,895.0 | 2,195.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,650.0 | 19,400.0 | 1.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,650.0 | 2,000.0 | 1.32× faster |
| integer negative | 1,024 elements, int64 | 844.2 | 637.0 | 1.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 4,300.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 4,300.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,100.0 | 4,600.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,600.0 | 9,500.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,550.0 | 8,700.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 4,100.0 | 1.33× faster |
| nvarray | 1,024 elements | 386.1 | 290.3 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,800.0 | 4,350.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 4,500.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 3,000.0 | 1.33× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,585.0 | 5,670.0 | 1.34× faster |
| random.uniform | 1,024 elements | 11,783.0 | 8,805.5 | 1.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 7,500.0 | 5,600.0 | 1.34× faster |
| Output reuse: invert | 512 × 3, int64 | 1,400.0 | 1,045.0 | 1.34× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 6,150.0 | 4,590.0 | 1.34× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.0 | 500.0 | 1.34× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 4,700.0 | 1.34× faster |
| Output reuse: trunc | 512 × 3, float64 | 980.0 | 730.0 | 1.34× faster |
| trunc | 1,024 elements | 867.5 | 645.0 | 1.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,165.0 | 5,315.0 | 1.35× faster |
| Array method: tolist.rows | 3 × 3 float64 | 284.0 | 210.5 | 1.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 4,000.0 | 1.35× faster |
| copysign | 1,024 elements | 3,063.0 | 2,265.5 | 1.35× faster |
| integer operator.remainder | 3 elements, int64 | 561.3 | 415.1 | 1.35× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 390.0 | 1.36× faster |
| power | 3 elements | 528.8 | 389.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 4,550.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 28,300.0 | 20,700.0 | 1.37× faster |
| Output reuse: arcsin | 8 × 3, float64 | 670.0 | 490.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,300.0 | 950.0 | 1.37× faster |
| integer power | 1,024 elements, int64 | 3,670.4 | 2,681.0 | 1.37× faster |
| rint | 1,024 elements | 851.0 | 621.5 | 1.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 4,300.0 | 1.37× faster |
| Output reuse: log1p | 8 × 3, float64 | 645.0 | 470.0 | 1.37× faster |
| operator.left shift | 1,024 elements | 1,985.2 | 1,439.0 | 1.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,565.0 | 23,595.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1,030.0 | 745.0 | 1.38× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,315.0 | 2,395.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 1,300.0 | 1.38× faster |
| in-place left shift | 1,024 elements | 1,800.0 | 1,300.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,950.0 | 1.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 4,100.0 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 640.0 | 460.0 | 1.39× faster |
| add | 1,024 elements | 894.4 | 642.2 | 1.39× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.0 | 430.0 | 1.40× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,780.0 | 1,275.0 | 1.40× faster |
| sqrt | 1,024 elements | 1,387.7 | 993.1 | 1.40× faster |
| bitwise or | 1,024 elements | 1,242.6 | 889.0 | 1.40× faster |
| Output reuse: tan | 512 × 3, float64 | 10,140.0 | 7,245.0 | 1.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,250.0 | 4,450.0 | 1.40× faster |
| empty like | 1,024 elements | 526.5 | 374.5 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 3,900.0 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,200.0 | 5,100.0 | 1.41× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 87,200.0 | 61,600.0 | 1.42× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,850.0 | 14,700.0 | 1.42× faster |
| Output reuse: argmin | 512 × 3, float64 | 7,420.0 | 5,230.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 3,800.0 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,050.0 | 2,850.0 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 4,500.0 | 1.42× faster |
| float64 | scalar 3 | 147.0 | 103.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| signbit | 1,024 elements | 755.0 | 528.5 | 1.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,300.0 | 5,100.0 | 1.43× faster |
| around.decimals | 1,024 elements | 4,344.0 | 3,032.5 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 10,072.5 | 7,031.5 | 1.43× faster |
| arange | 1,024 elements | 913.0 | 636.7 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 3,900.0 | 1.44× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 4,179.9 | 2,904.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,350.0 | 5,800.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 29,400.0 | 20,400.0 | 1.44× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 4,300.0 | 1.44× faster |
| Output reuse: exp | 8 × 3, float64 | 620.0 | 430.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,800.0 | 6,100.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,650.0 | 5,300.0 | 1.44× faster |
| in-place floor divide | 1,024 elements | 2,600.0 | 1,800.0 | 1.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,430.0 | 990.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,650.0 | 4,600.0 | 1.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,800.0 | 4,700.0 | 1.45× faster |
| pow | 3 elements | 557.8 | 385.4 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 2,900.0 | 1.45× faster |
| ceil | 1,024 elements | 808.0 | 557.6 | 1.45× faster |
| Output reuse: rint | 8 × 3, float64 | 500.0 | 345.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 4,000.0 | 1.45× faster |
| float64 | scalar 1,024 | 146.5 | 101.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 3,100.0 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,200.0 | 14,600.0 | 1.45× faster |
| subtract | 3 elements | 475.5 | 327.3 | 1.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,800.0 | 20,500.0 | 1.45× faster |
| zeros | 3 elements | 214.7 | 147.6 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 3,900.0 | 1.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,700.0 | 16,200.0 | 1.46× faster |
| Arguments: bincount weights | 512 elements | 1,435.0 | 980.0 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,450.0 | 4,400.0 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 5,000.0 | 3,400.0 | 1.47× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,420.0 | 965.0 | 1.47× faster |
| where(condition): 1d | 8 elements | 530.0 | 360.0 | 1.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,950.0 | 20,300.0 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,800.0 | 15,450.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 4,400.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 4,400.0 | 1.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,800.0 | 4,600.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,150.0 | 5,500.0 | 1.48× faster |
| left shift | 1,024 elements | 2,082.6 | 1,405.1 | 1.48× faster |
| round.decimals | 1,024 elements | 4,528.0 | 3,054.5 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,300.0 | 2,900.0 | 1.48× faster |
| abs | 1,024 elements | 841.7 | 567.3 | 1.48× faster |
| bitwise and | 1,024 elements | 1,210.4 | 815.7 | 1.48× faster |
| inner | 1,024 elements | 1,169.0 | 787.5 | 1.48× faster |
| Array method: reshape | 1,024 elements | 256.7 | 172.7 | 1.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 3,900.0 | 1.49× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,379.9 | 926.0 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,613.0 | 3,089.4 | 1.49× faster |
| integer operator.negative | 1,024 elements, int64 | 940.3 | 629.5 | 1.49× faster |
| subtract | 1,024 elements | 926.5 | 618.7 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: sqrt | 8 × 3, float64 | 510.0 | 340.0 | 1.50× faster |
| Output reuse: round | 512 × 3, float64 | 2,060.0 | 1,370.0 | 1.50× faster |
| integer abs | 1,024 elements, int64 | 1,211.2 | 804.9 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,400.0 | 14,200.0 | 1.51× faster |
| Output reuse: ceil | 512 × 3, float64 | 1,055.0 | 700.0 | 1.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 18,250.0 | 12,050.0 | 1.51× faster |
| empty | 3 elements | 224.0 | 147.4 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 29,850.0 | 19,600.0 | 1.52× faster |
| iterable | 3 elements | 147.0 | 96.5 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,350.0 | 14,000.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,500.0 | 4,250.0 | 1.53× faster |
| right shift | 1,024 elements | 2,232.3 | 1,457.0 | 1.53× faster |
| iterable | 1,024 elements | 146.5 | 95.5 | 1.53× faster |
| Output reuse: log | 8 × 3, float64 | 1,145.0 | 745.0 | 1.54× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,315.4 | 855.2 | 1.54× faster |
| multiply | 3 elements | 477.5 | 310.4 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,300.0 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 288.0 | 187.0 | 1.54× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,410.0 | 2,860.0 | 1.54× faster |
| negative | 1,024 elements | 842.4 | 545.9 | 1.54× faster |
| linspace: array endpoints, axis=1 | 512 samples | 33,865.0 | 21,885.0 | 1.55× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,998.1 | 5,165.9 | 1.55× faster |
| concatenate | 1,024 elements | 1,577.5 | 1,017.5 | 1.55× faster |
| Arguments: fromiter count | 512 Python integers | 10,120.0 | 6,515.0 | 1.55× faster |
| operator.floordiv | 1,024 elements | 10,120.0 | 6,505.8 | 1.56× faster |
| Output reuse: divide | 512 × 3, float64 | 1,760.0 | 1,130.0 | 1.56× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,790.0 | 9,495.0 | 1.56× faster |
| imag | 1,024 elements | 516.5 | 331.5 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 3,850.0 | 1.56× faster |
| sign | 1,024 elements | 1,729.6 | 1,109.8 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,400.0 | 16,250.0 | 1.56× faster |
| frombuffer.writable | 3 elements | 289.0 | 184.5 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,900.0 | 4,400.0 | 1.57× faster |
| count nonzero | 1,024 elements | 1,131.0 | 721.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 23,800.0 | 15,100.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 6,000.0 | 3,800.0 | 1.58× faster |
| interp.periodic | 1,024 elements | 56,295.0 | 35,618.5 | 1.58× faster |
| bitwise xor | 1,024 elements | 1,295.9 | 819.7 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,200.0 | 6,450.0 | 1.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 475.0 | 300.3 | 1.58× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,345.0 | 850.0 | 1.58× faster |
| add | 3 elements | 465.3 | 293.9 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 3,600.0 | 1.58× faster |
| absolute | 1,024 elements | 879.9 | 555.4 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 24,400.0 | 15,400.0 | 1.58× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,600.0 | 2,900.0 | 1.59× faster |
| multiply | 1,024 elements | 928.7 | 585.3 | 1.59× faster |
| logical xor | 1,024 elements | 2,445.1 | 1,540.4 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,050.0 | 15,700.0 | 1.60× faster |
| integer absolute | 1,024 elements, int64 | 1,318.2 | 825.5 | 1.60× faster |
| sqrt out | 512 elements | 960.0 | 600.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 4,000.0 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,990.0 | 1,240.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,850.0 | 13,600.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,800.0 | 16,050.0 | 1.61× faster |
| flip | 1,024 elements | 518.5 | 322.5 | 1.61× faster |
| nvarray | 3 elements | 216.5 | 134.6 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,300.0 | 16,300.0 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,700.0 | 18,400.0 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,700.0 | 18,400.0 | 1.61× faster |
| flip | 3 elements | 532.0 | 329.5 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,200.0 | 2,600.0 | 1.62× faster |
| Array method: ravel | 3 elements | 173.4 | 107.2 | 1.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 4,200.0 | 1.62× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,050.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,050.0 | 13,600.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 6,500.0 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,950.0 | 18,450.0 | 1.62× faster |
| Output reuse: invert | 8 × 3, int64 | 520.0 | 320.0 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,950.0 | 17,800.0 | 1.63× faster |
| integer true divide | 1,024 elements, int64 | 3,429.6 | 2,106.1 | 1.63× faster |
| Array method: ravel | 1,024 elements | 173.5 | 106.5 | 1.63× faster |
| atleast 1d | 1,024 elements | 323.5 | 198.5 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 3,800.0 | 1.63× faster |
| random.seed | seed value | 1,722.5 | 1,055.5 | 1.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| Output reuse: clip | 512 × 3, float64 | 3,355.0 | 2,050.0 | 1.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,700.0 | 4,700.0 | 1.64× faster |
| fromiter | 1,024 elements | 20,711.5 | 12,628.5 | 1.64× faster |
| atleast 1d | 3 elements | 322.0 | 196.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 27,450.0 | 16,700.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 29,350.0 | 17,850.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 3,400.0 | 1.65× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,371.0 | 832.1 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 3,700.0 | 1.65× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 3,800.0 | 2,300.0 | 1.65× faster |
| 3D vector addition | pre-existing rows | 533.7 | 322.6 | 1.65× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,193.3 | 1,928.5 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 3,500.0 | 1.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 30,985.0 | 18,665.0 | 1.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,150.0 | 3,700.0 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,850.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,300.0 | 17,600.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,500.0 | 3,900.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,100.0 | 15,000.0 | 1.67× faster |
| frombuffer | 1,024 elements | 305.0 | 182.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 3,000.0 | 1,790.0 | 1.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| floor divide | 3 elements | 522.8 | 310.8 | 1.68× faster |
| diagonal | 1 × 3 | 791.0 | 470.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,850.0 | 17,700.0 | 1.69× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,740.0 | 1,030.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| frombuffer | 3 elements | 310.5 | 182.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 21,050.0 | 12,350.0 | 1.70× faster |
| unique: return index | 512 elements | 19,440.0 | 11,390.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 7,000.0 | 4,100.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,700.0 | 3,900.0 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,150.0 | 1,250.0 | 1.72× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,290.0 | 750.0 | 1.72× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,400.0 | 4,300.0 | 1.72× faster |
| Arguments: take clip | 8 × 3, float64 | 1,525.0 | 885.0 | 1.72× faster |
| Array method: reshape | 3 elements | 262.3 | 152.2 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| logical or | 1,024 elements | 1,868.1 | 1,081.0 | 1.73× faster |
| Arguments: stack axis | 512 × 3, float64 | 7,800.0 | 4,510.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 4,100.0 | 1.73× faster |
| concatenate | 3 elements | 828.0 | 478.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,850.0 | 3,950.0 | 1.73× faster |
| var | 3 elements | 10,913.5 | 6,283.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 5,400.0 | 1.74× faster |
| Output reuse: divmod | 8 × 3, float64 | 2,115.0 | 1,215.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,200.0 | 7,000.0 | 1.74× faster |
| Output reuse: remainder | 512 × 3, float64 | 25,755.0 | 14,775.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 3,700.0 | 1.74× faster |
| Arguments: transpose axes | 8 × 3, float64 | 645.0 | 370.0 | 1.74× faster |
| true divide | 3 elements | 456.2 | 261.3 | 1.75× faster |
| operator.right shift | 1,024 elements | 2,369.9 | 1,357.4 | 1.75× faster |
| Output reuse: sin | 8 × 3, float64 | 550.0 | 315.0 | 1.75× faster |
| invert | 1,024 elements | 1,134.7 | 649.8 | 1.75× faster |
| fabs | 3 elements | 460.5 | 263.5 | 1.75× faster |
| square | 1,024 elements | 875.5 | 500.5 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,950.0 | 3,400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| in-place power | 1,024 elements | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,225.0 | 700.0 | 1.75× faster |
| Output reuse: floor | 512 × 3, float64 | 1,295.0 | 740.0 | 1.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 16,065.0 | 9,110.0 | 1.76× faster |
| fmin.different | 1,024 elements | 1,409.0 | 799.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 29,000.0 | 16,400.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,600.0 | 2,600.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,800.0 | 4,400.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| array equal | 1,024 elements | 2,578.5 | 1,454.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,600.0 | 900.0 | 1.78× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 2,500.0 | 1.78× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,455.0 | 1,940.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 13,900.0 | 7,800.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,950.0 | 3,900.0 | 1.78× faster |
| trunc | 3 elements | 466.0 | 261.0 | 1.79× faster |
| sin out | 8 elements | 500.0 | 280.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,350.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,150.0 | 4,000.0 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 1,430.0 | 800.0 | 1.79× faster |
| random.randint | 1,024 elements | 15,195.5 | 8,478.0 | 1.79× faster |
| diagonal | 32 × 32 | 821.0 | 458.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,655.0 | 920.0 | 1.80× faster |
| empty like | 3 elements | 350.0 | 194.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| divide | 3 elements | 475.4 | 264.1 | 1.80× faster |
| fmin | 3 elements | 521.5 | 289.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 19,950.0 | 11,050.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,150.0 | 3,400.0 | 1.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,650.0 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| Arguments: transpose axes | 512 × 3, float64 | 635.0 | 350.0 | 1.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,265.0 | 17,160.0 | 1.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 4,500.0 | 1.82× faster |
| normalize | 1,024 elements | 3,668.8 | 2,011.8 | 1.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 2,300.0 | 1.83× faster |
| fmax | 3 elements | 527.0 | 288.0 | 1.83× faster |
| var | 1,024 elements | 13,313.5 | 7,274.0 | 1.83× faster |
| integer operator.invert | 1,024 elements, int64 | 1,284.6 | 701.8 | 1.83× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 31,700.0 | 17,300.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| square | 3 elements | 457.0 | 249.0 | 1.84× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| Output reuse: square | 8 × 3, float64 | 515.0 | 280.0 | 1.84× faster |
| degrees | 3 elements | 428.0 | 232.4 | 1.84× faster |
| 3D vector subtraction | pre-existing rows | 516.1 | 280.0 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 535.0 | 290.0 | 1.84× faster |
| Output reuse: trunc | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Output reuse: square | 512 × 3, float64 | 1,090.0 | 590.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,500.0 | 4,600.0 | 1.85× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 7,400.0 | 4,000.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 555.0 | 300.0 | 1.85× faster |
| copysign | 3 elements | 522.0 | 281.5 | 1.85× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,190.0 | 1,720.0 | 1.85× faster |
| where(condition): 2d | 8 × 2 | 910.0 | 490.0 | 1.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 4,250.0 | 1.86× faster |
| Array method: flatten | 1,024 elements | 658.6 | 354.2 | 1.86× faster |
| Output reuse: abs | 512 × 3, float64 | 930.0 | 500.0 | 1.86× faster |
| unique | 1,024 elements | 16,384.0 | 8,801.0 | 1.86× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 950.0 | 510.0 | 1.86× faster |
| fromiter | 3 elements | 689.5 | 370.0 | 1.86× faster |
| Output reuse: power | 512 × 3, float64 | 56,595.0 | 30,370.0 | 1.86× faster |
| unique with inverse indices | 512 elements, float64, reversed | 35,600.0 | 19,100.0 | 1.86× faster |
| ndim | 3 elements | 230.5 | 123.5 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 560.0 | 300.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 2,300.0 | 1.87× faster |
| ndim | 1,024 elements | 230.0 | 123.0 | 1.87× faster |
| Array method: copy | 1,024 elements | 624.4 | 333.6 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,000.0 | 4,800.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,700.0 | 4,100.0 | 1.88× faster |
| size | 3 elements | 272.5 | 145.0 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 6,400.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 3,200.0 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,925.0 | 17,410.0 | 1.89× faster |
| 2D vector addition | pre-existing rows | 539.4 | 285.2 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 7,000.0 | 3,700.0 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 516.1 | 272.7 | 1.89× faster |
| size | 1,024 elements | 273.5 | 144.5 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 3,800.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 3,900.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 560.0 | 295.0 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,950.0 | 4,700.0 | 1.90× faster |
| remainder | 1,024 elements | 17,775.0 | 9,324.8 | 1.91× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 3,050.0 | 1,600.0 | 1.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,500.5 | 787.0 | 1.91× faster |
| bitwise not | 1,024 elements | 1,121.2 | 587.3 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 550.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 3,400.0 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 526.6 | 275.4 | 1.91× faster |
| Array method: flatten | 3 elements | 336.0 | 175.7 | 1.91× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,965.0 | 1,550.0 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,865.0 | 16,585.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 3,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 4,000.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,695.0 | 880.0 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 522.2 | 271.1 | 1.93× faster |
| eye | 32 × 32 | 1,834.0 | 949.0 | 1.93× faster |
| dot | 1,024 elements | 979.2 | 506.3 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 3,100.0 | 1,600.0 | 1.94× faster |
| remainder | 3 elements | 644.7 | 332.0 | 1.94× faster |
| bitwise invert | 1,024 elements | 1,136.8 | 584.9 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,892.5 | 973.5 | 1.94× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,750.0 | 900.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,650.0 | 2,900.0 | 1.95× faster |
| integer divide | 1,024 elements, int64 | 3,596.3 | 1,845.7 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,200.0 | 4,200.0 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,150.0 | 1,100.0 | 1.95× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,150.0 | 1,100.0 | 1.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,200.0 | 4,700.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,400.0 | 4,800.0 | 1.96× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,350.0 | 1,200.0 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 940.0 | 480.0 | 1.96× faster |
| Output reuse: isfinite | 8 × 3, float64 | 480.0 | 245.0 | 1.96× faster |
| rad2deg | 3 elements | 437.5 | 223.0 | 1.96× faster |
| fmin.different | 3 elements | 475.5 | 242.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 2,850.0 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 539.4 | 274.3 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,850.0 | 10,600.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 3,300.0 | 1.97× faster |
| atleast 2d | 1,024 elements | 580.0 | 294.0 | 1.97× faster |
| array equiv | 1,024 elements | 3,190.0 | 1,615.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,500.0 | 4,300.0 | 1.98× faster |
| Array method: min | 1,024 elements | 1,046.4 | 529.2 | 1.98× faster |
| Output reuse: take | 8 × 3, float64 | 2,245.0 | 1,135.0 | 1.98× faster |
| integer mod | 3 elements, int64 | 494.9 | 250.0 | 1.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,750.0 | 15,000.0 | 1.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,600.0 | 14,900.0 | 1.99× faster |
| operator.xor | 1,024 elements | 1,363.4 | 686.2 | 1.99× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,185.0 | 595.0 | 1.99× faster |
| sinh | 3 elements | 482.0 | 242.0 | 1.99× faster |
| atleast 2d | 3 elements | 581.0 | 291.5 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,400.0 | 700.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,400.0 | 700.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,400.0 | 700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,000.0 | 4,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 850.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 2,400.0 | 1,200.0 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 940.0 | 470.0 | 2.00× faster |
| integer equal | 3 elements, int64 | 452.3 | 225.8 | 2.00× faster |
| rint | 3 elements | 455.0 | 226.5 | 2.01× faster |
| arctan | 3 elements | 477.0 | 237.0 | 2.01× faster |
| less equal | 3 elements | 482.0 | 239.4 | 2.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,450.0 | 3,700.0 | 2.01× faster |
| mod | 1,024 elements | 17,186.0 | 8,522.4 | 2.02× faster |
| log | 3 elements | 469.0 | 232.5 | 2.02× faster |
| imag | 3 elements | 350.0 | 173.5 | 2.02× faster |
| Array method: astype | 1,024 elements | 1,276.3 | 632.3 | 2.02× faster |
| isscalar | 1,024 elements | 707.0 | 350.0 | 2.02× faster |
| Array method: copy | 3 elements | 313.5 | 155.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,900.0 | 4,400.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,700.0 | 4,300.0 | 2.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,640.0 | 810.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,450.0 | 10,100.0 | 2.02× faster |
| left shift | 3 elements | 847.1 | 418.3 | 2.03× faster |
| log1p | 3 elements | 476.0 | 235.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,900.0 | 3,900.0 | 2.03× faster |
| isscalar | 3 elements | 707.0 | 349.0 | 2.03× faster |
| bincount | 3 elements | 462.5 | 228.0 | 2.03× faster |
| arcsinh | 3 elements | 543.0 | 267.5 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,300.0 | 3,100.0 | 2.03× faster |
| expm1 | 3 elements | 496.0 | 244.0 | 2.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,750.0 | 7,250.0 | 2.03× faster |
| integer subtract | 3 elements, int64 | 477.2 | 234.3 | 2.04× faster |
| determinant | 32 × 32 | 13,590.0 | 6,666.0 | 2.04× faster |
| iscomplexobj | 1,024 elements | 277.5 | 136.0 | 2.04× faster |
| logical xor | 3 elements | 496.6 | 243.3 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| sqrt out | 8 elements | 450.0 | 220.0 | 2.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,150.0 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,150.0 | 2.05× faster |
| exp | 3 elements | 477.0 | 233.0 | 2.05× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,720.0 | 840.0 | 2.05× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,240.0 | 605.0 | 2.05× faster |
| logical or | 3 elements | 486.8 | 237.5 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,610.0 | 1,760.0 | 2.05× faster |
| linspace | 1,024 elements | 7,143.8 | 3,469.9 | 2.06× faster |
| Output reuse: negative | 512 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| integer pow | 3 elements, int64 | 518.2 | 251.2 | 2.06× faster |
| array | 3 elements | 452.6 | 219.3 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 7,650.0 | 3,700.0 | 2.07× faster |
| where(condition): 1d | 512 elements | 2,410.0 | 1,165.0 | 2.07× faster |
| iscomplexobj | 3 elements | 278.5 | 134.5 | 2.07× faster |
| Output reuse: hypot | 512 × 3, float64 | 16,910.0 | 8,155.0 | 2.07× faster |
| Output reuse: not equal | 512 × 3, float64 | 2,035.0 | 980.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,350.0 | 4,500.0 | 2.08× faster |
| arcsin | 3 elements | 490.5 | 236.0 | 2.08× faster |
| right shift | 3 elements | 472.2 | 227.1 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 2,350.0 | 2.09× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,220.0 | 585.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 6,050.0 | 2,900.0 | 2.09× faster |
| Output reuse: sign | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| integer add | 1,024 elements, int64 | 1,614.4 | 773.1 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 31,550.0 | 15,100.0 | 2.09× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 6,595.0 | 3,145.0 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| integer add | 3 elements, int64 | 493.2 | 233.9 | 2.11× faster |
| integer remainder | 3 elements, int64 | 559.6 | 265.3 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,350.0 | 6,800.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| nonzero | 1,024 elements | 4,813.0 | 2,277.5 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 30,650.0 | 14,500.0 | 2.11× faster |
| bitwise or | 3 elements | 462.1 | 218.4 | 2.12× faster |
| equal | 3 elements | 497.9 | 235.3 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 850.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 850.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,250.0 | 2,000.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: interp period | 512 elements | 24,345.0 | 11,450.0 | 2.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| linalg.det | 32 × 32 | 14,247.0 | 6,669.1 | 2.14× faster |
| Output reuse: positive | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,150.0 | 2.14× faster |
| deg2rad | 3 elements | 425.8 | 198.8 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| integer not equal | 3 elements, int64 | 504.4 | 235.3 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,650.0 | 3,100.0 | 2.15× faster |
| radians | 3 elements | 435.8 | 202.8 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,635.0 | 3,085.0 | 2.15× faster |
| isnan | 3 elements | 470.5 | 218.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| where(condition): 2d | 512 × 2 | 13,575.0 | 6,290.0 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 486.6 | 225.4 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 23,550.0 | 10,900.0 | 2.16× faster |
| greater equal | 3 elements | 502.1 | 232.3 | 2.16× faster |
| integer less equal | 3 elements, int64 | 499.7 | 231.1 | 2.16× faster |
| Output reuse: add | 512 × 3, float64 | 1,310.0 | 605.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 900.0 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 760.0 | 350.0 | 2.17× faster |
| greater | 3 elements | 492.9 | 226.9 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| Output reuse: negative | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| conjugate | 3 elements | 778.0 | 356.0 | 2.19× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,115.0 | 510.0 | 2.19× faster |
| signbit | 3 elements | 455.5 | 208.0 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,450.0 | 4,300.0 | 2.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,935.0 | 880.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| bitwise xor | 3 elements | 469.5 | 212.7 | 2.21× faster |
| bitwise and | 3 elements | 456.5 | 206.8 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 24,850.0 | 11,250.0 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 520.0 | 235.0 | 2.21× faster |
| isinf | 3 elements | 462.5 | 209.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 2,050.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 46,200.0 | 20,800.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| cumprod | 1,024 elements | 6,248.8 | 2,810.3 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,450.0 | 1,100.0 | 2.23× faster |
| column stack | 1,024 elements | 4,694.0 | 2,106.5 | 2.23× faster |
| integer multiply | 3 elements, int64 | 518.1 | 232.4 | 2.23× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,900.0 | 1,300.0 | 2.23× faster |
| arctan2 | 3 elements | 505.2 | 226.4 | 2.23× faster |
| integer greater | 3 elements, int64 | 515.3 | 230.8 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 6,700.0 | 3,000.0 | 2.23× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,070.0 | 2,715.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,100.0 | 2.24× faster |
| not equal | 3 elements | 512.6 | 228.8 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,950.0 | 3,100.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 31,400.0 | 14,000.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,050.0 | 2.24× faster |
| integer less | 3 elements, int64 | 495.2 | 220.1 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,350.0 | 600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,950.0 | 10,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,950.0 | 2,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 840.0 | 2.25× faster |
| Array method: max | 1,024 elements | 1,179.5 | 524.1 | 2.25× faster |
| less | 3 elements | 514.5 | 228.4 | 2.25× faster |
| nanmax | 1,024 elements, finite/NaN | 3,602.5 | 1,597.0 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 485.0 | 215.0 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 2,300.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,200.0 | 2,300.0 | 2.26× faster |
| Output reuse: floor | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,750.0 | 13,150.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: signbit | 512 × 3, float64 | 1,405.0 | 620.0 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,950.0 | 3,500.0 | 2.27× faster |
| prod | 1,024 elements | 2,828.5 | 1,244.0 | 2.27× faster |
| 3D vector component-wise division | pre-existing rows | 523.0 | 229.4 | 2.28× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D vector component-wise division | pre-existing rows | 527.5 | 231.1 | 2.28× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,370.0 | 600.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| array split | 3 elements | 6,757.0 | 2,955.5 | 2.29× faster |
| minimum | 3 elements | 477.9 | 208.5 | 2.29× faster |
| Output reuse: isnan | 8 × 3, float64 | 505.0 | 220.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,350.0 | 3,200.0 | 2.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,120.0 | 1,790.0 | 2.30× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,370.0 | 595.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 10,150.0 | 4,400.0 | 2.31× faster |
| squared distance | 1,024 elements | 2,310.4 | 1,000.7 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| in-place bitwise or | 1,024 elements | 1,850.0 | 800.0 | 2.31× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 51,695.0 | 22,340.0 | 2.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 950.0 | 410.0 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 1,100.0 | 2.32× faster |
| Output reuse: prod | 8 × 3, float64 | 2,180.0 | 940.0 | 2.32× faster |
| Array method: all | 1,024 elements | 2,987.9 | 1,284.1 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,750.0 | 2,900.0 | 2.33× faster |
| Array protocol: unpickle | 3 int64 elements | 5,779.5 | 2,480.2 | 2.33× faster |
| ceil | 3 elements | 438.8 | 188.3 | 2.33× faster |
| array split | 1,024 elements | 7,731.5 | 3,317.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,400.0 | 600.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 750.0 | 2.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 980.0 | 420.0 | 2.33× faster |
| arange | 3 elements | 494.8 | 211.4 | 2.34× faster |
| logical and | 3 elements | 491.4 | 209.3 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,300.0 | 2.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 775.0 | 330.0 | 2.35× faster |
| integer divmod | 3 elements, int64 | 1,293.0 | 548.6 | 2.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 700.0 | 2.36× faster |
| operator.matmul | 1,024 elements | 1,099.0 | 466.0 | 2.36× faster |
| real | 1,024 elements | 229.0 | 97.0 | 2.36× faster |
| matmul | 1,024 elements | 1,274.8 | 539.9 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,300.0 | 550.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 2,200.0 | 2.36× faster |
| indices | 32 × 32 | 4,365.0 | 1,842.5 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 5,450.0 | 2,300.0 | 2.37× faster |
| real | 3 elements | 229.0 | 96.5 | 2.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| hypot | 3 elements | 526.2 | 221.5 | 2.38× faster |
| Array protocol: pickle | 3 int64 elements | 8,661.0 | 3,644.2 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| Output reuse: ceil | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,775.0 | 745.0 | 2.38× faster |
| floor | 3 elements | 443.3 | 185.7 | 2.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: amax | 8 × 3, float64 | 2,640.0 | 1,105.0 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 550.0 | 230.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 7,200.0 | 3,000.0 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,400.0 | 1,000.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 30,400.0 | 12,650.0 | 2.40× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,430.0 | 595.0 | 2.40× faster |
| split | 1,024 elements | 8,341.5 | 3,469.5 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,300.0 | 540.0 | 2.41× faster |
| log2 | 3 elements | 843.0 | 350.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,950.0 | 3,300.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,550.0 | 2,300.0 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,550.0 | 2,300.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 32,600.0 | 13,500.0 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 24,900.0 | 10,300.0 | 2.42× faster |
| vector norm: ord=1, axis=0 | 512 elements | 4,770.0 | 1,970.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,850.0 | 2,000.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| copy | 1,024 elements | 1,036.0 | 426.0 | 2.43× faster |
| argmax | 1,024 elements | 1,500.5 | 616.5 | 2.43× faster |
| expand dims | 1,024 elements | 1,600.0 | 657.0 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| in-place bitwise and | 1,024 elements | 1,950.0 | 800.0 | 2.44× faster |
| transpose | 16 × 64 | 450.5 | 184.0 | 2.45× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,700.0 | 2,300.0 | 2.48× faster |
| sin | 3 elements | 423.1 | 170.7 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,200.0 | 2,500.0 | 2.48× faster |
| operator.floordiv | 3 elements | 559.9 | 225.0 | 2.49× faster |
| Output reuse: conjugate | 512 × 3, float64 | 1,120.0 | 450.0 | 2.49× faster |
| integer operator.power | 3 elements, int64 | 552.7 | 221.8 | 2.49× faster |
| squared length | 1,024 elements | 1,004.7 | 402.6 | 2.50× faster |
| integer minimum | 3 elements, int64 | 493.1 | 197.3 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,250.0 | 2,500.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| arccos | 3 elements | 436.6 | 174.6 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 32,900.0 | 13,150.0 | 2.50× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 468.0 | 187.0 | 2.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 3,735.0 | 1,490.0 | 2.51× faster |
| round.decimals | 3 elements | 3,151.0 | 1,256.5 | 2.51× faster |
| maximum | 3 elements | 511.7 | 203.9 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 2,350.0 | 2.51× faster |
| Output reuse: ptp | 8 × 3, float64 | 5,115.0 | 2,035.0 | 2.51× faster |
| around | 1,024 elements | 1,767.0 | 702.5 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| bitwise invert | 3 elements | 419.5 | 166.0 | 2.53× faster |
| split | 3 elements | 8,200.5 | 3,241.5 | 2.53× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,040.0 | 1,200.0 | 2.53× faster |
| Arguments: searchsorted right | 512 elements | 1,230.0 | 485.0 | 2.54× faster |
| isfinite | 3 elements | 592.5 | 233.5 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| positive | 1,024 elements | 958.7 | 376.9 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,200.0 | 2.55× faster |
| invert | 3 elements | 421.3 | 165.5 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 5,350.0 | 2,100.0 | 2.55× faster |
| vstack | 1,024 elements | 3,361.5 | 1,319.0 | 2.55× faster |
| integer operator.not equal | 3 elements, int64 | 539.4 | 211.4 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 9,200.0 | 3,600.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,150.0 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,400.0 | 2,500.0 | 2.56× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,535.7 | 14,258.5 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| bitwise not | 3 elements | 427.2 | 165.9 | 2.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 4,150.0 | 1,610.0 | 2.58× faster |
| integer operator.bitwise and | 3 elements, int64 | 566.3 | 219.4 | 2.58× faster |
| positive | 3 elements | 426.9 | 165.2 | 2.58× faster |
| tan | 3 elements | 442.2 | 171.0 | 2.59× faster |
| take | 1,024 elements | 4,907.5 | 1,897.5 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 5,050.0 | 1,950.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,900.0 | 3,050.0 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 985.5 | 380.1 | 2.59× faster |
| integer power | 3 elements, int64 | 1,060.1 | 408.7 | 2.59× faster |
| transpose | 1 × 3 | 450.5 | 173.5 | 2.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,910.0 | 1,120.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| squeeze | 1 × 16 × 64 | 440.5 | 169.0 | 2.61× faster |
| where | 1,024 elements | 2,552.0 | 976.1 | 2.61× faster |
| integer operator.add | 1,024 elements, int64 | 1,413.1 | 540.4 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.less equal | 3 elements, int64 | 561.6 | 214.7 | 2.62× faster |
| sqrt | 3 elements | 426.3 | 162.8 | 2.62× faster |
| nonzero | 3 elements | 654.0 | 249.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| logical not | 3 elements | 432.0 | 164.3 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 8,700.0 | 3,300.0 | 2.64× faster |
| operator.xor | 3 elements | 522.7 | 198.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 2,500.0 | 2.64× faster |
| nanmin | 1,024 elements, finite/NaN | 4,186.0 | 1,583.0 | 2.64× faster |
| integer subtract | 1,024 elements, int64 | 1,501.9 | 567.8 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 2,400.0 | 2.65× faster |
| sign | 3 elements | 444.4 | 167.9 | 2.65× faster |
| operator.divmod | 3 elements | 1,409.1 | 532.1 | 2.65× faster |
| shape | 3 elements | 257.0 | 97.0 | 2.65× faster |
| integer positive | 3 elements, int64 | 439.7 | 165.8 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 20,700.0 | 7,800.0 | 2.65× faster |
| shape | 1,024 elements | 257.5 | 97.0 | 2.65× faster |
| Output reuse: add | 8 × 3, float64 | 850.0 | 320.0 | 2.66× faster |
| Arguments: tobytes order | 8 × 3, float64 | 505.0 | 190.0 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 750.0 | 2.67× faster |
| integer operator.greater | 3 elements, int64 | 563.9 | 211.2 | 2.67× faster |
| Output reuse: subtract | 8 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| Output reuse: multiply | 8 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| Array protocol: iter | 1,024 int64 elements | 37,497.0 | 14,004.5 | 2.68× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,750.0 | 1,400.0 | 2.68× faster |
| integer absolute | 3 elements, int64 | 472.7 | 176.4 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,900.0 | 2,200.0 | 2.68× faster |
| diff | 1,024 elements | 3,010.0 | 1,122.0 | 2.68× faster |
| Output reuse: clip | 8 × 3, float64 | 2,310.0 | 860.0 | 2.69× faster |
| integer operator.greater equal | 3 elements, int64 | 533.6 | 198.1 | 2.69× faster |
| integer operator.less | 3 elements, int64 | 530.8 | 196.8 | 2.70× faster |
| Output reuse: divide | 8 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 9,200.0 | 3,400.0 | 2.71× faster |
| isneginf | 1,024 elements | 2,935.5 | 1,084.5 | 2.71× faster |
| integer abs | 3 elements, int64 | 442.5 | 163.2 | 2.71× faster |
| integer operator.equal | 3 elements, int64 | 535.4 | 197.3 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,584.1 | 583.3 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,950.0 | 4,400.0 | 2.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 33,600.0 | 12,350.0 | 2.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,400.0 | 2.73× faster |
| Output reuse: hypot | 8 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,200.0 | 5,200.0 | 2.73× faster |
| integer maximum | 3 elements, int64 | 489.7 | 179.2 | 2.73× faster |
| result type | 1,024 elements | 248.6 | 90.8 | 2.74× faster |
| cos | 3 elements | 449.2 | 163.9 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,200.0 | 800.0 | 2.75× faster |
| result type | 3 elements | 250.0 | 90.9 | 2.75× faster |
| 3D vector absolute value | pre-existing rows | 434.2 | 157.8 | 2.75× faster |
| operator.left shift | 3 elements | 543.8 | 197.4 | 2.75× faster |
| integer operator.add | 3 elements, int64 | 563.0 | 204.3 | 2.76× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,400.0 | 870.0 | 2.76× faster |
| operator.right shift | 3 elements | 547.7 | 198.5 | 2.76× faster |
| integer operator.bitwise or | 3 elements, int64 | 588.2 | 213.0 | 2.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,400.0 | 5,200.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,200.0 | 2,600.0 | 2.77× faster |
| flatnonzero | 1,024 elements | 5,630.0 | 2,029.5 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,800.0 | 2,450.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 30,350.0 | 10,900.0 | 2.78× faster |
| Output reuse: amin | 8 × 3, float64 | 2,855.0 | 1,025.0 | 2.79× faster |
| Output reuse: all | 8 × 3, float64 | 2,485.0 | 890.0 | 2.79× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| Array method: astype | 3 elements | 519.0 | 185.8 | 2.79× faster |
| integer negative | 3 elements, int64 | 472.4 | 168.6 | 2.80× faster |
| Output reuse: any | 8 × 3, float64 | 2,550.0 | 910.0 | 2.80× faster |
| iscomplex | 3 elements | 705.5 | 251.0 | 2.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,750.0 | 2,400.0 | 2.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,250.0 | 800.0 | 2.81× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,200.0 | 2.82× faster |
| random.rand | 3 elements | 730.5 | 258.5 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 10,200.0 | 3,600.0 | 2.83× faster |
| unique: return counts | 512 elements | 16,780.0 | 5,920.0 | 2.83× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,970.0 | 1,395.0 | 2.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,800.0 | 5,550.0 | 2.85× faster |
| integer operator.multiply | 3 elements, int64 | 585.1 | 205.5 | 2.85× faster |
| integer operator.subtract | 3 elements, int64 | 580.6 | 203.9 | 2.85× faster |
| absolute | 3 elements | 434.3 | 152.4 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,665.0 | 5,820.0 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,200.0 | 2.86× faster |
| Output reuse: stack | 512 × 3, float64 | 12,585.0 | 4,380.0 | 2.87× faster |
| diag | 32 elements | 1,795.5 | 624.0 | 2.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,050.0 | 2,100.0 | 2.88× faster |
| unravel index | 3 elements | 1,162.5 | 403.5 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 2,200.0 | 2.89× faster |
| diag | 3 elements | 1,456.5 | 504.0 | 2.89× faster |
| linspace: dtype=bool | 512 samples | 8,310.0 | 2,875.0 | 2.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,900.0 | 5,500.0 | 2.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,050.0 | 5,200.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,400.0 | 2,900.0 | 2.90× faster |
| Arguments: astype dtype | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 494.7 | 170.5 | 2.90× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 374,620.0 | 128,985.0 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,250.0 | 2,150.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,200.0 | 2.91× faster |
| negative | 3 elements | 450.3 | 154.6 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 19,250.0 | 6,600.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 2,400.0 | 2.92× faster |
| Output reuse: fmax | 8 × 3, float64 | 875.0 | 300.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| unique: return index, return counts, return inverse | 512 elements | 37,725.0 | 12,885.0 | 2.93× faster |
| vector norm: ord=0, axis=0 | 512 elements | 7,920.0 | 2,705.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,150.0 | 2,100.0 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: fmin | 8 × 3, float64 | 880.0 | 300.0 | 2.93× faster |
| reshape | 1,024 elements | 808.0 | 275.0 | 2.94× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,010.0 | 680.0 | 2.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,950.0 | 5,050.0 | 2.96× faster |
| 2D vector absolute value | pre-existing rows | 451.7 | 152.5 | 2.96× faster |
| count nonzero | 3 elements | 335.0 | 113.0 | 2.96× faster |
| Arguments: unique options | 512 elements | 39,080.0 | 13,165.0 | 2.97× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,425.0 | 480.0 | 2.97× faster |
| copy | 3 elements | 730.5 | 246.0 | 2.97× faster |
| abs | 3 elements | 452.9 | 152.4 | 2.97× faster |
| interp.unordered | 1,024 elements | 47,770.0 | 16,011.0 | 2.98× faster |
| integer operator.negative | 3 elements, int64 | 501.3 | 167.9 | 2.99× faster |
| distance | 1,024 elements | 3,230.1 | 1,081.7 | 2.99× faster |
| argmin | 1,024 elements | 1,433.5 | 478.5 | 3.00× faster |
| around.decimals | 3 elements | 4,090.5 | 1,364.5 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 700.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,540.0 | 1,180.0 | 3.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 870.0 | 290.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,950.0 | 5,300.0 | 3.01× faster |
| Array method: prod | 3 elements | 786.5 | 260.5 | 3.02× faster |
| mod | 3 elements | 1,077.8 | 356.9 | 3.02× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 3,040.0 | 1,005.0 | 3.02× faster |
| Arguments: index range | 512 × 3, float64 | 33,015.0 | 10,910.0 | 3.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,150.0 | 1,700.0 | 3.03× faster |
| frombuffer.offset | 1,024 elements | 632.0 | 208.5 | 3.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,950.0 | 2,950.0 | 3.03× faster |
| Arguments: fromiter count | 8 Python integers | 1,730.0 | 570.0 | 3.04× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 21,000.0 | 6,900.0 | 3.04× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| Output reuse: logical and | 512 × 3, float64 | 11,030.0 | 3,615.0 | 3.05× faster |
| linspace: retstep=True | 512 samples | 6,640.0 | 2,170.0 | 3.06× faster |
| Arguments: index range | 8 × 3, float64 | 2,850.0 | 930.0 | 3.06× faster |
| Output reuse: minimum | 8 × 3, float64 | 890.0 | 290.0 | 3.07× faster |
| integer operator.positive | 1,024 elements, int64 | 1,230.9 | 401.0 | 3.07× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 1,290.0 | 420.0 | 3.07× faster |
| column stack | 3 elements | 2,281.5 | 742.0 | 3.07× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| Arguments: bincount weights | 8 elements | 1,325.0 | 430.0 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,850.0 | 600.0 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| vstack | 3 elements | 2,597.0 | 840.0 | 3.09× faster |
| Output reuse: greater | 8 × 3, float64 | 835.0 | 270.0 | 3.09× faster |
| frombuffer.offset | 3 elements | 641.5 | 206.5 | 3.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| integer operator.invert | 3 elements, int64 | 523.5 | 167.9 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,900.0 | 5,400.0 | 3.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| reshape | 3 elements | 813.5 | 259.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, contiguous | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: greater equal | 8 × 3, float64 | 820.0 | 260.0 | 3.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,660.0 | 525.0 | 3.16× faster |
| Output reuse: copysign | 512 × 3, float64 | 8,610.0 | 2,720.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,907.1 | 602.1 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,650.0 | 5,250.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 15,700.0 | 4,950.0 | 3.17× faster |
| integer operator.absolute | 3 elements, int64 | 510.3 | 160.7 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,850.0 | 5,300.0 | 3.18× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| isposinf | 1,024 elements | 3,666.5 | 1,149.0 | 3.19× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,113.1 | 348.6 | 3.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,150.0 | 5,050.0 | 3.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,150.0 | 4,700.0 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,150.0 | 5,000.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,800.0 | 5,200.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| Output reuse: not equal | 8 × 3, float64 | 875.0 | 270.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,300.0 | 4,700.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,700.0 | 4,200.0 | 3.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 950.0 | 3.26× faster |
| Output reuse: equal | 8 × 3, float64 | 885.0 | 270.0 | 3.28× faster |
| linspace: dtype=int64 | 512 samples | 9,805.0 | 2,990.0 | 3.28× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 4,100.0 | 1,250.0 | 3.28× faster |
| cumsum | 1,024 elements | 4,644.5 | 1,416.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 17,400.0 | 5,300.0 | 3.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 2,250.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 1,900.0 | 3.29× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 780.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,200.0 | 4,300.0 | 3.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,015.0 | 610.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| bool | scalar 1,024 | 313.0 | 94.5 | 3.31× faster |
| broadcast arrays | 3 elements | 1,415.0 | 427.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| broadcast arrays | 1,024 elements | 1,423.0 | 429.0 | 3.32× faster |
| fliplr | 3 elements | 437.5 | 131.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 600.0 | 3.33× faster |
| linspace: endpoint=False | 512 samples | 5,820.0 | 1,745.0 | 3.34× faster |
| bool | scalar 3 | 317.0 | 95.0 | 3.34× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,670.0 | 500.0 | 3.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 15,700.0 | 4,700.0 | 3.34× faster |
| fliplr | 1,024 elements | 439.5 | 131.5 | 3.34× faster |
| diff | 3 elements | 2,114.0 | 632.5 | 3.34× faster |
| Output reuse: less | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| full | 1,024 elements | 1,232.0 | 368.0 | 3.35× faster |
| integer positive | 1,024 elements, int64 | 1,122.9 | 335.1 | 3.35× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 392.0 | 116.5 | 3.36× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,645.0 | 1,380.0 | 3.37× faster |
| 3D vector unary plus | pre-existing rows | 514.8 | 152.8 | 3.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 15,500.0 | 4,600.0 | 3.37× faster |
| identity | 32 × 32 | 2,370.5 | 703.0 | 3.37× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 810.0 | 240.0 | 3.38× faster |
| sort | 3 elements, non-monotonic | 1,140.0 | 337.5 | 3.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 900.0 | 3.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 900.0 | 3.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,600.0 | 4,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 14,300.0 | 4,200.0 | 3.40× faster |
| eye | 2 × 2 | 1,569.5 | 460.5 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,050.0 | 600.0 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,190.0 | 1,510.0 | 3.44× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,495.0 | 725.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,400.0 | 3,600.0 | 3.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 8,265.0 | 2,390.0 | 3.46× faster |
| round | 1,024 elements | 1,816.9 | 524.3 | 3.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 865.9 | 249.7 | 3.47× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,670.0 | 2,205.0 | 3.48× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,005.0 | 860.0 | 3.49× faster |
| iscomplex | 1,024 elements | 1,140.5 | 326.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,111.9 | 317.8 | 3.50× faster |
| divmod | 3 elements | 1,322.4 | 377.9 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 2,105.0 | 600.0 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,076.3 | 306.7 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,350.0 | 3,800.0 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,104.9 | 314.2 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,100.0 | 4,850.0 | 3.53× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,080.1 | 305.6 | 3.53× faster |
| Array method: sum | 1,024 elements | 1,112.8 | 314.0 | 3.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,405.0 | 960.0 | 3.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 2,040.0 | 575.0 | 3.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,500.0 | 4,650.0 | 3.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,550.0 | 1,000.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 15,238.5 | 4,292.0 | 3.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| array equiv | 3 elements | 2,110.5 | 592.0 | 3.57× faster |
| 2D vector negation | pre-existing rows | 498.6 | 139.8 | 3.57× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,146.5 | 321.2 | 3.57× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,123.3 | 313.4 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 2,200.0 | 3.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 15,850.0 | 4,400.0 | 3.60× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,380.0 | 660.0 | 3.61× faster |
| Output reuse: sum | 512 × 3, float64 | 10,085.0 | 2,795.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,156.1 | 320.3 | 3.61× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| clip | 1,024 elements | 3,198.9 | 885.6 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,200.0 | 4,200.0 | 3.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 5,800.0 | 1,600.0 | 3.62× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,154.3 | 318.1 | 3.63× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 868.5 | 239.3 | 3.63× faster |
| moveaxis | 16 × 64 | 2,749.0 | 756.5 | 3.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,000.0 | 2,200.0 | 3.64× faster |
| flatnonzero | 3 elements | 1,217.0 | 334.0 | 3.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 80,750.0 | 22,060.0 | 3.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,920.0 | 1,070.0 | 3.66× faster |
| linspace: dtype=float64 | 512 samples | 14,950.0 | 4,080.0 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,156.1 | 315.3 | 3.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 8,450.0 | 2,300.0 | 3.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 950.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,900.0 | 3,500.0 | 3.69× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,030.0 | 550.0 | 3.69× faster |
| isclose | 1,024 elements | 22,782.5 | 6,161.5 | 3.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,400.0 | 4,700.0 | 3.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,550.0 | 2,300.0 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,110.5 | 298.6 | 3.72× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,450.0 | 2,000.0 | 3.73× faster |
| moveaxis | 1 × 3 | 2,798.5 | 751.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,143.9 | 306.1 | 3.74× faster |
| array equal | 3 elements | 1,832.5 | 490.0 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 667.3 | 178.4 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 1,950.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,095.5 | 291.8 | 3.75× faster |
| ravel multi index | 3 elements | 1,241.0 | 330.5 | 3.75× faster |
| trace | 32 × 32 | 1,339.5 | 356.0 | 3.76× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,790.0 | 475.0 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,134.1 | 300.8 | 3.77× faster |
| int64 | scalar 1,024 | 356.5 | 94.5 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,300.0 | 2,200.0 | 3.77× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,115.0 | 560.0 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 858.5 | 227.3 | 3.78× faster |
| Output reuse: take | 512 × 3, float64 | 6,875.0 | 1,820.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,380.0 | 630.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,700.0 | 2,300.0 | 3.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 1,700.0 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,190.7 | 313.7 | 3.80× faster |
| stack | 1,024 elements | 4,506.5 | 1,186.1 | 3.80× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 890.7 | 234.4 | 3.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,600.0 | 2,000.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 2,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 3D vector subtraction | existing row, tuple as right operand | 926.0 | 243.5 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| outer | 1,024 elements | 19,223.0 | 5,035.5 | 3.82× faster |
| 3D vector addition | existing row, tuple as right operand | 896.6 | 234.7 | 3.82× faster |
| Output reuse: conjugate | 8 × 3, float64 | 880.0 | 230.0 | 3.83× faster |
| intp | scalar 1,024 | 356.0 | 93.0 | 3.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: fmax | 512 × 3, float64 | 3,190.0 | 830.0 | 3.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,700.0 | 2,000.0 | 3.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 3,120.0 | 810.0 | 3.85× faster |
| full like | 1,024 elements | 1,791.5 | 465.0 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,550.0 | 1,700.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 2,050.0 | 3.85× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,720.0 | 965.0 | 3.85× faster |
| Output reuse: positive | 512 × 3, float64 | 1,390.0 | 360.0 | 3.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,140.0 | 1,070.0 | 3.87× faster |
| Arguments: diff order axis | 512 × 3, float64 | 13,010.0 | 3,360.0 | 3.87× faster |
| repeat | 3 elements | 1,115.5 | 288.0 | 3.87× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 868.0 | 223.7 | 3.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| rollaxis | 1 × 3 | 821.0 | 211.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,800.0 | 2,000.0 | 3.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,200.0 | 2,100.0 | 3.90× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,905.0 | 1,000.0 | 3.91× faster |
| 2D vector addition | existing row, tuple as right operand | 864.7 | 221.3 | 3.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,650.0 | 3.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,160.0 | 1,320.0 | 3.91× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 80,745.0 | 20,645.0 | 3.91× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,365.0 | 3,915.0 | 3.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,158.6 | 294.1 | 3.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| intp | scalar 3 | 375.5 | 95.0 | 3.95× faster |
| allclose | 1,024 elements | 24,528.5 | 6,205.0 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,700.0 | 2,200.0 | 3.95× faster |
| Output reuse: stack | 8 × 3, float64 | 3,640.0 | 920.0 | 3.96× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,235.0 | 1,070.0 | 3.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,700.0 | 2,700.0 | 3.96× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,255.0 | 1,830.0 | 3.96× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 9,165.0 | 2,310.0 | 3.97× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,605.0 | 1,410.0 | 3.98× faster |
| int64 | scalar 3 | 368.5 | 92.5 | 3.98× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 2,235.0 | 560.0 | 3.99× faster |
| take | 3 elements | 1,137.5 | 284.5 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 850.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 850.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 3,200.0 | 800.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| hstack | 1,024 elements | 2,760.0 | 689.3 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| rollaxis | 16 × 64 | 830.0 | 204.5 | 4.06× faster |
| full like | 3 elements | 1,224.0 | 301.5 | 4.06× faster |
| Arguments: searchsorted right | 8 elements | 1,340.0 | 330.0 | 4.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,250.0 | 800.0 | 4.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,850.0 | 5,600.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 871.6 | 212.4 | 4.10× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,360.0 | 575.0 | 4.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,700.0 | 900.0 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,700.0 | 900.0 | 4.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| full | 3 elements | 871.0 | 211.0 | 4.13× faster |
| Array method: min | 3 elements | 792.0 | 191.8 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 884.6 | 213.1 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 867.9 | 208.8 | 4.16× faster |
| Array method: max | 3 elements | 778.3 | 187.2 | 4.16× faster |
| 3D vector addition | existing row, tuple as left operand | 889.0 | 213.6 | 4.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 864.6 | 207.6 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,750.0 | 900.0 | 4.17× faster |
| 2D vector unary plus | pre-existing rows | 624.7 | 149.6 | 4.18× faster |
| 2D vector addition | existing row, tuple as left operand | 872.3 | 208.8 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,400.0 | 2,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 2,400.0 | 4.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| stack | 3 elements | 2,913.7 | 689.3 | 4.23× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 920.5 | 217.7 | 4.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 28,000.0 | 6,600.0 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 897.9 | 211.1 | 4.25× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,660.0 | 2,505.0 | 4.26× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,500.0 | 1,290.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 12,600.0 | 2,950.0 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| expand dims | 3 elements | 1,599.0 | 373.0 | 4.29× faster |
| Arguments: take clip | 512 × 3, float64 | 7,955.0 | 1,850.0 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 800.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,350.0 | 1,700.0 | 4.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 750.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| in-place bitwise and | 3 elements | 1,300.0 | 300.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,250.0 | 1,900.0 | 4.34× faster |
| zeros like: dtype=bool | 512 elements | 1,520.0 | 350.0 | 4.34× faster |
| Array method: any | 3 elements | 1,608.5 | 370.0 | 4.35× faster |
| fabs | 1,024 elements | 2,825.0 | 649.0 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| trace | 1 × 3 | 1,391.0 | 319.5 | 4.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| identity | 2 × 2 | 2,217.0 | 506.5 | 4.38× faster |
| vecdot | 3 elements | 875.0 | 199.5 | 4.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 1,800.0 | 4.39× faster |
| Output reuse: var | 512 × 3, float64 | 31,605.0 | 7,165.0 | 4.41× faster |
| ones | 1,024 elements | 1,459.2 | 330.4 | 4.42× faster |
| ix  | 1,024 elements | 2,544.1 | 574.9 | 4.43× faster |
| cross | 1,024 × 3 | 31,689.5 | 7,157.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 2,195.0 | 495.0 | 4.43× faster |
| Array protocol: contains | 1,024 int64 elements | 2,722.0 | 613.2 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 11,135.0 | 2,500.0 | 4.45× faster |
| broadcast to | 1,024 elements | 2,699.0 | 605.5 | 4.46× faster |
| amin | 1,024 elements | 2,002.4 | 448.1 | 4.47× faster |
| zeros like: dtype=float | 512 elements | 1,660.0 | 370.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 800.0 | 4.50× faster |
| interp.unordered | 3 elements | 1,129.5 | 251.0 | 4.50× faster |
| broadcast to | 3 elements | 2,778.0 | 617.0 | 4.50× faster |
| ones like | 3 elements | 1,431.5 | 317.0 | 4.52× faster |
| zeros like: dtype=float | 8 elements | 1,400.0 | 310.0 | 4.52× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,410.0 | 1,860.0 | 4.52× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,150.0 | 1,800.0 | 4.53× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 31,740.0 | 6,995.0 | 4.54× faster |
| Output reuse: round | 8 × 3, float64 | 2,315.0 | 510.0 | 4.54× faster |
| interp | 3 elements | 1,136.0 | 250.0 | 4.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,200.0 | 1,800.0 | 4.56× faster |
| degrees | 1,024 elements | 2,266.7 | 495.3 | 4.58× faster |
| rad2deg | 1,024 elements | 2,356.5 | 514.3 | 4.58× faster |
| Output reuse: sum | 8 × 3, float64 | 2,475.0 | 540.0 | 4.58× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,430.0 | 960.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| Arguments: var dtype | 512 × 3, float64 | 34,700.0 | 7,505.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,355.0 | 715.0 | 4.69× faster |
| where | 3 elements | 1,069.9 | 227.7 | 4.70× faster |
| Arguments: std correction | 512 × 3, float64 | 32,480.0 | 6,865.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,650.0 | 555.0 | 4.77× faster |
| zeros like: dtype=int | 512 elements | 1,650.0 | 345.0 | 4.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 3,350.0 | 700.0 | 4.79× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 250.0 | 4.80× faster |
| in-place right shift | 3 elements | 1,200.0 | 250.0 | 4.80× faster |
| integer divide | 3 elements, int64 | 1,330.1 | 277.1 | 4.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,590.0 | 745.0 | 4.82× faster |
| Arguments: var correction | 512 × 3, float64 | 33,750.0 | 7,000.0 | 4.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 30,950.0 | 6,400.0 | 4.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,920.0 | 810.0 | 4.84× faster |
| deg2rad | 1,024 elements | 2,295.6 | 474.2 | 4.84× faster |
| integer true divide | 3 elements, int64 | 1,299.5 | 267.8 | 4.85× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,205.0 | 865.0 | 4.86× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,785.0 | 775.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 1,400.0 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,950.0 | 600.0 | 4.92× faster |
| integer operator.matmul | 3 elements, int64 | 1,048.1 | 212.4 | 4.93× faster |
| Arguments: std dtype | 512 × 3, float64 | 34,565.0 | 6,985.0 | 4.95× faster |
| mean function: out | 512 × 4 × 3, float64 | 67,020.0 | 13,490.0 | 4.97× faster |
| integer operator.true divide | 3 elements, int64 | 1,243.7 | 249.5 | 4.98× faster |
| amax | 1,024 elements | 2,075.6 | 415.6 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| conjugate | 1,024 elements | 2,361.0 | 471.0 | 5.01× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,720.0 | 1,340.0 | 5.01× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 13,515.0 | 2,690.0 | 5.02× faster |
| zeros like: dtype=bool | 8 elements | 1,560.0 | 310.0 | 5.03× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,155.0 | 1,620.0 | 5.03× faster |
| Output reuse: std | 512 × 3, float64 | 35,645.0 | 7,045.0 | 5.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,550.0 | 700.0 | 5.07× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,310.0 | 650.0 | 5.09× faster |
| searchsorted | 3 elements | 1,169.0 | 229.5 | 5.09× faster |
| array | 1,024 elements | 40,988.5 | 8,043.7 | 5.10× faster |
| Output reuse: mean | 512 × 3, float64 | 15,200.0 | 2,960.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,910.0 | 760.0 | 5.14× faster |
| ones like | 1,024 elements | 1,912.5 | 371.5 | 5.15× faster |
| radians | 1,024 elements | 2,377.0 | 460.2 | 5.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 35,235.0 | 6,805.0 | 5.18× faster |
| Array protocol: repr | 1,024 int64 elements | 37,221.4 | 7,157.4 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,700.0 | 900.0 | 5.22× faster |
| Array method: mean | 1,024 elements | 3,213.5 | 615.0 | 5.23× faster |
| Arguments: unique equal nan | 512 elements | 15,680.0 | 3,000.0 | 5.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,950.0 | 945.0 | 5.24× faster |
| matmul | 3 elements | 1,109.0 | 211.4 | 5.25× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,260.0 | 240.0 | 5.25× faster |
| Output reuse: radians | 512 × 3, float64 | 3,400.0 | 645.0 | 5.27× faster |
| zeros like: dtype=int | 8 elements | 1,530.0 | 290.0 | 5.28× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 65,905.0 | 12,430.0 | 5.30× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,390.0 | 12,330.0 | 5.30× faster |
| ix  | 3 elements | 3,000.5 | 555.7 | 5.40× faster |
| mean method: out | 512 × 4 × 3, float64 | 66,480.0 | 12,305.0 | 5.40× faster |
| broadcast shapes | 1,024 elements | 1,697.0 | 314.0 | 5.40× faster |
| Output reuse: copysign | 8 × 3, float64 | 1,600.0 | 295.0 | 5.42× faster |
| argmin | 3 elements | 1,142.5 | 210.5 | 5.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| std | 1,024 elements | 13,640.0 | 2,511.5 | 5.43× faster |
| meshgrid | two 3-element vectors | 13,026.5 | 2,387.5 | 5.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,130.0 | 940.0 | 5.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 9,050.0 | 1,650.0 | 5.48× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 4,120.0 | 750.0 | 5.49× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,285.0 | 960.0 | 5.51× faster |
| all | 1,024 elements | 4,237.0 | 768.4 | 5.51× faster |
| ravel multi index | 1,024 elements | 8,101.0 | 1,463.0 | 5.54× faster |
| repeat | 1,024 elements | 7,874.5 | 1,420.5 | 5.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 21,450.0 | 3,850.0 | 5.57× faster |
| argsort | 3 elements, non-monotonic | 1,406.0 | 252.0 | 5.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 5,080.0 | 910.0 | 5.58× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 73,790.0 | 13,170.0 | 5.60× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 67,125.0 | 11,915.0 | 5.63× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,200.0 | 2,520.0 | 5.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 5,300.0 | 930.0 | 5.70× faster |
| argmax | 3 elements | 1,179.0 | 205.5 | 5.74× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,120.0 | 1,415.0 | 5.74× faster |
| tile | 1,024 elements | 3,639.5 | 634.0 | 5.74× faster |
| ptp | 1,024 elements | 7,558.0 | 1,306.0 | 5.79× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,550.0 | 955.0 | 5.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 9,300.0 | 1,600.0 | 5.81× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,490.0 | 600.0 | 5.82× faster |
| zeros like | 1,024 elements | 1,766.7 | 303.5 | 5.82× faster |
| argwhere | 1,024 elements | 8,633.3 | 1,482.0 | 5.83× faster |
| sum | 1,024 elements | 1,987.1 | 340.9 | 5.83× faster |
| unique: axis=0, return counts | 512 × 2 | 261,000.0 | 44,615.0 | 5.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,395.0 | 10,825.0 | 5.86× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 74,380.0 | 12,690.0 | 5.86× faster |
| 2D vector cross product | pre-existing rows | 529.7 | 90.3 | 5.87× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 8,190.0 | 1,390.0 | 5.89× faster |
| around | 3 elements | 1,258.0 | 212.0 | 5.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 5,350.0 | 900.0 | 5.94× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,800.0 | 800.0 | 6.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 3,845.0 | 640.0 | 6.01× faster |
| unique: axis=0, return index | 512 × 2 | 272,235.0 | 45,255.0 | 6.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,705.0 | 10,230.0 | 6.03× faster |
| indices | 2 × 2 | 2,832.5 | 465.5 | 6.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,680.0 | 930.0 | 6.11× faster |
| Array method: sum | 3 elements | 798.9 | 130.3 | 6.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,030.0 | 9,890.0 | 6.17× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,355.0 | 860.0 | 6.23× faster |
| diagflat | 32 elements | 5,508.0 | 864.0 | 6.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 8,385.0 | 1,310.0 | 6.40× faster |
| operator.matmul | 3 elements | 1,016.5 | 156.5 | 6.50× faster |
| in-place bitwise xor | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 302,885.0 | 46,515.0 | 6.51× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 66,995.0 | 10,190.0 | 6.57× faster |
| Array method: mean | 3 elements | 2,614.5 | 395.0 | 6.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,740.0 | 9,930.0 | 6.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,900.0 | 2,700.0 | 6.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,000.0 | 9,830.0 | 6.71× faster |
| Output reuse: nanmin | 512 × 3, float64 | 22,735.0 | 3,380.0 | 6.73× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,790.0 | 860.0 | 6.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,950.0 | 2,500.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,750.0 | 700.0 | 6.79× faster |
| outer | 3 elements | 2,549.0 | 374.0 | 6.82× faster |
| linspace: dtype=int64 | 8 samples | 7,185.0 | 1,045.0 | 6.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,395.0 | 3,255.0 | 6.88× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,145.0 | 880.0 | 6.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 5,220.0 | 740.0 | 7.05× faster |
| random.uniform | 3 elements | 2,124.5 | 301.0 | 7.06× faster |
| hstack | 3 elements | 1,943.2 | 274.7 | 7.07× faster |
| sum function: out | 512 × 4 × 3, float64 | 63,015.0 | 8,870.0 | 7.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,650.0 | 1,900.0 | 7.18× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,445.0 | 340.0 | 7.19× faster |
| 3D vector negation | pre-existing rows | 1,023.3 | 141.6 | 7.23× faster |
| broadcast shapes | 3 elements | 2,296.0 | 314.5 | 7.30× faster |
| nansum | 1,024 elements, finite/NaN | 11,839.0 | 1,613.0 | 7.34× faster |
| ones | 3 elements | 1,113.9 | 151.4 | 7.36× faster |
| inner | 3 elements | 1,019.0 | 138.0 | 7.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 900.0 | 7.39× faster |
| Arguments: interp period | 8 elements | 15,565.0 | 2,100.0 | 7.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,930.0 | 260.0 | 7.42× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,650.0 | 355.0 | 7.46× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 15,025.0 | 2,000.0 | 7.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 4,060.0 | 540.0 | 7.52× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,320.0 | 9,870.0 | 7.53× faster |
| unique: return index | 8 elements | 6,195.0 | 820.0 | 7.55× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,000.0 | 260.0 | 7.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,105.0 | 790.0 | 7.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,270.0 | 810.0 | 7.74× faster |
| linalg.norm | 3 elements | 1,661.4 | 212.0 | 7.84× faster |
| cumsum | 3 elements | 1,802.5 | 229.5 | 7.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 4,065.0 | 510.0 | 7.97× faster |
| isneginf | 3 elements | 1,610.5 | 202.0 | 7.97× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 62,065.0 | 7,715.0 | 8.04× faster |
| round | 3 elements | 1,339.2 | 165.6 | 8.09× faster |
| Array method: any | 1,024 elements | 2,979.0 | 366.5 | 8.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,775.0 | 7,560.0 | 8.17× faster |
| interp.periodic | 3 elements | 12,031.0 | 1,461.5 | 8.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 8,550.0 | 1,000.0 | 8.55× faster |
| zeros like | 3 elements | 1,321.3 | 153.4 | 8.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,415.0 | 280.0 | 8.62× faster |
| diagflat | 3 elements | 5,032.0 | 581.5 | 8.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,905.0 | 560.0 | 8.76× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,945.0 | 220.0 | 8.84× faster |
| coplanar | 1,024 points | 1,690,575.5 | 190,737.5 | 8.86× faster |
| tile | 3 elements | 2,915.0 | 327.0 | 8.91× faster |
| mean | 1,024 elements | 3,869.5 | 431.5 | 8.97× faster |
| 2D vector dot product | pre-existing rows | 802.9 | 88.4 | 9.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 800.0 | 9.19× faster |
| 3D vector dot product | pre-existing rows | 797.5 | 86.7 | 9.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 3,510.0 | 380.0 | 9.24× faster |
| dot | 3 elements | 818.2 | 87.9 | 9.31× faster |
| linspace: dtype=bool | 8 samples | 7,070.0 | 755.0 | 9.36× faster |
| roll | 1,024 elements | 9,026.5 | 963.0 | 9.37× faster |
| ptp | 3 elements | 2,557.0 | 272.5 | 9.38× faster |
| Array method: all | 3 elements | 1,749.9 | 184.1 | 9.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,120.0 | 220.0 | 9.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,450.0 | 1,600.0 | 9.66× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 62,395.0 | 6,435.0 | 9.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 19,400.0 | 2,000.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,600.0 | 1,600.0 | 9.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,500.0 | 2,000.0 | 9.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,500.0 | 2,000.0 | 9.75× faster |
| linspace: endpoint=False | 8 samples | 4,935.0 | 505.0 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,700.0 | 1,700.0 | 9.82× faster |
| prod | 3 elements | 1,474.5 | 149.5 | 9.86× faster |
| clip | 3 elements | 2,826.9 | 283.6 | 9.97× faster |
| linspace: retstep=True | 8 samples | 5,975.0 | 590.0 | 10.13× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 8,500.0 | 830.0 | 10.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 600.0 | 10.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 19,730.0 | 1,900.0 | 10.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 24,965.0 | 2,365.0 | 10.56× faster |
| nansum | 3 elements, finite/NaN | 4,603.0 | 434.0 | 10.61× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,920.0 | 460.0 | 10.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 21,400.0 | 2,000.0 | 10.70× faster |
| isposinf | 3 elements | 2,173.5 | 201.5 | 10.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 25,825.0 | 2,380.0 | 10.85× faster |
| linspace: dtype=float64 | 8 samples | 8,420.0 | 760.0 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,700.0 | 1,500.0 | 11.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 25,280.0 | 2,260.0 | 11.19× faster |
| cumprod | 3 elements | 1,893.6 | 169.2 | 11.19× faster |
| any | 3 elements | 2,483.0 | 219.0 | 11.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,950.0 | 260.0 | 11.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 13,715.0 | 1,200.0 | 11.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,300.0 | 1,400.0 | 11.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 16,300.0 | 1,400.0 | 11.64× faster |
| mean | 3 elements | 2,954.5 | 252.5 | 11.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,500.0 | 1,400.0 | 11.79× faster |
| 3D vector squared length | pre-existing rows | 891.0 | 75.4 | 11.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 119,950.0 | 10,050.0 | 11.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 18,050.0 | 1,500.0 | 12.03× faster |
| squared length | 3 elements | 941.0 | 77.8 | 12.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 9,700.0 | 800.0 | 12.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,400.0 | 360.0 | 12.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 1,200.0 | 12.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,850.0 | 1,200.0 | 12.37× faster |
| unravel index | 1,024 elements | 17,452.5 | 1,399.5 | 12.47× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,625.0 | 370.0 | 12.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 4,520.0 | 360.0 | 12.56× faster |
| 2D vector squared length | pre-existing rows | 945.0 | 74.4 | 12.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 18,115.0 | 1,400.0 | 12.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,550.0 | 1,200.0 | 13.79× faster |
| amin | 3 elements | 1,583.0 | 111.8 | 14.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,600.0 | 1,100.0 | 14.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,650.0 | 1,100.0 | 14.23× faster |
| amax | 3 elements | 1,589.0 | 111.1 | 14.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,850.0 | 1,100.0 | 14.41× faster |
| 3D vector length (norm) | pre-existing rows | 1,483.5 | 102.9 | 14.42× faster |
| determinant | 3 × 3 | 3,507.4 | 240.3 | 14.60× faster |
| sum | 3 elements | 2,131.5 | 144.7 | 14.73× faster |
| squared distance | 3 elements | 1,531.4 | 98.3 | 15.58× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,760.0 | 240.0 | 15.67× faster |
| random.randint | 3 elements | 5,594.5 | 356.5 | 15.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 1,000.0 | 15.70× faster |
| 3D vector squared distance | pre-existing rows | 1,496.7 | 94.9 | 15.77× faster |
| 2D vector squared distance | pre-existing rows | 1,486.6 | 94.2 | 15.78× faster |
| Arguments: unique equal nan | 8 elements | 12,455.0 | 785.0 | 15.87× faster |
| 2D vector length (norm) | pre-existing rows | 1,563.3 | 97.8 | 15.98× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,400.0 | 900.0 | 16.00× faster |
| 3D vector distance | pre-existing rows | 2,446.6 | 151.3 | 16.17× faster |
| 2D vector distance | pre-existing rows | 2,414.8 | 148.5 | 16.26× faster |
| distance | 3 elements | 2,514.7 | 152.1 | 16.53× faster |
| any | 1,024 elements | 3,684.5 | 220.0 | 16.75× faster |
| Output reuse: std | 8 × 3, float64 | 13,480.0 | 800.0 | 16.85× faster |
| Output reuse: var | 8 × 3, float64 | 13,735.0 | 810.0 | 16.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,080.0 | 240.0 | 17.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,300.0 | 1,000.0 | 17.30× faster |
| unique: return counts | 8 elements | 12,640.0 | 725.0 | 17.43× faster |
| normalize | 3 elements | 2,745.8 | 155.7 | 17.64× faster |
| argwhere | 3 elements | 3,203.0 | 180.5 | 17.75× faster |
| 2D vector normalization | pre-existing rows | 2,644.8 | 148.5 | 17.81× faster |
| nanmin | 3 elements, finite/NaN | 3,124.5 | 175.0 | 17.85× faster |
| 3D vector normalization | pre-existing rows | 2,661.4 | 148.6 | 17.91× faster |
| unique with inverse indices | 8 elements, int64, reversed | 16,150.0 | 900.0 | 17.94× faster |
| Output reuse: mean | 8 × 3, float64 | 6,350.0 | 350.0 | 18.14× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,525.0 | 1,175.0 | 18.32× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,100.0 | 700.0 | 18.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 7,010.0 | 360.0 | 19.47× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,600.0 | 900.0 | 19.56× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,750.0 | 900.0 | 19.72× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,510.0 | 630.0 | 19.86× faster |
| all | 3 elements | 2,464.0 | 123.8 | 19.90× faster |
| linalg.det | 3 × 3 | 4,525.1 | 224.8 | 20.13× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,660.0 | 280.0 | 20.21× faster |
| linspace | 3 elements | 6,070.9 | 298.4 | 20.34× faster |
| roll | 3 elements | 9,303.0 | 449.5 | 20.70× faster |
| Arguments: var correction | 8 × 3, float64 | 12,325.0 | 595.0 | 20.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,550.0 | 700.0 | 20.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,650.0 | 700.0 | 20.93× faster |
| Arguments: std correction | 8 × 3, float64 | 13,670.0 | 600.0 | 22.78× faster |
| nanmax | 3 elements, finite/NaN | 4,132.5 | 179.5 | 23.02× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,370.0 | 580.0 | 23.05× faster |
| Arguments: var dtype | 8 × 3, float64 | 13,220.0 | 560.0 | 23.61× faster |
| Arguments: std ddof | 8 × 3, float64 | 14,560.0 | 585.0 | 24.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 15,050.0 | 600.0 | 25.08× faster |
| Array protocol: contains | 3 int64 elements | 1,909.0 | 72.5 | 26.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 6,110.0 | 230.0 | 26.57× faster |
| unique | 3 elements | 9,100.0 | 328.2 | 27.73× faster |
| isclose | 3 elements | 17,293.0 | 502.0 | 34.45× faster |
| unique: axis=0, return index | 8 × 2 | 38,460.0 | 1,110.0 | 34.65× faster |
| Arguments: unique options | 8 elements | 40,895.0 | 1,180.0 | 34.66× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 53,425.0 | 1,455.0 | 36.72× faster |
| unique: axis=0, return counts | 8 × 2 | 47,250.0 | 1,280.0 | 36.91× faster |
| std | 3 elements | 13,912.0 | 354.0 | 39.30× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 59,050.0 | 1,450.0 | 40.72× faster |
| coplanar | 4 points | 26,022.0 | 511.5 | 50.87× faster |
| allclose | 3 elements | 20,869.0 | 294.5 | 70.86× faster |
| 3D vector cross product | pre-existing rows | 19,905.0 | 168.1 | 118.41× faster |
| cross | 3 elements | 22,465.0 | 163.2 | 137.65× faster |
| Array protocol: repr | 3 int64 elements | 24,421.0 | 116.1 | 210.34× faster |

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
