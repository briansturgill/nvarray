# nvarray common-path full benchmark (amd64, windows)

**2026-12-15 19:22 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1890/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.70× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 810.0 | 3,070.0 | 3.79× slower |
| argmin **NumPy wins** | 1,024 elements | 1,351.0 | 4,671.0 | 3.46× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 850.0 | 2,670.0 | 3.14× slower |
| maximum **NumPy wins** | 1,024 elements | 841.2 | 2,439.6 | 2.90× slower |
| argmax **NumPy wins** | 1,024 elements | 1,293.5 | 3,741.0 | 2.89× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 850.0 | 2,455.0 | 2.89× slower |
| minimum **NumPy wins** | 1,024 elements | 866.6 | 2,465.2 | 2.84× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 830.0 | 2,310.0 | 2.78× slower |
| fmin **NumPy wins** | 1,024 elements | 977.0 | 2,548.0 | 2.61× slower |
| fmin.different **NumPy wins** | 1,024 elements | 876.5 | 2,251.0 | 2.57× slower |
| floor **NumPy wins** | 1,024 elements | 741.2 | 1,862.1 | 2.51× slower |
| ceil **NumPy wins** | 1,024 elements | 818.6 | 2,055.3 | 2.51× slower |
| rint **NumPy wins** | 1,024 elements | 796.0 | 1,903.0 | 2.39× slower |
| fmax **NumPy wins** | 1,024 elements | 918.0 | 2,098.5 | 2.29× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 4,600.0 | 2.09× slower |
| trunc **NumPy wins** | 1,024 elements | 799.0 | 1,670.5 | 2.09× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,250.0 | 4,600.0 | 2.04× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,585.0 | 3,090.0 | 1.95× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,550.0 | 1.71× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 26,815.0 | 45,865.0 | 1.71× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,540.0 | 1.70× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,470.0 | 2,310.0 | 1.57× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,480.0 | 2,270.0 | 1.53× slower |
| Array method: max **NumPy wins** | 1,024 elements | 914.9 | 1,375.8 | 1.50× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,590.0 | 2,370.0 | 1.49× slower |
| Array method: min **NumPy wins** | 1,024 elements | 933.6 | 1,365.3 | 1.46× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,300.0 | 1.43× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 3,093.0 | 4,306.0 | 1.39× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,312.3 | 3,139.1 | 1.36× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,400.0 | 3,250.0 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,553.8 | 2,056.0 | 1.32× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,452.6 | 4,535.3 | 1.31× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,800.0 | 3,660.0 | 1.31× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,500.0 | 1,920.0 | 1.28× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 6,100.0 | 1.27× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,230.0 | 5,360.0 | 1.27× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 5,300.0 | 1.26× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,320.0 | 1,660.0 | 1.26× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 23,150.0 | 29,110.0 | 1.26× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,434.5 | 19,301.0 | 1.25× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,440.0 | 1,800.0 | 1.25× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,470.0 | 1,830.0 | 1.24× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 670.0 | 830.0 | 1.24× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 26,500.0 | 1.23× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 6,500.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,200.0 | 26,000.0 | 1.23× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 6,600.0 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,000.0 | 26,800.0 | 1.22× slower |
| isnan **NumPy wins** | 1,024 elements | 1,060.0 | 1,281.0 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 5,300.0 | 1.20× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,183.3 | 1,421.0 | 1.20× slower |
| equal **NumPy wins** | 1,024 elements | 726.5 | 868.2 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 7,400.0 | 1.19× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 26,700.0 | 1.19× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 5,200.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 5,900.0 | 1.18× slower |
| not equal **NumPy wins** | 1,024 elements | 802.5 | 937.0 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 5,900.0 | 1.16× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,581.2 | 9,808.7 | 1.14× slower |
| round **NumPy wins** | 1,024 elements | 1,534.0 | 1,747.2 | 1.14× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 9,100.0 | 10,310.0 | 1.13× slower |
| around **NumPy wins** | 1,024 elements | 1,750.5 | 1,975.0 | 1.13× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,121.8 | 9,139.5 | 1.13× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 4,350.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 24,000.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,750.0 | 24,150.0 | 1.11× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,200.0 | 9,100.0 | 1.11× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 261.7 | 286.5 | 1.09× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,200.0 | 15,450.0 | 1.09× slower |
| Output reuse: hypot **NumPy wins** | 512 × 3, float64 | 7,565.0 | 8,230.0 | 1.09× slower |
| divide **NumPy wins** | 1,024 elements | 1,004.2 | 1,082.8 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 24,100.0 | 1.07× slower |
| sqrt out **NumPy wins** | 512 elements | 840.0 | 890.0 | 1.06× slower |
| Array method: tolist.rows.int **NumPy wins** | 1,024 × 3 int64 | 73,681.0 | 77,827.0 | 1.06× slower |
| logical or **NumPy wins** | 1,024 elements | 1,630.0 | 1,715.1 | 1.05× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 6,400.0 | 1.05× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 6,500.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,900.0 | 24,000.0 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,230.0 | 19,060.0 | 1.05× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 9,850.0 | 10,230.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 56,350.0 | 58,400.0 | 1.04× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 4,400.0 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,500.0 | 12,900.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 55,400.0 | 57,100.0 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 27,200.0 | 27,860.0 | 1.02× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 4,500.0 | 1.02× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,270.0 | 6,400.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 98.0 | 100.0 | 1.02× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,900.0 | 15,200.0 | 1.02× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,100.0 | 16,400.0 | 1.02× slower |
| less **NumPy wins** | 1,024 elements | 709.4 | 720.8 | 1.02× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,835.0 | 22,180.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 96.5 | 98.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 98.0 | 99.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 57.0 | 57.7 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,700.0 | 18,900.0 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,700.0 | 14,800.0 | 1.01× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 26,300.0 | 26,400.0 | 1.00× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,480.0 | 9,510.0 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 20,855.5 | 20,906.5 | 1.00× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,175.0 | 3,180.0 | 1.00× slower |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 5,200.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 5,300.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 7,000.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 6,000.0 | same speed |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 15,600.0 | same speed |
| ascontiguousarray | 3 elements | 98.0 | 98.0 | same speed |
| Output reuse: log10 | 512 × 3, float64 | 8,085.0 | 8,065.0 | 1.00× faster |
| random.rand | 1,024 elements | 7,303.0 | 7,274.0 | 1.00× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,345.0 | 3,330.0 | 1.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 16,000.0 | 1.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,400.0 | 7,350.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,500.0 | 20,300.0 | 1.01× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.0 | 9,700.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,100.0 | 18,900.0 | 1.01× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,200.0 | 9,100.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 16,900.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,220.0 | 12,030.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,200.0 | 24,800.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,300.0 | 27,800.0 | 1.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,640.0 | 73,255.0 | 1.02× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,305.0 | 13,050.0 | 1.02× faster |
| sin out | 512 elements | 3,020.0 | 2,960.0 | 1.02× faster |
| pow | 1,024 elements | 20,172.5 | 19,768.0 | 1.02× faster |
| log2 | 1,024 elements | 10,092.0 | 9,886.5 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 58.2 | 57.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 17,700.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 4,200.0 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 12,600.0 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,410.0 | 19,885.0 | 1.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,800.0 | 3,700.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 112.8 | 109.7 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,800.0 | 9,500.0 | 1.03× faster |
| arcsin | 1,024 elements | 7,330.5 | 7,091.5 | 1.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,750.0 | 74,050.0 | 1.04× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,460.0 | 9,120.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 94,395.5 | 90,707.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,900.0 | 24,800.0 | 1.04× faster |
| around.decimals | 1,024 elements | 4,214.5 | 4,033.5 | 1.04× faster |
| log1p | 1,024 elements | 8,006.0 | 7,635.5 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,300.0 | 20,300.0 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,800.0 | 16,900.0 | 1.05× faster |
| arctan | 1,024 elements | 5,495.0 | 5,211.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 8,900.0 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 17,800.0 | 1.06× faster |
| expm1 | 1,024 elements | 6,830.5 | 6,451.0 | 1.06× faster |
| exp | 1,024 elements | 6,157.0 | 5,794.0 | 1.06× faster |
| sinh | 1,024 elements | 8,791.0 | 8,241.5 | 1.07× faster |
| Output reuse: log | 512 × 3, float64 | 8,265.0 | 7,730.0 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 17,100.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,050.0 | 1.07× faster |
| true divide | 1,024 elements | 1,162.9 | 1,083.5 | 1.07× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,710.0 | 1,590.0 | 1.08× faster |
| arctan2 | 1,024 elements | 13,902.0 | 12,909.5 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: cos | 512 × 3, float64 | 4,535.0 | 4,210.0 | 1.08× faster |
| arccos | 1,024 elements | 6,696.7 | 6,199.7 | 1.08× faster |
| log10 | 1,024 elements | 6,518.5 | 6,024.5 | 1.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 3,600.0 | 1.08× faster |
| power | 1,024 elements | 20,071.5 | 18,522.0 | 1.08× faster |
| Output reuse: sin | 512 × 3, float64 | 4,975.0 | 4,585.0 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 9,000.0 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| tan | 1,024 elements | 6,441.3 | 5,892.7 | 1.09× faster |
| divmod | 1,024 elements | 14,232.0 | 12,994.0 | 1.10× faster |
| Output reuse: exp | 512 × 3, float64 | 8,560.0 | 7,800.0 | 1.10× faster |
| log | 1,024 elements | 6,262.5 | 5,696.5 | 1.10× faster |
| hypot | 1,024 elements | 5,474.5 | 4,966.6 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 8,800.0 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 8,800.0 | 1.10× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,545.0 | 1,400.0 | 1.10× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 17,100.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,020.0 | 21,575.0 | 1.11× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,320.0 | 7,470.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 18,700.0 | 1.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,270.0 | 74,465.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 341.6 | 305.2 | 1.12× faster |
| greater | 1,024 elements | 722.6 | 643.1 | 1.12× faster |
| Output reuse: equal | 512 × 3, float64 | 940.0 | 835.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 18,700.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 18,600.0 | 1.13× faster |
| operator.divmod | 1,024 elements | 9,214.7 | 8,122.1 | 1.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,235.0 | 74,125.0 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,800.0 | 9,500.0 | 1.14× faster |
| Array method: tolist | 3 elements | 150.1 | 131.6 | 1.14× faster |
| interp | 1,024 elements | 8,051.0 | 7,057.5 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 3,500.0 | 1.14× faster |
| Output reuse: greater | 512 × 3, float64 | 930.0 | 810.0 | 1.15× faster |
| floor divide | 1,024 elements | 14,617.0 | 12,719.0 | 1.15× faster |
| integer divmod | 1,024 elements, int64 | 9,407.0 | 8,166.1 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| integer equal | 1,024 elements, int64 | 777.1 | 672.6 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 18,200.0 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,650.0 | 18,600.0 | 1.16× faster |
| round.decimals | 1,024 elements | 4,362.5 | 3,744.0 | 1.17× faster |
| ptp | 1,024 elements | 3,285.5 | 2,819.5 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 8,200.0 | 1.17× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 810.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 17,991.0 | 15,281.5 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 18,600.0 | 1.18× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.0 | 810.0 | 1.19× faster |
| vecdot | 1,024 elements | 1,019.5 | 860.0 | 1.19× faster |
| left shift | 1,024 elements | 1,591.6 | 1,341.0 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 18,600.0 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 804.7 | 673.3 | 1.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,250.0 | 18,550.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| isfinite | 1,024 elements | 1,091.5 | 907.5 | 1.20× faster |
| integer greater | 1,024 elements, int64 | 790.2 | 656.9 | 1.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,800.0 | 1.21× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 3,800.0 | 1.21× faster |
| logical not | 1,024 elements | 1,324.9 | 1,090.7 | 1.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,700.0 | 1.22× faster |
| integer less | 1,024 elements, int64 | 821.1 | 674.9 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 205.5 | 168.5 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 4,900.0 | 1.22× faster |
| integer less equal | 1,024 elements, int64 | 828.3 | 673.7 | 1.23× faster |
| integer greater equal | 1,024 elements, int64 | 811.9 | 660.2 | 1.23× faster |
| sign | 1,024 elements | 1,585.7 | 1,288.7 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| sin | 1,024 elements | 4,300.2 | 3,492.0 | 1.23× faster |
| amax | 1,024 elements | 1,658.7 | 1,341.6 | 1.24× faster |
| greater equal | 1,024 elements | 704.9 | 569.1 | 1.24× faster |
| Array method: transpose | 3 elements | 259.5 | 209.0 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 3,700.0 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 650.0 | 1.25× faster |
| random.uniform | 1,024 elements | 9,364.0 | 7,506.5 | 1.25× faster |
| Array method: transpose | 1,024 elements | 256.5 | 205.5 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 4,400.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| operator.left shift | 1,024 elements | 1,869.2 | 1,492.5 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,700.0 | 20,500.0 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 85,963.5 | 68,466.5 | 1.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 3,500.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,600.0 | 18,750.0 | 1.26× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,275.0 | 2,600.0 | 1.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,300.0 | 5,000.0 | 1.26× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 730.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,000.0 | 17,450.0 | 1.26× faster |
| cos | 1,024 elements | 4,629.6 | 3,671.7 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,480.0 | 11,480.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,470.0 | 11,470.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 25,750.0 | 20,350.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,500.0 | 1.27× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,919.0 | 46,325.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,300.0 | 1.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 5,500.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 7,600.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,350.0 | 3,400.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 7,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,200.0 | 1.28× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,860.0 | 4,560.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| less equal | 1,024 elements | 800.1 | 622.3 | 1.29× faster |
| integer operator.negative | 1,024 elements, int64 | 722.6 | 557.6 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 3,700.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 3,700.0 | 1.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,050.0 | 5,400.0 | 1.31× faster |
| integer operator.not equal | 1,024 elements, int64 | 878.5 | 670.7 | 1.31× faster |
| amin | 1,024 elements | 1,680.7 | 1,282.2 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 838.0 | 639.1 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,450.0 | 17,100.0 | 1.31× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,420.0 | 4,890.0 | 1.31× faster |
| isinf | 1,024 elements | 1,098.0 | 835.5 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,500.0 | 19,300.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,700.0 | 17,900.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,700.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,900.0 | 7,450.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,950.0 | 19,400.0 | 1.34× faster |
| Output reuse: less equal | 512 × 3, float64 | 980.0 | 730.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 7,500.0 | 1.35× faster |
| right shift | 1,024 elements | 2,212.3 | 1,641.9 | 1.35× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,360.0 | 1,750.0 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 3,700.0 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 3,400.0 | 1.35× faster |
| clip | 1,024 elements | 2,953.1 | 2,169.1 | 1.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,300.0 | 1.36× faster |
| integer operator.less | 1,024 elements, int64 | 962.7 | 705.3 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,600.0 | 1,900.0 | 1.37× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,560.0 | 1,140.0 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,700.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,350.0 | 7,550.0 | 1.37× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,940.0 | 2,140.0 | 1.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,400.0 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 887.1 | 640.2 | 1.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,100.0 | 1.39× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 410.0 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 410.0 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,300.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| integer operator.greater equal | 1,024 elements, int64 | 991.1 | 707.1 | 1.40× faster |
| float64 | scalar 1,024 | 135.5 | 96.5 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,700.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,700.0 | 1.41× faster |
| Array method: reshape | 1,024 elements | 232.2 | 165.1 | 1.41× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,870.0 | 2,040.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 7,300.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 1,700.0 | 1.41× faster |
| float64 | scalar 3 | 133.5 | 94.5 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,150.0 | 4,350.0 | 1.41× faster |
| copysign | 1,024 elements | 2,899.5 | 2,049.0 | 1.42× faster |
| integer operator.greater | 1,024 elements, int64 | 952.2 | 670.8 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,100.0 | 13,450.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,450.0 | 1.42× faster |
| bincount | 1,024 elements | 1,647.5 | 1,155.0 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,850.0 | 6,900.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| Output reuse: log1p | 8 × 3, float64 | 545.0 | 380.0 | 1.43× faster |
| count nonzero | 1,024 elements | 1,050.5 | 730.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| operator.right shift | 1,024 elements | 1,955.4 | 1,355.9 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 7,000.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,850.0 | 13,050.0 | 1.44× faster |
| operator.floordiv | 1,024 elements | 8,748.7 | 6,046.3 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,000.0 | 14,500.0 | 1.45× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,110.0 | 21,440.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,300.0 | 1.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,285.0 | 4,320.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,500.0 | 1.46× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 370.0 | 1.46× faster |
| integer negative | 1,024 elements, int64 | 691.6 | 472.5 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,150.0 | 14,400.0 | 1.47× faster |
| Output reuse: isinf | 512 × 3, float64 | 720.0 | 490.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,755.0 | 4,595.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,300.0 | 3,600.0 | 1.47× faster |
| iterable | 3 elements | 130.0 | 88.0 | 1.48× faster |
| Output reuse: isnan | 512 × 3, float64 | 710.0 | 480.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 2,700.0 | 1.48× faster |
| Output reuse: exp | 8 × 3, float64 | 490.0 | 330.0 | 1.48× faster |
| signbit | 1,024 elements | 1,054.0 | 707.5 | 1.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,400.0 | 2,950.0 | 1.49× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 171.0 | 114.5 | 1.49× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 970.0 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,690.0 | 1,130.0 | 1.50× faster |
| concatenate | 3 elements | 824.5 | 550.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 3,200.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 3,000.0 | 2,000.0 | 1.50× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.0 | 480.0 | 1.50× faster |
| iterable | 1,024 elements | 131.5 | 87.5 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,675.0 | 1,110.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,600.0 | 14,300.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 4,700.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 4,500.0 | 1.51× faster |
| Arguments: fromiter count | 512 Python integers | 8,785.0 | 5,810.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,500.0 | 1.51× faster |
| pow | 3 elements | 524.0 | 346.0 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 3,300.0 | 1.52× faster |
| multiply | 3 elements | 460.4 | 303.8 | 1.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 2,700.0 | 1.52× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,350.0 | 13,400.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 2,500.0 | 1.52× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 335.0 | 1.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,250.0 | 820.0 | 1.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,075.0 | 18,345.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,500.0 | 15,350.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,700.0 | 15,450.0 | 1.53× faster |
| Arguments: bincount weights | 512 elements | 1,220.0 | 795.0 | 1.53× faster |
| fromiter | 1,024 elements | 17,833.5 | 11,574.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 4,400.0 | 1.55× faster |
| power | 3 elements | 535.6 | 345.7 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 3,800.0 | 1.55× faster |
| flip | 3 elements | 500.0 | 322.0 | 1.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,290.0 | 830.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,600.0 | 1.56× faster |
| flip | 1,024 elements | 498.5 | 319.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,700.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 4,400.0 | 1.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,980.0 | 1,900.0 | 1.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 452.6 | 288.0 | 1.57× faster |
| random.seed | seed value | 1,509.5 | 960.5 | 1.57× faster |
| random.randint | 1,024 elements | 12,443.5 | 7,914.5 | 1.57× faster |
| Output reuse: divide | 512 × 3, float64 | 1,480.0 | 940.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 3,100.0 | 1.58× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,360.0 | 860.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,900.0 | 15,100.0 | 1.58× faster |
| remainder | 3 elements | 473.8 | 298.4 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,375.0 | 3,990.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,450.0 | 13,400.0 | 1.60× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,780.0 | 2,360.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,650.0 | 2,900.0 | 1.60× faster |
| Array method: reshape | 3 elements | 232.7 | 145.1 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 3,800.0 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 829.5 | 516.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,500.0 | 15,800.0 | 1.61× faster |
| subtract | 3 elements | 512.3 | 317.4 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,230.0 | 760.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 3,450.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| Array method: prod | 1,024 elements | 1,868.5 | 1,148.5 | 1.63× faster |
| arange | 1,024 elements | 819.8 | 503.7 | 1.63× faster |
| integer minimum | 1,024 elements, int64 | 844.4 | 518.8 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,700.0 | 12,700.0 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.0 | 650.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| atleast 1d | 3 elements | 320.0 | 195.5 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 475.0 | 290.0 | 1.64× faster |
| atleast 1d | 1,024 elements | 319.5 | 195.0 | 1.64× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,400.0 | 1.64× faster |
| frombuffer.writable | 3 elements | 269.5 | 164.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,750.0 | 14,400.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,450.0 | 3,300.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,050.0 | 16,350.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,400.0 | 17,700.0 | 1.66× faster |
| mod | 3 elements | 506.5 | 304.3 | 1.66× faster |
| frombuffer.writable | 1,024 elements | 270.5 | 162.5 | 1.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,350.0 | 15,150.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,600.0 | 17,650.0 | 1.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,200.0 | 16,200.0 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,600.0 | 17,600.0 | 1.68× faster |
| Array method: ravel | 3 elements | 163.9 | 97.4 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| Array method: ravel | 1,024 elements | 157.2 | 93.1 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,150.0 | 11,900.0 | 1.69× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 490.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,650.0 | 970.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,250.0 | 11,300.0 | 1.70× faster |
| bitwise and | 1,024 elements | 1,145.9 | 670.3 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,100.0 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,800.0 | 14,500.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,800.0 | 13,900.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 3,500.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,850.0 | 13,900.0 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,950.0 | 15,100.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,200.0 | 1.72× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 1,178.3 | 683.8 | 1.72× faster |
| negative | 1,024 elements | 729.8 | 422.6 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 2,750.0 | 1.73× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,600.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,176.7 | 679.6 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| nvarray | 3 elements | 194.4 | 112.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,400.0 | 12,900.0 | 1.74× faster |
| add | 3 elements | 443.2 | 255.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,250.0 | 12,800.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 2,700.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,650.0 | 14,700.0 | 1.74× faster |
| integer abs | 1,024 elements, int64 | 1,186.7 | 679.2 | 1.75× faster |
| frombuffer | 3 elements | 280.5 | 160.5 | 1.75× faster |
| frombuffer | 1,024 elements | 281.5 | 161.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 450.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,500.0 | 3,700.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 3,300.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,100.0 | 4,600.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 760.0 | 430.0 | 1.77× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,309.0 | 2,433.6 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,700.0 | 1.78× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,185.1 | 665.1 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| zeros | 3 elements | 195.5 | 109.6 | 1.78× faster |
| empty | 3 elements | 191.7 | 107.2 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,263.3 | 706.4 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,488.6 | 4,186.4 | 1.79× faster |
| logical or | 3 elements | 437.7 | 244.5 | 1.79× faster |
| where(condition): 1d | 8 elements | 430.0 | 240.0 | 1.79× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,665.0 | 2,600.0 | 1.79× faster |
| fabs | 3 elements | 447.5 | 249.0 | 1.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,680.0 | 15,400.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: invert | 512 × 3, int64 | 1,170.0 | 650.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,500.0 | 4,700.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,890.0 | 7,110.0 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,653.4 | 1,462.8 | 1.81× faster |
| Output reuse: tan | 8 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| var | 1,024 elements | 12,672.5 | 6,974.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| unique | 1,024 elements | 14,272.5 | 7,827.3 | 1.82× faster |
| interp.periodic | 1,024 elements | 51,649.5 | 28,323.5 | 1.82× faster |
| size | 3 elements | 250.0 | 137.0 | 1.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 2,000.0 | 1.83× faster |
| integer floor divide | 3 elements, int64 | 452.4 | 247.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| subtract | 1,024 elements | 873.2 | 475.6 | 1.84× faster |
| integer true divide | 1,024 elements, int64 | 2,734.5 | 1,489.1 | 1.84× faster |
| floor divide | 3 elements | 457.3 | 248.9 | 1.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,775.0 | 15,105.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,050.0 | 2,200.0 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,050.0 | 570.0 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 830.0 | 450.0 | 1.84× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 3,300.0 | 1.85× faster |
| remainder | 1,024 elements | 14,892.0 | 8,050.4 | 1.85× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,730.0 | 935.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,200.0 | 5,500.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,100.0 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| abs | 1,024 elements | 753.0 | 405.0 | 1.86× faster |
| operator.xor | 1,024 elements | 1,313.5 | 706.1 | 1.86× faster |
| squeeze | 1 × 3 | 380.0 | 204.0 | 1.86× faster |
| ndim | 3 elements | 210.5 | 113.0 | 1.86× faster |
| trunc | 3 elements | 435.0 | 233.5 | 1.86× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 3,700.0 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 1,900.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,300.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| absolute | 1,024 elements | 794.3 | 424.8 | 1.87× faster |
| copysign | 3 elements | 475.0 | 254.0 | 1.87× faster |
| add | 1,024 elements | 827.4 | 442.1 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 5,500.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: stack | 512 × 3, float64 | 7,770.0 | 4,140.0 | 1.88× faster |
| Arguments: take clip | 8 × 3, float64 | 1,240.0 | 660.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,500.0 | 1.88× faster |
| ndim | 1,024 elements | 211.5 | 112.5 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,651.6 | 878.3 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,550.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,830.0 | 15,220.0 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 380.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| multiply | 1,024 elements | 961.6 | 507.4 | 1.90× faster |
| fromiter | 3 elements | 670.5 | 353.5 | 1.90× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,430.0 | 1,280.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,050.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,800.0 | 4,100.0 | 1.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 410.0 | 1.90× faster |
| true divide | 3 elements | 451.0 | 236.3 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 1,900.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,600.0 | 1.92× faster |
| isscalar | 3 elements | 666.0 | 346.0 | 1.92× faster |
| empty like | 3 elements | 349.5 | 181.5 | 1.93× faster |
| fmax | 3 elements | 477.5 | 247.5 | 1.93× faster |
| zeros | 1,024 elements | 335.1 | 173.6 | 1.93× faster |
| isscalar | 1,024 elements | 666.5 | 344.0 | 1.94× faster |
| diagonal | 32 × 32 | 728.5 | 375.5 | 1.94× faster |
| Array protocol: unpickle | 3 int64 elements | 4,018.4 | 2,068.1 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,700.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 2,189.8 | 1,123.4 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 410.0 | 1.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,445.0 | 6,890.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,150.0 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,300.0 | 1.96× faster |
| arcsinh | 3 elements | 503.0 | 257.0 | 1.96× faster |
| array equal | 1,024 elements | 4,473.0 | 2,285.0 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 2,205.2 | 1,125.0 | 1.96× faster |
| diagonal | 1 × 3 | 718.5 | 365.5 | 1.97× faster |
| size | 1,024 elements | 260.5 | 132.5 | 1.97× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 2,526.4 | 1,282.1 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,700.0 | 5,400.0 | 1.98× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,350.0 | 3,200.0 | 1.98× faster |
| square | 3 elements | 472.0 | 237.5 | 1.99× faster |
| 2D vector addition | pre-existing rows | 474.0 | 238.2 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 485.3 | 243.3 | 1.99× faster |
| fmin | 3 elements | 492.5 | 246.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 3,400.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 700.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 800.0 | 2.00× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,300.0 | 650.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| divide | 3 elements | 428.6 | 213.9 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,170.0 | 2,570.0 | 2.01× faster |
| var | 3 elements | 10,581.0 | 5,253.0 | 2.01× faster |
| 3D vector subtraction | pre-existing rows | 482.7 | 239.4 | 2.02× faster |
| 3D vector addition | pre-existing rows | 487.8 | 241.1 | 2.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 400.0 | 2.02× faster |
| empty | 1,024 elements | 240.3 | 118.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 3,250.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 3,200.0 | 2.03× faster |
| rint | 3 elements | 418.5 | 205.5 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,700.0 | 2.04× faster |
| logical xor | 3 elements | 447.0 | 218.8 | 2.04× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,090.0 | 1,510.0 | 2.05× faster |
| 2D vector subtraction | pre-existing rows | 483.2 | 236.0 | 2.05× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,990.0 | 14,640.0 | 2.05× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,250.0 | 610.0 | 2.05× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,500.0 | 9,500.0 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| sinh | 3 elements | 422.5 | 205.5 | 2.06× faster |
| exp | 3 elements | 457.5 | 222.5 | 2.06× faster |
| bitwise or | 1,024 elements | 1,156.8 | 561.8 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 495.0 | 240.0 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.0 | 9,200.0 | 2.07× faster |
| bitwise not | 1,024 elements | 1,210.6 | 585.2 | 2.07× faster |
| mod | 1,024 elements | 16,691.0 | 8,059.3 | 2.07× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,875.0 | 1,870.0 | 2.07× faster |
| 2D vector component-wise multiplication | pre-existing rows | 496.2 | 239.1 | 2.08× faster |
| fmin.different | 3 elements | 446.5 | 215.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| arcsin | 3 elements | 465.5 | 224.0 | 2.08× faster |
| arctan | 3 elements | 385.0 | 185.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| normalize | 1,024 elements | 3,426.3 | 1,634.2 | 2.10× faster |
| expm1 | 3 elements | 464.5 | 221.5 | 2.10× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 195.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,370.0 | 2,550.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 2,800.0 | 2.11× faster |
| degrees | 3 elements | 387.7 | 183.8 | 2.11× faster |
| rad2deg | 3 elements | 387.0 | 183.4 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,600.0 | 2.12× faster |
| log1p | 3 elements | 475.5 | 224.5 | 2.12× faster |
| Array method: flatten | 3 elements | 286.6 | 135.3 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 2,100.0 | 2.12× faster |
| integer mod | 3 elements, int64 | 445.6 | 209.9 | 2.12× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,505.0 | 1,650.6 | 2.12× faster |
| Output reuse: sqrt | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,000.0 | 9,850.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,500.0 | 8,200.0 | 2.13× faster |
| array | 3 elements | 412.2 | 193.1 | 2.13× faster |
| Output reuse: take | 8 × 3, float64 | 1,900.0 | 890.0 | 2.13× faster |
| log10 | 3 elements | 462.5 | 216.5 | 2.14× faster |
| nvarray | 1,024 elements | 338.7 | 158.2 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,840.0 | 2,720.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,700.0 | 2.15× faster |
| Array method: copy | 3 elements | 281.3 | 130.7 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 3,200.0 | 2.16× faster |
| log2 | 3 elements | 483.0 | 224.0 | 2.16× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| deg2rad | 3 elements | 387.9 | 179.0 | 2.17× faster |
| atleast 2d | 3 elements | 651.0 | 300.0 | 2.17× faster |
| radians | 3 elements | 388.0 | 178.8 | 2.17× faster |
| log | 3 elements | 468.0 | 215.5 | 2.17× faster |
| integer remainder | 3 elements, int64 | 442.5 | 203.4 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 1,124.4 | 516.2 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,070.0 | 490.0 | 2.18× faster |
| sqrt out | 8 elements | 415.0 | 190.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,900.0 | 2,700.0 | 2.19× faster |
| invert | 1,024 elements | 1,045.6 | 478.0 | 2.19× faster |
| square | 1,024 elements | 856.5 | 391.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 3,650.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,400.0 | 12,500.0 | 2.19× faster |
| right shift | 3 elements | 454.7 | 207.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| prod | 1,024 elements | 2,729.0 | 1,240.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 2,850.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| bitwise invert | 1,024 elements | 1,079.3 | 487.1 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,600.0 | 12,000.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 3,200.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 2,000.0 | 2.23× faster |
| matmul | 1,024 elements | 1,079.1 | 483.7 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,140.0 | 510.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,050.0 | 12,100.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,650.0 | 2.24× faster |
| not equal | 3 elements | 517.9 | 230.9 | 2.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| cumprod | 1,024 elements | 5,607.8 | 2,491.5 | 2.25× faster |
| atleast 2d | 1,024 elements | 647.0 | 287.0 | 2.25× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,196.9 | 529.8 | 2.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,650.0 | 730.0 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 6,536.8 | 2,890.6 | 2.26× faster |
| bitwise xor | 3 elements | 425.2 | 187.7 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| integer power | 3 elements, int64 | 415.4 | 182.9 | 2.27× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,000.0 | 2,200.0 | 2.27× faster |
| arctan2 | 3 elements | 465.7 | 204.6 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,050.0 | 900.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 180.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,800.0 | 13,050.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| integer less | 3 elements, int64 | 432.8 | 189.3 | 2.29× faster |
| minimum | 3 elements | 467.7 | 203.9 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 340.0 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 418.7 | 182.5 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,600.0 | 12,900.0 | 2.29× faster |
| around.decimals | 3 elements | 2,534.0 | 1,102.5 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 473.5 | 205.9 | 2.30× faster |
| Output reuse: add | 512 × 3, float64 | 1,150.0 | 500.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,550.0 | 11,100.0 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 860.0 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| integer not equal | 3 elements, int64 | 432.1 | 187.1 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,900.0 | 11,200.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer pow | 3 elements, int64 | 425.9 | 183.6 | 2.32× faster |
| integer equal | 3 elements, int64 | 431.5 | 185.9 | 2.32× faster |
| integer less equal | 3 elements, int64 | 428.2 | 184.4 | 2.32× faster |
| maximum | 3 elements | 427.8 | 184.2 | 2.32× faster |
| isfinite | 3 elements | 472.0 | 202.5 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,100.0 | 900.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| less equal | 3 elements | 475.2 | 203.5 | 2.34× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 350.0 | 2.34× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 280.0 | 2.36× faster |
| isinf | 3 elements | 475.5 | 201.5 | 2.36× faster |
| floor | 3 elements | 404.6 | 171.2 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,400.0 | 2,700.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,400.0 | 2,700.0 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| bitwise and | 3 elements | 426.5 | 179.4 | 2.38× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 290.0 | 2.38× faster |
| signbit | 3 elements | 478.5 | 201.0 | 2.38× faster |
| greater | 3 elements | 439.2 | 184.1 | 2.39× faster |
| integer add | 3 elements, int64 | 422.5 | 176.7 | 2.39× faster |
| operator.floordiv | 3 elements | 501.6 | 209.7 | 2.39× faster |
| less | 3 elements | 436.8 | 182.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| nanmax | 1,024 elements, finite/NaN | 3,624.5 | 1,509.5 | 2.40× faster |
| equal | 3 elements | 439.0 | 182.8 | 2.40× faster |
| Array method: astype | 1,024 elements | 1,097.8 | 456.1 | 2.41× faster |
| greater equal | 3 elements | 436.6 | 181.2 | 2.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| left shift | 3 elements | 425.8 | 176.5 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 475.2 | 196.9 | 2.41× faster |
| hypot | 3 elements | 425.3 | 176.2 | 2.41× faster |
| nanmin | 1,024 elements, finite/NaN | 3,634.0 | 1,505.5 | 2.41× faster |
| dot | 1,024 elements | 888.6 | 368.0 | 2.41× faster |
| where(condition): 2d | 512 × 2 | 6,665.0 | 2,760.0 | 2.41× faster |
| integer operator.invert | 1,024 elements, int64 | 1,205.4 | 498.9 | 2.42× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,450.0 | 600.0 | 2.42× faster |
| concatenate | 1,024 elements | 1,577.0 | 652.0 | 2.42× faster |
| bitwise or | 3 elements | 434.6 | 179.2 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 668.5 | 275.0 | 2.43× faster |
| integer subtract | 3 elements, int64 | 432.0 | 177.7 | 2.43× faster |
| integer multiply | 3 elements, int64 | 429.2 | 176.3 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| isnan | 3 elements | 480.0 | 196.0 | 2.45× faster |
| Array method: astype | 3 elements | 381.3 | 155.3 | 2.46× faster |
| integer abs | 3 elements, int64 | 468.0 | 190.4 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| integer floor divide | 1,024 elements, int64 | 14,637.5 | 5,924.5 | 2.47× faster |
| copy | 3 elements | 520.5 | 210.5 | 2.47× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,050.0 | 2.48× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| Output reuse: round | 8 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| round.decimals | 3 elements | 2,888.0 | 1,165.5 | 2.48× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,399.9 | 564.5 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 2,500.0 | 2.48× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| transpose | 16 × 64 | 407.5 | 163.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,250.0 | 500.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| column stack | 1,024 elements | 3,872.0 | 1,548.5 | 2.50× faster |
| cos | 3 elements | 416.2 | 166.0 | 2.51× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,730.0 | 690.0 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,750.0 | 2.51× faster |
| integer operator.power | 3 elements, int64 | 509.7 | 201.9 | 2.52× faster |
| transpose | 1 × 3 | 407.0 | 161.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,450.0 | 570.0 | 2.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 2,900.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,700.0 | 2.56× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,175.0 | 1,630.0 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,700.0 | 3,000.0 | 2.57× faster |
| bitwise invert | 3 elements | 405.1 | 157.8 | 2.57× faster |
| squared length | 1,024 elements | 942.1 | 366.9 | 2.57× faster |
| arccos | 3 elements | 422.9 | 164.6 | 2.57× faster |
| logical and | 3 elements | 460.0 | 179.0 | 2.57× faster |
| tan | 3 elements | 399.7 | 155.5 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| arange | 3 elements | 466.0 | 181.1 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,500.0 | 2,900.0 | 2.59× faster |
| integer operator.less | 3 elements, int64 | 469.3 | 181.4 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,200.0 | 5,100.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| integer greater | 3 elements, int64 | 428.4 | 165.4 | 2.59× faster |
| isneginf | 1,024 elements | 2,875.0 | 1,109.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| integer divmod | 3 elements, int64 | 1,118.4 | 428.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,050.0 | 2,700.0 | 2.61× faster |
| bincount | 3 elements | 542.0 | 207.5 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 2,100.0 | 2.62× faster |
| result type | 3 elements | 212.2 | 81.0 | 2.62× faster |
| operator.matmul | 1,024 elements | 1,087.5 | 414.5 | 2.62× faster |
| integer operator.remainder | 3 elements, int64 | 606.9 | 230.4 | 2.63× faster |
| operator.divmod | 3 elements | 1,180.4 | 447.8 | 2.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,935.0 | 1,490.0 | 2.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| squeeze | 1 × 16 × 64 | 399.5 | 151.0 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.0 | 290.0 | 2.66× faster |
| ceil | 3 elements | 488.7 | 183.6 | 2.66× faster |
| sin | 3 elements | 394.9 | 148.1 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| integer absolute | 3 elements, int64 | 412.1 | 154.3 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 493.0 | 184.5 | 2.67× faster |
| sign | 3 elements | 400.6 | 149.9 | 2.67× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 31,950.0 | 11,900.0 | 2.68× faster |
| integer operator.greater | 3 elements, int64 | 482.8 | 179.5 | 2.69× faster |
| integer positive | 3 elements, int64 | 386.1 | 143.4 | 2.69× faster |
| result type | 1,024 elements | 217.3 | 80.7 | 2.69× faster |
| positive | 3 elements | 397.3 | 147.3 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,000.0 | 2.70× faster |
| unravel index | 3 elements | 861.5 | 318.5 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,150.0 | 1,900.0 | 2.71× faster |
| shape | 3 elements | 236.0 | 87.0 | 2.71× faster |
| indices | 32 × 32 | 4,287.5 | 1,580.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| invert | 3 elements | 394.5 | 145.1 | 2.72× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,360.0 | 11,530.0 | 2.72× faster |
| integer negative | 3 elements, int64 | 389.5 | 143.2 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| Arguments: interp period | 512 elements | 21,660.0 | 7,950.0 | 2.72× faster |
| count nonzero | 3 elements | 319.0 | 117.0 | 2.73× faster |
| shape | 1,024 elements | 237.5 | 87.0 | 2.73× faster |
| inner | 1,024 elements | 1,095.5 | 401.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| operator.right shift | 3 elements | 467.5 | 170.6 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,020.0 | 370.0 | 2.76× faster |
| Array method: copy | 1,024 elements | 548.9 | 199.1 | 2.76× faster |
| nonzero | 3 elements | 603.0 | 218.0 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| Output reuse: amax | 512 × 3, float64 | 15,320.0 | 5,510.0 | 2.78× faster |
| nonzero | 1,024 elements | 4,652.5 | 1,670.5 | 2.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,620.0 | 940.0 | 2.79× faster |
| integer minimum | 3 elements, int64 | 427.8 | 153.3 | 2.79× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,526.0 | 546.7 | 2.79× faster |
| operator.left shift | 3 elements | 510.3 | 182.3 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| interp.unordered | 1,024 elements | 38,717.5 | 13,773.0 | 2.81× faster |
| integer operator.not equal | 3 elements, int64 | 476.6 | 169.5 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| bitwise not | 3 elements | 454.2 | 161.3 | 2.82× faster |
| variable-count repeat | 512 elements, float64, reversed | 19,300.0 | 6,850.0 | 2.82× faster |
| operator.xor | 3 elements | 549.0 | 194.7 | 2.82× faster |
| integer maximum | 3 elements, int64 | 429.9 | 152.3 | 2.82× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,549.0 | 11,857.0 | 2.83× faster |
| integer operator.bitwise and | 3 elements, int64 | 507.8 | 179.3 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| linspace: dtype=int64 | 512 samples | 8,845.0 | 3,120.0 | 2.83× faster |
| Array method: flatten | 1,024 elements | 574.0 | 202.3 | 2.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,100.0 | 4,600.0 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| integer operator.greater equal | 3 elements, int64 | 486.2 | 170.4 | 2.85× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,200.0 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 469.7 | 163.9 | 2.87× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,250.0 | 4,600.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,850.0 | 4,800.0 | 2.89× faster |
| Array protocol: iter | 1,024 int64 elements | 33,562.0 | 11,629.5 | 2.89× faster |
| logical not | 3 elements | 408.2 | 140.6 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 2,100.0 | 2.90× faster |
| Arguments: searchsorted right | 512 elements | 1,220.0 | 420.0 | 2.90× faster |
| reshape | 1,024 elements | 733.5 | 252.5 | 2.90× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.multiply | 3 elements, int64 | 506.7 | 173.5 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| squared distance | 1,024 elements | 2,167.7 | 737.4 | 2.94× faster |
| Array method: sum | 1,024 elements | 1,044.3 | 355.2 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 19,200.0 | 6,500.0 | 2.95× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,500.0 | 2.96× faster |
| abs | 3 elements | 407.4 | 137.2 | 2.97× faster |
| absolute | 3 elements | 406.4 | 136.8 | 2.97× faster |
| 2D vector absolute value | pre-existing rows | 411.0 | 138.3 | 2.97× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,350.0 | 1,800.0 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,950.0 | 2.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,344.6 | 451.0 | 2.98× faster |
| array equiv | 1,024 elements | 4,471.5 | 1,499.0 | 2.98× faster |
| 3D vector absolute value | pre-existing rows | 413.2 | 138.3 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 720.0 | 240.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 18,350.0 | 6,100.0 | 3.01× faster |
| flatnonzero | 1,024 elements | 5,019.0 | 1,668.0 | 3.01× faster |
| sqrt | 3 elements | 397.3 | 132.0 | 3.01× faster |
| where | 1,024 elements | 2,213.3 | 732.8 | 3.02× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| Output reuse: clip | 8 × 3, float64 | 2,100.0 | 690.0 | 3.04× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,450.0 | 800.0 | 3.06× faster |
| negative | 3 elements | 408.1 | 133.2 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| linspace: dtype=float64 | 512 samples | 7,060.0 | 2,300.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,185.0 | 710.0 | 3.08× faster |
| empty like | 1,024 elements | 537.5 | 174.5 | 3.08× faster |
| variable-count repeat | 512 elements, int64, contiguous | 18,500.0 | 6,000.0 | 3.08× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| integer add | 1,024 elements, int64 | 1,116.5 | 361.2 | 3.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,000.0 | 4,500.0 | 3.11× faster |
| integer subtract | 1,024 elements, int64 | 1,165.1 | 372.7 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,850.0 | 1,550.0 | 3.13× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 310.0 | 3.13× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| Array method: prod | 3 elements | 706.5 | 225.0 | 3.14× faster |
| Output reuse: amin | 512 × 3, float64 | 15,865.0 | 5,050.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| integer operator.add | 3 elements, int64 | 498.9 | 157.9 | 3.16× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 904.8 | 285.9 | 3.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 4,100.0 | 3.17× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,015.0 | 4,730.0 | 3.17× faster |
| bool | scalar 1,024 | 280.0 | 88.0 | 3.18× faster |
| integer operator.invert | 3 elements, int64 | 442.2 | 138.9 | 3.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,090.0 | 655.0 | 3.19× faster |
| copy | 1,024 elements | 882.0 | 276.0 | 3.20× faster |
| reshape | 3 elements | 763.0 | 238.5 | 3.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,155.0 | 360.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 513.1 | 159.4 | 3.22× faster |
| bool | scalar 3 | 280.5 | 87.0 | 3.22× faster |
| integer operator.positive | 3 elements, int64 | 471.1 | 146.1 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,250.0 | 4,100.0 | 3.23× faster |
| take | 1,024 elements | 4,221.0 | 1,305.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 945.5 | 292.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 4,000.0 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| integer operator.absolute | 3 elements, int64 | 459.0 | 141.0 | 3.26× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.0 | 310.0 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 601.5 | 184.5 | 3.26× faster |
| frombuffer.offset | 3 elements | 597.0 | 183.0 | 3.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,560.0 | 1,090.0 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| integer operator.less equal | 3 elements, int64 | 519.8 | 158.9 | 3.27× faster |
| 2D vector unary plus | pre-existing rows | 431.6 | 131.9 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 4,400.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,450.0 | 4,400.0 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 4,100.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,685.0 | 2,940.0 | 3.29× faster |
| random.rand | 3 elements | 680.5 | 206.5 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,950.0 | 1,500.0 | 3.30× faster |
| integer operator.add | 1,024 elements, int64 | 1,160.2 | 351.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| in-place power | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,350.0 | 3,700.0 | 3.34× faster |
| array equiv | 3 elements | 4,185.0 | 1,252.0 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,600.0 | 4,050.0 | 3.36× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,990.0 | 890.0 | 3.36× faster |
| Arguments: index range | 512 × 3, float64 | 29,925.0 | 8,905.0 | 3.36× faster |
| isclose | 1,024 elements | 20,181.0 | 6,000.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| Arguments: index range | 8 × 3, float64 | 2,290.0 | 680.0 | 3.37× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Array method: all | 1,024 elements | 2,590.8 | 764.8 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,480.0 | 730.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,950.0 | 3,800.0 | 3.41× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 355.0 | 3.41× faster |
| 3D vector unary plus | pre-existing rows | 431.9 | 126.7 | 3.41× faster |
| column stack | 3 elements | 2,427.5 | 711.5 | 3.41× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 205.0 | 3.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,310.0 | 675.0 | 3.42× faster |
| array equal | 3 elements | 1,808.0 | 527.5 | 3.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,500.0 | 3.43× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,650.0 | 770.0 | 3.44× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,760.0 | 510.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,200.0 | 4,100.0 | 3.46× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,390.0 | 690.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| linspace: dtype=bool | 512 samples | 8,310.0 | 2,390.0 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,650.0 | 4,500.0 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,700.0 | 4,500.0 | 3.49× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,400.0 | 4,400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,400.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,500.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| eye | 32 × 32 | 1,755.5 | 501.0 | 3.50× faster |
| Array method: min | 3 elements | 685.6 | 195.6 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,050.0 | 4,000.0 | 3.51× faster |
| fliplr | 1,024 elements | 433.5 | 123.0 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 4,300.0 | 3.53× faster |
| unique: return counts | 512 elements | 14,860.0 | 4,195.0 | 3.54× faster |
| linspace: retstep=True | 512 samples | 6,580.0 | 1,850.0 | 3.56× faster |
| Array method: max | 3 elements | 703.3 | 197.7 | 3.56× faster |
| fliplr | 3 elements | 436.5 | 122.5 | 3.56× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,300.0 | 4,000.0 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,400.0 | 4,300.0 | 3.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,480.0 | 1,250.0 | 3.58× faster |
| isposinf | 1,024 elements | 3,548.5 | 990.0 | 3.58× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 401.5 | 112.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,950.0 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,250.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 2,100.0 | 3.62× faster |
| outer | 1,024 elements | 17,939.0 | 4,954.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,035.0 | 1,940.0 | 3.63× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,745.0 | 480.0 | 3.64× faster |
| moveaxis | 1 × 3 | 2,469.5 | 678.0 | 3.64× faster |
| moveaxis | 16 × 64 | 2,529.5 | 694.0 | 3.64× faster |
| vstack | 1,024 elements | 3,687.5 | 1,010.5 | 3.65× faster |
| integer operator.negative | 3 elements, int64 | 466.5 | 127.3 | 3.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 770.0 | 210.0 | 3.67× faster |
| cumsum | 1,024 elements | 4,552.5 | 1,234.5 | 3.69× faster |
| divmod | 3 elements | 1,129.0 | 305.8 | 3.69× faster |
| vstack | 3 elements | 2,577.0 | 698.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,800.0 | 2,100.0 | 3.71× faster |
| int64 | scalar 3 | 334.5 | 90.0 | 3.72× faster |
| 2D vector negation | pre-existing rows | 444.0 | 119.4 | 3.72× faster |
| identity | 2 × 2 | 1,737.0 | 467.0 | 3.72× faster |
| 3D vector negation | pre-existing rows | 450.0 | 120.2 | 3.74× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,810.0 | 750.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,500.0 | 4,400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: sum | 512 × 3, float64 | 7,055.0 | 1,880.0 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 617.0 | 164.2 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| int64 | scalar 1,024 | 337.0 | 89.5 | 3.77× faster |
| eye | 2 × 2 | 1,513.0 | 401.0 | 3.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 630.0 | 3.78× faster |
| Array method: any | 3 elements | 1,394.0 | 369.0 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,004.0 | 265.7 | 3.78× faster |
| diag | 3 elements | 1,363.0 | 360.5 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,130.0 | 3,460.0 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,031.4 | 271.4 | 3.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,755.0 | 1,250.0 | 3.80× faster |
| diff | 3 elements | 2,220.0 | 583.5 | 3.80× faster |
| allclose | 1,024 elements | 22,275.5 | 5,854.0 | 3.81× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,032.1 | 270.3 | 3.82× faster |
| 3D vector subtraction | existing row, tuple as right operand | 836.3 | 218.9 | 3.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,670.0 | 960.0 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,036.0 | 270.5 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,046.3 | 272.2 | 3.84× faster |
| diag | 32 elements | 1,737.5 | 452.0 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,061.7 | 276.0 | 3.85× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,035.7 | 269.1 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| flatnonzero | 3 elements | 1,167.5 | 302.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 750.0 | 3.87× faster |
| intp | scalar 3 | 329.0 | 85.0 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,050.4 | 271.2 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 775.0 | 200.0 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,300.0 | 3.88× faster |
| trace | 32 × 32 | 1,274.5 | 328.0 | 3.89× faster |
| distance | 1,024 elements | 3,105.5 | 799.1 | 3.89× faster |
| intp | scalar 1,024 | 330.5 | 85.0 | 3.89× faster |
| linspace: endpoint=False | 512 samples | 5,640.0 | 1,450.0 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,071.5 | 275.3 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,750.0 | 4,300.0 | 3.90× faster |
| Array protocol: contains | 1,024 int64 elements | 2,607.2 | 669.0 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,072.9 | 275.1 | 3.90× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,850.0 | 730.0 | 3.90× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,069.5 | 273.5 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,850.0 | 4,300.0 | 3.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,072.7 | 272.6 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,065.1 | 270.5 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,032.5 | 261.9 | 3.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,710.0 | 940.0 | 3.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 1,900.0 | 3.95× faster |
| identity | 32 × 32 | 2,303.0 | 582.0 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,087.4 | 274.4 | 3.96× faster |
| unique: return index | 512 elements | 16,900.0 | 4,260.0 | 3.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.0 | 3,300.0 | 3.97× faster |
| Output reuse: take | 512 × 3, float64 | 6,130.0 | 1,540.0 | 3.98× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 1,175.0 | 3.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,040.0 | 1,765.0 | 3.99× faster |
| integer operator.true divide | 3 elements, int64 | 1,145.2 | 287.1 | 3.99× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,530.0 | 1,885.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,065.0 | 266.1 | 4.00× faster |
| positive | 1,024 elements | 848.1 | 211.5 | 4.01× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,850.0 | 1,700.0 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 800.6 | 197.9 | 4.05× faster |
| rad2deg | 1,024 elements | 2,066.1 | 509.0 | 4.06× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,630.0 | 400.0 | 4.08× faster |
| determinant | 32 × 32 | 10,898.0 | 2,646.7 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D vector subtraction | existing row, tuple as right operand | 809.1 | 196.0 | 4.13× faster |
| 3D vector addition | existing row, tuple as right operand | 829.8 | 200.6 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,400.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,850.0 | 1,170.0 | 4.15× faster |
| Arguments: searchsorted right | 8 elements | 1,120.0 | 270.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,650.0 | 1,600.0 | 4.16× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,290.0 | 790.0 | 4.16× faster |
| degrees | 1,024 elements | 2,061.6 | 494.9 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,150.0 | 2,900.0 | 4.19× faster |
| Arguments: take clip | 512 × 3, float64 | 6,390.0 | 1,520.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,400.0 | 4.21× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,660.0 | 1,580.0 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 789.3 | 187.1 | 4.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,800.0 | 900.0 | 4.22× faster |
| linalg.det | 32 × 32 | 11,216.0 | 2,655.4 | 4.22× faster |
| cross | 1,024 × 3 | 28,191.5 | 6,664.1 | 4.23× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 650.0 | 4.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,360.0 | 320.0 | 4.25× faster |
| diff | 1,024 elements | 3,193.0 | 748.0 | 4.27× faster |
| ravel multi index | 3 elements | 1,149.5 | 269.0 | 4.27× faster |
| broadcast arrays | 3 elements | 1,471.0 | 344.0 | 4.28× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,850.0 | 6,500.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| broadcast arrays | 1,024 elements | 1,470.5 | 342.0 | 4.30× faster |
| Output reuse: stack | 8 × 3, float64 | 2,925.0 | 680.0 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 834.7 | 193.8 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| Output reuse: prod | 512 × 3, float64 | 6,420.0 | 1,490.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as left operand | 798.0 | 184.9 | 4.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,350.0 | 1,470.0 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,050.0 | 1,400.0 | 4.32× faster |
| rollaxis | 16 × 64 | 799.5 | 185.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| stack | 1,024 elements | 3,603.2 | 830.2 | 4.34× faster |
| ix  | 1,024 elements | 2,258.8 | 519.7 | 4.35× faster |
| rollaxis | 1 × 3 | 821.0 | 188.5 | 4.36× faster |
| 2D vector addition | existing row, tuple as right operand | 801.0 | 183.9 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,400.0 | 4.36× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 330.0 | 4.36× faster |
| take | 3 elements | 1,038.0 | 237.5 | 4.37× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 798.8 | 182.7 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,000.0 | 3,200.0 | 4.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,450.0 | 560.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 791.8 | 180.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| integer positive | 1,024 elements, int64 | 925.0 | 209.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,860.0 | 420.0 | 4.43× faster |
| trace | 1 × 3 | 1,310.0 | 295.5 | 4.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 825.9 | 186.2 | 4.44× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,500.0 | 2,140.0 | 4.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,000.0 | 5,400.0 | 4.44× faster |
| vecdot | 3 elements | 841.5 | 188.5 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 833.0 | 186.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 854.4 | 191.2 | 4.47× faster |
| ix  | 3 elements | 2,251.6 | 503.8 | 4.47× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,400.0 | 5,900.0 | 4.47× faster |
| 2D vector addition | existing row, tuple as left operand | 814.9 | 182.0 | 4.48× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,800.0 | 6,200.0 | 4.48× faster |
| integer true divide | 3 elements, int64 | 998.2 | 222.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 3D vector subtraction | existing row, tuple as left operand | 856.6 | 189.3 | 4.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,800.0 | 3,700.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,450.0 | 1,200.0 | 4.54× faster |
| integer divide | 3 elements, int64 | 988.4 | 217.1 | 4.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,650.0 | 800.0 | 4.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,830.0 | 400.0 | 4.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,105.0 | 460.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,580.0 | 2,090.0 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| expand dims | 1,024 elements | 1,540.0 | 333.5 | 4.62× faster |
| 3D vector addition | existing row, tuple as left operand | 847.1 | 183.4 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,355.0 | 1,590.0 | 4.63× faster |
| full like | 3 elements | 1,245.0 | 267.5 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,920.0 | 1,690.0 | 4.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 680.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,150.0 | 1,300.0 | 4.73× faster |
| expand dims | 3 elements | 1,576.5 | 333.0 | 4.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,760.0 | 2,060.0 | 4.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,900.0 | 400.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| all | 1,024 elements | 3,419.1 | 716.6 | 4.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| full | 3 elements | 974.0 | 203.5 | 4.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 250.0 | 4.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,520.0 | 730.0 | 4.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,170.0 | 450.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: std | 512 × 3, float64 | 29,425.0 | 6,080.0 | 4.84× faster |
| broadcast shapes | 3 elements | 1,369.0 | 282.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: radians | 512 × 3, float64 | 2,630.0 | 540.0 | 4.87× faster |
| stack | 3 elements | 2,708.5 | 553.9 | 4.89× faster |
| matmul | 3 elements | 928.8 | 189.8 | 4.89× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,520.0 | 310.0 | 4.90× faster |
| where | 3 elements | 964.4 | 196.6 | 4.91× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| integer operator.positive | 1,024 elements, int64 | 1,152.4 | 231.1 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,050.0 | 1,400.0 | 5.04× faster |
| interp | 3 elements | 1,073.5 | 212.5 | 5.05× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,590.0 | 510.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| full like | 1,024 elements | 1,592.5 | 313.0 | 5.09× faster |
| Arguments: unique equal nan | 512 elements | 14,040.0 | 2,740.0 | 5.12× faster |
| full | 1,024 elements | 1,291.0 | 251.5 | 5.13× faster |
| Output reuse: var | 512 × 3, float64 | 28,375.0 | 5,525.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,405.0 | 660.0 | 5.16× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,995.0 | 580.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| interp.unordered | 3 elements | 1,024.0 | 198.0 | 5.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,020.0 | 390.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,150.0 | 5,795.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| in-place right shift | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,470.0 | 660.0 | 5.26× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,250.0 | 5.28× faster |
| std | 1,024 elements | 13,656.5 | 2,578.0 | 5.30× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,395.0 | 5,720.0 | 5.31× faster |
| meshgrid | two 32-element vectors | 16,534.5 | 3,107.5 | 5.32× faster |
| broadcast to | 1,024 elements | 2,489.0 | 467.5 | 5.32× faster |
| Arguments: std correction | 512 × 3, float64 | 30,165.0 | 5,665.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,995.0 | 5,400.0 | 5.37× faster |
| Array protocol: repr | 1,024 int64 elements | 37,532.0 | 6,989.2 | 5.37× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,290.0 | 14,015.0 | 5.37× faster |
| Arguments: var correction | 512 × 3, float64 | 28,980.0 | 5,370.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,080.0 | 200.0 | 5.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,600.0 | 1,400.0 | 5.43× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,520.0 | 280.0 | 5.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,640.0 | 1,405.0 | 5.44× faster |
| broadcast to | 3 elements | 2,550.5 | 468.5 | 5.44× faster |
| broadcast shapes | 1,024 elements | 1,519.0 | 279.0 | 5.44× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,130.0 | 5,330.0 | 5.47× faster |
| hstack | 1,024 elements | 2,548.9 | 463.6 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,375.0 | 13,585.0 | 5.55× faster |
| argmax | 3 elements | 1,041.0 | 187.5 | 5.55× faster |
| searchsorted | 3 elements | 1,108.0 | 199.5 | 5.55× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,675.0 | 1,920.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| argmin | 3 elements | 1,075.0 | 192.5 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| integer operator.matmul | 3 elements, int64 | 1,000.2 | 178.3 | 5.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,115.0 | 1,090.0 | 5.61× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,905.0 | 11,890.0 | 5.63× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,575.0 | 635.0 | 5.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,505.0 | 800.0 | 5.63× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,000.0 | 1,400.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| repeat | 3 elements | 1,147.0 | 200.5 | 5.72× faster |
| argsort | 3 elements, non-monotonic | 1,259.0 | 219.5 | 5.74× faster |
| Array method: mean | 1,024 elements | 2,921.0 | 508.0 | 5.75× faster |
| 2D vector cross product | pre-existing rows | 498.4 | 86.4 | 5.77× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,525.0 | 3,380.0 | 5.78× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,390.0 | 2,130.0 | 5.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,605.0 | 790.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,570.0 | 440.0 | 5.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,600.0 | 1,300.0 | 5.85× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,410.0 | 580.0 | 5.88× faster |
| sum | 1,024 elements | 1,743.7 | 296.0 | 5.89× faster |
| deg2rad | 1,024 elements | 2,039.1 | 344.8 | 5.91× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,890.0 | 11,780.0 | 5.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,460.0 | 750.0 | 5.95× faster |
| meshgrid | two 3-element vectors | 12,269.0 | 2,057.0 | 5.96× faster |
| radians | 1,024 elements | 2,042.8 | 340.8 | 5.99× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,500.0 | 750.0 | 6.00× faster |
| fabs | 1,024 elements | 3,222.0 | 537.0 | 6.00× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,570.0 | 3,250.0 | 6.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,275.0 | 1,040.0 | 6.03× faster |
| zeros like: dtype=bool | 8 elements | 1,300.0 | 215.0 | 6.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,490.0 | 410.0 | 6.07× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,225.0 | 3,491.0 | 6.08× faster |
| array split | 1,024 elements | 7,329.0 | 1,200.5 | 6.10× faster |
| repeat | 1,024 elements | 7,165.0 | 1,173.5 | 6.11× faster |
| Output reuse: mean | 512 × 3, float64 | 10,885.0 | 1,780.0 | 6.12× faster |
| ravel multi index | 1,024 elements | 6,186.0 | 1,011.0 | 6.12× faster |
| nansum | 1,024 elements, finite/NaN | 11,346.5 | 1,854.0 | 6.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 700.0 | 6.14× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,900.0 | 4,700.0 | 6.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,400.0 | 1,200.0 | 6.17× faster |
| around | 3 elements | 1,237.0 | 200.0 | 6.18× faster |
| split | 1,024 elements | 8,345.5 | 1,343.0 | 6.21× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,160.0 | 1,150.0 | 6.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,500.0 | 1,200.0 | 6.25× faster |
| array | 1,024 elements | 36,830.0 | 5,868.0 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,200.0 | 1,300.0 | 6.31× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,045.0 | 480.0 | 6.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,754.0 | 4,034.0 | 6.38× faster |
| Array method: sum | 3 elements | 715.7 | 112.1 | 6.38× faster |
| array split | 3 elements | 6,525.5 | 1,016.5 | 6.42× faster |
| Array method: all | 3 elements | 1,313.5 | 203.7 | 6.45× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,010.0 | 1,080.0 | 6.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=int | 512 elements | 1,440.0 | 220.0 | 6.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,800.0 | 1,800.0 | 6.56× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| argwhere | 1,024 elements | 7,605.6 | 1,150.3 | 6.61× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,145.0 | 475.0 | 6.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,800.0 | 4,800.0 | 6.62× faster |
| zeros like: dtype=bool | 512 elements | 1,330.0 | 200.0 | 6.65× faster |
| zeros like: dtype=float | 512 elements | 1,470.0 | 220.0 | 6.68× faster |
| split | 3 elements | 7,305.5 | 1,092.0 | 6.69× faster |
| operator.matmul | 3 elements | 972.0 | 145.0 | 6.70× faster |
| Output reuse: amax | 8 × 3, float64 | 2,150.0 | 320.0 | 6.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 1,900.0 | 6.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 450.0 | 6.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,200.0 | 1,200.0 | 6.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,100.0 | 2,200.0 | 6.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,820.0 | 265.0 | 6.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,070.0 | 300.0 | 6.90× faster |
| zeros like | 1,024 elements | 1,391.5 | 201.5 | 6.91× faster |
| Output reuse: amin | 8 × 3, float64 | 2,150.0 | 310.0 | 6.94× faster |
| zeros like: dtype=int | 8 elements | 1,320.0 | 190.0 | 6.95× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,130.0 | 450.0 | 6.96× faster |
| Array method: any | 1,024 elements | 2,573.0 | 368.5 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,100.0 | 720.0 | 7.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 700.0 | 7.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,220.0 | 4,915.0 | 7.17× faster |
| ones | 1,024 elements | 1,298.1 | 180.8 | 7.18× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,870.0 | 260.0 | 7.19× faster |
| Array method: mean | 3 elements | 2,514.5 | 348.0 | 7.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,745.0 | 650.0 | 7.30× faster |
| Arguments: unique options | 512 elements | 34,355.0 | 4,690.0 | 7.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,115.0 | 690.0 | 7.41× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 314,660.0 | 42,160.0 | 7.46× faster |
| prod | 3 elements | 1,454.0 | 194.0 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| ones like | 1,024 elements | 1,826.5 | 243.5 | 7.50× faster |
| round | 3 elements | 1,095.0 | 145.2 | 7.54× faster |
| Output reuse: sum | 8 × 3, float64 | 1,970.0 | 260.0 | 7.58× faster |
| ones like | 3 elements | 1,491.0 | 196.5 | 7.59× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,300.0 | 830.0 | 7.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.0 | 2,000.0 | 7.60× faster |
| inner | 3 elements | 985.0 | 129.5 | 7.61× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,350.0 | 700.0 | 7.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,160.0 | 7,470.0 | 7.65× faster |
| Output reuse: prod | 8 × 3, float64 | 1,920.0 | 250.0 | 7.68× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,770.0 | 230.0 | 7.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,310.0 | 430.0 | 7.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,445.0 | 7,430.0 | 7.73× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,280.0 | 7,890.0 | 7.77× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,235.0 | 7,880.0 | 7.77× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,130.0 | 660.0 | 7.77× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,290.0 | 7,865.0 | 7.79× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,350.0 | 8,000.0 | 7.79× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,185.0 | 280.0 | 7.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,130.0 | 7,785.0 | 7.85× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,230.0 | 660.0 | 7.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 180.0 | 7.94× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,745.0 | 970.0 | 7.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,085.0 | 7,630.0 | 8.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 700.0 | 8.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,655.0 | 7,510.0 | 8.08× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,480.0 | 7,595.0 | 8.09× faster |
| isneginf | 3 elements | 1,598.0 | 195.5 | 8.17× faster |
| ones | 3 elements | 982.4 | 119.6 | 8.21× faster |
| indices | 2 × 2 | 2,912.5 | 351.5 | 8.29× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,595.0 | 7,420.0 | 8.30× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,815.0 | 6,955.0 | 8.31× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,410.0 | 410.0 | 8.32× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,050.0 | 600.0 | 8.42× faster |
| Arguments: interp period | 8 elements | 11,035.0 | 1,305.0 | 8.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,610.0 | 7,040.0 | 8.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,100.0 | 600.0 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,620.0 | 190.0 | 8.53× faster |
| cumsum | 3 elements | 1,762.0 | 205.5 | 8.57× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,730.0 | 200.0 | 8.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,820.0 | 210.0 | 8.67× faster |
| random.uniform | 3 elements | 2,169.5 | 249.0 | 8.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,175.0 | 6,550.0 | 8.73× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,495.0 | 6,440.0 | 8.77× faster |
| zeros like | 3 elements | 1,112.9 | 126.7 | 8.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,805.0 | 660.0 | 8.80× faster |
| mean | 1,024 elements | 3,641.0 | 409.5 | 8.89× faster |
| Output reuse: all | 8 × 3, float64 | 2,140.0 | 240.0 | 8.92× faster |
| any | 3 elements | 2,247.5 | 251.5 | 8.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,735.0 | 6,435.0 | 9.13× faster |
| clip | 3 elements | 2,182.4 | 238.4 | 9.15× faster |
| outer | 3 elements | 2,518.5 | 274.0 | 9.19× faster |
| dot | 3 elements | 773.9 | 83.8 | 9.24× faster |
| linspace | 1,024 elements | 6,821.7 | 738.0 | 9.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,765.0 | 620.0 | 9.30× faster |
| hstack | 3 elements | 1,830.1 | 196.6 | 9.31× faster |
| 3D vector dot product | pre-existing rows | 787.9 | 84.6 | 9.31× faster |
| 2D vector dot product | pre-existing rows | 781.9 | 83.3 | 9.39× faster |
| Output reuse: any | 8 × 3, float64 | 2,165.0 | 230.0 | 9.41× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,855.0 | 620.0 | 9.44× faster |
| unique: return index | 8 elements | 6,115.0 | 640.0 | 9.55× faster |
| ptp | 3 elements | 2,595.0 | 271.5 | 9.56× faster |
| linspace: dtype=int64 | 8 samples | 7,280.0 | 760.0 | 9.58× faster |
| diagflat | 32 elements | 5,160.5 | 536.5 | 9.62× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,870.0 | 610.0 | 9.62× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,830.0 | 190.0 | 9.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,800.0 | 9.72× faster |
| tile | 1,024 elements | 3,568.0 | 364.0 | 9.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,800.0 | 1,800.0 | 9.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,800.0 | 1,800.0 | 9.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,800.0 | 9.94× faster |
| amin | 3 elements | 1,385.2 | 137.9 | 10.04× faster |
| interp.periodic | 3 elements | 10,952.0 | 1,081.0 | 10.13× faster |
| linspace: dtype=float64 | 8 samples | 6,205.0 | 610.0 | 10.17× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,495.0 | 2,010.0 | 10.20× faster |
| amax | 3 elements | 1,401.5 | 137.3 | 10.21× faster |
| Output reuse: all | 512 × 3, float64 | 9,750.0 | 950.0 | 10.26× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,200.0 | 210.0 | 10.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,200.0 | 400.0 | 10.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 29,550.0 | 2,800.0 | 10.55× faster |
| sum | 3 elements | 1,391.6 | 131.2 | 10.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,450.0 | 2,005.0 | 10.70× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,260.0 | 210.0 | 10.76× faster |
| cumprod | 3 elements | 1,638.6 | 150.8 | 10.87× faster |
| mean | 3 elements | 3,007.0 | 275.0 | 10.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,900.0 | 2,090.0 | 10.96× faster |
| diagflat | 3 elements | 4,764.5 | 428.0 | 11.13× faster |
| isposinf | 3 elements | 2,123.5 | 189.5 | 11.21× faster |
| squared length | 3 elements | 837.7 | 74.2 | 11.29× faster |
| unique: axis=0, return counts | 512 × 2 | 233,180.0 | 20,560.0 | 11.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 31,850.0 | 2,800.0 | 11.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,575.0 | 400.0 | 11.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,390.0 | 290.0 | 11.69× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,700.0 | 230.0 | 11.74× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,725.0 | 400.0 | 11.81× faster |
| 3D vector squared length | pre-existing rows | 856.6 | 71.5 | 11.98× faster |
| 2D vector squared length | pre-existing rows | 857.3 | 70.8 | 12.11× faster |
| linspace: dtype=bool | 8 samples | 6,920.0 | 570.0 | 12.14× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,425.0 | 280.0 | 12.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 19,320.0 | 1,550.0 | 12.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,850.0 | 1,100.0 | 12.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| nansum | 3 elements, finite/NaN | 4,739.5 | 367.5 | 12.90× faster |
| linspace: endpoint=False | 8 samples | 5,165.0 | 400.0 | 12.91× faster |
| unique: axis=0, return index | 512 × 2 | 258,805.0 | 19,935.0 | 12.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,300.0 | 1,100.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 278,580.0 | 20,925.0 | 13.31× faster |
| linspace: retstep=True | 8 samples | 5,830.0 | 430.0 | 13.56× faster |
| unravel index | 1,024 elements | 15,269.5 | 1,105.0 | 13.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,250.0 | 1,100.0 | 13.86× faster |
| all | 3 elements | 2,010.7 | 144.0 | 13.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 1,100.0 | 14.00× faster |
| random.randint | 3 elements | 4,980.0 | 353.5 | 14.09× faster |
| any | 1,024 elements | 3,730.0 | 251.0 | 14.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 1,000.0 | 14.90× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,770.0 | 250.0 | 15.08× faster |
| tile | 3 elements | 3,023.5 | 199.5 | 15.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 1,000.0 | 15.30× faster |
| 3D vector distance | pre-existing rows | 2,266.1 | 143.6 | 15.78× faster |
| linalg.norm | 3 elements | 1,499.3 | 94.2 | 15.92× faster |
| 3D vector length (norm) | pre-existing rows | 1,506.8 | 94.1 | 16.01× faster |
| 2D vector distance | pre-existing rows | 2,270.7 | 141.6 | 16.04× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,230.0 | 200.0 | 16.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 800.0 | 16.25× faster |
| distance | 3 elements | 2,343.3 | 143.8 | 16.30× faster |
| argwhere | 3 elements | 2,523.9 | 154.3 | 16.36× faster |
| determinant | 3 × 3 | 2,999.6 | 183.1 | 16.38× faster |
| squared distance | 3 elements | 1,479.1 | 89.8 | 16.47× faster |
| linalg.det | 3 × 3 | 3,030.1 | 183.1 | 16.55× faster |
| 2D vector length (norm) | pre-existing rows | 1,535.2 | 92.6 | 16.58× faster |
| 3D vector squared distance | pre-existing rows | 1,484.6 | 89.4 | 16.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,350.0 | 800.0 | 16.69× faster |
| roll | 1,024 elements | 9,920.5 | 592.0 | 16.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,200.0 | 900.0 | 16.89× faster |
| 2D vector squared distance | pre-existing rows | 1,516.6 | 89.0 | 17.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,350.0 | 900.0 | 17.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,315.0 | 980.0 | 17.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,945.0 | 220.0 | 17.93× faster |
| nanmax | 3 elements, finite/NaN | 3,091.0 | 171.0 | 18.08× faster |
| Output reuse: any | 512 × 3, float64 | 8,920.0 | 490.0 | 18.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| Output reuse: mean | 8 × 3, float64 | 4,800.0 | 260.0 | 18.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 300.0 | 18.67× faster |
| nanmin | 3 elements, finite/NaN | 3,150.5 | 166.0 | 18.98× faster |
| Output reuse: var | 8 × 3, float64 | 11,275.0 | 590.0 | 19.11× faster |
| normalize | 3 elements | 2,479.8 | 128.0 | 19.37× faster |
| roll | 3 elements | 9,036.0 | 464.5 | 19.45× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,490.0 | 220.0 | 20.41× faster |
| unique: return counts | 8 elements | 11,035.0 | 540.0 | 20.44× faster |
| Output reuse: std | 8 × 3, float64 | 11,700.0 | 570.0 | 20.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,450.0 | 800.0 | 20.56× faster |
| 3D vector normalization | pre-existing rows | 2,632.4 | 127.8 | 20.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,500.0 | 800.0 | 20.62× faster |
| 2D vector normalization | pre-existing rows | 2,652.9 | 127.0 | 20.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| linspace | 3 elements | 5,444.7 | 253.8 | 21.45× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,050.0 | 700.0 | 21.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,100.0 | 700.0 | 21.57× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,770.0 | 260.0 | 22.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,600.0 | 600.0 | 22.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,400.0 | 500.0 | 22.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,615.0 | 885.0 | 23.29× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,215.0 | 470.0 | 23.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,800.0 | 700.0 | 24.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,900.0 | 700.0 | 24.14× faster |
| Arguments: unique equal nan | 8 elements | 10,520.0 | 430.0 | 24.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,450.0 | 500.0 | 24.90× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,630.0 | 455.0 | 25.56× faster |
| Arguments: var correction | 8 × 3, float64 | 11,080.0 | 430.0 | 25.77× faster |
| Array protocol: contains | 3 int64 elements | 1,846.2 | 69.6 | 26.53× faster |
| Arguments: unique options | 8 elements | 20,015.0 | 750.0 | 26.69× faster |
| Arguments: std correction | 8 × 3, float64 | 11,740.0 | 420.0 | 27.95× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,350.0 | 400.0 | 28.37× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,865.0 | 400.0 | 29.66× faster |
| unique | 3 elements | 7,800.0 | 262.3 | 29.74× faster |
| isclose | 3 elements | 15,695.5 | 442.5 | 35.47× faster |
| std | 3 elements | 11,367.0 | 310.5 | 36.61× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,245.0 | 920.0 | 48.09× faster |
| unique: axis=0, return index | 8 × 2 | 36,010.0 | 640.0 | 56.27× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,690.0 | 940.0 | 57.12× faster |
| unique: axis=0, return counts | 8 × 2 | 41,960.0 | 650.0 | 64.55× faster |
| allclose | 3 elements | 17,755.5 | 266.5 | 66.62× faster |
| 3D vector cross product | pre-existing rows | 18,581.0 | 139.2 | 133.48× faster |
| cross | 3 elements | 18,733.5 | 139.9 | 133.91× faster |
| Array protocol: repr | 3 int64 elements | 24,804.0 | 115.5 | 214.75× faster |
| coplanar | 4 points | 23,723.5 | 71.0 | 334.13× faster |
| coplanar | 1,024 points | 1,602,096.5 | 2,155.5 | 743.26× faster |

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
