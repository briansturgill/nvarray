# nvarray full benchmark (amd64, windows)

**2026-12-15 18:24 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1966/1997**
Median nvarray vs NumPy: **2.61× faster** · Average nvarray vs NumPy: **4.99× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,590.0 | 2,025.0 | 1.27× slower |
| divmod **NumPy wins** | 1,024 elements | 16,322.0 | 19,136.0 | 1.17× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 4,700.0 | 1.15× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 5,000.0 | 1.09× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 10,395.0 | 11,180.0 | 1.08× slower |
| log10 **NumPy wins** | 1,024 elements | 6,432.0 | 6,886.0 | 1.07× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,700.0 | 15,700.0 | 1.07× slower |
| Array method: tolist **NumPy wins** | 1,024 elements | 19,975.0 | 21,249.0 | 1.06× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 14,600.0 | 15,310.0 | 1.05× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,300.0 | 10,800.0 | 1.05× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,700.0 | 11,200.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,900.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 39,225.0 | 40,760.0 | 1.04× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 6,815.0 | 7,055.0 | 1.04× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 8,905.0 | 9,185.0 | 1.03× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,900.0 | 20,400.0 | 1.03× slower |
| power **NumPy wins** | 1,024 elements | 19,739.5 | 20,145.0 | 1.02× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 13,895.0 | 14,175.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 104.0 | 106.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 103.0 | 104.5 | 1.01× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 18,095.0 | 18,330.0 | 1.01× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 12,795.0 | 12,950.0 | 1.01× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 860.0 | 870.0 | 1.01× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 4,400.0 | 4,450.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 104.0 | 105.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 70.1 | 70.7 | 1.01× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 17,595.0 | 17,720.0 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,400.0 | 22,500.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 69.1 | 69.4 | 1.00× slower |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 4,400.0 | same speed |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 5,200.0 | same speed |
| Array method: tobytes | 1,024 elements | 270.9 | 270.8 | 1.00× faster |
| Output reuse: equal | 512 × 3, float64 | 1,095.0 | 1,090.0 | 1.00× faster |
| ascontiguousarray | 3 elements | 103.5 | 103.0 | 1.00× faster |
| Output reuse: divmod | 512 × 3, float64 | 30,385.0 | 30,230.0 | 1.01× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,070.0 | 1,060.0 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,500.0 | 10,400.0 | 1.01× faster |
| not equal | 1,024 elements | 773.7 | 766.1 | 1.01× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 26,710.0 | 26,410.0 | 1.01× faster |
| Array method: tobytes | 3 elements | 112.7 | 111.4 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 15,200.0 | 15,000.0 | 1.01× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 104,155.0 | 102,720.0 | 1.01× faster |
| Output reuse: sin | 512 × 3, float64 | 7,325.0 | 7,175.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 4,600.0 | 1.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 4,300.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,235.0 | 10,950.0 | 1.03× faster |
| random.rand | 1,024 elements | 10,133.0 | 9,832.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 13,890.0 | 13,405.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,900.0 | 10,500.0 | 1.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,400.0 | 5,200.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 10,100.0 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,400.0 | 2,300.0 | 1.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 4,400.0 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 10,825.0 | 10,345.0 | 1.05× faster |
| greater equal | 1,024 elements | 792.0 | 755.2 | 1.05× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,900.0 | 1.05× faster |
| arcsinh | 1,024 elements | 22,634.5 | 21,504.5 | 1.05× faster |
| greater | 1,024 elements | 777.6 | 738.5 | 1.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 107,640.0 | 102,210.0 | 1.05× faster |
| exp | 1,024 elements | 6,299.5 | 5,962.5 | 1.06× faster |
| Output reuse: greater | 512 × 3, float64 | 1,090.0 | 1,030.0 | 1.06× faster |
| sin out | 512 elements | 3,430.0 | 3,240.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| log1p | 1,024 elements | 8,660.0 | 8,092.5 | 1.07× faster |
| less equal | 1,024 elements | 801.9 | 747.5 | 1.07× faster |
| Array method: tolist | 3 elements | 154.6 | 143.9 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,200.0 | 1.08× faster |
| operator.divmod | 1,024 elements | 11,013.0 | 10,187.6 | 1.08× faster |
| logical not | 1,024 elements | 1,372.4 | 1,268.5 | 1.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| Output reuse: less | 512 × 3, float64 | 1,120.0 | 1,030.0 | 1.09× faster |
| less | 1,024 elements | 814.9 | 748.7 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 121,524.0 | 111,533.5 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,100.0 | 1.09× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,800.0 | 4,400.0 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 322.0 | 294.0 | 1.10× faster |
| equal | 1,024 elements | 1,016.1 | 925.8 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 446.4 | 406.7 | 1.10× faster |
| tan | 1,024 elements | 8,827.2 | 8,037.5 | 1.10× faster |
| hypot | 1,024 elements | 6,029.8 | 5,486.4 | 1.10× faster |
| arctan2 | 1,024 elements | 16,284.0 | 14,811.5 | 1.10× faster |
| arcsinh | 3 elements | 497.5 | 452.0 | 1.10× faster |
| expm1 | 1,024 elements | 7,101.0 | 6,446.0 | 1.10× faster |
| sinh | 1,024 elements | 10,318.5 | 9,303.5 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Output reuse: power | 512 × 3, float64 | 40,680.0 | 36,370.0 | 1.12× faster |
| pow | 1,024 elements | 21,599.0 | 19,275.0 | 1.12× faster |
| arcsin | 1,024 elements | 7,759.0 | 6,914.5 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 180.0 | 160.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 160.0 | 1.12× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 14,100.0 | 1.13× faster |
| log2 | 1,024 elements | 11,978.0 | 10,574.0 | 1.13× faster |
| integer equal | 1,024 elements, int64 | 1,048.9 | 920.5 | 1.14× faster |
| Output reuse: isnan | 512 × 3, float64 | 810.0 | 710.0 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,800.0 | 4,200.0 | 1.14× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 29,840.0 | 26,065.0 | 1.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 118,830.0 | 103,650.0 | 1.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,080.0 | 940.0 | 1.15× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,065.0 | 9,615.0 | 1.15× faster |
| integer divmod | 1,024 elements, int64 | 14,086.0 | 12,200.5 | 1.15× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,080.0 | 930.0 | 1.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 4,300.0 | 1.16× faster |
| interp | 1,024 elements | 11,040.5 | 9,481.0 | 1.16× faster |
| Output reuse: floor divide | 512 × 3, float64 | 32,490.0 | 27,890.0 | 1.16× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 126,515.0 | 108,590.0 | 1.17× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 4,039.1 | 3,456.4 | 1.17× faster |
| vecdot | 1,024 elements | 1,358.5 | 1,162.0 | 1.17× faster |
| Output reuse: arctan | 512 × 3, float64 | 12,505.0 | 10,665.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 99,307.5 | 84,575.0 | 1.17× faster |
| Output reuse: sign | 512 × 3, float64 | 1,810.0 | 1,540.0 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 9,600.0 | 1.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,600.0 | 5,600.0 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,800.0 | 14,250.0 | 1.18× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,660.0 | 1,405.0 | 1.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 4,300.0 | 1.19× faster |
| floor divide | 1,024 elements | 20,488.0 | 17,245.5 | 1.19× faster |
| cos | 1,024 elements | 5,941.7 | 4,982.1 | 1.19× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 105,109.0 | 88,110.0 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 1,097.2 | 919.2 | 1.19× faster |
| integer greater equal | 1,024 elements, int64 | 1,052.7 | 880.2 | 1.20× faster |
| Array method: transpose | 1,024 elements | 376.5 | 313.0 | 1.20× faster |
| arctan | 1,024 elements | 7,138.5 | 5,919.5 | 1.21× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,655.0 | 1,370.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,600.0 | 8,700.0 | 1.22× faster |
| integer greater | 1,024 elements, int64 | 1,063.0 | 870.9 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| logical and | 1,024 elements | 1,775.7 | 1,451.9 | 1.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 4,000.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 190.0 | 155.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 190.0 | 155.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 4,700.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 8,800.0 | 1.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,450.0 | 5,200.0 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,500.0 | 14,900.0 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,650.0 | 14,200.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,600.0 | 5,300.0 | 1.25× faster |
| integer less equal | 1,024 elements, int64 | 1,142.0 | 913.9 | 1.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 5,200.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| Output reuse: signbit | 512 × 3, float64 | 800.0 | 640.0 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,900.0 | 19,900.0 | 1.25× faster |
| integer less | 1,024 elements, int64 | 1,130.2 | 902.1 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 990.0 | 790.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,890.0 | 1,500.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 4,750.0 | 1.26× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| sin | 1,024 elements | 5,822.0 | 4,601.2 | 1.27× faster |
| Array method: transpose | 3 elements | 381.5 | 301.0 | 1.27× faster |
| Output reuse: trunc | 512 × 3, float64 | 990.0 | 780.0 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 3,300.0 | 1.27× faster |
| integer minimum | 1,024 elements, int64 | 922.3 | 723.8 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 80,118.5 | 62,843.5 | 1.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 4,000.0 | 1.27× faster |
| log | 1,024 elements | 9,044.0 | 7,084.5 | 1.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,000.0 | 8,600.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 4,100.0 | 1.28× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,750.0 | 1,365.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,500.0 | 3,500.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,500.0 | 5,050.0 | 1.29× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 14,000.0 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| integer operator.equal | 1,024 elements, int64 | 1,168.2 | 896.9 | 1.30× faster |
| bincount | 1,024 elements | 2,155.5 | 1,648.5 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 4,100.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,400.0 | 8,650.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,700.0 | 8,100.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,500.0 | 8,700.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 4,000.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,800.0 | 8,150.0 | 1.33× faster |
| count nonzero | 1,024 elements | 1,472.5 | 1,108.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,700.0 | 8,800.0 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 21,335.0 | 16,035.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: rint | 512 × 3, float64 | 990.0 | 740.0 | 1.34× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,950.0 | 2,200.0 | 1.34× faster |
| random.uniform | 1,024 elements | 13,396.0 | 9,979.0 | 1.34× faster |
| integer operator.not equal | 1,024 elements, int64 | 1,198.8 | 892.8 | 1.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 28,400.0 | 21,150.0 | 1.34× faster |
| Arguments: round decimals | 512 × 3, float64 | 6,990.0 | 5,205.0 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| Output reuse: floor | 512 × 3, float64 | 1,000.0 | 740.0 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 1,000.0 | 740.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 199.5 | 147.5 | 1.35× faster |
| true divide | 1,024 elements | 1,175.4 | 869.0 | 1.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 4,350.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,200.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,300.0 | 3,900.0 | 1.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 18,500.0 | 13,600.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,600.0 | 1,900.0 | 1.37× faster |
| fmax | 1,024 elements | 1,292.5 | 944.0 | 1.37× faster |
| operator.floordiv | 1,024 elements | 9,431.3 | 6,886.3 | 1.37× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 9,685.0 | 7,060.0 | 1.37× faster |
| copysign | 1,024 elements | 4,097.5 | 2,980.5 | 1.37× faster |
| isfinite | 1,024 elements | 1,513.0 | 1,100.5 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 31,250.0 | 22,700.0 | 1.38× faster |
| divide | 1,024 elements | 1,137.1 | 824.7 | 1.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 21,400.0 | 15,500.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,360.0 | 985.0 | 1.38× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,190.0 | 6,640.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 7,200.0 | 5,200.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 4,100.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 22,160.0 | 15,930.0 | 1.39× faster |
| fmin | 1,024 elements | 1,294.5 | 930.5 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,250.0 | 3,050.0 | 1.39× faster |
| maximum | 1,024 elements | 937.5 | 671.3 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,600.0 | 4,000.0 | 1.40× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1,247.7 | 888.3 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,600.0 | 1,850.0 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 12,019.0 | 8,538.8 | 1.41× faster |
| fmin.different | 1,024 elements | 1,254.5 | 888.5 | 1.41× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 22,200.0 | 15,700.0 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 21,100.0 | 14,900.0 | 1.42× faster |
| sign | 1,024 elements | 1,629.6 | 1,150.7 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 3,950.0 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 710.0 | 500.0 | 1.42× faster |
| iterable | 1,024 elements | 138.5 | 97.5 | 1.42× faster |
| Output reuse: log2 | 8 × 3, float64 | 725.0 | 510.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 4,000.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 4,000.0 | 1.43× faster |
| Array method: reshape | 1,024 elements | 243.4 | 170.8 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,700.0 | 5,400.0 | 1.43× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 31,250.0 | 21,850.0 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,460.0 | 1,020.0 | 1.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,450.0 | 5,200.0 | 1.43× faster |
| iterable | 3 elements | 139.0 | 97.0 | 1.43× faster |
| ceil | 1,024 elements | 1,065.2 | 739.4 | 1.44× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 23,100.0 | 16,000.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,800.0 | 5,400.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 3,800.0 | 1.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 21,000.0 | 14,500.0 | 1.45× faster |
| minimum | 1,024 elements | 934.8 | 644.5 | 1.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,500.0 | 3,100.0 | 1.45× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,685.0 | 1,160.0 | 1.45× faster |
| integer operator.less | 1,024 elements, int64 | 1,279.4 | 880.0 | 1.45× faster |
| pow | 3 elements | 546.2 | 374.5 | 1.46× faster |
| arccos | 1,024 elements | 9,503.7 | 6,499.4 | 1.46× faster |
| Output reuse: divide | 512 × 3, float64 | 1,770.0 | 1,210.0 | 1.46× faster |
| integer negative | 1,024 elements, int64 | 964.5 | 658.5 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 8,350.0 | 5,700.0 | 1.46× faster |
| power | 3 elements | 536.7 | 365.3 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 3,800.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 4,000.0 | 1.48× faster |
| integer operator.less equal | 1,024 elements, int64 | 1,304.4 | 883.6 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 680.0 | 460.0 | 1.48× faster |
| Output reuse: round | 512 × 3, float64 | 1,900.0 | 1,285.0 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 9,680.0 | 6,525.0 | 1.48× faster |
| float64 | scalar 1,024 | 156.0 | 105.0 | 1.49× faster |
| Output reuse: arcsin | 8 × 3, float64 | 670.0 | 450.0 | 1.49× faster |
| atleast 1d | 3 elements | 395.5 | 265.5 | 1.49× faster |
| integer operator.greater | 1,024 elements, int64 | 1,311.5 | 880.2 | 1.49× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,520.0 | 1,020.0 | 1.49× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 19,300.0 | 12,900.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,200.0 | 2,800.0 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 660.0 | 440.0 | 1.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,800.0 | 12,500.0 | 1.50× faster |
| Output reuse: exp | 8 × 3, float64 | 625.0 | 415.0 | 1.51× faster |
| float64 | scalar 3 | 158.0 | 104.5 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,500.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 3,500.0 | 1.51× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 5,136.8 | 3,389.6 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,700.0 | 1.52× faster |
| rint | 1,024 elements | 1,098.5 | 723.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 5,000.0 | 1.52× faster |
| Arguments: fromiter count | 512 Python integers | 12,240.0 | 8,040.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 25,600.0 | 16,800.0 | 1.52× faster |
| Output reuse: logical xor | 512 × 3, float64 | 5,060.0 | 3,315.0 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,550.0 | 1.53× faster |
| integer operator.negative | 1,024 elements, int64 | 982.5 | 642.0 | 1.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,395.0 | 910.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 32,750.0 | 21,300.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 24,150.0 | 15,700.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 3,900.0 | 1.54× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,700.0 | 5,000.0 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 640.0 | 415.0 | 1.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 3,500.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 7,100.0 | 4,600.0 | 1.54× faster |
| Output reuse: log10 | 8 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 26,700.0 | 17,200.0 | 1.55× faster |
| random.seed | seed value | 2,015.5 | 1,298.0 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 24,100.0 | 15,500.0 | 1.55× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 27,550.0 | 17,700.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,800.0 | 5,000.0 | 1.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 7,100.0 | 4,550.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,400.0 | 4,100.0 | 1.56× faster |
| atleast 1d | 1,024 elements | 414.5 | 265.5 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 3,900.0 | 1.56× faster |
| fromiter | 1,024 elements | 24,649.0 | 15,719.5 | 1.57× faster |
| Output reuse: remainder | 512 × 3, float64 | 24,935.0 | 15,895.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,200.0 | 3,950.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 33,200.0 | 21,100.0 | 1.57× faster |
| integer maximum | 1,024 elements, int64 | 1,144.8 | 727.4 | 1.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,595.0 | 2,280.0 | 1.58× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,525.0 | 965.0 | 1.58× faster |
| Array method: ravel | 1,024 elements | 168.1 | 106.2 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 3,600.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 3,600.0 | 1.58× faster |
| sqrt out | 512 elements | 950.0 | 600.0 | 1.58× faster |
| add | 3 elements | 549.4 | 346.3 | 1.59× faster |
| floor | 1,024 elements | 804.7 | 507.1 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,350.0 | 4,000.0 | 1.59× faster |
| trunc | 1,024 elements | 904.0 | 568.5 | 1.59× faster |
| Output reuse: isfinite | 512 × 3, float64 | 860.0 | 540.0 | 1.59× faster |
| Output reuse: argmin | 512 × 3, float64 | 8,470.0 | 5,310.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 4,200.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 35,500.0 | 22,250.0 | 1.60× faster |
| sqrt | 1,024 elements | 1,779.0 | 1,114.4 | 1.60× faster |
| Array method: ravel | 3 elements | 167.7 | 105.0 | 1.60× faster |
| Array method: reshape | 3 elements | 244.1 | 152.8 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 4,000.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 3,800.0 | 1.61× faster |
| Output reuse: degrees | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 3,600.0 | 1.61× faster |
| flip | 3 elements | 529.0 | 328.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,700.0 | 4,150.0 | 1.61× faster |
| Array method: prod | 1,024 elements | 2,766.5 | 1,713.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,300.0 | 1.62× faster |
| Arguments: fromiter count | 8 Python integers | 890.0 | 550.0 | 1.62× faster |
| Output reuse: arccos | 8 × 3, float64 | 665.0 | 410.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,950.0 | 1,200.0 | 1.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,810.0 | 1,725.0 | 1.63× faster |
| Output reuse: divmod | 8 × 3, float64 | 2,030.0 | 1,245.0 | 1.63× faster |
| operator.right shift | 1,024 elements | 2,353.4 | 1,442.8 | 1.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,900.0 | 3,000.0 | 1.63× faster |
| multiply | 3 elements | 472.7 | 289.3 | 1.63× faster |
| Output reuse: arctan | 8 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 28,200.0 | 17,250.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 3,600.0 | 1.64× faster |
| Array protocol: pickle | 1,024 int64 elements | 10,601.5 | 6,447.3 | 1.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 28,400.0 | 17,250.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 6,100.0 | 3,700.0 | 1.65× faster |
| arange | 1,024 elements | 909.4 | 551.2 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 26,400.0 | 16,000.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,300.0 | 3,800.0 | 1.66× faster |
| around.decimals | 1,024 elements | 6,285.0 | 3,788.0 | 1.66× faster |
| subtract | 3 elements | 474.0 | 285.6 | 1.66× faster |
| Output reuse: invert | 512 × 3, int64 | 1,380.0 | 830.0 | 1.66× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 3,000.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 685.0 | 410.0 | 1.67× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 2,055.0 | 1,230.0 | 1.67× faster |
| split | 1,024 elements | 9,571.0 | 5,721.0 | 1.67× faster |
| right shift | 1,024 elements | 2,398.0 | 1,433.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 4,000.0 | 1.68× faster |
| Output reuse: tan | 8 × 3, float64 | 620.0 | 370.0 | 1.68× faster |
| linspace: array endpoints, axis=1 | 512 samples | 44,880.0 | 26,740.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| mod | 3 elements | 537.9 | 319.2 | 1.69× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,300.0 | 1.69× faster |
| Arguments: transpose axes | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 6,700.0 | 3,950.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,800.0 | 4,000.0 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,250.0 | 2,500.0 | 1.70× faster |
| remainder | 3 elements | 530.8 | 311.7 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 3,400.0 | 1.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,000.0 | 17,000.0 | 1.71× faster |
| logical xor | 1,024 elements | 2,417.2 | 1,416.6 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,050.0 | 1,200.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,400.0 | 5,500.0 | 1.71× faster |
| Output reuse: power | 8 × 3, float64 | 1,325.0 | 775.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 3,800.0 | 1.71× faster |
| flip | 1,024 elements | 536.5 | 313.5 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 350.0 | 1.71× faster |
| Output reuse: square | 512 × 3, float64 | 995.0 | 580.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,100.0 | 5,300.0 | 1.72× faster |
| copysign | 3 elements | 625.5 | 364.0 | 1.72× faster |
| round.decimals | 1,024 elements | 6,146.0 | 3,576.5 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 2,150.0 | 1.72× faster |
| integer absolute | 1,024 elements, int64 | 1,429.9 | 829.6 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,900.0 | 4,000.0 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 27,300.0 | 15,800.0 | 1.73× faster |
| bitwise or | 1,024 elements | 1,317.3 | 762.1 | 1.73× faster |
| var | 1,024 elements | 18,411.0 | 10,647.5 | 1.73× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,245.0 | 720.0 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 4,920.0 | 2,840.0 | 1.73× faster |
| in-place floor divide | 1,024 elements | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,550.0 | 3,200.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,050.0 | 2,900.0 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 1,360.0 | 780.0 | 1.74× faster |
| integer abs | 1,024 elements, int64 | 1,464.7 | 837.5 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 2,200.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 910.0 | 520.0 | 1.75× faster |
| linalg.norm | 1,024 elements | 1,642.4 | 936.6 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 2,250.0 | 1.76× faster |
| 3D vector addition | pre-existing rows | 525.4 | 298.6 | 1.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 900.0 | 510.0 | 1.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 49,755.0 | 28,150.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 3,500.0 | 1.77× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,950.0 | 1,100.0 | 1.77× faster |
| nvarray | 3 elements | 212.3 | 119.7 | 1.77× faster |
| diagonal | 32 × 32 | 1,074.0 | 605.5 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 2,300.0 | 1.78× faster |
| logical or | 1,024 elements | 1,784.4 | 1,001.0 | 1.78× faster |
| zeros | 3 elements | 212.2 | 119.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 500.0 | 280.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 3,300.0 | 1.79× faster |
| Array protocol: unpickle | 1,024 int64 elements | 6,259.9 | 3,501.2 | 1.79× faster |
| trunc | 3 elements | 469.5 | 262.5 | 1.79× faster |
| isscalar | 1,024 elements | 925.5 | 517.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 31,500.0 | 17,550.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 2,200.0 | 1.80× faster |
| bincount | 3 elements | 585.5 | 326.0 | 1.80× faster |
| normalize | 1,024 elements | 3,569.4 | 1,983.5 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,360.0 | 755.0 | 1.80× faster |
| Output reuse: take | 8 × 3, float64 | 2,055.0 | 1,140.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,500.0 | 3,600.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,500.0 | 3,600.0 | 1.81× faster |
| square | 3 elements | 600.5 | 332.5 | 1.81× faster |
| fabs | 3 elements | 593.5 | 328.5 | 1.81× faster |
| floor divide | 3 elements | 637.4 | 351.9 | 1.81× faster |
| Output reuse: abs | 512 × 3, float64 | 970.0 | 535.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,250.0 | 6,200.0 | 1.81× faster |
| multiply | 1,024 elements | 900.2 | 495.6 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| divide | 3 elements | 470.6 | 258.8 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| Output reuse: copysign | 512 × 3, float64 | 5,830.0 | 3,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,300.0 | 6,200.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 950.0 | 520.0 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 3,500.0 | 1.83× faster |
| empty | 3 elements | 208.1 | 113.8 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,400.0 | 6,200.0 | 1.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,050.0 | 2,200.0 | 1.84× faster |
| fmax | 3 elements | 726.0 | 394.0 | 1.84× faster |
| squeeze | 1 × 3 | 425.5 | 230.5 | 1.85× faster |
| Array method: max | 1,024 elements | 1,047.8 | 567.0 | 1.85× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,675.4 | 906.6 | 1.85× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 7,400.0 | 4,000.0 | 1.85× faster |
| random.randint | 1,024 elements | 19,783.0 | 10,630.5 | 1.86× faster |
| isinf | 1,024 elements | 1,383.5 | 743.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,650.0 | 4,100.0 | 1.87× faster |
| negative | 1,024 elements | 805.1 | 431.4 | 1.87× faster |
| isscalar | 3 elements | 938.0 | 502.5 | 1.87× faster |
| integer true divide | 1,024 elements, int64 | 3,881.0 | 2,078.9 | 1.87× faster |
| zeros | 1,024 elements | 368.9 | 197.6 | 1.87× faster |
| Array method: min | 1,024 elements | 1,015.9 | 544.1 | 1.87× faster |
| diagonal | 1 × 3 | 1,094.5 | 585.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,600.0 | 6,200.0 | 1.87× faster |
| Output reuse: cos | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 7,125.0 | 3,805.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,500.0 | 4,000.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| ndim | 3 elements | 239.0 | 127.0 | 1.88× faster |
| true divide | 3 elements | 490.0 | 260.3 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,650.0 | 3,000.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,100.0 | 4,300.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,200.0 | 4,350.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 34,800.0 | 18,450.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 24,350.0 | 12,900.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: trunc | 8 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 6,250.0 | 3,300.0 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 538.5 | 284.3 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 25,800.0 | 13,600.0 | 1.90× faster |
| fmin | 3 elements | 714.0 | 376.0 | 1.90× faster |
| size | 3 elements | 273.5 | 144.0 | 1.90× faster |
| ndim | 1,024 elements | 236.5 | 124.5 | 1.90× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| fromiter | 3 elements | 883.5 | 464.5 | 1.90× faster |
| frombuffer.writable | 3 elements | 380.5 | 200.0 | 1.90× faster |
| size | 1,024 elements | 274.0 | 144.0 | 1.90× faster |
| Output reuse: sin | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| abs | 1,024 elements | 1,003.8 | 527.4 | 1.90× faster |
| var | 3 elements | 15,286.0 | 8,028.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,050.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,050.0 | 1.90× faster |
| empty like | 3 elements | 450.5 | 236.5 | 1.90× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,468.0 | 769.9 | 1.91× faster |
| 3D vector subtraction | pre-existing rows | 514.6 | 269.6 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| subtract | 1,024 elements | 939.6 | 492.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 27,250.0 | 14,250.0 | 1.91× faster |
| interp.periodic | 1,024 elements | 71,399.0 | 37,313.0 | 1.91× faster |
| absolute | 1,024 elements | 1,019.4 | 532.6 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,700.0 | 3,500.0 | 1.91× faster |
| integer power | 1,024 elements, int64 | 3,015.6 | 1,570.7 | 1.92× faster |
| Arguments: argsort descending | 512 × 3, float64 | 20,165.0 | 10,475.0 | 1.93× faster |
| add | 1,024 elements | 1,159.8 | 600.8 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,400.0 | 4,350.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,250.0 | 2,200.0 | 1.93× faster |
| where(condition): 2d | 8 × 2 | 850.0 | 440.0 | 1.93× faster |
| log | 3 elements | 587.5 | 304.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 512.6 | 265.1 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,350.0 | 3,800.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 3,078.3 | 1,590.8 | 1.94× faster |
| isfinite | 3 elements | 586.0 | 302.0 | 1.94× faster |
| frombuffer | 3 elements | 381.5 | 196.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 3,600.0 | 1.94× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 900.0 | 1.94× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 900.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 30,250.0 | 15,500.0 | 1.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 5,000.0 | 2,550.0 | 1.96× faster |
| left shift | 1,024 elements | 1,775.9 | 905.6 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 38,350.0 | 19,550.0 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 4,001.3 | 2,039.6 | 1.96× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 570.0 | 290.0 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,160.0 | 590.0 | 1.97× faster |
| Output reuse: add | 512 × 3, float64 | 1,220.0 | 620.0 | 1.97× faster |
| remainder | 1,024 elements | 16,576.0 | 8,414.5 | 1.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,800.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 33,150.0 | 16,800.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,500.0 | 3,800.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 3,950.0 | 1.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,900.0 | 4,000.0 | 1.97× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,660.0 | 840.0 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 531.4 | 268.9 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,700.0 | 4,400.0 | 1.98× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,800.0 | 910.0 | 1.98× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,585.0 | 800.0 | 1.98× faster |
| 2D vector addition | pre-existing rows | 519.9 | 262.4 | 1.98× faster |
| integer divide | 1,024 elements, int64 | 4,092.6 | 2,065.3 | 1.98× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,650.0 | 830.0 | 1.99× faster |
| Output reuse: argmax | 512 × 3, float64 | 9,150.0 | 4,600.0 | 1.99× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,675.0 | 840.0 | 1.99× faster |
| unique | 1,024 elements | 16,867.5 | 8,458.3 | 1.99× faster |
| nvarray | 1,024 elements | 389.2 | 195.1 | 1.99× faster |
| Output reuse: clip | 512 × 3, float64 | 4,170.0 | 2,090.0 | 2.00× faster |
| sinh | 3 elements | 525.5 | 263.0 | 2.00× faster |
| mod | 1,024 elements | 16,816.0 | 8,409.6 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,950.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| concatenate | 3 elements | 1,023.5 | 510.5 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 685.0 | 340.0 | 2.01× faster |
| Array protocol: unpickle | 3 int64 elements | 5,667.3 | 2,811.6 | 2.02× faster |
| frombuffer.writable | 1,024 elements | 390.5 | 193.5 | 2.02× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,650.0 | 2,300.0 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,780.0 | 880.0 | 2.02× faster |
| Output reuse: stack | 512 × 3, float64 | 12,460.0 | 6,160.0 | 2.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 2,050.0 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 31,400.0 | 15,500.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 3,200.0 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,200.0 | 2.03× faster |
| dot | 1,024 elements | 893.2 | 439.6 | 2.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 47,730.0 | 23,455.0 | 2.03× faster |
| sin out | 8 elements | 510.0 | 250.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| atleast 2d | 3 elements | 747.5 | 365.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,850.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 32,250.0 | 15,700.0 | 2.05× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,800.0 | 2.06× faster |
| signbit | 3 elements | 578.0 | 281.0 | 2.06× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 700.0 | 340.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 3,200.0 | 2.06× faster |
| array | 3 elements | 426.2 | 206.5 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,850.0 | 3,800.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,000.0 | 2,900.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,000.0 | 2,900.0 | 2.07× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,585.0 | 765.0 | 2.07× faster |
| empty | 1,024 elements | 261.9 | 126.4 | 2.07× faster |
| isinf | 3 elements | 572.0 | 276.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 2,000.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 3,075.0 | 1,480.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,900.0 | 3,800.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 2,450.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 3,600.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 3,500.0 | 2.09× faster |
| arcsin | 3 elements | 460.0 | 220.5 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 32,200.0 | 15,400.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,600.0 | 2,200.0 | 2.09× faster |
| Array method: copy | 3 elements | 310.2 | 148.3 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 3,100.0 | 2.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 47,440.0 | 22,615.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 36,100.0 | 17,200.0 | 2.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| rint | 3 elements | 627.0 | 298.5 | 2.10× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,470.8 | 700.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,200.0 | 3,900.0 | 2.10× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,830.0 | 870.0 | 2.10× faster |
| logical xor | 3 elements | 493.9 | 234.7 | 2.10× faster |
| arctan | 3 elements | 471.5 | 224.0 | 2.10× faster |
| operator.left shift | 1,024 elements | 1,887.0 | 896.0 | 2.11× faster |
| matmul | 1,024 elements | 1,125.9 | 533.8 | 2.11× faster |
| degrees | 3 elements | 428.6 | 202.8 | 2.11× faster |
| expm1 | 3 elements | 473.5 | 224.0 | 2.11× faster |
| bitwise xor | 1,024 elements | 1,327.9 | 628.1 | 2.11× faster |
| isnan | 3 elements | 596.0 | 281.5 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 850.0 | 2.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 46,570.0 | 21,985.0 | 2.12× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,250.0 | 590.0 | 2.12× faster |
| Output reuse: sign | 8 × 3, float64 | 520.0 | 245.0 | 2.12× faster |
| rad2deg | 3 elements | 430.1 | 202.5 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| exp | 3 elements | 476.0 | 223.5 | 2.13× faster |
| Array method: flatten | 3 elements | 390.9 | 183.5 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,300.0 | 610.0 | 2.13× faster |
| logical or | 3 elements | 492.3 | 231.0 | 2.13× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 3,200.0 | 1,500.0 | 2.13× faster |
| log1p | 3 elements | 496.0 | 231.5 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 36,000.0 | 16,800.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| bitwise and | 1,024 elements | 1,288.2 | 600.8 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,700.0 | 2.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 47,865.0 | 22,280.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| log10 | 3 elements | 456.0 | 212.0 | 2.15× faster |
| invert | 1,024 elements | 1,160.3 | 539.3 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,750.0 | 3,600.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,400.0 | 3,900.0 | 2.15× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| log2 | 3 elements | 468.5 | 217.5 | 2.15× faster |
| Arguments: sort descending | 512 × 3, float64 | 20,360.0 | 9,450.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,200.0 | 3,800.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 3,600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.0 | 2,100.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| Output reuse: isinf | 8 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 520.0 | 240.0 | 2.17× faster |
| atleast 2d | 1,024 elements | 812.0 | 374.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,300.0 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 494.3 | 227.2 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 33,100.0 | 15,200.0 | 2.18× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 610.0 | 280.0 | 2.18× faster |
| vector norm: ord=2, axis=0 | 512 elements | 4,510.0 | 2,070.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 7,650.0 | 3,500.0 | 2.19× faster |
| floor | 3 elements | 421.5 | 192.8 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 800.0 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| deg2rad | 3 elements | 515.1 | 235.3 | 2.19× faster |
| Array method: astype | 1,024 elements | 1,140.6 | 520.9 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,100.0 | 2.19× faster |
| sqrt out | 8 elements | 460.0 | 210.0 | 2.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 910.0 | 415.0 | 2.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 49,690.0 | 22,655.0 | 2.19× faster |
| bitwise or | 3 elements | 465.7 | 211.7 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,760.0 | 800.0 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 612.6 | 278.0 | 2.20× faster |
| bitwise invert | 1,024 elements | 1,422.0 | 644.2 | 2.21× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,965.0 | 890.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 5,300.0 | 2,400.0 | 2.21× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,570.0 | 710.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 520.0 | 235.0 | 2.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 624.2 | 282.0 | 2.21× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| frombuffer | 1,024 elements | 381.0 | 172.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,300.0 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| Output reuse: ceil | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 7,100.0 | 3,200.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,550.0 | 3,400.0 | 2.22× faster |
| Array protocol: pickle | 3 int64 elements | 9,023.9 | 4,062.8 | 2.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| bitwise not | 1,024 elements | 1,317.4 | 591.6 | 2.23× faster |
| Arguments: stack dtype | 512 × 3, float64 | 7,790.0 | 3,495.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 47,100.0 | 21,100.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,150.0 | 2.23× faster |
| arctan2 | 3 elements | 619.5 | 277.0 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,950.0 | 3,100.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 46,800.0 | 20,850.0 | 2.24× faster |
| right shift | 3 elements | 474.5 | 211.3 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| operator.xor | 1,024 elements | 1,360.4 | 603.2 | 2.26× faster |
| Output reuse: isneginf | 512 × 3, float64 | 3,060.0 | 1,355.0 | 2.26× faster |
| integer multiply | 1,024 elements, int64 | 1,635.1 | 723.9 | 2.26× faster |
| Output reuse: right shift | 8 × 3, int64 | 960.0 | 425.0 | 2.26× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 594.5 | 263.0 | 2.26× faster |
| bitwise xor | 3 elements | 465.9 | 205.9 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| Output reuse: positive | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| Output reuse: sqrt | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 2,900.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 2,900.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,800.0 | 2.28× faster |
| greater equal | 3 elements | 468.6 | 205.7 | 2.28× faster |
| not equal | 3 elements | 486.2 | 213.3 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 43,000.0 | 18,850.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,250.0 | 2,300.0 | 2.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 3,200.0 | 1,400.0 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,400.0 | 2.29× faster |
| left shift | 3 elements | 470.4 | 205.2 | 2.29× faster |
| radians | 3 elements | 431.2 | 187.9 | 2.29× faster |
| array equal | 1,024 elements | 3,116.5 | 1,357.5 | 2.30× faster |
| integer pow | 3 elements, int64 | 572.3 | 249.2 | 2.30× faster |
| square | 1,024 elements | 1,178.5 | 513.0 | 2.30× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,300.0 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 14,300.0 | 6,200.0 | 2.31× faster |
| integer less equal | 3 elements, int64 | 582.6 | 252.3 | 2.31× faster |
| equal | 3 elements | 589.1 | 254.9 | 2.31× faster |
| in-place mod | 1,024 elements | 10,400.0 | 4,500.0 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| in-place bitwise and | 1,024 elements | 1,850.0 | 800.0 | 2.31× faster |
| integer power | 3 elements, int64 | 577.2 | 249.6 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,900.0 | 2,550.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 1,900.0 | 2.32× faster |
| prod | 1,024 elements | 3,681.5 | 1,589.5 | 2.32× faster |
| Output reuse: abs | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| Output reuse: negative | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| Output reuse: invert | 8 × 3, int64 | 510.0 | 220.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,850.0 | 2.32× faster |
| integer less | 3 elements, int64 | 582.0 | 250.3 | 2.33× faster |
| less equal | 3 elements | 488.3 | 209.7 | 2.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,500.0 | 3,650.0 | 2.33× faster |
| greater | 3 elements | 596.8 | 255.8 | 2.33× faster |
| in-place power | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| array equiv | 1,024 elements | 3,583.5 | 1,535.5 | 2.33× faster |
| where(condition): 1d | 512 elements | 2,385.0 | 1,020.0 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 498.1 | 213.0 | 2.34× faster |
| integer operator.remainder | 1,024 elements, int64 | 11,506.0 | 4,915.4 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 47,400.0 | 20,200.0 | 2.35× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,150.0 | 490.0 | 2.35× faster |
| less | 3 elements | 494.6 | 210.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 47,700.0 | 20,300.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,700.0 | 3,700.0 | 2.35× faster |
| integer not equal | 3 elements, int64 | 588.4 | 249.9 | 2.35× faster |
| isnan | 1,024 elements | 1,416.0 | 601.0 | 2.36× faster |
| integer remainder | 3 elements, int64 | 606.9 | 257.4 | 2.36× faster |
| integer greater equal | 3 elements, int64 | 588.7 | 249.3 | 2.36× faster |
| Array method: astype | 3 elements | 420.6 | 178.1 | 2.36× faster |
| cumprod | 1,024 elements | 6,175.5 | 2,614.9 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 7,100.0 | 3,000.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| in-place bitwise or | 1,024 elements | 1,900.0 | 800.0 | 2.38× faster |
| in-place bitwise xor | 1,024 elements | 1,900.0 | 800.0 | 2.38× faster |
| maximum | 3 elements | 491.8 | 206.8 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,800.0 | 3,700.0 | 2.38× faster |
| argmax | 1,024 elements | 1,856.5 | 780.5 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| minimum | 3 elements | 488.3 | 205.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| integer mod | 3 elements, int64 | 614.3 | 256.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 2,500.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 750.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,250.0 | 520.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,050.0 | 2,100.0 | 2.40× faster |
| integer multiply | 3 elements, int64 | 575.9 | 239.2 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,200.0 | 2.41× faster |
| copy | 3 elements | 572.5 | 237.5 | 2.41× faster |
| integer equal | 3 elements, int64 | 606.3 | 251.1 | 2.41× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,805.2 | 745.9 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,900.0 | 2.42× faster |
| hypot | 3 elements | 477.7 | 197.3 | 2.42× faster |
| column stack | 1,024 elements | 5,009.0 | 2,066.5 | 2.42× faster |
| logical and | 3 elements | 485.0 | 200.0 | 2.43× faster |
| integer subtract | 3 elements, int64 | 574.8 | 237.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 26,400.0 | 10,850.0 | 2.43× faster |
| split | 3 elements | 7,457.0 | 3,060.5 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 2,500.0 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 37,700.0 | 15,450.0 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,250.0 | 510.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,200.0 | 2.45× faster |
| Output reuse: fabs | 8 × 3, float64 | 540.0 | 220.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 26,050.0 | 10,600.0 | 2.46× faster |
| integer greater | 3 elements, int64 | 582.5 | 236.7 | 2.46× faster |
| integer remainder | 1,024 elements, int64 | 11,986.5 | 4,865.3 | 2.46× faster |
| arange | 3 elements | 506.6 | 205.1 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| integer mod | 1,024 elements, int64 | 12,000.0 | 4,840.3 | 2.48× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,315.0 | 530.0 | 2.48× faster |
| around.decimals | 3 elements | 3,761.5 | 1,515.5 | 2.48× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,520.0 | 1,410.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,250.0 | 2,500.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| round.decimals | 3 elements | 3,769.5 | 1,503.0 | 2.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 2,350.0 | 2.51× faster |
| integer add | 3 elements, int64 | 565.5 | 225.2 | 2.51× faster |
| Arguments: searchsorted right | 512 elements | 1,310.0 | 520.0 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,900.0 | 5,500.0 | 2.53× faster |
| squeeze | 1 × 16 × 64 | 429.0 | 169.5 | 2.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 37,950.0 | 14,950.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,350.0 | 2,500.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,850.0 | 2,300.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 550.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,200.0 | 2.55× faster |
| Output reuse: round | 8 × 3, float64 | 1,340.0 | 525.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,800.0 | 3,050.0 | 2.56× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 62,350.0 | 24,350.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,300.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,300.0 | 2.57× faster |
| bitwise invert | 3 elements | 400.6 | 156.1 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 3,000.0 | 2.57× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 61,400.0 | 23,900.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| concatenate | 1,024 elements | 2,042.5 | 793.5 | 2.57× faster |
| signbit | 1,024 elements | 1,480.0 | 574.5 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 24,650.0 | 9,550.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,200.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,200.0 | 2.59× faster |
| shape | 1,024 elements | 264.5 | 102.0 | 2.59× faster |
| Output reuse: divide | 8 × 3, float64 | 830.0 | 320.0 | 2.59× faster |
| operator.divmod | 3 elements | 1,333.4 | 513.8 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,150.0 | 2.60× faster |
| bitwise and | 3 elements | 539.5 | 207.1 | 2.61× faster |
| operator.matmul | 1,024 elements | 1,569.5 | 602.0 | 2.61× faster |
| integer operator.invert | 1,024 elements, int64 | 1,476.3 | 565.9 | 2.61× faster |
| shape | 3 elements | 265.0 | 101.5 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| arccos | 3 elements | 537.6 | 205.2 | 2.62× faster |
| transpose | 1 × 3 | 456.5 | 174.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 36,350.0 | 13,850.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 735.0 | 280.0 | 2.62× faster |
| integer operator.power | 1,024 elements, int64 | 3,230.5 | 1,227.5 | 2.63× faster |
| nonzero | 3 elements | 875.5 | 332.5 | 2.63× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 8,700.0 | 3,300.0 | 2.64× faster |
| vstack | 3 elements | 3,273.5 | 1,241.5 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 39,750.0 | 15,050.0 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 700.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 43,966.0 | 16,600.0 | 2.65× faster |
| operator.right shift | 3 elements | 515.9 | 194.4 | 2.65× faster |
| integer divmod | 3 elements, int64 | 1,561.7 | 588.2 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,850.0 | 2,200.0 | 2.66× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,170.0 | 440.0 | 2.66× faster |
| transpose | 16 × 64 | 455.5 | 171.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,600.0 | 600.0 | 2.67× faster |
| tan | 3 elements | 529.8 | 198.6 | 2.67× faster |
| result type | 1,024 elements | 239.7 | 89.8 | 2.67× faster |
| array split | 1,024 elements | 10,922.0 | 4,089.5 | 2.67× faster |
| squared length | 1,024 elements | 1,034.5 | 386.6 | 2.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 14,200.0 | 5,300.0 | 2.68× faster |
| sign | 3 elements | 452.3 | 168.7 | 2.68× faster |
| result type | 3 elements | 233.5 | 87.0 | 2.68× faster |
| Arguments: tobytes order | 8 × 3, float64 | 510.0 | 190.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| fmin.different | 3 elements | 664.5 | 246.5 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,350.0 | 500.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 36,900.0 | 13,650.0 | 2.70× faster |
| Array method: copy | 1,024 elements | 600.9 | 222.2 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 53,150.0 | 19,650.0 | 2.70× faster |
| positive | 3 elements | 438.4 | 162.0 | 2.71× faster |
| squared distance | 1,024 elements | 2,149.4 | 794.2 | 2.71× faster |
| operator.floordiv | 3 elements | 553.3 | 204.2 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: hypot | 8 × 3, float64 | 950.0 | 350.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 40,350.0 | 14,850.0 | 2.72× faster |
| column stack | 3 elements | 3,069.0 | 1,123.5 | 2.73× faster |
| Output reuse: right shift | 512 × 3, int64 | 3,470.0 | 1,270.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,850.0 | 2,500.0 | 2.74× faster |
| logical not | 3 elements | 446.1 | 162.8 | 2.74× faster |
| Array method: flatten | 1,024 elements | 724.7 | 264.3 | 2.74× faster |
| empty like | 1,024 elements | 715.5 | 260.5 | 2.75× faster |
| integer operator.power | 3 elements, int64 | 630.6 | 229.4 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: add | 8 × 3, float64 | 825.0 | 300.0 | 2.75× faster |
| sin | 3 elements | 535.0 | 194.5 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,250.0 | 2.76× faster |
| inner | 1,024 elements | 1,543.5 | 559.0 | 2.76× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 830.0 | 300.0 | 2.77× faster |
| integer negative | 3 elements, int64 | 535.6 | 193.5 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 650.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 2,000.0 | 2.77× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,165.0 | 1,140.0 | 2.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 672.7 | 239.1 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| integer absolute | 3 elements, int64 | 523.2 | 185.1 | 2.83× faster |
| Output reuse: subtract | 8 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| Output reuse: multiply | 8 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| indices | 32 × 32 | 6,097.5 | 2,156.0 | 2.83× faster |
| invert | 3 elements | 462.0 | 163.1 | 2.83× faster |
| Output reuse: copysign | 8 × 3, float64 | 850.0 | 300.0 | 2.83× faster |
| integer abs | 3 elements, int64 | 523.0 | 184.4 | 2.84× faster |
| unravel index | 3 elements | 1,330.5 | 469.0 | 2.84× faster |
| vstack | 1,024 elements | 4,601.5 | 1,622.0 | 2.84× faster |
| integer operator.not equal | 3 elements, int64 | 644.0 | 226.6 | 2.84× faster |
| integer positive | 3 elements, int64 | 532.4 | 187.3 | 2.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 5,410.0 | 1,900.0 | 2.85× faster |
| array split | 3 elements | 9,301.5 | 3,265.5 | 2.85× faster |
| ceil | 3 elements | 543.4 | 190.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: fmax | 8 × 3, float64 | 830.0 | 290.0 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 6,300.0 | 2,200.0 | 2.86× faster |
| operator.left shift | 3 elements | 538.9 | 187.9 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| in-place right shift | 1,024 elements | 2,300.0 | 800.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 652.4 | 226.8 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 655.5 | 227.4 | 2.88× faster |
| integer operator.less | 3 elements, int64 | 653.6 | 226.6 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 6,315.0 | 2,185.0 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 651.7 | 225.4 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,100.0 | 2,800.0 | 2.89× faster |
| integer maximum | 3 elements, int64 | 592.0 | 204.3 | 2.90× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 870.0 | 300.0 | 2.90× faster |
| integer minimum | 3 elements, int64 | 584.5 | 201.1 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,900.0 | 5,100.0 | 2.92× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,425.0 | 830.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,200.0 | 410.0 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,050.0 | 700.0 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: interp period | 512 elements | 33,505.0 | 11,430.0 | 2.93× faster |
| Output reuse: fmin | 8 × 3, float64 | 880.0 | 300.0 | 2.93× faster |
| integer operator.add | 3 elements, int64 | 629.7 | 214.3 | 2.94× faster |
| operator.xor | 3 elements | 535.2 | 181.8 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,200.0 | 2,100.0 | 2.95× faster |
| integer operator.greater | 3 elements, int64 | 666.8 | 225.8 | 2.95× faster |
| Array protocol: iter | 1,024 int64 elements | 44,696.0 | 15,062.0 | 2.97× faster |
| nanmin | 1,024 elements, finite/NaN | 5,152.0 | 1,733.5 | 2.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 1,900.0 | 2.97× faster |
| integer operator.less equal | 3 elements, int64 | 670.1 | 225.3 | 2.97× faster |
| abs | 3 elements | 536.8 | 180.3 | 2.98× faster |
| nanmax | 1,024 elements, finite/NaN | 5,176.5 | 1,737.5 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 16,400.0 | 5,500.0 | 2.98× faster |
| integer operator.multiply | 3 elements, int64 | 642.4 | 215.4 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,500.0 | 2,850.0 | 2.98× faster |
| negative | 3 elements | 454.4 | 152.3 | 2.98× faster |
| absolute | 3 elements | 541.8 | 181.4 | 2.99× faster |
| where(condition): 2d | 512 × 2 | 9,580.0 | 3,200.0 | 2.99× faster |
| 3D vector absolute value | pre-existing rows | 452.0 | 150.7 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 810.0 | 270.0 | 3.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 43,100.0 | 14,300.0 | 3.01× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,240.0 | 410.0 | 3.02× faster |
| integer subtract | 1,024 elements, int64 | 1,553.6 | 510.6 | 3.04× faster |
| integer operator.greater equal | 3 elements, int64 | 673.8 | 221.1 | 3.05× faster |
| nonzero | 1,024 elements | 6,655.0 | 2,183.5 | 3.05× faster |
| where | 1,024 elements | 2,396.0 | 786.0 | 3.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 9,450.0 | 3,100.0 | 3.05× faster |
| 2D vector unary plus | pre-existing rows | 448.2 | 146.9 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,500.0 | 1,800.0 | 3.06× faster |
| sqrt | 3 elements | 515.9 | 168.1 | 3.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 2,150.0 | 700.0 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 2,580.0 | 840.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,830.0 | 920.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| frombuffer.offset | 3 elements | 794.5 | 257.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 41,300.0 | 13,350.0 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| frombuffer.offset | 1,024 elements | 833.5 | 269.0 | 3.10× faster |
| Output reuse: amax | 512 × 3, float64 | 22,600.0 | 7,275.0 | 3.11× faster |
| Output reuse: maximum | 8 × 3, float64 | 840.0 | 270.0 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,850.0 | 2,200.0 | 3.11× faster |
| integer operator.matmul | 1,024 elements, int64 | 2,120.7 | 678.5 | 3.13× faster |
| 2D vector absolute value | pre-existing rows | 468.7 | 149.7 | 3.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| take | 1,024 elements | 6,494.0 | 2,067.0 | 3.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| reshape | 1,024 elements | 930.0 | 294.5 | 3.16× faster |
| argmin | 1,024 elements | 1,870.5 | 592.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 1,170.0 | 370.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,900.0 | 600.0 | 3.17× faster |
| Array method: all | 1,024 elements | 2,921.0 | 920.5 | 3.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,990.0 | 940.0 | 3.18× faster |
| bitwise not | 3 elements | 520.6 | 163.0 | 3.19× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,850.0 | 5,900.0 | 3.19× faster |
| interp.unordered | 1,024 elements | 59,224.0 | 18,528.0 | 3.20× faster |
| 3D vector unary plus | pre-existing rows | 470.9 | 147.3 | 3.20× faster |
| integer operator.invert | 3 elements, int64 | 562.4 | 175.9 | 3.20× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| Array method: max | 3 elements | 791.7 | 247.2 | 3.20× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,155.0 | 985.0 | 3.20× faster |
| Output reuse: amin | 512 × 3, float64 | 22,785.0 | 7,105.0 | 3.21× faster |
| Output reuse: not equal | 8 × 3, float64 | 835.0 | 260.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 47,550.0 | 14,750.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,000.0 | 3.23× faster |
| copy | 1,024 elements | 1,007.5 | 312.0 | 3.23× faster |
| integer add | 1,024 elements, int64 | 1,568.8 | 485.2 | 3.23× faster |
| Array method: prod | 3 elements | 1,094.5 | 337.5 | 3.24× faster |
| reshape | 3 elements | 890.5 | 274.5 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,800.0 | 2,400.0 | 3.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 25,070.0 | 7,700.0 | 3.26× faster |
| linspace: dtype=bool | 512 samples | 11,445.0 | 3,515.0 | 3.26× faster |
| integer operator.negative | 3 elements, int64 | 575.4 | 176.7 | 3.26× faster |
| Array method: min | 3 elements | 762.1 | 233.7 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| random.rand | 3 elements | 932.0 | 285.5 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 48,200.0 | 14,750.0 | 3.27× faster |
| Output reuse: equal | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 1,700.0 | 520.0 | 3.27× faster |
| moveaxis | 16 × 64 | 2,700.0 | 825.5 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,790.0 | 850.0 | 3.28× faster |
| array equal | 3 elements | 2,229.5 | 676.0 | 3.30× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,455.0 | 440.0 | 3.31× faster |
| Output reuse: less equal | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,650.0 | 2,300.0 | 3.33× faster |
| array equiv | 3 elements | 2,922.5 | 878.5 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,335.0 | 700.0 | 3.34× faster |
| unique: return counts | 512 elements | 21,455.0 | 6,420.0 | 3.34× faster |
| variable-count repeat | 512 elements, int64, contiguous | 18,750.0 | 5,600.0 | 3.35× faster |
| flatnonzero | 1,024 elements | 7,404.0 | 2,211.0 | 3.35× faster |
| sort | 3 elements, non-monotonic | 1,422.5 | 423.5 | 3.36× faster |
| variable-count repeat | 512 elements, float64, reversed | 19,500.0 | 5,800.0 | 3.36× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| isneginf | 1,024 elements | 3,903.5 | 1,159.5 | 3.37× faster |
| variable-count repeat | 512 elements, float64, contiguous | 18,200.0 | 5,400.0 | 3.37× faster |
| moveaxis | 1 × 3 | 2,671.5 | 790.5 | 3.38× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,619.1 | 478.9 | 3.38× faster |
| eye | 32 × 32 | 2,230.0 | 659.0 | 3.38× faster |
| integer operator.positive | 3 elements, int64 | 561.9 | 165.9 | 3.39× faster |
| fliplr | 3 elements | 454.5 | 134.0 | 3.39× faster |
| fliplr | 1,024 elements | 454.5 | 134.0 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 850.0 | 250.0 | 3.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 32,750.0 | 9,600.0 | 3.41× faster |
| integer operator.absolute | 3 elements, int64 | 573.4 | 167.9 | 3.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 700.0 | 3.43× faster |
| count nonzero | 3 elements | 441.0 | 128.5 | 3.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,900.0 | 2,300.0 | 3.43× faster |
| diff | 3 elements | 2,909.0 | 846.5 | 3.44× faster |
| Output reuse: less | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Output reuse: greater | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Arguments: index range | 8 × 3, float64 | 2,720.0 | 790.0 | 3.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,515.0 | 730.0 | 3.45× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 6,510.0 | 1,880.0 | 3.46× faster |
| cos | 3 elements | 545.5 | 157.1 | 3.47× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,150.0 | 3,200.0 | 3.48× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,100.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| broadcast arrays | 3 elements | 1,565.0 | 446.5 | 3.51× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 7,545.0 | 2,145.0 | 3.52× faster |
| Arguments: index range | 512 × 3, float64 | 44,665.0 | 12,665.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,700.0 | 4,450.0 | 3.53× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 21,505.0 | 6,085.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,500.0 | 4,100.0 | 3.54× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,102.8 | 311.7 | 3.54× faster |
| Array method: sum | 1,024 elements | 1,116.8 | 315.5 | 3.54× faster |
| Arguments: searchsorted right | 8 elements | 1,240.0 | 350.0 | 3.54× faster |
| divmod | 3 elements | 1,250.4 | 352.9 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,150.0 | 2,300.0 | 3.54× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| stack | 3 elements | 2,588.7 | 727.7 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 17,100.0 | 4,800.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 17,100.0 | 4,800.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 16,400.0 | 4,600.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,065.6 | 298.7 | 3.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 17,550.0 | 4,900.0 | 3.58× faster |
| flatnonzero | 3 elements | 1,658.0 | 462.5 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 18,550.0 | 5,150.0 | 3.60× faster |
| integer operator.add | 1,024 elements, int64 | 1,774.2 | 491.8 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,060.4 | 293.4 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,042.7 | 288.4 | 3.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 3,295.0 | 910.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,600.0 | 440.0 | 3.64× faster |
| diag | 3 elements | 1,824.0 | 501.5 | 3.64× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,135.0 | 311.1 | 3.65× faster |
| 2D vector negation | pre-existing rows | 484.2 | 132.4 | 3.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,111.8 | 301.6 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,095.6 | 297.2 | 3.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 52,550.0 | 14,250.0 | 3.69× faster |
| diag | 32 elements | 2,333.5 | 631.5 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,500.0 | 2,300.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,400.0 | 2,000.0 | 3.70× faster |
| ptp | 1,024 elements | 4,253.0 | 1,146.0 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,800.0 | 2,100.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| rollaxis | 16 × 64 | 835.5 | 224.5 | 3.72× faster |
| integer operator.subtract | 3 elements, int64 | 646.4 | 173.3 | 3.73× faster |
| around | 1,024 elements | 2,398.5 | 643.0 | 3.73× faster |
| unique: return index | 512 elements | 23,385.0 | 6,260.0 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,106.5 | 296.1 | 3.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 19,500.0 | 5,200.0 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,000.0 | 6,400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,200.0 | 4,050.0 | 3.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 18,400.0 | 4,900.0 | 3.76× faster |
| round | 1,024 elements | 1,843.8 | 490.8 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,200.0 | 1,650.0 | 3.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,135.8 | 300.6 | 3.78× faster |
| bool | scalar 3 | 418.0 | 110.5 | 3.78× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,151.4 | 303.0 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| in-place left shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,320.0 | 610.0 | 3.80× faster |
| amin | 1,024 elements | 1,839.7 | 483.3 | 3.81× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 17,200.0 | 4,500.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,100.0 | 4,200.0 | 3.83× faster |
| linspace: dtype=float64 | 512 samples | 10,295.0 | 2,685.0 | 3.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,171.4 | 305.5 | 3.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,144.4 | 298.4 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 830.1 | 216.3 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,165.6 | 303.6 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 19,600.0 | 5,100.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,150.0 | 1,600.0 | 3.84× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,165.5 | 302.6 | 3.85× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 23,500.0 | 6,100.0 | 3.85× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 23,600.0 | 6,100.0 | 3.87× faster |
| distance | 1,024 elements | 3,367.5 | 869.4 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 18,600.0 | 4,800.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 17,850.0 | 4,600.0 | 3.88× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,144.5 | 294.6 | 3.88× faster |
| stack | 1,024 elements | 4,905.3 | 1,261.9 | 3.89× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,500.0 | 900.0 | 3.89× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 2,050.0 | 3.90× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,200.0 | 6,200.0 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 19,750.0 | 5,050.0 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,196.9 | 305.0 | 3.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 23,950.0 | 6,100.0 | 3.93× faster |
| cumsum | 1,024 elements | 5,988.0 | 1,523.0 | 3.93× faster |
| rollaxis | 1 × 3 | 981.0 | 249.5 | 3.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,045.0 | 520.0 | 3.93× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,000.0 | 6,100.0 | 3.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,750.0 | 4,000.0 | 3.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,150.0 | 800.0 | 3.94× faster |
| take | 3 elements | 1,479.0 | 375.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,850.0 | 4,500.0 | 3.97× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,350.0 | 2,100.0 | 3.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 52,900.0 | 13,300.0 | 3.98× faster |
| trace | 32 × 32 | 1,993.0 | 501.0 | 3.98× faster |
| diff | 1,024 elements | 4,310.0 | 1,081.5 | 3.99× faster |
| identity | 2 × 2 | 2,347.0 | 587.5 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 2,000.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,800.0 | 450.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 500.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,600.0 | 400.0 | 4.00× faster |
| clip | 1,024 elements | 3,200.2 | 798.1 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,850.0 | 3,950.0 | 4.01× faster |
| trace | 1 × 3 | 1,887.0 | 470.0 | 4.01× faster |
| Output reuse: sum | 512 × 3, float64 | 10,100.0 | 2,515.0 | 4.02× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 2,020.0 | 500.0 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 834.8 | 206.4 | 4.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,500.0 | 2,100.0 | 4.05× faster |
| Array method: any | 3 elements | 2,250.5 | 556.0 | 4.05× faster |
| 3D vector negation | pre-existing rows | 511.3 | 126.2 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| isposinf | 1,024 elements | 4,796.5 | 1,180.0 | 4.06× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 3,050.0 | 750.0 | 4.07× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,715.0 | 420.0 | 4.08× faster |
| full | 3 elements | 1,181.5 | 288.5 | 4.10× faster |
| positive | 1,024 elements | 958.1 | 233.9 | 4.10× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,765.0 | 430.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 17,250.0 | 4,200.0 | 4.11× faster |
| bool | scalar 1,024 | 435.5 | 106.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| cross | 1,024 × 3 | 29,343.0 | 7,082.7 | 4.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 24,050.0 | 5,800.0 | 4.15× faster |
| amax | 1,024 elements | 1,852.1 | 446.3 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,300.0 | 2,000.0 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,300.0 | 2,000.0 | 4.15× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 511.5 | 123.0 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 844.4 | 203.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 18,550.0 | 4,450.0 | 4.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 2,170.0 | 520.0 | 4.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 6,305.0 | 1,510.0 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 855.2 | 204.8 | 4.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 20,900.0 | 5,000.0 | 4.18× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,090.0 | 500.0 | 4.18× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.0 | 800.0 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,675.0 | 400.0 | 4.19× faster |
| ix  | 3 elements | 2,329.5 | 555.9 | 4.19× faster |
| linspace: dtype=int64 | 512 samples | 12,735.0 | 3,020.0 | 4.22× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,910.0 | 690.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as right operand | 874.3 | 207.3 | 4.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 2,110.0 | 500.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| broadcast to | 3 elements | 2,589.5 | 613.0 | 4.22× faster |
| isclose | 1,024 elements | 31,963.5 | 7,564.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,200.0 | 5,700.0 | 4.25× faster |
| identity | 32 × 32 | 3,025.5 | 712.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,250.0 | 1,700.0 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 873.1 | 204.6 | 4.27× faster |
| Arguments: stack axis | 8 × 3, float64 | 4,290.0 | 1,005.0 | 4.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 16,450.0 | 3,850.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,850.0 | 900.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,700.0 | 1,800.0 | 4.28× faster |
| linspace: endpoint=False | 512 samples | 8,480.0 | 1,980.0 | 4.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 18,850.0 | 4,400.0 | 4.28× faster |
| ix  | 1,024 elements | 2,391.3 | 557.3 | 4.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 1,284.8 | 299.2 | 4.29× faster |
| linspace: retstep=True | 512 samples | 9,535.0 | 2,215.0 | 4.30× faster |
| 3D vector subtraction | existing row, tuple as right operand | 906.5 | 210.4 | 4.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,100.0 | 4,200.0 | 4.31× faster |
| broadcast to | 1,024 elements | 2,645.5 | 613.5 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| ravel multi index | 3 elements | 1,684.5 | 389.5 | 4.32× faster |
| 2D vector addition | existing row, tuple as left operand | 855.7 | 197.8 | 4.33× faster |
| Output reuse: var | 512 × 3, float64 | 46,015.0 | 10,630.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: diff order axis | 512 × 3, float64 | 14,930.0 | 3,440.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| vector norm: ord=0, axis=0 | 512 elements | 6,790.0 | 1,555.0 | 4.37× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 874.4 | 200.2 | 4.37× faster |
| interp.unordered | 3 elements | 1,466.0 | 335.5 | 4.37× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,645.0 | 605.0 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as left operand | 914.7 | 208.9 | 4.38× faster |
| eye | 2 × 2 | 2,001.5 | 457.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,450.0 | 1,700.0 | 4.38× faster |
| degrees | 1,024 elements | 2,307.2 | 525.1 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 1,750.0 | 4.40× faster |
| 2D vector subtraction | existing row, tuple as left operand | 905.0 | 205.1 | 4.41× faster |
| full like | 3 elements | 1,582.5 | 357.5 | 4.43× faster |
| interp | 3 elements | 1,419.0 | 320.5 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| expand dims | 1,024 elements | 1,659.0 | 374.5 | 4.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,970.0 | 670.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,600.0 | 4.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| meshgrid | two 32-element vectors | 22,092.5 | 4,972.5 | 4.44× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 10,515.0 | 2,365.0 | 4.45× faster |
| broadcast shapes | 1,024 elements | 1,570.0 | 353.0 | 4.45× faster |
| 2D vector addition | existing row, tuple as right operand | 905.4 | 203.4 | 4.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,720.0 | 610.0 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| Arguments: take clip | 512 × 3, float64 | 9,280.0 | 2,080.0 | 4.46× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 4,690.0 | 1,050.0 | 4.47× faster |
| searchsorted | 1,024 elements | 23,020.0 | 5,149.5 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 1,700.0 | 4.47× faster |
| integer true divide | 3 elements, int64 | 1,351.1 | 302.2 | 4.47× faster |
| intp | scalar 1,024 | 459.0 | 102.5 | 4.48× faster |
| expand dims | 3 elements | 1,675.5 | 374.0 | 4.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 856.8 | 191.0 | 4.49× faster |
| rad2deg | 1,024 elements | 2,328.5 | 518.9 | 4.49× faster |
| integer positive | 1,024 elements, int64 | 1,265.8 | 282.0 | 4.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 1,300.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 914.9 | 203.2 | 4.50× faster |
| Output reuse: stack | 8 × 3, float64 | 4,050.0 | 895.0 | 4.53× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 938.8 | 206.8 | 4.54× faster |
| Arguments: take wrap | 512 × 3, float64 | 9,390.0 | 2,060.0 | 4.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| searchsorted | 3 elements | 1,397.0 | 305.5 | 4.57× faster |
| broadcast shapes | 3 elements | 1,615.5 | 351.5 | 4.60× faster |
| Arguments: clip bounds | 512 × 3, float64 | 5,270.0 | 1,145.0 | 4.60× faster |
| Array protocol: contains | 1,024 int64 elements | 3,392.2 | 736.7 | 4.60× faster |
| int64 | scalar 3 | 445.0 | 96.5 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 24,600.0 | 5,300.0 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 925.2 | 199.1 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,700.0 | 5,300.0 | 4.66× faster |
| 3D vector addition | existing row, tuple as left operand | 951.6 | 203.7 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 1,600.0 | 4.69× faster |
| integer divide | 3 elements, int64 | 1,429.1 | 304.7 | 4.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 16,450.0 | 3,500.0 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,000.0 | 1,700.0 | 4.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 15,550.0 | 3,300.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| allclose | 1,024 elements | 35,884.5 | 7,571.0 | 4.74× faster |
| int64 | scalar 1,024 | 491.5 | 103.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Arguments: clip aliases | 512 × 3, float64 | 6,190.0 | 1,300.0 | 4.76× faster |
| matmul | 3 elements | 997.9 | 207.8 | 4.80× faster |
| integer operator.positive | 1,024 elements, int64 | 1,341.9 | 279.3 | 4.80× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,405.0 | 500.0 | 4.81× faster |
| intp | scalar 3 | 484.0 | 100.5 | 4.82× faster |
| Output reuse: cumprod | 512 × 3, float64 | 10,330.0 | 2,140.0 | 4.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,250.0 | 1,700.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| vecdot | 3 elements | 1,275.5 | 262.5 | 4.86× faster |
| full | 1,024 elements | 1,585.0 | 325.5 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,900.0 | 800.0 | 4.88× faster |
| outer | 1,024 elements | 25,593.5 | 5,240.0 | 4.88× faster |
| broadcast arrays | 1,024 elements | 2,212.0 | 452.0 | 4.89× faster |
| Output reuse: take | 512 × 3, float64 | 8,800.0 | 1,795.0 | 4.90× faster |
| Array method: mean | 1,024 elements | 4,125.5 | 840.5 | 4.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,450.0 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,500.0 | 4.93× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 11,175.0 | 2,260.0 | 4.94× faster |
| full like | 1,024 elements | 2,012.0 | 406.0 | 4.96× faster |
| Output reuse: radians | 512 × 3, float64 | 3,225.0 | 650.0 | 4.96× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,450.0 | 1,700.0 | 4.97× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 35,600.0 | 7,150.0 | 4.98× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 30,400.0 | 6,100.0 | 4.98× faster |
| linalg.det | 32 × 32 | 16,522.5 | 3,308.5 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| all | 1,024 elements | 4,058.6 | 810.9 | 5.01× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,310.0 | 260.0 | 5.04× faster |
| repeat | 3 elements | 1,173.5 | 231.5 | 5.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,350.0 | 4,800.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 650.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| argmin | 3 elements | 1,553.0 | 301.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,350.0 | 5,100.0 | 5.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 6,155.0 | 1,190.0 | 5.17× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 16,530.0 | 3,195.0 | 5.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 24,900.0 | 4,800.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,800.0 | 1,500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,250.0 | 1,200.0 | 5.21× faster |
| argmax | 3 elements | 1,508.5 | 287.5 | 5.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 7,665.0 | 1,460.0 | 5.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 7,745.0 | 1,475.0 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 24,200.0 | 4,600.0 | 5.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 24,200.0 | 4,600.0 | 5.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 6,275.0 | 1,190.0 | 5.27× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| operator.matmul | 3 elements | 1,367.0 | 257.5 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,450.0 | 1,400.0 | 5.32× faster |
| Arguments: prod dtype | 512 × 3, float64 | 12,010.0 | 2,250.0 | 5.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 7,530.0 | 1,410.0 | 5.34× faster |
| Output reuse: std | 512 × 3, float64 | 47,355.0 | 8,860.0 | 5.34× faster |
| hstack | 1,024 elements | 2,795.5 | 522.7 | 5.35× faster |
| Output reuse: cumsum | 512 × 3, float64 | 10,870.0 | 2,030.0 | 5.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 46,390.0 | 8,620.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,550.0 | 1,400.0 | 5.39× faster |
| where | 3 elements | 1,069.6 | 197.2 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,400.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,400.0 | 5.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,800.0 | 700.0 | 5.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 36,000.0 | 6,600.0 | 5.45× faster |
| Arguments: var correction | 512 × 3, float64 | 46,800.0 | 8,565.0 | 5.46× faster |
| 2D vector cross product | pre-existing rows | 506.0 | 92.6 | 5.46× faster |
| integer operator.true divide | 3 elements, int64 | 1,468.1 | 267.1 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,400.0 | 800.0 | 5.50× faster |
| argsort | 3 elements, non-monotonic | 1,892.5 | 342.5 | 5.53× faster |
| determinant | 32 × 32 | 17,247.0 | 3,116.0 | 5.53× faster |
| integer operator.matmul | 3 elements, int64 | 1,292.0 | 233.2 | 5.54× faster |
| repeat | 1,024 elements | 8,001.0 | 1,434.0 | 5.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 10,965.0 | 1,965.0 | 5.58× faster |
| Arguments: std correction | 512 × 3, float64 | 47,520.0 | 8,515.0 | 5.58× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,350.0 | 595.0 | 5.63× faster |
| Arguments: std ddof | 512 × 3, float64 | 48,210.0 | 8,550.0 | 5.64× faster |
| Arguments: var dtype | 512 × 3, float64 | 46,295.0 | 8,200.0 | 5.65× faster |
| zeros like: dtype=bool | 8 elements | 1,470.0 | 260.0 | 5.65× faster |
| array | 1,024 elements | 40,801.0 | 7,216.3 | 5.65× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 15,410.0 | 2,725.0 | 5.66× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,875.0 | 330.0 | 5.68× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,550.0 | 800.0 | 5.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 7,885.0 | 1,385.0 | 5.69× faster |
| Array method: sum | 3 elements | 731.6 | 127.7 | 5.73× faster |
| Output reuse: nanmin | 512 × 3, float64 | 30,300.0 | 5,220.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| fabs | 1,024 elements | 3,871.0 | 662.5 | 5.84× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 6,080.0 | 1,040.0 | 5.85× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 10,905.0 | 1,850.0 | 5.89× faster |
| inner | 3 elements | 1,360.0 | 229.0 | 5.94× faster |
| Arguments: std dtype | 512 × 3, float64 | 49,435.0 | 8,315.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,215.0 | 700.0 | 6.02× faster |
| Array protocol: repr | 1,024 int64 elements | 54,807.9 | 9,092.5 | 6.03× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 41,300.0 | 6,800.0 | 6.07× faster |
| zeros like: dtype=bool | 512 elements | 1,585.0 | 260.0 | 6.10× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 100,425.0 | 16,420.0 | 6.12× faster |
| zeros like: dtype=int | 8 elements | 1,420.0 | 230.0 | 6.17× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 10,975.0 | 1,775.0 | 6.18× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 500.0 | 6.20× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 115,500.0 | 18,605.0 | 6.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,800.0 | 1,900.0 | 6.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 114,400.0 | 18,230.0 | 6.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 30,450.0 | 4,850.0 | 6.28× faster |
| zeros like: dtype=float | 8 elements | 1,480.0 | 235.0 | 6.30× faster |
| sum | 1,024 elements | 2,503.7 | 395.5 | 6.33× faster |
| Array method: mean | 3 elements | 3,503.5 | 548.0 | 6.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: nanmax | 512 × 3, float64 | 30,505.0 | 4,765.0 | 6.40× faster |
| sort | 1,024 elements, non-monotonic, repeated | 32,215.5 | 5,016.0 | 6.42× faster |
| Array method: all | 3 elements | 1,598.2 | 248.2 | 6.44× faster |
| meshgrid | two 3-element vectors | 19,801.0 | 3,066.5 | 6.46× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,250.0 | 3,600.0 | 6.46× faster |
| Output reuse: amax | 8 × 3, float64 | 2,845.0 | 440.0 | 6.47× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 95,995.0 | 14,835.0 | 6.47× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 39,344.5 | 6,078.5 | 6.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 5,905.0 | 910.0 | 6.49× faster |
| in-place right shift | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| zeros like: dtype=int | 512 elements | 1,760.0 | 270.0 | 6.52× faster |
| Output reuse: amin | 8 × 3, float64 | 2,840.0 | 435.0 | 6.53× faster |
| ones | 1,024 elements | 1,409.0 | 214.6 | 6.57× faster |
| zeros like: dtype=float | 512 elements | 1,775.0 | 270.0 | 6.57× faster |
| ravel multi index | 1,024 elements | 9,225.0 | 1,395.5 | 6.61× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 15,440.0 | 2,330.0 | 6.63× faster |
| argwhere | 1,024 elements | 8,470.8 | 1,275.0 | 6.64× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,195.0 | 330.0 | 6.65× faster |
| deg2rad | 1,024 elements | 2,698.9 | 405.2 | 6.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 450.0 | 6.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 450.0 | 6.67× faster |
| radians | 1,024 elements | 2,287.9 | 342.9 | 6.67× faster |
| Output reuse: mean | 512 × 3, float64 | 16,130.0 | 2,390.0 | 6.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,235.0 | 330.0 | 6.77× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| Output reuse: prod | 512 × 3, float64 | 9,530.0 | 1,400.0 | 6.81× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 5,780.0 | 840.0 | 6.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Array method: any | 1,024 elements | 3,881.0 | 552.5 | 7.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 6,025.0 | 850.0 | 7.09× faster |
| Arguments: array split axis | 8 × 3, float64 | 9,305.0 | 1,310.0 | 7.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 6,115.0 | 860.0 | 7.11× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,200.0 | 450.0 | 7.11× faster |
| Output reuse: sum | 8 × 3, float64 | 2,495.0 | 350.0 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 700.0 | 7.14× faster |
| Arguments: unique equal nan | 512 elements | 21,735.0 | 3,035.0 | 7.16× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,805.0 | 670.0 | 7.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| Output reuse: prod | 8 × 3, float64 | 2,380.0 | 330.0 | 7.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 7,190.0 | 990.0 | 7.26× faster |
| Arguments: array split axis | 512 × 3, float64 | 9,685.0 | 1,330.0 | 7.28× faster |
| sum function: out | 8 × 4 × 3, float64 | 4,675.0 | 640.0 | 7.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 7,395.0 | 1,010.0 | 7.32× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,760.0 | 240.0 | 7.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.38× faster |
| prod | 3 elements | 2,086.0 | 282.5 | 7.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,150.0 | 4,200.0 | 7.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,250.0 | 700.0 | 7.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,105.0 | 280.0 | 7.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,600.0 | 2,200.0 | 7.55× faster |
| around | 3 elements | 1,645.0 | 218.0 | 7.55× faster |
| cumsum | 3 elements | 2,296.5 | 304.0 | 7.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 7,180.0 | 950.0 | 7.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 16,855.0 | 2,230.0 | 7.56× faster |
| std | 1,024 elements | 19,404.0 | 2,543.0 | 7.63× faster |
| nansum | 1,024 elements, finite/NaN | 15,440.5 | 2,017.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,400.0 | 700.0 | 7.71× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,630.0 | 340.0 | 7.74× faster |
| ones like | 1,024 elements | 2,567.0 | 331.5 | 7.74× faster |
| unique: return index, return counts, return inverse | 512 elements | 55,730.0 | 7,180.0 | 7.76× faster |
| zeros like | 1,024 elements | 1,588.9 | 203.5 | 7.81× faster |
| Arguments: unique options | 512 elements | 55,895.0 | 7,155.0 | 7.81× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 10,525.0 | 1,340.0 | 7.85× faster |
| round | 3 elements | 1,252.1 | 159.3 | 7.86× faster |
| random.uniform | 3 elements | 2,936.0 | 372.5 | 7.88× faster |
| indices | 2 × 2 | 3,896.0 | 490.5 | 7.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 7,555.0 | 950.0 | 7.95× faster |
| ones | 3 elements | 1,037.9 | 130.0 | 7.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,245.0 | 280.0 | 8.02× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 4,985.0 | 620.0 | 8.04× faster |
| isneginf | 3 elements | 2,204.0 | 274.0 | 8.04× faster |
| Output reuse: all | 8 × 3, float64 | 2,625.0 | 320.0 | 8.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,700.0 | 2,000.0 | 8.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 9,590.0 | 1,140.0 | 8.41× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,610.0 | 310.0 | 8.42× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,035.0 | 240.0 | 8.48× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 7,505.0 | 880.0 | 8.53× faster |
| ones like | 3 elements | 1,842.5 | 215.0 | 8.57× faster |
| zeros like | 3 elements | 1,223.9 | 142.7 | 8.58× faster |
| Output reuse: nansum | 512 × 3, float64 | 19,625.0 | 2,280.0 | 8.61× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 468,755.0 | 54,280.0 | 8.64× faster |
| 2D vector dot product | pre-existing rows | 774.6 | 88.7 | 8.73× faster |
| mean | 1,024 elements | 4,637.5 | 530.0 | 8.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 5,520.0 | 630.0 | 8.76× faster |
| clip | 3 elements | 2,390.6 | 269.9 | 8.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,600.0 | 2,200.0 | 8.91× faster |
| Arguments: sort descending | 8 × 3, float64 | 4,565.0 | 510.0 | 8.95× faster |
| 3D vector dot product | pre-existing rows | 814.5 | 90.4 | 9.01× faster |
| hstack | 3 elements | 1,935.7 | 214.7 | 9.02× faster |
| dot | 3 elements | 777.7 | 85.9 | 9.05× faster |
| any | 3 elements | 3,368.5 | 370.0 | 9.10× faster |
| outer | 3 elements | 3,171.0 | 345.5 | 9.18× faster |
| Output reuse: any | 8 × 3, float64 | 2,855.0 | 310.0 | 9.21× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 7,850.0 | 850.0 | 9.24× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,220.0 | 240.0 | 9.25× faster |
| linspace | 1,024 elements | 7,360.9 | 791.0 | 9.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 5,410.0 | 580.0 | 9.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 20,600.0 | 2,200.0 | 9.36× faster |
| mean method: out | 8 × 4 × 3, float64 | 7,695.0 | 810.0 | 9.50× faster |
| Arguments: diff order axis | 8 × 3, float64 | 7,535.0 | 790.0 | 9.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 19,600.0 | 2,050.0 | 9.56× faster |
| ptp | 3 elements | 3,457.5 | 361.5 | 9.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 11,660.0 | 1,215.0 | 9.60× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,500.0 | 260.0 | 9.62× faster |
| amin | 3 elements | 1,453.9 | 150.9 | 9.63× faster |
| diagflat | 32 elements | 7,739.5 | 796.0 | 9.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 19,550.0 | 2,000.0 | 9.78× faster |
| diagflat | 3 elements | 6,717.0 | 686.0 | 9.79× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 7,945.0 | 810.0 | 9.81× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,070.0 | 210.0 | 9.86× faster |
| amax | 3 elements | 1,534.7 | 152.9 | 10.04× faster |
| Output reuse: fabs | 512 × 3, float64 | 5,400.0 | 530.0 | 10.19× faster |
| Arguments: interp period | 8 elements | 17,475.0 | 1,710.0 | 10.22× faster |
| isposinf | 3 elements | 2,845.5 | 275.5 | 10.33× faster |
| tile | 1,024 elements | 4,061.5 | 393.0 | 10.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 8,520.0 | 820.0 | 10.39× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 79,615.0 | 7,660.0 | 10.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,200.0 | 400.0 | 10.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 82,510.0 | 7,805.0 | 10.57× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,975.0 | 280.0 | 10.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 80,925.0 | 7,540.0 | 10.73× faster |
| cumprod | 3 elements | 1,722.7 | 156.7 | 10.99× faster |
| unique: axis=0, return counts | 512 × 2 | 349,295.0 | 31,460.0 | 11.10× faster |
| 2D vector squared length | pre-existing rows | 916.1 | 81.3 | 11.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 85,110.0 | 7,540.0 | 11.29× faster |
| squared length | 3 elements | 848.7 | 74.9 | 11.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,500.0 | 2,600.0 | 11.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 8,745.0 | 770.0 | 11.36× faster |
| unique: return index | 8 elements | 8,375.0 | 730.0 | 11.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,800.0 | 2,500.0 | 11.52× faster |
| linspace: dtype=int64 | 8 samples | 10,545.0 | 910.0 | 11.59× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 86,210.0 | 7,430.0 | 11.60× faster |
| 3D vector squared length | pre-existing rows | 918.2 | 79.1 | 11.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 93,120.0 | 7,975.0 | 11.68× faster |
| unique: axis=0, return index | 512 × 2 | 354,830.0 | 30,220.0 | 11.74× faster |
| sum | 3 elements | 2,041.7 | 173.3 | 11.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 8,925.0 | 750.0 | 11.90× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 86,250.0 | 7,170.0 | 12.03× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 93,665.0 | 7,780.0 | 12.04× faster |
| interp.periodic | 3 elements | 17,847.0 | 1,480.0 | 12.06× faster |
| mean | 3 elements | 3,963.5 | 328.5 | 12.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 8,805.0 | 720.0 | 12.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,345.0 | 270.0 | 12.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 17,600.0 | 1,400.0 | 12.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 500.0 | 12.60× faster |
| linspace: dtype=float64 | 8 samples | 9,335.0 | 725.0 | 12.88× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 419,815.0 | 32,470.0 | 12.93× faster |
| nansum | 3 elements, finite/NaN | 6,498.0 | 490.0 | 13.26× faster |
| tile | 3 elements | 3,093.5 | 229.5 | 13.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 18,200.0 | 1,300.0 | 14.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 86,665.0 | 6,175.0 | 14.03× faster |
| 3D vector distance | pre-existing rows | 2,179.8 | 154.2 | 14.14× faster |
| linspace: dtype=bool | 8 samples | 9,925.0 | 700.0 | 14.18× faster |
| argwhere | 3 elements | 2,632.5 | 185.5 | 14.19× faster |
| Output reuse: all | 512 × 3, float64 | 14,970.0 | 1,040.0 | 14.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 18,900.0 | 1,300.0 | 14.54× faster |
| unravel index | 1,024 elements | 23,002.5 | 1,582.0 | 14.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 36,510.0 | 2,490.0 | 14.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 36,610.0 | 2,480.0 | 14.76× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 93,890.0 | 6,360.0 | 14.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 38,305.0 | 2,590.0 | 14.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 19,450.0 | 1,300.0 | 14.96× faster |
| 2D vector squared distance | pre-existing rows | 1,421.8 | 94.4 | 15.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 19,650.0 | 1,300.0 | 15.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 19,650.0 | 1,300.0 | 15.12× faster |
| 3D vector length (norm) | pre-existing rows | 1,556.7 | 102.2 | 15.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 7,160.0 | 470.0 | 15.23× faster |
| 2D vector length (norm) | pre-existing rows | 1,551.9 | 101.8 | 15.24× faster |
| mean function: out | 512 × 4 × 3, float64 | 94,570.0 | 6,190.0 | 15.28× faster |
| vector norm: ord=3, axis=0 | 8 elements | 7,210.0 | 470.0 | 15.34× faster |
| squared distance | 3 elements | 1,464.6 | 95.4 | 15.35× faster |
| all | 3 elements | 2,486.0 | 161.8 | 15.36× faster |
| 2D vector distance | pre-existing rows | 2,342.0 | 152.0 | 15.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 20,050.0 | 1,300.0 | 15.42× faster |
| distance | 3 elements | 2,378.3 | 153.9 | 15.45× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 94,360.0 | 6,095.0 | 15.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 30,200.0 | 1,945.0 | 15.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,600.0 | 1,000.0 | 15.60× faster |
| linalg.norm | 3 elements | 1,555.7 | 99.2 | 15.68× faster |
| 3D vector squared distance | pre-existing rows | 1,528.8 | 97.3 | 15.71× faster |
| any | 1,024 elements | 5,662.5 | 354.0 | 16.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 20,800.0 | 1,300.0 | 16.00× faster |
| random.randint | 3 elements | 7,919.0 | 494.5 | 16.01× faster |
| roll | 1,024 elements | 12,471.5 | 777.5 | 16.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,100.0 | 1,000.0 | 16.10× faster |
| linspace: endpoint=False | 8 samples | 7,735.0 | 460.0 | 16.82× faster |
| linspace: retstep=True | 8 samples | 8,760.0 | 520.0 | 16.85× faster |
| Output reuse: nanmax | 8 × 3, float64 | 6,170.0 | 360.0 | 17.14× faster |
| Output reuse: nanmin | 8 × 3, float64 | 6,185.0 | 360.0 | 17.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 17,550.0 | 1,000.0 | 17.55× faster |
| linalg.det | 3 × 3 | 4,300.0 | 239.9 | 17.92× faster |
| 2D vector normalization | pre-existing rows | 2,632.6 | 146.4 | 17.98× faster |
| 3D vector normalization | pre-existing rows | 2,530.6 | 139.1 | 18.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 17,650.0 | 950.0 | 18.58× faster |
| determinant | 3 × 3 | 4,590.0 | 243.4 | 18.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 19,100.0 | 1,000.0 | 19.10× faster |
| normalize | 3 elements | 2,575.1 | 134.7 | 19.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 19,650.0 | 1,000.0 | 19.65× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 11,800.0 | 600.0 | 19.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 18,000.0 | 900.0 | 20.00× faster |
| roll | 3 elements | 11,051.5 | 548.0 | 20.17× faster |
| linspace | 3 elements | 5,635.8 | 277.6 | 20.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 18,350.0 | 900.0 | 20.39× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 6,340.0 | 310.0 | 20.45× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,450.0 | 700.0 | 20.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,550.0 | 700.0 | 20.79× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,000.0 | 700.0 | 21.43× faster |
| Output reuse: mean | 8 × 3, float64 | 7,630.0 | 350.0 | 21.80× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 83,590.0 | 3,805.0 | 21.97× faster |
| linspace: array endpoints, axis=1 | 8 samples | 28,150.0 | 1,250.0 | 22.52× faster |
| Output reuse: var | 8 × 3, float64 | 18,500.0 | 820.0 | 22.56× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,050.0 | 700.0 | 22.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 16,050.0 | 700.0 | 22.93× faster |
| vector norm: ord=0, axis=0 | 8 elements | 5,145.0 | 220.0 | 23.39× faster |
| Output reuse: std | 8 × 3, float64 | 19,005.0 | 810.0 | 23.46× faster |
| nanmax | 3 elements, finite/NaN | 4,314.0 | 183.0 | 23.57× faster |
| nanmin | 3 elements, finite/NaN | 4,435.5 | 187.0 | 23.72× faster |
| Output reuse: logical or | 512 × 3, float64 | 6,890.0 | 290.0 | 23.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,900.0 | 600.0 | 24.83× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 6,370.0 | 250.0 | 25.48× faster |
| Output reuse: nansum | 8 × 3, float64 | 8,995.0 | 350.0 | 25.70× faster |
| sum method: out | 512 × 4 × 3, float64 | 78,415.0 | 3,045.0 | 25.75× faster |
| unique: return counts | 8 elements | 16,000.0 | 620.0 | 25.81× faster |
| Output reuse: any | 512 × 3, float64 | 14,075.0 | 520.0 | 27.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 16,550.0 | 600.0 | 27.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 80,270.0 | 2,905.0 | 27.63× faster |
| Array protocol: contains | 3 int64 elements | 2,539.7 | 91.8 | 27.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 82,030.0 | 2,950.0 | 27.81× faster |
| unique | 3 elements | 9,100.0 | 321.6 | 28.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 17,425.0 | 610.0 | 28.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 31,035.0 | 1,050.0 | 29.56× faster |
| Arguments: unique equal nan | 8 elements | 16,600.0 | 540.0 | 30.74× faster |
| Arguments: var correction | 8 × 3, float64 | 18,260.0 | 560.0 | 32.61× faster |
| Arguments: std ddof | 8 × 3, float64 | 18,980.0 | 580.0 | 32.72× faster |
| Arguments: var dtype | 8 × 3, float64 | 17,745.0 | 540.0 | 32.86× faster |
| Arguments: unique options | 8 elements | 32,490.0 | 950.0 | 34.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 18,810.0 | 520.0 | 36.17× faster |
| Arguments: std correction | 8 × 3, float64 | 19,300.0 | 530.0 | 36.42× faster |
| isclose | 3 elements | 25,102.0 | 648.0 | 38.74× faster |
| std | 3 elements | 16,874.0 | 421.0 | 40.08× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 75,080.0 | 1,220.0 | 61.54× faster |
| allclose | 3 elements | 28,291.0 | 396.0 | 71.44× faster |
| unique: axis=0, return index | 8 × 2 | 57,615.0 | 800.0 | 72.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 91,995.0 | 1,125.0 | 81.77× faster |
| unique: axis=0, return counts | 8 × 2 | 72,230.0 | 800.0 | 90.29× faster |
| cross | 3 elements | 19,969.0 | 154.6 | 129.17× faster |
| 3D vector cross product | pre-existing rows | 20,218.0 | 155.1 | 130.35× faster |
| Array protocol: repr | 3 int64 elements | 37,453.0 | 142.8 | 262.28× faster |
| coplanar | 4 points | 36,896.0 | 80.5 | 458.34× faster |
| coplanar | 1,024 points | 1,582,281.5 | 2,487.0 | 636.22× faster |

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
