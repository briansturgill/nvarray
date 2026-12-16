# nvarray full benchmark (amd64, windows)

**2026-12-16 01:00 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1982/1997**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.93× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: meshgrid sparse **NumPy wins** | 8-element and 2-element vectors | 1,500.0 | 1,980.0 | 1.32× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,620.0 | 5,305.0 | 1.15× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,545.0 | 10,295.0 | 1.08× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,680.0 | 23,000.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 96.0 | 1.04× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,470.0 | 9,825.0 | 1.04× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,500.0 | 9,850.0 | 1.04× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,800.0 | 8,060.0 | 1.03× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,700.0 | 13,000.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.5 | 94.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 93.5 | 1.02× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,700.0 | 6,750.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 94.0 | 1.01× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 74,545.0 | 74,665.0 | 1.00× slower |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 160.0 | same speed |
| Output reuse: log2 | 512 × 3, float64 | 13,310.0 | 13,295.0 | 1.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,475.0 | 73,275.0 | 1.00× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,380.0 | 10,330.0 | 1.00× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,860.0 | 27,610.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 27,015.0 | 26,700.0 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,960.0 | 7,865.0 | 1.01× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 3,900.0 | 1.01× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 3,800.0 | 1.01× faster |
| arcsin | 1,024 elements | 6,920.5 | 6,795.0 | 1.02× faster |
| tan | 1,024 elements | 6,289.2 | 6,156.1 | 1.02× faster |
| Array method: tobytes | 3 elements | 97.9 | 95.8 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 18,000.0 | 1.02× faster |
| pow | 1,024 elements | 17,675.5 | 17,167.0 | 1.03× faster |
| power | 1,024 elements | 17,640.0 | 17,128.0 | 1.03× faster |
| arcsinh | 1,024 elements | 18,570.0 | 17,971.0 | 1.03× faster |
| log10 | 1,024 elements | 6,061.0 | 5,842.0 | 1.04× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,485.0 | 12,030.0 | 1.04× faster |
| log2 | 1,024 elements | 9,017.5 | 8,688.5 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,350.0 | 9,000.0 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,490.0 | 8,155.0 | 1.04× faster |
| sinh | 1,024 elements | 8,597.5 | 8,256.5 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,500.0 | 9,100.0 | 1.04× faster |
| divmod | 1,024 elements | 14,308.5 | 13,702.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 264.0 | 251.6 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,850.0 | 18,900.0 | 1.05× faster |
| sin out | 512 elements | 3,015.0 | 2,870.0 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 16,800.0 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,730.0 | 9,230.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 3,600.0 | 1.06× faster |
| Array protocol: len | 3 int64 elements | 56.1 | 53.0 | 1.06× faster |
| Output reuse: exp | 512 × 3, float64 | 7,570.0 | 7,140.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 9,400.0 | 1.06× faster |
| log1p | 1,024 elements | 7,826.0 | 7,325.5 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 8,700.0 | 1.07× faster |
| arctan2 | 1,024 elements | 13,864.0 | 12,896.5 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,306.0 | 82,972.5 | 1.08× faster |
| log | 1,024 elements | 5,718.0 | 5,309.0 | 1.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 84,700.0 | 78,475.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,600.0 | 1.08× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,900.0 | 11,900.0 | 1.08× faster |
| Array method: tolist | 3 elements | 134.6 | 124.1 | 1.08× faster |
| Output reuse: sin | 512 × 3, float64 | 5,005.0 | 4,600.0 | 1.09× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,130.0 | 22,165.0 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| hypot | 1,024 elements | 5,330.7 | 4,868.5 | 1.09× faster |
| expm1 | 1,024 elements | 6,697.5 | 6,102.5 | 1.10× faster |
| arctan | 1,024 elements | 6,026.0 | 5,489.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,000.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 337.0 | 305.0 | 1.10× faster |
| arccos | 1,024 elements | 6,703.9 | 6,012.2 | 1.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,420.0 | 73,570.0 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,750.0 | 8,700.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,699.0 | 67,922.5 | 1.13× faster |
| integer divmod | 1,024 elements, int64 | 9,153.2 | 8,070.9 | 1.13× faster |
| integer equal | 1,024 elements, int64 | 748.3 | 657.9 | 1.14× faster |
| operator.divmod | 1,024 elements | 9,228.9 | 8,108.1 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,395.0 | 5,600.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,578.8 | 2,258.1 | 1.14× faster |
| bincount | 1,024 elements | 1,612.0 | 1,408.5 | 1.14× faster |
| floor divide | 1,024 elements | 15,005.5 | 13,104.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 17,403.5 | 15,191.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 200.0 | 174.5 | 1.15× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 1,000.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,318.5 | 61,970.5 | 1.15× faster |
| exp | 1,024 elements | 5,549.5 | 4,806.0 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 8,200.0 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,800.0 | 8,450.0 | 1.16× faster |
| cos | 1,024 elements | 4,324.4 | 3,726.2 | 1.16× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 720.0 | 1.17× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,600.0 | 6,500.0 | 1.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 4,600.0 | 1.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,550.0 | 12,300.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| operator.floordiv | 1,024 elements | 8,101.6 | 6,797.3 | 1.19× faster |
| Output reuse: isnan | 512 × 3, float64 | 680.0 | 570.0 | 1.19× faster |
| Output reuse: sign | 512 × 3, float64 | 1,540.0 | 1,290.0 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 785.5 | 657.5 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,850.0 | 12,400.0 | 1.20× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,040.0 | 5,040.0 | 1.20× faster |
| Array protocol: len | 1,024 int64 elements | 54.8 | 45.7 | 1.20× faster |
| invert | 1,024 elements | 1,052.9 | 874.6 | 1.20× faster |
| bitwise invert | 1,024 elements | 1,053.7 | 874.1 | 1.21× faster |
| bitwise not | 1,024 elements | 1,055.7 | 875.5 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,993.5 | 46,879.5 | 1.22× faster |
| integer less equal | 1,024 elements, int64 | 801.9 | 656.5 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| integer greater | 1,024 elements, int64 | 805.8 | 657.6 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,320.0 | 1.23× faster |
| logical and | 1,024 elements | 1,543.9 | 1,257.1 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| vecdot | 1,024 elements | 1,019.5 | 827.5 | 1.23× faster |
| Array method: transpose | 1,024 elements | 233.5 | 189.0 | 1.24× faster |
| Array method: transpose | 3 elements | 227.5 | 184.0 | 1.24× faster |
| integer less | 1,024 elements, int64 | 812.2 | 656.8 | 1.24× faster |
| copysign | 1,024 elements | 2,802.5 | 2,260.0 | 1.24× faster |
| sin | 1,024 elements | 4,300.9 | 3,454.2 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: signbit | 512 × 3, float64 | 680.0 | 540.0 | 1.26× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 12,800.0 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,810.0 | 10,890.0 | 1.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,550.0 | 2,780.0 | 1.28× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,350.0 | 12,800.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,200.0 | 7,200.0 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,600.0 | 1.28× faster |
| integer operator.invert | 1,024 elements, int64 | 1,186.8 | 928.6 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,045.0 | 10,970.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,200.0 | 1.28× faster |
| integer floor divide | 1,024 elements, int64 | 8,013.9 | 6,241.2 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 630.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,250.0 | 3,300.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,550.0 | 4,300.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 159.5 | 123.0 | 1.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 3,000.0 | 1.30× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 660.0 | 1.30× faster |
| fmin | 1,024 elements | 859.5 | 657.5 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 836.8 | 640.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,300.0 | 7,100.0 | 1.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,950.0 | 13,700.0 | 1.31× faster |
| fmax | 1,024 elements | 861.0 | 656.5 | 1.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,700.0 | 17,300.0 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,650.0 | 17,950.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,600.0 | 17,000.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,900.0 | 1.33× faster |
| integer greater equal | 1,024 elements, int64 | 804.3 | 603.1 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,900.0 | 17,900.0 | 1.34× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,770.0 | 1,325.0 | 1.34× faster |
| integer operator.greater equal | 1,024 elements, int64 | 899.7 | 673.5 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,800.0 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,800.0 | 17,700.0 | 1.34× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 13,800.0 | 1.35× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 10,900.0 | 1.35× faster |
| integer operator.less | 1,024 elements, int64 | 862.4 | 639.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,400.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.0 | 16,800.0 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,850.0 | 16,800.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,600.0 | 1.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 13,100.0 | 1.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,250.0 | 3,100.0 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,300.0 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,950.0 | 17,450.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,296.5 | 2,399.6 | 1.37× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,555.0 | 1,130.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,600.0 | 1.38× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,560.0 | 1,125.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,450.0 | 1.39× faster |
| Output reuse: floor | 512 × 3, float64 | 870.0 | 625.0 | 1.39× faster |
| minimum | 1,024 elements | 892.4 | 640.0 | 1.39× faster |
| float64 | scalar 3 | 131.5 | 94.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 600.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,250.0 | 1,600.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,200.0 | 1.41× faster |
| integer operator.less equal | 1,024 elements, int64 | 902.1 | 641.4 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| fmin.different | 1,024 elements | 845.5 | 600.5 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,000.0 | 7,100.0 | 1.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,220.0 | 2,280.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 7,150.0 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 12,800.0 | 1.41× faster |
| integer operator.greater | 1,024 elements, int64 | 997.5 | 705.3 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 410.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 11,000.0 | 1.42× faster |
| float64 | scalar 1,024 | 132.0 | 93.0 | 1.42× faster |
| Array method: reshape | 1,024 elements | 215.8 | 151.8 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 13,150.0 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 4,500.0 | 1.42× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 420.0 | 1.43× faster |
| true divide | 1,024 elements | 1,000.0 | 696.9 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| ceil | 1,024 elements | 753.0 | 523.4 | 1.44× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,400.0 | 10,700.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 6,700.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 6,700.0 | 1.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,650.0 | 11,500.0 | 1.45× faster |
| maximum | 1,024 elements | 850.4 | 586.0 | 1.45× faster |
| logical not | 1,024 elements | 1,206.5 | 829.8 | 1.45× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 350.0 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,950.0 | 2,700.0 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,500.0 | 1.47× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,655.0 | 1,125.0 | 1.47× faster |
| divide | 1,024 elements | 1,029.9 | 700.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,300.0 | 7,000.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,300.0 | 7,000.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 3,600.0 | 1.47× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,770.0 | 3,240.0 | 1.47× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,600.0 | 18,055.0 | 1.47× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| integer operator.not equal | 1,024 elements, int64 | 1,065.9 | 722.0 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,100.0 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,475.0 | 4,360.0 | 1.49× faster |
| power | 3 elements | 474.9 | 319.2 | 1.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,350.0 | 13,000.0 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,400.0 | 12,300.0 | 1.50× faster |
| pow | 3 elements | 478.2 | 319.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 2,600.0 | 1.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,840.0 | 1,890.0 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 13,500.0 | 1.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,300.0 | 13,400.0 | 1.51× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,850.0 | 3,200.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,550.0 | 3,000.0 | 1.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,900.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 2,700.0 | 1.52× faster |
| Output reuse: round | 512 × 3, float64 | 1,595.0 | 1,050.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,650.0 | 2,400.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 4,400.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,900.0 | 12,400.0 | 1.52× faster |
| iterable | 3 elements | 135.0 | 88.5 | 1.53× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 360.0 | 1.53× faster |
| fromiter | 1,024 elements | 17,859.5 | 11,667.0 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,450.0 | 14,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,150.0 | 1,400.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,250.0 | 13,800.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 4,400.0 | 1.55× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 330.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 3,200.0 | 1.55× faster |
| Array method: ravel | 1,024 elements | 148.5 | 95.9 | 1.55× faster |
| sqrt | 1,024 elements | 1,171.4 | 755.3 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,400.0 | 1.56× faster |
| Output reuse: log10 | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 812.7 | 521.3 | 1.56× faster |
| iterable | 1,024 elements | 136.5 | 87.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,640.0 | 18,950.0 | 1.56× faster |
| add | 3 elements | 427.6 | 273.2 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 830.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.0 | 13,000.0 | 1.57× faster |
| integer maximum | 1,024 elements, int64 | 817.8 | 520.9 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| trunc | 1,024 elements | 779.5 | 496.0 | 1.57× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,645.0 | 4,860.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,050.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,050.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.0 | 3,000.0 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,600.0 | 1.58× faster |
| subtract | 3 elements | 423.0 | 266.7 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,650.0 | 15,500.0 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,560.0 | 980.0 | 1.59× faster |
| multiply | 3 elements | 424.1 | 266.3 | 1.59× faster |
| Array method: reshape | 3 elements | 216.7 | 136.0 | 1.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,725.0 | 2,960.0 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,260.0 | 1,410.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,000.0 | 13,100.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 3,300.0 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 1,510.0 | 940.0 | 1.61× faster |
| Arguments: bincount weights | 512 elements | 1,370.0 | 850.0 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 263.5 | 163.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 301.0 | 186.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| atleast 1d | 3 elements | 302.0 | 185.5 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 2,700.0 | 1.63× faster |
| integer divide | 1,024 elements, int64 | 2,593.6 | 1,590.4 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 3,400.0 | 1.63× faster |
| Array method: ravel | 3 elements | 148.5 | 90.9 | 1.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 15,400.0 | 1.64× faster |
| sqrt out | 512 elements | 820.0 | 500.0 | 1.64× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| logical xor | 1,024 elements | 2,102.7 | 1,279.9 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,100.0 | 1.65× faster |
| frombuffer.writable | 3 elements | 264.0 | 160.0 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| round.decimals | 1,024 elements | 4,334.0 | 2,618.5 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| remainder | 3 elements | 455.1 | 272.4 | 1.67× faster |
| mod | 3 elements | 454.2 | 271.1 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,100.0 | 1.68× faster |
| rint | 1,024 elements | 780.5 | 464.5 | 1.68× faster |
| floor | 1,024 elements | 740.0 | 439.9 | 1.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| arange | 1,024 elements | 827.0 | 489.8 | 1.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,250.0 | 740.0 | 1.69× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 490.0 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,650.0 | 15,700.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| flip | 3 elements | 490.0 | 287.5 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,450.0 | 16,100.0 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.0 | 15,600.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,780.0 | 1,630.0 | 1.71× faster |
| Arguments: stack axis | 512 × 3, float64 | 7,190.0 | 4,210.0 | 1.71× faster |
| nvarray | 3 elements | 190.8 | 111.6 | 1.71× faster |
| add | 1,024 elements | 775.6 | 451.8 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,200.0 | 1.72× faster |
| flip | 1,024 elements | 492.5 | 286.5 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 15,750.0 | 1.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,600.0 | 13,100.0 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,600.0 | 15,400.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,000.0 | 13,300.0 | 1.73× faster |
| frombuffer | 3 elements | 278.5 | 161.0 | 1.73× faster |
| in-place floor divide | 1,024 elements | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,040.0 | 600.0 | 1.73× faster |
| Arguments: fromiter count | 512 Python integers | 10,120.0 | 5,830.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 2,850.0 | 1.74× faster |
| zeros | 3 elements | 189.7 | 109.2 | 1.74× faster |
| bitwise or | 1,024 elements | 1,162.2 | 668.7 | 1.74× faster |
| logical or | 1,024 elements | 1,544.4 | 885.8 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,500.0 | 12,900.0 | 1.74× faster |
| frombuffer | 1,024 elements | 281.0 | 161.0 | 1.75× faster |
| Array method: prod | 1,024 elements | 1,909.0 | 1,092.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| Output reuse: power | 8 × 3, float64 | 1,120.0 | 640.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,373.9 | 2,492.7 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,700.0 | 13,500.0 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,975.0 | 7,385.0 | 1.76× faster |
| empty | 3 elements | 189.8 | 107.9 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 475.0 | 270.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 460.0 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,600.0 | 15,100.0 | 1.76× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 420.0 | 1.76× faster |
| Output reuse: isfinite | 512 × 3, float64 | 740.0 | 420.0 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 450.0 | 255.0 | 1.76× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,500.0 | 850.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| zeros | 1,024 elements | 309.3 | 174.9 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,700.0 | 13,400.0 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,650.0 | 15,050.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,830.0 | 15,110.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,100.0 | 13,000.0 | 1.78× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,715.0 | 965.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,350.0 | 14,800.0 | 1.78× faster |
| trunc | 3 elements | 414.5 | 232.5 | 1.78× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,190.0 | 2,350.0 | 1.78× faster |
| around.decimals | 1,024 elements | 4,003.0 | 2,241.5 | 1.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: tan | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 4,400.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| in-place power | 1,024 elements | 1,350.0 | 750.0 | 1.80× faster |
| Arguments: transpose axes | 512 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| copysign | 3 elements | 441.5 | 245.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,550.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,100.0 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,335.0 | 15,115.0 | 1.81× faster |
| var | 1,024 elements | 12,106.5 | 6,664.5 | 1.82× faster |
| multiply | 1,024 elements | 791.9 | 435.2 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.0 | 3,100.0 | 1.82× faster |
| negative | 1,024 elements | 715.4 | 392.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 420.0 | 230.0 | 1.83× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| Output reuse: sin | 8 × 3, float64 | 475.0 | 260.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,850.0 | 3,200.0 | 1.83× faster |
| diagonal | 1 × 3 | 685.0 | 374.5 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,350.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,650.0 | 900.0 | 1.83× faster |
| true divide | 3 elements | 412.1 | 224.1 | 1.84× faster |
| divide | 3 elements | 412.7 | 224.4 | 1.84× faster |
| squeeze | 1 × 3 | 367.0 | 199.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,100.0 | 4,400.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,600.0 | 1.85× faster |
| integer absolute | 1,024 elements, int64 | 1,039.8 | 563.1 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 3,300.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.0 | 1,000.0 | 1.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,770.0 | 15,010.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,350.0 | 1.85× faster |
| floor divide | 3 elements | 464.2 | 250.8 | 1.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 2,400.0 | 1.85× faster |
| integer abs | 1,024 elements, int64 | 1,044.5 | 563.1 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| concatenate | 3 elements | 807.5 | 434.5 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 3,070.0 | 1,650.0 | 1.86× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| unique | 1,024 elements | 14,068.0 | 7,548.5 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,673.8 | 1,433.3 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,000.0 | 1.87× faster |
| fabs | 3 elements | 410.0 | 219.5 | 1.87× faster |
| interp.periodic | 1,024 elements | 51,643.5 | 27,641.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| square | 3 elements | 410.5 | 219.5 | 1.87× faster |
| sign | 1,024 elements | 1,577.1 | 843.1 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| fmin | 3 elements | 466.0 | 249.0 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 464.0 | 247.6 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,138.1 | 3,806.9 | 1.88× faster |
| remainder | 1,024 elements | 14,596.5 | 7,782.3 | 1.88× faster |
| subtract | 1,024 elements | 805.4 | 429.4 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 471.5 | 250.5 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,245.0 | 7,030.0 | 1.88× faster |
| 3D vector addition | pre-existing rows | 465.9 | 247.0 | 1.89× faster |
| absolute | 1,024 elements | 738.0 | 390.9 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,800.0 | 1.89× faster |
| fmax | 3 elements | 466.0 | 246.5 | 1.89× faster |
| var | 3 elements | 9,820.5 | 5,192.0 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 462.7 | 244.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| ndim | 3 elements | 211.5 | 111.5 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,650.0 | 2,450.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 464.4 | 244.4 | 1.90× faster |
| 2D vector subtraction | pre-existing rows | 469.3 | 246.7 | 1.90× faster |
| ndim | 1,024 elements | 211.5 | 111.0 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,200.0 | 1.91× faster |
| diagonal | 32 × 32 | 714.0 | 374.5 | 1.91× faster |
| abs | 1,024 elements | 742.9 | 389.4 | 1.91× faster |
| empty like | 3 elements | 332.0 | 174.0 | 1.91× faster |
| Array protocol: unpickle | 3 int64 elements | 3,805.0 | 1,993.3 | 1.91× faster |
| mod | 1,024 elements | 14,623.0 | 7,627.4 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,100.0 | 3,700.0 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,263.1 | 652.5 | 1.94× faster |
| nvarray | 1,024 elements | 330.7 | 170.7 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,100.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,900.0 | 5,100.0 | 1.94× faster |
| arcsinh | 3 elements | 450.5 | 232.0 | 1.94× faster |
| not equal | 1,024 elements | 717.5 | 369.4 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,648.7 | 848.6 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,890.0 | 970.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,950.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| isscalar | 1,024 elements | 632.0 | 324.0 | 1.95× faster |
| isscalar | 3 elements | 647.0 | 331.5 | 1.95× faster |
| Array method: min | 1,024 elements | 928.4 | 475.6 | 1.95× faster |
| size | 3 elements | 255.0 | 130.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,050.0 | 3,600.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 3,650.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 5,300.0 | 1.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 2,900.0 | 1.97× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,620.0 | 11,970.0 | 1.97× faster |
| Output reuse: stack | 512 × 3, float64 | 7,975.0 | 4,040.0 | 1.97× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 810.0 | 410.0 | 1.98× faster |
| size | 1,024 elements | 255.0 | 129.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,100.0 | 1.98× faster |
| Array method: max | 1,024 elements | 918.8 | 463.3 | 1.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,535.0 | 2,790.0 | 1.98× faster |
| integer true divide | 1,024 elements, int64 | 2,763.9 | 1,385.7 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,950.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 440.0 | 220.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| arctan | 3 elements | 398.0 | 198.5 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,920.0 | 14,410.0 | 2.01× faster |
| empty | 1,024 elements | 229.9 | 114.1 | 2.01× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,128.2 | 4,023.2 | 2.02× faster |
| rad2deg | 3 elements | 385.4 | 190.7 | 2.02× faster |
| integer remainder | 1,024 elements, int64 | 7,975.6 | 3,936.1 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,600.0 | 2.03× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,235.2 | 608.6 | 2.03× faster |
| integer mod | 1,024 elements, int64 | 7,969.3 | 3,924.4 | 2.03× faster |
| sinh | 3 elements | 423.5 | 208.5 | 2.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,760.0 | 1,850.0 | 2.03× faster |
| fmin.different | 3 elements | 435.0 | 214.0 | 2.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 825.0 | 405.0 | 2.04× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,500.0 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,000.0 | 490.0 | 2.04× faster |
| log2 | 3 elements | 433.5 | 212.0 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| bitwise xor | 1,024 elements | 1,111.8 | 541.8 | 2.05× faster |
| equal | 1,024 elements | 716.2 | 348.9 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,500.0 | 2.06× faster |
| rint | 3 elements | 405.5 | 197.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| degrees | 3 elements | 388.3 | 188.4 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 3,200.0 | 2.06× faster |
| arcsin | 3 elements | 420.0 | 203.5 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,550.0 | 750.0 | 2.07× faster |
| Array method: flatten | 3 elements | 276.9 | 133.9 | 2.07× faster |
| less equal | 1,024 elements | 733.6 | 354.3 | 2.07× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,900.0 | 12,500.0 | 2.07× faster |
| normalize | 1,024 elements | 3,329.9 | 1,606.9 | 2.07× faster |
| log1p | 3 elements | 412.0 | 198.5 | 2.08× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,365.0 | 2,580.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| fromiter | 3 elements | 697.0 | 334.5 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,500.0 | 2.09× faster |
| Output reuse: add | 512 × 3, float64 | 1,085.0 | 520.0 | 2.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,700.0 | 2.09× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 690.0 | 330.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,250.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 430.7 | 205.5 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,530.0 | 730.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,000.0 | 12,400.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,100.0 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,070.0 | 510.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| logical xor | 3 elements | 419.3 | 198.5 | 2.11× faster |
| bitwise and | 1,024 elements | 1,147.9 | 543.2 | 2.11× faster |
| expm1 | 3 elements | 429.0 | 203.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,200.0 | 8,600.0 | 2.12× faster |
| log10 | 3 elements | 426.5 | 201.5 | 2.12× faster |
| exp | 3 elements | 424.5 | 200.5 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| greater | 1,024 elements | 738.5 | 348.5 | 2.12× faster |
| isnan | 1,024 elements | 885.0 | 417.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| less | 1,024 elements | 728.5 | 343.1 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Array method: copy | 3 elements | 274.4 | 129.0 | 2.13× faster |
| concatenate | 1,024 elements | 1,311.0 | 616.0 | 2.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,425.0 | 14,765.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,000.0 | 2.13× faster |
| integer multiply | 1,024 elements, int64 | 1,099.9 | 515.4 | 2.13× faster |
| Output reuse: less equal | 512 × 3, float64 | 920.0 | 430.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,850.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| greater equal | 1,024 elements | 740.2 | 345.2 | 2.14× faster |
| array | 3 elements | 399.1 | 185.6 | 2.15× faster |
| log | 3 elements | 431.5 | 200.5 | 2.15× faster |
| square | 1,024 elements | 787.0 | 365.5 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| Arguments: fromiter count | 8 Python integers | 905.0 | 420.0 | 2.15× faster |
| logical or | 3 elements | 422.0 | 195.7 | 2.16× faster |
| deg2rad | 3 elements | 386.7 | 179.3 | 2.16× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,355.0 | 1,550.0 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 8,900.0 | 2.17× faster |
| Array protocol: pickle | 3 int64 elements | 5,800.9 | 2,672.8 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,750.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,950.0 | 3,200.0 | 2.17× faster |
| Output reuse: greater | 512 × 3, float64 | 935.0 | 430.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 8,800.0 | 2.18× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,164.3 | 533.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,600.0 | 2.19× faster |
| argmax | 1,024 elements | 1,280.5 | 584.0 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,930.0 | 880.0 | 2.19× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,130.0 | 515.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,480.0 | 670.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,800.0 | 8,950.0 | 2.21× faster |
| prod | 1,024 elements | 2,613.0 | 1,180.5 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 2,800.0 | 2.21× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,550.0 | 700.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,300.0 | 2.22× faster |
| radians | 3 elements | 405.1 | 182.6 | 2.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 730.0 | 2.22× faster |
| atleast 2d | 3 elements | 608.5 | 274.0 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,610.0 | 1,170.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,750.0 | 8,400.0 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,350.0 | 1,500.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,600.0 | 11,900.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: take | 8 × 3, float64 | 1,945.0 | 870.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,850.0 | 12,000.0 | 2.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| atleast 2d | 1,024 elements | 611.0 | 273.0 | 2.24× faster |
| integer floor divide | 3 elements, int64 | 438.9 | 195.3 | 2.25× faster |
| Output reuse: amax | 512 × 3, float64 | 15,905.0 | 7,070.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| in-place bitwise xor | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,530.0 | 680.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.0 | 11,900.0 | 2.25× faster |
| matmul | 1,024 elements | 1,052.3 | 466.6 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 2,700.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 2,400.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,900.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,800.0 | 8,700.0 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 570.0 | 250.0 | 2.28× faster |
| where(condition): 2d | 512 × 2 | 6,495.0 | 2,845.0 | 2.28× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,350.0 | 2,780.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: amin | 512 × 3, float64 | 16,000.0 | 7,000.0 | 2.29× faster |
| left shift | 3 elements | 423.2 | 184.5 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| integer equal | 3 elements, int64 | 419.2 | 182.3 | 2.30× faster |
| arctan2 | 3 elements | 468.0 | 203.4 | 2.30× faster |
| isinf | 3 elements | 420.0 | 182.5 | 2.30× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,450.0 | 630.0 | 2.30× faster |
| empty like | 1,024 elements | 382.5 | 166.0 | 2.30× faster |
| integer pow | 3 elements, int64 | 418.7 | 181.5 | 2.31× faster |
| Arguments: take clip | 8 × 3, float64 | 1,465.0 | 635.0 | 2.31× faster |
| Array method: astype | 1,024 elements | 1,031.8 | 447.2 | 2.31× faster |
| integer pow | 1,024 elements, int64 | 2,150.2 | 931.4 | 2.31× faster |
| in-place mod | 1,024 elements | 10,400.0 | 4,500.0 | 2.31× faster |
| isfinite | 1,024 elements | 950.0 | 411.0 | 2.31× faster |
| signbit | 3 elements | 423.0 | 182.5 | 2.32× faster |
| integer not equal | 3 elements, int64 | 423.7 | 182.8 | 2.32× faster |
| integer greater equal | 3 elements, int64 | 422.6 | 182.3 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,800.0 | 2,500.0 | 2.32× faster |
| integer greater | 3 elements, int64 | 421.7 | 181.5 | 2.32× faster |
| right shift | 3 elements | 416.7 | 179.0 | 2.33× faster |
| integer less | 3 elements, int64 | 423.6 | 181.8 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,600.0 | 11,400.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| integer power | 3 elements, int64 | 419.3 | 179.6 | 2.33× faster |
| isnan | 3 elements | 393.5 | 168.5 | 2.34× faster |
| signbit | 1,024 elements | 936.0 | 400.5 | 2.34× faster |
| cumprod | 1,024 elements | 5,079.2 | 2,171.3 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 11,400.0 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,000.0 | 11,100.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,750.0 | 2.34× faster |
| integer less equal | 3 elements, int64 | 432.8 | 184.3 | 2.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,700.0 | 2.35× faster |
| isfinite | 3 elements | 416.5 | 177.0 | 2.35× faster |
| Output reuse: less | 512 × 3, float64 | 920.0 | 390.0 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 8,200.0 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 464.2 | 196.2 | 2.37× faster |
| Output reuse: isnan | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 3D vector component-wise division | pre-existing rows | 473.0 | 199.6 | 2.37× faster |
| bitwise xor | 3 elements | 425.0 | 179.3 | 2.37× faster |
| integer power | 1,024 elements, int64 | 2,199.4 | 927.7 | 2.37× faster |
| integer add | 3 elements, int64 | 411.6 | 173.6 | 2.37× faster |
| bitwise and | 3 elements | 427.2 | 179.9 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,700.0 | 2,400.0 | 2.38× faster |
| integer remainder | 3 elements, int64 | 436.3 | 183.6 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.0 | 8,500.0 | 2.38× faster |
| not equal | 3 elements | 436.7 | 183.5 | 2.38× faster |
| integer mod | 3 elements, int64 | 437.3 | 183.6 | 2.38× faster |
| equal | 3 elements | 439.9 | 184.5 | 2.38× faster |
| less | 3 elements | 438.2 | 183.7 | 2.39× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 180.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,800.0 | 11,200.0 | 2.39× faster |
| Array method: astype | 3 elements | 371.5 | 155.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,600.0 | 11,500.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| maximum | 3 elements | 438.1 | 181.9 | 2.41× faster |
| greater equal | 3 elements | 442.1 | 183.5 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,785.0 | 740.0 | 2.41× faster |
| ceil | 3 elements | 394.4 | 163.4 | 2.41× faster |
| less equal | 3 elements | 443.1 | 183.3 | 2.42× faster |
| greater | 3 elements | 442.9 | 183.2 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,150.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| column stack | 1,024 elements | 3,593.0 | 1,482.5 | 2.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 330.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,700.0 | 700.0 | 2.43× faster |
| copy | 3 elements | 508.0 | 209.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,500.0 | 2.43× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 560.0 | 230.0 | 2.43× faster |
| squeeze | 1 × 16 × 64 | 370.5 | 152.0 | 2.44× faster |
| bitwise or | 3 elements | 439.0 | 180.0 | 2.44× faster |
| integer multiply | 3 elements, int64 | 419.8 | 172.0 | 2.44× faster |
| dot | 1,024 elements | 923.7 | 378.3 | 2.44× faster |
| integer negative | 1,024 elements, int64 | 690.5 | 282.7 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer subtract | 3 elements, int64 | 422.1 | 171.5 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,150.0 | 2.47× faster |
| minimum | 3 elements | 470.9 | 190.9 | 2.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,725.0 | 1,510.0 | 2.47× faster |
| operator.matmul | 1,024 elements | 1,014.0 | 411.0 | 2.47× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 320.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| logical and | 3 elements | 416.7 | 168.4 | 2.47× faster |
| floor | 3 elements | 403.6 | 163.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,100.0 | 2.48× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,240.1 | 500.0 | 2.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,540.0 | 620.0 | 2.48× faster |
| bincount | 3 elements | 511.5 | 205.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,150.0 | 21,600.0 | 2.51× faster |
| operator.xor | 1,024 elements | 1,293.4 | 515.9 | 2.51× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,580.0 | 630.0 | 2.51× faster |
| hypot | 3 elements | 427.1 | 169.6 | 2.52× faster |
| integer divmod | 3 elements, int64 | 1,055.9 | 418.8 | 2.52× faster |
| integer operator.power | 1,024 elements, int64 | 2,377.8 | 941.8 | 2.52× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,010.0 | 400.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,695.0 | 670.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,400.0 | 4,500.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,900.0 | 21,600.0 | 2.54× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 436.0 | 171.5 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,070.0 | 420.0 | 2.55× faster |
| operator.divmod | 3 elements | 1,148.9 | 450.9 | 2.55× faster |
| in-place right shift | 1,024 elements | 2,300.0 | 900.0 | 2.56× faster |
| round.decimals | 3 elements | 2,869.5 | 1,120.5 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| shape | 3 elements | 234.0 | 91.0 | 2.57× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,030.0 | 400.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,800.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| shape | 1,024 elements | 234.0 | 90.5 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,288.0 | 12,470.0 | 2.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 700.0 | 270.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,850.0 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| interp.unordered | 1,024 elements | 37,744.0 | 14,483.5 | 2.61× faster |
| transpose | 1 × 3 | 406.0 | 155.5 | 2.61× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,450.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,200.0 | 2.64× faster |
| operator.floordiv | 3 elements | 485.4 | 183.9 | 2.64× faster |
| Output reuse: equal | 512 × 3, float64 | 1,030.0 | 390.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: round | 8 × 3, float64 | 1,085.0 | 410.0 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| integer operator.negative | 1,024 elements, int64 | 822.0 | 310.0 | 2.65× faster |
| nanmin | 1,024 elements, finite/NaN | 3,409.0 | 1,283.0 | 2.66× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,525.0 | 950.0 | 2.66× faster |
| Output reuse: invert | 512 × 3, int64 | 1,250.0 | 470.0 | 2.66× faster |
| tan | 3 elements | 396.4 | 148.8 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| indices | 32 × 32 | 4,228.0 | 1,581.5 | 2.67× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| arange | 3 elements | 482.7 | 180.1 | 2.68× faster |
| inner | 1,024 elements | 1,110.0 | 413.5 | 2.68× faster |
| arccos | 3 elements | 404.7 | 150.7 | 2.69× faster |
| Array method: flatten | 1,024 elements | 533.9 | 198.8 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Array method: copy | 1,024 elements | 527.7 | 195.9 | 2.69× faster |
| sign | 3 elements | 397.4 | 147.4 | 2.70× faster |
| Array protocol: iter | 1,024 int64 elements | 32,363.0 | 12,001.0 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,850.0 | 2.70× faster |
| transpose | 16 × 64 | 422.0 | 156.0 | 2.71× faster |
| unravel index | 3 elements | 897.5 | 331.5 | 2.71× faster |
| result type | 1,024 elements | 215.3 | 79.5 | 2.71× faster |
| in-place bitwise and | 1,024 elements | 1,900.0 | 700.0 | 2.71× faster |
| in-place bitwise or | 1,024 elements | 1,900.0 | 700.0 | 2.71× faster |
| squared length | 1,024 elements | 925.6 | 340.6 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| integer negative | 3 elements, int64 | 392.3 | 144.0 | 2.72× faster |
| result type | 3 elements | 216.4 | 79.4 | 2.73× faster |
| sin | 3 elements | 389.3 | 142.6 | 2.73× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: hypot | 8 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| logical not | 3 elements | 397.4 | 145.0 | 2.74× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,590.0 | 580.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 2,550.0 | 2.75× faster |
| bitwise not | 3 elements | 397.0 | 144.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,423.2 | 516.8 | 2.75× faster |
| operator.left shift | 3 elements | 462.0 | 167.5 | 2.76× faster |
| positive | 3 elements | 391.4 | 141.9 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| cos | 3 elements | 392.9 | 142.3 | 2.76× faster |
| nanmax | 1,024 elements, finite/NaN | 3,413.0 | 1,235.0 | 2.76× faster |
| Arguments: astype dtype | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,900.0 | 4,300.0 | 2.77× faster |
| integer positive | 3 elements, int64 | 389.5 | 140.7 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 479.3 | 173.1 | 2.77× faster |
| bitwise invert | 3 elements | 401.1 | 144.6 | 2.77× faster |
| operator.right shift | 3 elements | 471.9 | 169.7 | 2.78× faster |
| invert | 3 elements | 401.0 | 144.2 | 2.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,170.0 | 420.0 | 2.79× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| count nonzero | 3 elements | 311.5 | 111.5 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| squared distance | 1,024 elements | 2,030.1 | 723.6 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,550.0 | 2.81× faster |
| around.decimals | 3 elements | 2,847.5 | 1,014.0 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| Output reuse: divide | 8 × 3, float64 | 675.0 | 240.0 | 2.81× faster |
| integer operator.not equal | 3 elements, int64 | 469.0 | 166.7 | 2.81× faster |
| integer abs | 3 elements, int64 | 389.3 | 138.1 | 2.82× faster |
| operator.xor | 3 elements | 484.8 | 171.8 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| integer absolute | 3 elements, int64 | 390.5 | 138.3 | 2.82× faster |
| integer maximum | 3 elements, int64 | 424.1 | 150.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 474.9 | 167.2 | 2.84× faster |
| integer operator.power | 3 elements, int64 | 475.1 | 166.9 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 475.5 | 166.9 | 2.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 2,000.0 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 479.9 | 168.2 | 2.85× faster |
| isinf | 1,024 elements | 957.0 | 334.5 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,950.0 | 1,730.0 | 2.86× faster |
| integer minimum | 3 elements, int64 | 416.9 | 145.7 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 489.8 | 170.9 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 5,300.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,150.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| reshape | 1,024 elements | 733.5 | 255.0 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 481.6 | 167.1 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,600.0 | 5,700.0 | 2.91× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,250.0 | 1,800.0 | 2.92× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| eye | 32 × 32 | 1,652.5 | 565.0 | 2.92× faster |
| Arguments: bincount weights | 8 elements | 790.0 | 270.0 | 2.93× faster |
| integer operator.add | 3 elements, int64 | 457.4 | 156.0 | 2.93× faster |
| sqrt | 3 elements | 387.0 | 131.9 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,360.0 | 460.0 | 2.96× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,000.0 | 4,050.0 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,350.0 | 1,800.0 | 2.97× faster |
| integer operator.invert | 3 elements, int64 | 487.6 | 163.7 | 2.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 960.0 | 2.99× faster |
| Arguments: interp period | 512 elements | 23,765.0 | 7,930.0 | 3.00× faster |
| integer operator.subtract | 3 elements, int64 | 482.4 | 160.9 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 17,100.0 | 5,700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| random.rand | 1,024 elements | 7,164.0 | 2,385.5 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 394.8 | 131.0 | 3.01× faster |
| integer operator.greater equal | 3 elements, int64 | 512.4 | 169.6 | 3.02× faster |
| 2D vector absolute value | pre-existing rows | 396.1 | 130.7 | 3.03× faster |
| integer operator.multiply | 3 elements, int64 | 472.7 | 155.4 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,100.0 | 360.0 | 3.06× faster |
| absolute | 3 elements | 403.4 | 131.9 | 3.06× faster |
| where | 1,024 elements | 2,149.1 | 702.2 | 3.06× faster |
| negative | 3 elements | 404.7 | 132.2 | 3.06× faster |
| integer operator.negative | 3 elements, int64 | 443.3 | 144.6 | 3.07× faster |
| reshape | 3 elements | 741.0 | 241.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,000.0 | 5,200.0 | 3.08× faster |
| abs | 3 elements | 407.8 | 132.1 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,025.0 | 1,300.0 | 3.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: searchsorted right | 512 elements | 1,340.0 | 430.0 | 3.12× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,055.0 | 980.0 | 3.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,060.0 | 340.0 | 3.12× faster |
| argmin | 1,024 elements | 1,297.0 | 415.5 | 3.12× faster |
| integer add | 1,024 elements, int64 | 1,115.8 | 357.1 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,200.0 | 2,300.0 | 3.13× faster |
| array equal | 3 elements | 1,516.0 | 481.5 | 3.15× faster |
| integer subtract | 1,024 elements, int64 | 1,149.2 | 364.5 | 3.15× faster |
| Array method: any | 3 elements | 1,791.0 | 567.5 | 3.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,300.0 | 3.17× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| copy | 1,024 elements | 874.0 | 275.0 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: tobytes order | 8 × 3, float64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 310.0 | 3.19× faster |
| bool | scalar 3 | 279.5 | 87.5 | 3.19× faster |
| bool | scalar 1,024 | 278.0 | 87.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Array method: prod | 3 elements | 766.5 | 239.5 | 3.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,160.0 | 360.0 | 3.22× faster |
| take | 1,024 elements | 4,561.5 | 1,414.0 | 3.23× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 3,900.0 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: index range | 512 × 3, float64 | 29,705.0 | 9,100.0 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,700.0 | 3.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 6,750.0 | 2,060.0 | 3.28× faster |
| frombuffer.offset | 3 elements | 611.5 | 186.5 | 3.28× faster |
| integer operator.add | 1,024 elements, int64 | 1,174.4 | 358.0 | 3.28× faster |
| Array method: all | 1,024 elements | 2,511.8 | 760.5 | 3.30× faster |
| integer operator.positive | 3 elements, int64 | 458.1 | 138.5 | 3.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 3,900.0 | 3.31× faster |
| 3D vector unary plus | pre-existing rows | 423.1 | 127.3 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,700.0 | 1,110.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.0 | 1,600.0 | 3.34× faster |
| 2D vector unary plus | pre-existing rows | 423.4 | 126.6 | 3.34× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,110.0 | 630.0 | 3.35× faster |
| array equiv | 3 elements | 1,906.5 | 567.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| nonzero | 3 elements | 748.0 | 222.0 | 3.37× faster |
| integer operator.absolute | 3 elements, int64 | 455.5 | 135.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,350.0 | 695.0 | 3.38× faster |
| array equiv | 1,024 elements | 2,607.5 | 770.5 | 3.38× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,520.0 | 1,040.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| random.uniform | 1,024 elements | 9,050.5 | 2,662.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,200.0 | 3.40× faster |
| array equal | 1,024 elements | 2,135.5 | 625.5 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 4,200.0 | 3.43× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,050.0 | 3,800.0 | 3.43× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| frombuffer.offset | 1,024 elements | 625.0 | 181.5 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,150.0 | 4,100.0 | 3.45× faster |
| random.rand | 3 elements | 662.0 | 191.5 | 3.46× faster |
| unique: return counts | 512 elements | 14,010.0 | 4,050.0 | 3.46× faster |
| sort | 3 elements, non-monotonic | 998.5 | 288.5 | 3.46× faster |
| count nonzero | 1,024 elements | 1,032.5 | 298.0 | 3.46× faster |
| isclose | 1,024 elements | 20,343.0 | 5,867.5 | 3.47× faster |
| column stack | 3 elements | 2,291.5 | 660.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| Output reuse: clip | 8 × 3, float64 | 2,230.0 | 640.0 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as right operand | 932.3 | 265.8 | 3.51× faster |
| Output reuse: greater | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,450.0 | 4,100.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,400.0 | 3,800.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,600.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| fliplr | 1,024 elements | 431.5 | 122.0 | 3.54× faster |
| linspace: dtype=int64 | 512 samples | 8,320.0 | 2,350.0 | 3.54× faster |
| Array method: min | 3 elements | 706.1 | 199.4 | 3.54× faster |
| Array method: max | 3 elements | 707.7 | 199.1 | 3.55× faster |
| Output reuse: greater equal | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,430.0 | 960.0 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| linspace: dtype=bool | 512 samples | 7,910.0 | 2,210.0 | 3.58× faster |
| vstack | 1,024 elements | 3,346.5 | 933.5 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,450.0 | 3,750.0 | 3.59× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| diag | 32 elements | 1,668.0 | 464.0 | 3.59× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,730.0 | 1,870.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 3,700.0 | 3.62× faster |
| linspace: retstep=True | 512 samples | 6,360.0 | 1,750.0 | 3.63× faster |
| diff | 3 elements | 2,138.5 | 588.0 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 983.2 | 270.1 | 3.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 396.0 | 108.5 | 3.65× faster |
| distance | 1,024 elements | 2,848.7 | 780.5 | 3.65× faster |
| around | 1,024 elements | 1,717.5 | 470.5 | 3.65× faster |
| diag | 3 elements | 1,287.0 | 352.5 | 3.65× faster |
| Array method: sum | 1,024 elements | 992.7 | 271.4 | 3.66× faster |
| ptp | 1,024 elements | 2,975.0 | 812.5 | 3.66× faster |
| fliplr | 3 elements | 441.5 | 120.5 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,800.0 | 5,400.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,020.0 | 550.0 | 3.67× faster |
| cumsum | 1,024 elements | 3,939.5 | 1,069.5 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 995.4 | 270.2 | 3.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,246.8 | 338.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,200.0 | 3.69× faster |
| 2D vector negation | pre-existing rows | 433.1 | 117.1 | 3.70× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,850.0 | 500.0 | 3.70× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,260.0 | 880.0 | 3.70× faster |
| 3D vector negation | pre-existing rows | 436.7 | 117.8 | 3.71× faster |
| divmod | 3 elements | 1,143.4 | 308.3 | 3.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,415.0 | 920.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 740.0 | 3.72× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,645.0 | 4,475.0 | 3.72× faster |
| linspace: endpoint=False | 512 samples | 5,480.0 | 1,470.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 4,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,800.0 | 5,300.0 | 3.74× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,690.0 | 720.0 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,850.0 | 3,700.0 | 3.74× faster |
| Array protocol: iter | 3 int64 elements | 610.7 | 163.1 | 3.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,900.0 | 5,300.0 | 3.75× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,180.0 | 580.0 | 3.76× faster |
| allclose | 1,024 elements | 22,360.0 | 5,935.5 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 937.2 | 248.6 | 3.77× faster |
| flatnonzero | 3 elements | 1,155.0 | 306.0 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,910.0 | 2,890.0 | 3.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 991.5 | 262.5 | 3.78× faster |
| moveaxis | 1 × 3 | 2,443.0 | 646.0 | 3.78× faster |
| unique: return index | 512 elements | 16,310.0 | 4,305.0 | 3.79× faster |
| clip | 1,024 elements | 2,820.4 | 742.6 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,550.0 | 3,300.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,600.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.0 | 3,600.0 | 3.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,645.0 | 3,580.0 | 3.81× faster |
| int64 | scalar 3 | 326.0 | 85.5 | 3.81× faster |
| amin | 1,024 elements | 1,590.3 | 416.8 | 3.82× faster |
| identity | 2 × 2 | 1,606.5 | 421.0 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.0 | 1,400.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 969.4 | 253.5 | 3.82× faster |
| eye | 2 × 2 | 1,417.0 | 370.5 | 3.82× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,050.0 | 5,500.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,350.0 | 4,000.0 | 3.84× faster |
| int64 | scalar 1,024 | 326.5 | 85.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 3,150.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,200.0 | 3.84× faster |
| vstack | 3 elements | 2,525.5 | 657.0 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,018.7 | 265.0 | 3.84× faster |
| round | 1,024 elements | 1,597.5 | 415.2 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,031.0 | 267.8 | 3.85× faster |
| isneginf | 1,024 elements | 2,590.0 | 671.5 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| moveaxis | 16 × 64 | 2,514.0 | 651.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,300.0 | 3,700.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 3,900.0 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 978.4 | 252.6 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,038.6 | 267.9 | 3.88× faster |
| intp | scalar 3 | 332.0 | 85.5 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,038.5 | 267.3 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,042.1 | 268.0 | 3.89× faster |
| intp | scalar 1,024 | 333.5 | 85.5 | 3.90× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,935.0 | 2,030.0 | 3.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 741.3 | 189.2 | 3.92× faster |
| integer operator.greater | 3 elements, int64 | 696.3 | 177.6 | 3.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 650.0 | 3.92× faster |
| trace | 32 × 32 | 1,254.0 | 319.5 | 3.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 19,650.0 | 5,000.0 | 3.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,046.8 | 266.2 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| amax | 1,024 elements | 1,569.8 | 398.3 | 3.94× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 5,200.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,072.3 | 271.6 | 3.95× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,940.0 | 490.0 | 3.96× faster |
| 2D vector addition | existing row, tuple as right operand | 747.3 | 188.5 | 3.96× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,370.0 | 1,100.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,550.0 | 3,400.0 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,080.9 | 270.9 | 3.99× faster |
| 3D vector subtraction | existing row, tuple as right operand | 787.1 | 196.8 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,650.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| Output reuse: sum | 512 × 3, float64 | 7,145.0 | 1,780.0 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 770.3 | 191.8 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,700.0 | 4.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 779.8 | 193.6 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 742.3 | 183.9 | 4.04× faster |
| stack | 1,024 elements | 3,297.3 | 815.6 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 751.4 | 185.8 | 4.04× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 410.0 | 4.05× faster |
| identity | 32 × 32 | 2,249.5 | 555.5 | 4.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 810.0 | 200.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,600.0 | 3,600.0 | 4.06× faster |
| 3D vector addition | existing row, tuple as right operand | 781.3 | 192.1 | 4.07× faster |
| positive | 1,024 elements | 852.4 | 208.1 | 4.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,830.0 | 690.0 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,057.9 | 257.3 | 4.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 867.2 | 210.8 | 4.11× faster |
| ravel multi index | 3 elements | 1,118.5 | 271.5 | 4.12× faster |
| broadcast arrays | 1,024 elements | 1,424.5 | 345.5 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 782.6 | 189.8 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| Output reuse: take | 512 × 3, float64 | 6,270.0 | 1,520.0 | 4.12× faster |
| ix  | 1,024 elements | 2,145.7 | 519.8 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,450.0 | 3,500.0 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 780.2 | 188.5 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,440.0 | 1,070.0 | 4.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,250.0 | 300.0 | 4.17× faster |
| take | 3 elements | 1,053.0 | 252.5 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,610.0 | 1,100.0 | 4.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,100.0 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 741.5 | 176.8 | 4.19× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 775.3 | 183.9 | 4.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 4,900.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 742.6 | 175.1 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| trace | 1 × 3 | 1,266.5 | 298.0 | 4.25× faster |
| Output reuse: stack | 8 × 3, float64 | 2,940.0 | 690.0 | 4.26× faster |
| Arguments: index range | 8 × 3, float64 | 2,770.0 | 650.0 | 4.26× faster |
| broadcast arrays | 3 elements | 1,466.0 | 344.0 | 4.26× faster |
| degrees | 1,024 elements | 2,072.8 | 486.3 | 4.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,250.0 | 1,700.0 | 4.26× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,650.0 | 1,090.0 | 4.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,000.0 | 4.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,010.0 | 470.0 | 4.28× faster |
| rollaxis | 1 × 3 | 789.5 | 184.5 | 4.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,800.0 | 4.29× faster |
| rad2deg | 1,024 elements | 2,078.5 | 483.4 | 4.30× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,800.0 | 6,000.0 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 3D vector addition | existing row, tuple as left operand | 799.9 | 185.3 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 3,000.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 777.3 | 179.2 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,500.0 | 5,400.0 | 4.35× faster |
| cross | 1,024 × 3 | 27,058.0 | 6,211.7 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 2,377.0 | 545.4 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,100.0 | 5,300.0 | 4.36× faster |
| rollaxis | 16 × 64 | 802.5 | 184.0 | 4.36× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,100.0 | 710.0 | 4.37× faster |
| meshgrid | two 32-element vectors | 14,022.5 | 3,206.5 | 4.37× faster |
| 2D vector addition | existing row, tuple as left operand | 746.5 | 170.7 | 4.37× faster |
| isposinf | 1,024 elements | 3,124.0 | 714.0 | 4.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,490.0 | 2,160.0 | 4.39× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 530.0 | 4.40× faster |
| integer positive | 1,024 elements, int64 | 924.8 | 209.4 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,855.0 | 420.0 | 4.42× faster |
| Arguments: take clip | 512 × 3, float64 | 7,100.0 | 1,605.0 | 4.42× faster |
| Arguments: searchsorted right | 8 elements | 1,305.0 | 295.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,600.0 | 4.44× faster |
| right shift | 1,024 elements | 1,940.4 | 437.0 | 4.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,995.0 | 1,800.0 | 4.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,290.0 | 740.0 | 4.45× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,705.0 | 830.0 | 4.46× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,140.0 | 1,595.0 | 4.48× faster |
| searchsorted | 1,024 elements | 15,485.5 | 3,451.5 | 4.49× faster |
| ix  | 3 elements | 2,272.5 | 506.1 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,150.0 | 2,700.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| in-place left shift | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,210.0 | 1,600.0 | 4.51× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,850.0 | 410.0 | 4.51× faster |
| Arguments: std dtype | 512 × 3, float64 | 27,710.0 | 6,140.0 | 4.51× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,450.0 | 320.0 | 4.53× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 750.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 650.0 | 4.54× faster |
| integer divide | 3 elements, int64 | 964.4 | 212.4 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| diff | 1,024 elements | 3,267.0 | 717.5 | 4.55× faster |
| determinant | 32 × 32 | 10,703.0 | 2,341.9 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| integer true divide | 3 elements, int64 | 1,012.0 | 221.2 | 4.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 7,235.0 | 1,580.0 | 4.58× faster |
| full like | 3 elements | 1,175.5 | 256.5 | 4.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,005.0 | 2,180.0 | 4.59× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,800.0 | 5,400.0 | 4.59× faster |
| full | 3 elements | 912.0 | 198.0 | 4.61× faster |
| expand dims | 1,024 elements | 1,589.5 | 345.0 | 4.61× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,150.0 | 900.0 | 4.61× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,540.0 | 550.0 | 4.62× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,175.0 | 685.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| expand dims | 3 elements | 1,554.5 | 333.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| linalg.det | 32 × 32 | 10,977.0 | 2,340.4 | 4.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,500.0 | 5,200.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,600.0 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| broadcast shapes | 1,024 elements | 1,359.5 | 287.5 | 4.73× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,345.0 | 2,610.0 | 4.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 4,600.0 | 4.74× faster |
| Output reuse: std | 512 × 3, float64 | 30,010.0 | 6,330.0 | 4.74× faster |
| all | 1,024 elements | 3,322.2 | 699.6 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,850.0 | 600.0 | 4.75× faster |
| interp.unordered | 3 elements | 982.0 | 206.5 | 4.76× faster |
| Output reuse: var | 512 × 3, float64 | 28,990.0 | 6,065.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,450.0 | 2,600.0 | 4.79× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,590.0 | 330.0 | 4.82× faster |
| broadcast shapes | 3 elements | 1,358.0 | 281.5 | 4.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,475.0 | 720.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| nonzero | 1,024 elements | 4,589.0 | 944.5 | 4.86× faster |
| vecdot | 3 elements | 836.0 | 171.5 | 4.87× faster |
| left shift | 1,024 elements | 1,626.2 | 333.0 | 4.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,200.0 | 450.0 | 4.89× faster |
| Arguments: var correction | 512 × 3, float64 | 28,380.0 | 5,785.0 | 4.91× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,195.0 | 1,670.0 | 4.91× faster |
| Output reuse: radians | 512 × 3, float64 | 2,700.0 | 550.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| matmul | 3 elements | 911.0 | 185.2 | 4.92× faster |
| operator.right shift | 1,024 elements | 2,078.4 | 421.7 | 4.93× faster |
| interp | 3 elements | 1,080.5 | 219.0 | 4.93× faster |
| outer | 1,024 elements | 16,764.5 | 3,390.0 | 4.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,800.0 | 4,200.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,450.0 | 1,300.0 | 4.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,130.0 | 630.0 | 4.97× faster |
| Arguments: std correction | 512 × 3, float64 | 30,000.0 | 6,010.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,600.0 | 4,100.0 | 5.02× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 4,600.0 | 5.04× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,220.0 | 440.0 | 5.05× faster |
| where | 3 elements | 940.0 | 186.1 | 5.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,800.0 | 4,100.0 | 5.07× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,280.0 | 645.0 | 5.09× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,630.0 | 320.0 | 5.09× faster |
| full | 1,024 elements | 1,218.0 | 239.0 | 5.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,200.0 | 3,950.0 | 5.11× faster |
| stack | 3 elements | 2,586.1 | 504.6 | 5.13× faster |
| full like | 1,024 elements | 1,528.0 | 298.0 | 5.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| flatnonzero | 1,024 elements | 5,149.5 | 999.5 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,060.0 | 205.0 | 5.17× faster |
| Array protocol: repr | 1,024 int64 elements | 32,432.5 | 6,249.7 | 5.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,485.0 | 5,855.0 | 5.21× faster |
| broadcast to | 1,024 elements | 2,423.0 | 464.5 | 5.22× faster |
| integer operator.true divide | 3 elements, int64 | 1,034.7 | 198.3 | 5.22× faster |
| hstack | 1,024 elements | 2,437.8 | 464.6 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| broadcast to | 3 elements | 2,436.0 | 464.0 | 5.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.0 | 815.0 | 5.26× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,590.0 | 1,820.0 | 5.27× faster |
| Array method: mean | 3 elements | 2,565.0 | 486.5 | 5.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,200.0 | 5.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 4,000.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,660.0 | 310.0 | 5.35× faster |
| integer operator.matmul | 3 elements, int64 | 937.7 | 174.6 | 5.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,500.0 | 650.0 | 5.38× faster |
| operator.left shift | 1,024 elements | 1,710.2 | 317.4 | 5.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| argmin | 3 elements | 1,055.5 | 195.0 | 5.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,230.0 | 780.0 | 5.42× faster |
| fabs | 1,024 elements | 2,582.5 | 475.0 | 5.44× faster |
| searchsorted | 3 elements | 1,110.5 | 204.0 | 5.44× faster |
| Output reuse: prod | 512 × 3, float64 | 6,460.0 | 1,185.0 | 5.45× faster |
| argmax | 3 elements | 1,010.5 | 184.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| Arguments: std ddof | 512 × 3, float64 | 33,190.0 | 6,030.0 | 5.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 32,105.0 | 5,805.0 | 5.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,150.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| argsort | 3 elements, non-monotonic | 1,227.5 | 220.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 600.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 2,025.0 | 360.0 | 5.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,770.0 | 1,370.0 | 5.67× faster |
| Array method: mean | 1,024 elements | 2,991.0 | 526.5 | 5.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,840.0 | 670.0 | 5.73× faster |
| repeat | 3 elements | 1,155.5 | 201.5 | 5.73× faster |
| interp | 1,024 elements | 7,906.0 | 1,374.5 | 5.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,230.0 | 730.0 | 5.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,850.0 | 12,890.0 | 5.81× faster |
| repeat | 1,024 elements | 6,876.0 | 1,179.0 | 5.83× faster |
| Arguments: unique equal nan | 512 elements | 15,810.0 | 2,680.0 | 5.90× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,895.0 | 490.0 | 5.91× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,115.0 | 12,350.0 | 5.92× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,435.0 | 410.0 | 5.94× faster |
| 2D vector cross product | pre-existing rows | 490.2 | 82.5 | 5.94× faster |
| random.randint | 1,024 elements | 12,493.0 | 2,102.5 | 5.94× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,550.0 | 1,100.0 | 5.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,350.0 | 730.0 | 5.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| sum | 1,024 elements | 1,721.5 | 286.6 | 6.01× faster |
| std | 1,024 elements | 12,753.5 | 2,105.0 | 6.06× faster |
| radians | 1,024 elements | 2,040.5 | 335.3 | 6.09× faster |
| Array method: sum | 3 elements | 677.3 | 111.1 | 6.10× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,550.0 | 3,200.0 | 6.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,595.0 | 4,169.5 | 6.14× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,825.0 | 460.0 | 6.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,845.0 | 3,065.0 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 1,170.0 | 190.0 | 6.16× faster |
| deg2rad | 1,024 elements | 2,058.0 | 333.9 | 6.16× faster |
| meshgrid | two 3-element vectors | 12,752.5 | 2,042.5 | 6.24× faster |
| array split | 1,024 elements | 7,495.0 | 1,192.0 | 6.29× faster |
| array | 1,024 elements | 36,016.5 | 5,720.3 | 6.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,810.0 | 10,285.0 | 6.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,100.0 | 1,600.0 | 6.31× faster |
| split | 1,024 elements | 8,129.5 | 1,276.5 | 6.37× faster |
| Output reuse: amin | 8 × 3, float64 | 2,300.0 | 360.0 | 6.39× faster |
| around | 3 elements | 1,220.5 | 191.0 | 6.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,215.0 | 10,635.0 | 6.41× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,171.5 | 3,296.5 | 6.42× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 200.0 | 6.45× faster |
| zeros like: dtype=int | 8 elements | 1,230.0 | 190.0 | 6.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| in-place left shift | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| split | 3 elements | 7,025.5 | 1,075.0 | 6.54× faster |
| operator.matmul | 3 elements | 909.0 | 138.5 | 6.56× faster |
| Output reuse: amax | 8 × 3, float64 | 2,300.0 | 350.0 | 6.57× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,885.0 | 1,960.0 | 6.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,650.0 | 400.0 | 6.62× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,660.0 | 250.0 | 6.64× faster |
| argwhere | 1,024 elements | 7,495.5 | 1,126.2 | 6.66× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,670.0 | 1,000.0 | 6.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,050.0 | 3,750.0 | 6.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,320.0 | 2,885.0 | 6.70× faster |
| array split | 3 elements | 6,550.5 | 978.0 | 6.70× faster |
| Output reuse: mean | 512 × 3, float64 | 10,545.0 | 1,570.0 | 6.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,900.0 | 4,000.0 | 6.72× faster |
| nansum | 1,024 elements, finite/NaN | 9,515.5 | 1,413.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| ravel multi index | 1,024 elements | 6,177.5 | 913.5 | 6.76× faster |
| Array method: all | 3 elements | 1,352.5 | 199.8 | 6.77× faster |
| zeros like: dtype=float | 512 elements | 1,430.0 | 210.0 | 6.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 600.0 | 6.83× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,285.0 | 480.0 | 6.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,340.0 | 4,870.0 | 6.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,105.0 | 1,175.0 | 6.90× faster |
| zeros like: dtype=int | 512 elements | 1,450.0 | 210.0 | 6.90× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,300.0 | 1,050.0 | 6.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 800.0 | 7.00× faster |
| integer operator.positive | 1,024 elements, int64 | 1,513.4 | 215.6 | 7.02× faster |
| ones | 1,024 elements | 1,267.6 | 180.3 | 7.03× faster |
| Output reuse: sum | 8 × 3, float64 | 1,990.0 | 280.0 | 7.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,555.0 | 500.0 | 7.11× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,345.0 | 1,020.0 | 7.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,350.0 | 600.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,990.0 | 270.0 | 7.37× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,950.0 | 670.0 | 7.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,450.0 | 600.0 | 7.42× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,930.0 | 260.0 | 7.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,310.0 | 440.0 | 7.52× faster |
| ones like | 1,024 elements | 1,749.5 | 232.5 | 7.52× faster |
| inner | 3 elements | 999.5 | 132.0 | 7.57× faster |
| zeros like | 1,024 elements | 1,391.4 | 183.5 | 7.58× faster |
| prod | 3 elements | 1,409.5 | 185.5 | 7.60× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,750.0 | 230.0 | 7.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 190.0 | 7.63× faster |
| Output reuse: prod | 8 × 3, float64 | 1,990.0 | 260.0 | 7.65× faster |
| ones like | 3 elements | 1,409.5 | 184.0 | 7.66× faster |
| round | 3 elements | 1,101.0 | 142.2 | 7.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,890.0 | 625.0 | 7.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,100.0 | 1,800.0 | 7.83× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,820.0 | 360.0 | 7.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 326,860.0 | 40,775.0 | 8.02× faster |
| ones | 3 elements | 964.8 | 119.4 | 8.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 1,800.0 | 8.17× faster |
| random.uniform | 3 elements | 2,001.5 | 244.0 | 8.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| cumsum | 3 elements | 1,478.0 | 179.0 | 8.26× faster |
| Output reuse: all | 8 × 3, float64 | 2,160.0 | 260.0 | 8.31× faster |
| Arguments: unique options | 512 elements | 39,635.0 | 4,760.0 | 8.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,860.0 | 580.0 | 8.38× faster |
| Array method: any | 1,024 elements | 3,174.0 | 375.5 | 8.45× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,870.0 | 220.0 | 8.50× faster |
| indices | 2 × 2 | 2,922.5 | 343.5 | 8.51× faster |
| isneginf | 3 elements | 1,512.5 | 177.5 | 8.52× faster |
| mean | 1,024 elements | 3,358.5 | 389.0 | 8.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| zeros like | 3 elements | 1,072.9 | 123.5 | 8.69× faster |
| Output reuse: any | 8 × 3, float64 | 2,280.0 | 260.0 | 8.77× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,985.0 | 910.0 | 8.77× faster |
| outer | 3 elements | 2,195.5 | 250.0 | 8.78× faster |
| clip | 3 elements | 2,126.1 | 241.6 | 8.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,090.0 | 570.0 | 8.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,700.0 | 190.0 | 8.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| hstack | 3 elements | 1,725.0 | 191.1 | 9.03× faster |
| any | 3 elements | 2,162.5 | 239.5 | 9.03× faster |
| unique: return index | 8 elements | 5,690.0 | 630.0 | 9.03× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,710.0 | 410.0 | 9.05× faster |
| linspace | 1,024 elements | 6,637.6 | 719.4 | 9.23× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,505.0 | 595.0 | 9.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,510.0 | 270.0 | 9.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,620.0 | 600.0 | 9.37× faster |
| interp.periodic | 3 elements | 11,054.0 | 1,176.5 | 9.40× faster |
| 3D vector dot product | pre-existing rows | 765.5 | 81.1 | 9.44× faster |
| dot | 3 elements | 778.3 | 81.9 | 9.50× faster |
| amax | 3 elements | 1,317.7 | 138.5 | 9.51× faster |
| amin | 3 elements | 1,312.9 | 137.6 | 9.54× faster |
| 2D vector dot product | pre-existing rows | 769.7 | 80.6 | 9.55× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,020.0 | 630.0 | 9.56× faster |
| ptp | 3 elements | 2,454.5 | 256.0 | 9.59× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,830.0 | 190.0 | 9.63× faster |
| diagflat | 32 elements | 5,165.0 | 535.0 | 9.65× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,425.0 | 250.0 | 9.70× faster |
| linspace: dtype=int64 | 8 samples | 6,970.0 | 710.0 | 9.82× faster |
| Arguments: interp period | 8 elements | 12,965.0 | 1,310.0 | 9.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,170.0 | 2,020.0 | 9.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,470.0 | 2,030.0 | 10.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,960.0 | 590.0 | 10.10× faster |
| linspace: dtype=float64 | 8 samples | 6,115.0 | 600.0 | 10.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,475.0 | 2,090.0 | 10.28× faster |
| unique: axis=0, return counts | 512 × 2 | 230,170.0 | 22,340.0 | 10.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,630.0 | 5,380.0 | 10.34× faster |
| tile | 1,024 elements | 3,662.5 | 347.5 | 10.54× faster |
| cumprod | 3 elements | 1,508.3 | 143.0 | 10.55× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,900.0 | 180.0 | 10.56× faster |
| sum | 3 elements | 1,378.8 | 129.6 | 10.64× faster |
| isposinf | 3 elements | 1,873.5 | 176.0 | 10.64× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,330.0 | 215.0 | 10.84× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,170.0 | 200.0 | 10.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,300.0 | 1,500.0 | 10.87× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,095.0 | 560.0 | 10.88× faster |
| Output reuse: all | 512 × 3, float64 | 10,080.0 | 925.0 | 10.90× faster |
| diagflat | 3 elements | 4,676.0 | 429.0 | 10.90× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,610.0 | 5,400.0 | 11.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,795.0 | 5,050.0 | 11.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,600.0 | 1,500.0 | 11.07× faster |
| unique: axis=0, return index | 512 × 2 | 246,880.0 | 21,990.0 | 11.23× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,050.0 | 2,200.0 | 11.39× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,365.0 | 5,385.0 | 11.40× faster |
| squared length | 3 elements | 827.8 | 72.1 | 11.48× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,275.0 | 5,135.0 | 11.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,510.0 | 390.0 | 11.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,190.0 | 5,060.0 | 11.70× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,100.0 | 2,400.0 | 11.71× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 268,295.0 | 22,870.0 | 11.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,690.0 | 5,085.0 | 11.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,065.0 | 1,530.0 | 11.81× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 57,330.0 | 4,850.0 | 11.82× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,460.0 | 290.0 | 11.93× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,665.0 | 390.0 | 11.96× faster |
| linspace: dtype=bool | 8 samples | 6,590.0 | 550.0 | 11.98× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,485.0 | 290.0 | 12.02× faster |
| 3D vector squared length | pre-existing rows | 847.3 | 70.5 | 12.02× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,660.0 | 220.0 | 12.09× faster |
| nansum | 3 elements, finite/NaN | 4,040.0 | 332.0 | 12.17× faster |
| 2D vector squared length | pre-existing rows | 846.3 | 69.3 | 12.21× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 5,670.0 | 460.0 | 12.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,200.0 | 1,300.0 | 12.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,800.0 | 1,100.0 | 12.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,850.0 | 1,100.0 | 12.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,350.0 | 12.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 300.0 | 12.67× faster |
| linspace: endpoint=False | 8 samples | 4,930.0 | 380.0 | 12.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,300.0 | 1,100.0 | 13.00× faster |
| mean | 3 elements | 2,872.0 | 220.5 | 13.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,400.0 | 1,100.0 | 13.09× faster |
| linspace: retstep=True | 8 samples | 5,485.0 | 410.0 | 13.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 400.0 | 13.50× faster |
| unravel index | 1,024 elements | 15,345.5 | 1,103.5 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 1,100.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 1,100.0 | 14.09× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 11,905.0 | 840.0 | 14.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,405.0 | 4,190.0 | 14.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,250.0 | 1,000.0 | 14.25× faster |
| all | 3 elements | 2,054.0 | 140.3 | 14.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,850.0 | 1,000.0 | 14.85× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,665.0 | 3,995.0 | 14.93× faster |
| tile | 3 elements | 2,979.5 | 199.0 | 14.97× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,100.0 | 4,110.0 | 15.11× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,520.0 | 4,100.0 | 15.25× faster |
| random.seed | seed value | 1,472.5 | 96.5 | 15.26× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,990.0 | 190.0 | 15.74× faster |
| distance | 3 elements | 2,162.0 | 136.6 | 15.83× faster |
| 3D vector distance | pre-existing rows | 2,167.2 | 135.6 | 15.98× faster |
| any | 1,024 elements | 3,834.0 | 238.5 | 16.08× faster |
| 2D vector distance | pre-existing rows | 2,144.3 | 132.9 | 16.13× faster |
| linalg.norm | 3 elements | 1,474.2 | 91.1 | 16.18× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,565.0 | 1,015.0 | 16.32× faster |
| linalg.det | 3 × 3 | 2,894.1 | 176.9 | 16.36× faster |
| squared distance | 3 elements | 1,432.5 | 87.4 | 16.39× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,465.0 | 3,440.0 | 16.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,280.0 | 260.0 | 16.46× faster |
| 3D vector length (norm) | pre-existing rows | 1,496.1 | 89.9 | 16.64× faster |
| argwhere | 3 elements | 2,554.5 | 153.4 | 16.65× faster |
| Output reuse: mean | 8 × 3, float64 | 4,670.0 | 280.0 | 16.68× faster |
| determinant | 3 × 3 | 2,954.4 | 176.8 | 16.71× faster |
| 2D vector length (norm) | pre-existing rows | 1,484.6 | 88.4 | 16.79× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,710.0 | 220.0 | 16.86× faster |
| 3D vector squared distance | pre-existing rows | 1,482.2 | 87.2 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 2D vector squared distance | pre-existing rows | 1,473.8 | 85.8 | 17.18× faster |
| random.randint | 3 elements | 5,004.0 | 289.5 | 17.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 300.0 | 17.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,150.0 | 800.0 | 17.69× faster |
| roll | 1,024 elements | 8,862.0 | 498.0 | 17.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,450.0 | 800.0 | 18.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.0 | 800.0 | 18.25× faster |
| nanmax | 3 elements, finite/NaN | 2,947.5 | 156.5 | 18.83× faster |
| Output reuse: var | 8 × 3, float64 | 11,310.0 | 600.0 | 18.85× faster |
| nanmin | 3 elements, finite/NaN | 2,933.5 | 155.0 | 18.93× faster |
| Output reuse: any | 512 × 3, float64 | 9,765.0 | 510.0 | 19.15× faster |
| normalize | 3 elements | 2,424.2 | 124.1 | 19.53× faster |
| unique: return counts | 8 elements | 10,650.0 | 540.0 | 19.72× faster |
| Output reuse: std | 8 × 3, float64 | 11,870.0 | 600.0 | 19.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,900.0 | 750.0 | 19.87× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,555.0 | 2,730.0 | 19.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 700.0 | 20.14× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,905.0 | 2,720.0 | 20.19× faster |
| 3D vector normalization | pre-existing rows | 2,512.9 | 123.8 | 20.30× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,670.0 | 230.0 | 20.30× faster |
| 2D vector normalization | pre-existing rows | 2,521.5 | 122.6 | 20.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,450.0 | 700.0 | 20.64× faster |
| roll | 3 elements | 8,016.0 | 382.5 | 20.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,890.0 | 280.0 | 21.04× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,700.0 | 600.0 | 21.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,850.0 | 600.0 | 21.42× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,770.0 | 2,650.0 | 21.42× faster |
| linspace | 3 elements | 5,317.5 | 247.1 | 21.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,850.0 | 550.0 | 21.55× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,150.0 | 600.0 | 21.92× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,980.0 | 890.0 | 22.45× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,200.0 | 600.0 | 23.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,900.0 | 500.0 | 23.80× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,350.0 | 600.0 | 23.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,050.0 | 500.0 | 26.10× faster |
| Arguments: var correction | 8 × 3, float64 | 12,015.0 | 450.0 | 26.70× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,865.0 | 480.0 | 26.80× faster |
| Array protocol: contains | 3 int64 elements | 1,819.5 | 67.0 | 27.16× faster |
| Arguments: unique equal nan | 8 elements | 11,715.0 | 430.0 | 27.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,395.0 | 470.0 | 28.50× faster |
| Arguments: std correction | 8 × 3, float64 | 12,690.0 | 430.0 | 29.51× faster |
| unique | 3 elements | 8,000.0 | 266.7 | 30.00× faster |
| Arguments: unique options | 8 elements | 23,080.0 | 760.0 | 30.37× faster |
| Arguments: var dtype | 8 × 3, float64 | 13,950.0 | 420.0 | 33.21× faster |
| std | 3 elements | 10,591.0 | 291.0 | 36.40× faster |
| Arguments: std dtype | 8 × 3, float64 | 15,580.0 | 420.0 | 37.10× faster |
| isclose | 3 elements | 15,524.0 | 415.5 | 37.36× faster |
| unique: axis=0, return index | 8 × 2 | 33,495.0 | 650.0 | 51.53× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 50,540.0 | 930.0 | 54.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,905.0 | 920.0 | 56.42× faster |
| unique: axis=0, return counts | 8 × 2 | 41,265.0 | 680.0 | 60.68× faster |
| allclose | 3 elements | 17,529.0 | 263.0 | 66.65× faster |
| cross | 3 elements | 17,673.0 | 135.2 | 130.72× faster |
| 3D vector cross product | pre-existing rows | 18,032.0 | 134.6 | 133.97× faster |
| Array protocol: repr | 3 int64 elements | 21,598.5 | 106.6 | 202.61× faster |
| coplanar | 4 points | 24,446.5 | 70.5 | 346.76× faster |
| coplanar | 1,024 points | 1,562,316.0 | 2,114.5 | 738.86× faster |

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
