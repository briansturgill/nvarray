# nvarray common-path full benchmark (amd64, windows)

Measured on `bill on Windows x86-64` with Clang 21.1.8 and the MSVC linker from the `integration/shared-transcendentals` worktree. Both hosts used the same source archive (SHA-256 prefix `e2a02eb59138`) and NumPy 2.5.5.

**2026-12-14 19:52 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1908/1997**
Median nvarray vs NumPy: **3.08× faster** · Average nvarray vs NumPy: **5.29× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 825.0 | 3,660.0 | 4.44× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 840.0 | 3,000.0 | 3.57× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 820.0 | 2,620.0 | 3.20× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 840.0 | 2,640.0 | 3.14× slower |
| ceil **NumPy wins** | 1,024 elements | 797.1 | 2,280.9 | 2.86× slower |
| floor **NumPy wins** | 1,024 elements | 789.0 | 2,023.4 | 2.56× slower |
| trunc **NumPy wins** | 1,024 elements | 794.0 | 1,963.5 | 2.47× slower |
| rint **NumPy wins** | 1,024 elements | 764.5 | 1,886.0 | 2.47× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,450.0 | 3,490.0 | 2.41× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,460.0 | 3,360.0 | 2.30× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,580.0 | 3,120.0 | 1.97× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,630.0 | 3,170.0 | 1.94× slower |
| fmin.different **NumPy wins** | 1,024 elements | 853.5 | 1,655.0 | 1.94× slower |
| fmin **NumPy wins** | 1,024 elements | 855.5 | 1,645.0 | 1.92× slower |
| fmax **NumPy wins** | 1,024 elements | 858.0 | 1,622.0 | 1.89× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 685.0 | 1,280.0 | 1.87× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,200.0 | 21,900.0 | 1.80× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,100.0 | 21,700.0 | 1.79× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,590.0 | 2,760.0 | 1.74× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,000.0 | 15,100.0 | 1.68× slower |
| maximum **NumPy wins** | 1,024 elements | 815.2 | 1,364.3 | 1.67× slower |
| minimum **NumPy wins** | 1,024 elements | 806.0 | 1,315.8 | 1.63× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,605.2 | 4,241.0 | 1.63× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 7,940.0 | 12,730.0 | 1.60× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,635.0 | 7,400.0 | 1.60× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,600.0 | 15,100.0 | 1.57× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,700.0 | 15,150.0 | 1.56× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,500.0 | 2,255.0 | 1.50× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,055.0 | 7,540.0 | 1.49× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,200.0 | 15,100.0 | 1.48× slower |
| arctan **NumPy wins** | 1,024 elements | 5,983.5 | 8,857.0 | 1.48× slower |
| pow **NumPy wins** | 1,024 elements | 16,910.0 | 24,401.5 | 1.44× slower |
| power **NumPy wins** | 1,024 elements | 17,511.5 | 24,965.0 | 1.43× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,620.0 | 2,300.0 | 1.42× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,250.0 | 13,015.0 | 1.41× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 26,855.0 | 37,720.0 | 1.40× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,500.0 | 2,050.0 | 1.37× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,792.0 | 9,250.5 | 1.36× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,655.0 | 13,145.0 | 1.36× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,700.0 | 23,900.0 | 1.35× slower |
| argmax **NumPy wins** | 1,024 elements | 1,297.0 | 1,734.5 | 1.34× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,765.0 | 26,300.0 | 1.33× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,900.0 | 23,800.0 | 1.33× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,500.0 | 23,200.0 | 1.33× slower |
| cos **NumPy wins** | 1,024 elements | 4,287.2 | 5,664.3 | 1.32× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,236.5 | 4,231.2 | 1.31× slower |
| argmin **NumPy wins** | 1,024 elements | 1,423.5 | 1,859.0 | 1.31× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,550.0 | 23,800.0 | 1.28× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,260.0 | 7,960.0 | 1.27× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,850.0 | 22,400.0 | 1.25× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,144.8 | 1,386.4 | 1.21× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 720.0 | 860.0 | 1.19× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 735.0 | 870.0 | 1.18× slower |
| arccos **NumPy wins** | 1,024 elements | 6,677.7 | 7,878.1 | 1.18× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,320.0 | 1,550.0 | 1.17× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,500.0 | 1,760.0 | 1.17× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,900.0 | 22,050.0 | 1.17× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,250.0 | 16,600.0 | 1.16× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,200.0 | 17,700.0 | 1.16× slower |
| sin **NumPy wins** | 1,024 elements | 4,193.7 | 4,868.5 | 1.16× slower |
| arctan2 **NumPy wins** | 1,024 elements | 14,234.5 | 16,278.0 | 1.14× slower |
| around **NumPy wins** | 1,024 elements | 1,578.0 | 1,785.0 | 1.13× slower |
| round **NumPy wins** | 1,024 elements | 1,566.5 | 1,764.9 | 1.13× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 900.0 | 1.12× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,900.0 | 16,600.0 | 1.11× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,600.0 | 18,100.0 | 1.09× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,000.0 | 21,700.0 | 1.08× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,535.0 | 4,910.0 | 1.08× slower |
| logical and **NumPy wins** | 1,024 elements | 1,523.3 | 1,647.6 | 1.08× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,450.0 | 22,100.0 | 1.08× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 4,700.0 | 1.07× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 811.5 | 865.7 | 1.07× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 4,800.0 | 1.07× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 810.5 | 864.1 | 1.07× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 803.8 | 850.0 | 1.06× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 805.9 | 848.1 | 1.05× slower |
| sqrt out **NumPy wins** | 512 elements | 800.0 | 840.0 | 1.05× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 12,210.0 | 12,650.0 | 1.04× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,150.0 | 10,465.0 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,400.0 | 1.02× slower |
| log **NumPy wins** | 1,024 elements | 5,749.0 | 5,855.5 | 1.02× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 25,300.0 | 25,700.0 | 1.02× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,370.0 | 8,485.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 93.0 | 93.5 | 1.01× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 23,500.0 | 23,600.0 | 1.00× slower |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| sinh | 1,024 elements | 8,600.5 | 8,529.5 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,100.0 | 15,900.0 | 1.01× faster |
| log10 | 1,024 elements | 6,001.5 | 5,886.0 | 1.02× faster |
| asarray | 1,024 elements | 95.0 | 93.0 | 1.02× faster |
| Array method: min | 1,024 elements | 911.6 | 891.3 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,450.0 | 4,350.0 | 1.02× faster |
| isnan | 1,024 elements | 860.0 | 840.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 52.8 | 51.5 | 1.03× faster |
| Array method: max | 1,024 elements | 919.1 | 896.1 | 1.03× faster |
| asarray | 3 elements | 95.0 | 92.5 | 1.03× faster |
| ascontiguousarray | 1,024 elements | 94.0 | 91.5 | 1.03× faster |
| Array protocol: len | 1,024 int64 elements | 52.7 | 51.2 | 1.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,495.0 | 8,250.0 | 1.03× faster |
| integer operator.less | 1,024 elements, int64 | 881.8 | 855.4 | 1.03× faster |
| integer operator.less equal | 1,024 elements, int64 | 892.6 | 856.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,953.5 | 82,618.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 14,700.0 | 1.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| integer operator.greater equal | 1,024 elements, int64 | 887.4 | 839.7 | 1.06× faster |
| round.decimals | 1,024 elements | 3,875.0 | 3,657.0 | 1.06× faster |
| around.decimals | 1,024 elements | 3,872.5 | 3,646.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 244.7 | 228.7 | 1.07× faster |
| sin out | 512 elements | 2,820.0 | 2,610.0 | 1.08× faster |
| log1p | 1,024 elements | 7,790.0 | 7,207.5 | 1.08× faster |
| random.rand | 1,024 elements | 7,450.0 | 6,880.0 | 1.08× faster |
| integer operator.greater | 1,024 elements, int64 | 906.4 | 834.7 | 1.09× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,405.5 | 19,704.5 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 13,400.0 | 1.09× faster |
| hypot | 1,024 elements | 5,207.1 | 4,746.8 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 4,600.0 | 1.11× faster |
| Array method: tolist | 3 elements | 136.5 | 122.8 | 1.11× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 13,400.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,706.0 | 61,592.5 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| divide | 1,024 elements | 990.3 | 875.8 | 1.13× faster |
| Array method: tobytes | 3 elements | 98.7 | 87.1 | 1.13× faster |
| bincount | 1,024 elements | 1,530.5 | 1,344.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,984.5 | 65,796.5 | 1.14× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,400.0 | 6,480.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 336.2 | 292.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 17,152.0 | 14,889.5 | 1.15× faster |
| true divide | 1,024 elements | 1,002.9 | 865.3 | 1.16× faster |
| exp | 1,024 elements | 5,557.5 | 4,766.5 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,150.0 | 4,400.0 | 1.17× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,615.0 | 11,485.0 | 1.19× faster |
| integer equal | 1,024 elements, int64 | 746.5 | 628.6 | 1.19× faster |
| Output reuse: exp | 512 × 3, float64 | 7,430.0 | 6,250.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 4,600.0 | 1.20× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,490.0 | 11,280.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 125.0 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 125.0 | 1.20× faster |
| Output reuse: clip | 512 × 3, float64 | 2,850.0 | 2,370.0 | 1.20× faster |
| sign | 1,024 elements | 1,528.5 | 1,265.7 | 1.21× faster |
| tan | 1,024 elements | 6,227.1 | 5,119.5 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 205.0 | 167.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| logical xor | 1,024 elements | 1,908.4 | 1,548.7 | 1.23× faster |
| integer not equal | 1,024 elements, int64 | 778.0 | 630.8 | 1.23× faster |
| vecdot | 1,024 elements | 901.5 | 729.5 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 4,400.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,900.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 241.5 | 194.5 | 1.24× faster |
| logical not | 1,024 elements | 1,189.0 | 951.4 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 2,800.0 | 1.25× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,284.5 | 44,845.5 | 1.26× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 530.0 | 1.26× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,750.0 | 16,300.0 | 1.27× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,805.0 | 13,960.0 | 1.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,900.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,900.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 4,150.0 | 1.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 16,650.0 | 1.28× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 5,000.0 | 1.28× faster |
| Array method: transpose | 3 elements | 237.0 | 185.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 4,150.0 | 1.30× faster |
| expm1 | 1,024 elements | 6,367.0 | 4,891.5 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 4,200.0 | 1.31× faster |
| Output reuse: not equal | 512 × 3, float64 | 920.0 | 700.0 | 1.31× faster |
| Output reuse: less | 512 × 3, float64 | 920.0 | 700.0 | 1.31× faster |
| Output reuse: less equal | 512 × 3, float64 | 930.0 | 700.0 | 1.33× faster |
| Output reuse: greater | 512 × 3, float64 | 930.0 | 700.0 | 1.33× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 700.0 | 1.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,161.0 | 18,921.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 4,100.0 | 1.34× faster |
| not equal | 1,024 elements | 698.7 | 518.9 | 1.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,510.0 | 7,060.0 | 1.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,650.0 | 2,700.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 172.0 | 127.0 | 1.35× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 700.0 | 1.36× faster |
| Output reuse: arctan | 8 × 3, float64 | 525.0 | 385.0 | 1.36× faster |
| integer operator.not equal | 1,024 elements, int64 | 845.8 | 619.9 | 1.36× faster |
| random.uniform | 1,024 elements | 9,627.0 | 7,047.5 | 1.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,750.0 | 15,900.0 | 1.37× faster |
| equal | 1,024 elements | 694.0 | 504.6 | 1.38× faster |
| greater | 1,024 elements | 699.4 | 506.6 | 1.38× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 390.0 | 1.38× faster |
| greater equal | 1,024 elements | 703.5 | 503.8 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,850.0 | 15,600.0 | 1.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,275.0 | 910.0 | 1.40× faster |
| less equal | 1,024 elements | 712.4 | 507.7 | 1.40× faster |
| float64 | scalar 1,024 | 135.0 | 96.0 | 1.41× faster |
| integer operator.equal | 1,024 elements, int64 | 866.8 | 616.3 | 1.41× faster |
| Output reuse: power | 8 × 3, float64 | 1,070.0 | 760.0 | 1.41× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 17,400.0 | 1.41× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,900.0 | 1.41× faster |
| less | 1,024 elements | 708.9 | 501.1 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,115.0 | 15,615.0 | 1.42× faster |
| float64 | scalar 3 | 132.0 | 93.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,200.0 | 7,100.0 | 1.44× faster |
| isinf | 1,024 elements | 941.5 | 655.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: bincount weights | 512 elements | 1,210.0 | 840.0 | 1.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,800.0 | 1.45× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,300.0 | 17,450.0 | 1.45× faster |
| random.seed | seed value | 1,510.5 | 1,040.5 | 1.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,400.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 2,600.0 | 1.46× faster |
| Array method: reshape | 1,024 elements | 217.1 | 147.5 | 1.47× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 4,200.0 | 1.48× faster |
| empty | 3 elements | 185.5 | 125.6 | 1.48× faster |
| isfinite | 1,024 elements | 935.5 | 631.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 4,100.0 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,350.0 | 900.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| Output reuse: cos | 8 × 3, float64 | 480.0 | 320.0 | 1.50× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,740.0 | 1,820.0 | 1.51× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 950.0 | 630.0 | 1.51× faster |
| fromiter | 1,024 elements | 18,158.0 | 12,040.5 | 1.51× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,210.0 | 800.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 4,200.0 | 1.52× faster |
| interp | 1,024 elements | 7,772.0 | 5,092.5 | 1.53× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| Output reuse: log10 | 8 × 3, float64 | 525.0 | 340.0 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 330.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 4,200.0 | 1.55× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| iterable | 3 elements | 136.5 | 88.0 | 1.55× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| iterable | 1,024 elements | 138.0 | 88.5 | 1.56× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 5,800.0 | 1.57× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,180.0 | 750.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 815.3 | 512.9 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,700.0 | 13,000.0 | 1.59× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 2,300.0 | 1.61× faster |
| ptp | 1,024 elements | 2,548.0 | 1,583.0 | 1.61× faster |
| Array method: ravel | 3 elements | 148.8 | 92.4 | 1.61× faster |
| log2 | 1,024 elements | 8,928.5 | 5,543.0 | 1.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,500.0 | 12,700.0 | 1.61× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,340.0 | 830.0 | 1.61× faster |
| Array method: ravel | 1,024 elements | 149.1 | 92.3 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 6,000.0 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 1,525.0 | 940.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,610.0 | 2,210.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,750.0 | 12,700.0 | 1.63× faster |
| Arguments: fromiter count | 512 Python integers | 9,610.0 | 5,880.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,800.0 | 12,700.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,855.0 | 17,515.0 | 1.65× faster |
| atleast 1d | 3 elements | 262.5 | 158.5 | 1.66× faster |
| atleast 1d | 1,024 elements | 262.0 | 158.0 | 1.66× faster |
| divmod | 1,024 elements | 14,221.0 | 8,575.2 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 12,700.0 | 1.66× faster |
| Array method: prod | 1,024 elements | 1,863.5 | 1,120.0 | 1.66× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,450.0 | 12,850.0 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 12,400.0 | 1.67× faster |
| Output reuse: log1p | 8 × 3, float64 | 620.0 | 370.0 | 1.68× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| integer maximum | 1,024 elements, int64 | 857.3 | 510.5 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| Array method: reshape | 3 elements | 215.5 | 128.2 | 1.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,220.0 | 1,320.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,400.0 | 12,100.0 | 1.69× faster |
| flip | 3 elements | 465.0 | 274.5 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 12,100.0 | 1.69× faster |
| flip | 1,024 elements | 464.5 | 274.0 | 1.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,120.0 | 1,840.0 | 1.70× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,725.0 | 3,960.0 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,100.0 | 12,400.0 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 12,600.0 | 1.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,977.2 | 2,322.9 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 5,600.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 12,750.0 | 1.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,350.0 | 1,950.0 | 1.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,370.0 | 7,780.0 | 1.72× faster |
| power | 3 elements | 466.8 | 270.6 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 3,350.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,850.0 | 2,800.0 | 1.73× faster |
| random.randint | 1,024 elements | 13,107.5 | 7,530.0 | 1.74× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 430.0 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 435.2 | 249.3 | 1.75× faster |
| logical or | 1,024 elements | 1,527.0 | 873.5 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,568.0 | 3,755.6 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| prod | 1,024 elements | 2,423.5 | 1,383.5 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 3,300.0 | 1.76× faster |
| linalg.norm | 1,024 elements | 1,577.5 | 895.2 | 1.76× faster |
| diagonal | 32 × 32 | 723.5 | 407.5 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| full | 1,024 elements | 1,059.0 | 595.0 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,850.0 | 2,700.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,700.0 | 12,050.0 | 1.80× faster |
| Arguments: transpose axes | 512 × 3, float64 | 505.0 | 280.0 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 3,525.5 | 1,946.6 | 1.81× faster |
| Output reuse: square | 512 × 3, float64 | 835.0 | 460.0 | 1.82× faster |
| unique | 1,024 elements | 13,554.0 | 7,454.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,300.0 | 13,300.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,950.0 | 12,500.0 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| ndim | 1,024 elements | 204.0 | 111.0 | 1.84× faster |
| ndim | 3 elements | 214.5 | 116.5 | 1.84× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,500.0 | 12,200.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,000.0 | 1.85× faster |
| integer divmod | 1,024 elements, int64 | 9,265.6 | 4,981.7 | 1.86× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,875.0 | 13,900.0 | 1.86× faster |
| zeros | 3 elements | 188.2 | 101.1 | 1.86× faster |
| nvarray | 3 elements | 204.8 | 109.9 | 1.86× faster |
| where(condition): 1d | 8 elements | 410.0 | 220.0 | 1.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| fromiter | 3 elements | 620.5 | 332.5 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| squeeze | 1 × 3 | 368.0 | 196.5 | 1.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,070.0 | 13,910.0 | 1.87× faster |
| operator.divmod | 1,024 elements | 9,174.5 | 4,894.9 | 1.87× faster |
| diagonal | 1 × 3 | 687.5 | 366.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 760.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,800.0 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 240.0 | 127.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.0 | 11,900.0 | 1.89× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,970.0 | 1,570.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,450.0 | 12,900.0 | 1.90× faster |
| amin | 1,024 elements | 1,629.4 | 857.6 | 1.90× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,000.0 | 1.90× faster |
| frombuffer.writable | 3 elements | 239.5 | 126.0 | 1.90× faster |
| amax | 1,024 elements | 1,590.3 | 835.8 | 1.90× faster |
| zeros | 1,024 elements | 333.5 | 175.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,150.0 | 4,800.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| pow | 3 elements | 474.8 | 247.2 | 1.92× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 72,380.0 | 37,650.0 | 1.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,955.0 | 14,000.0 | 1.93× faster |
| isscalar | 3 elements | 648.0 | 336.5 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,550.0 | 11,700.0 | 1.93× faster |
| Output reuse: abs | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,050.0 | 11,950.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,150.0 | 3,700.0 | 1.93× faster |
| Output reuse: stack | 512 × 3, float64 | 7,450.0 | 3,855.0 | 1.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,465.0 | 38,420.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,900.0 | 5,100.0 | 1.94× faster |
| add | 1,024 elements | 772.6 | 397.9 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,450.0 | 2,800.0 | 1.95× faster |
| arcsinh | 1,024 elements | 18,490.0 | 9,487.5 | 1.95× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,580.0 | 2,350.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,500.0 | 10,000.0 | 1.95× faster |
| right shift | 1,024 elements | 1,896.1 | 972.3 | 1.95× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,900.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 5,100.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,200.0 | 5,200.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,900.0 | 9,100.0 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,250.0 | 5,200.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 350.0 | 1.97× faster |
| var | 1,024 elements | 11,242.0 | 5,699.5 | 1.97× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,620.0 | 820.0 | 1.98× faster |
| operator.right shift | 1,024 elements | 1,923.5 | 970.2 | 1.98× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,200.0 | 13,640.0 | 1.99× faster |
| frombuffer | 1,024 elements | 247.5 | 124.0 | 2.00× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,360.0 | 11,685.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sin out | 8 elements | 420.0 | 210.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 2,800.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| frombuffer | 3 elements | 247.0 | 123.5 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,650.0 | 8,800.0 | 2.01× faster |
| size | 3 elements | 250.0 | 124.5 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 9,300.0 | 2.01× faster |
| trunc | 3 elements | 427.5 | 212.5 | 2.01× faster |
| size | 1,024 elements | 251.5 | 125.0 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 5,472.3 | 2,708.3 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,145.0 | 39,660.0 | 2.02× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,250.0 | 2,100.0 | 2.02× faster |
| Output reuse: rint | 8 × 3, float64 | 405.0 | 200.0 | 2.02× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,255.0 | 3,085.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,700.0 | 10,200.0 | 2.03× faster |
| subtract | 1,024 elements | 784.1 | 385.4 | 2.03× faster |
| concatenate | 3 elements | 697.5 | 342.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| atleast 2d | 3 elements | 483.0 | 236.0 | 2.05× faster |
| normalize | 1,024 elements | 3,548.7 | 1,730.8 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 3,500.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| integer power | 1,024 elements, int64 | 2,179.8 | 1,058.0 | 2.06× faster |
| nvarray | 1,024 elements | 363.4 | 176.3 | 2.06× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| fmax | 3 elements | 472.5 | 228.0 | 2.07× faster |
| atleast 2d | 1,024 elements | 493.5 | 238.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 2,700.0 | 2.07× faster |
| multiply | 1,024 elements | 820.8 | 395.5 | 2.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| full like | 1,024 elements | 1,340.5 | 643.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,600.0 | 9,400.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,900.0 | 10,500.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 3,500.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| copysign | 3 elements | 454.0 | 217.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,530.0 | 730.0 | 2.10× faster |
| integer pow | 1,024 elements, int64 | 2,180.0 | 1,039.5 | 2.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| square | 3 elements | 402.0 | 191.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| empty like | 3 elements | 340.0 | 161.0 | 2.11× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,690.0 | 800.0 | 2.11× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,485.0 | 700.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| fmin | 3 elements | 462.5 | 217.5 | 2.13× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,660.0 | 780.0 | 2.13× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,770.0 | 1,300.0 | 2.13× faster |
| arctan | 3 elements | 421.0 | 197.5 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,950.0 | 9,800.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,200.0 | 2,900.0 | 2.14× faster |
| multiply | 3 elements | 423.1 | 197.6 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| arcsin | 3 elements | 414.0 | 193.0 | 2.15× faster |
| Arguments: take clip | 8 × 3, float64 | 1,160.0 | 540.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 7,280.0 | 3,380.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 4,500.0 | 2.16× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| remainder | 3 elements | 457.0 | 211.6 | 2.16× faster |
| var | 3 elements | 9,432.0 | 4,366.0 | 2.16× faster |
| integer true divide | 1,024 elements, int64 | 3,017.9 | 1,393.8 | 2.17× faster |
| integer operator.power | 1,024 elements, int64 | 2,286.6 | 1,055.6 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| add | 3 elements | 421.7 | 194.6 | 2.17× faster |
| operator.matmul | 1,024 elements | 1,037.0 | 478.5 | 2.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,430.0 | 37,560.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,350.0 | 12,150.0 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 1,112.8 | 512.8 | 2.17× faster |
| subtract | 3 elements | 415.1 | 191.2 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 2,300.0 | 2.17× faster |
| expm1 | 3 elements | 403.5 | 185.5 | 2.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 4,500.0 | 2.18× faster |
| Array method: astype | 1,024 elements | 913.4 | 419.0 | 2.18× faster |
| fabs | 3 elements | 429.5 | 197.0 | 2.18× faster |
| clip | 1,024 elements | 2,748.0 | 1,260.0 | 2.18× faster |
| mod | 3 elements | 473.3 | 216.8 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,800.0 | 11,800.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| isscalar | 1,024 elements | 719.0 | 328.5 | 2.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,120.0 | 510.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,925.0 | 5,870.0 | 2.20× faster |
| array | 3 elements | 375.0 | 170.0 | 2.21× faster |
| Arguments: bincount weights | 8 elements | 575.0 | 260.0 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 1,040.0 | 470.0 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,813.5 | 1,268.8 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| log10 | 3 elements | 410.0 | 184.5 | 2.22× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,380.0 | 1,070.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,200.0 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,315.0 | 590.0 | 2.23× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,430.0 | 1,090.0 | 2.23× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,800.0 | 10,200.0 | 2.24× faster |
| bincount | 3 elements | 421.5 | 188.5 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,950.0 | 10,250.0 | 2.24× faster |
| Array method: copy | 3 elements | 272.0 | 121.2 | 2.24× faster |
| square | 1,024 elements | 748.0 | 333.0 | 2.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,640.0 | 730.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,400.0 | 2.25× faster |
| deg2rad | 3 elements | 433.8 | 192.2 | 2.26× faster |
| Array method: flatten | 3 elements | 280.4 | 124.2 | 2.26× faster |
| nanmin | 1,024 elements, finite/NaN | 3,311.5 | 1,466.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,000.0 | 11,500.0 | 2.26× faster |
| nanmax | 1,024 elements, finite/NaN | 3,327.0 | 1,468.5 | 2.27× faster |
| where(condition): 2d | 512 × 2 | 6,370.0 | 2,810.0 | 2.27× faster |
| signbit | 1,024 elements | 903.5 | 398.0 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 185.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,450.0 | 2,400.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,800.0 | 11,800.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| degrees | 3 elements | 410.8 | 180.6 | 2.27× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 360.0 | 2.28× faster |
| rint | 3 elements | 405.5 | 178.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,250.0 | 11,950.0 | 2.28× faster |
| integer negative | 1,024 elements, int64 | 675.0 | 296.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,000.0 | 11,400.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,400.0 | 8,500.0 | 2.28× faster |
| left shift | 1,024 elements | 1,586.7 | 694.3 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 2,800.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 210.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,400.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,000.0 | 9,600.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,400.0 | 2.29× faster |
| rad2deg | 3 elements | 383.1 | 166.9 | 2.30× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,320.0 | 575.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,700.0 | 12,500.0 | 2.30× faster |
| log2 | 3 elements | 420.5 | 183.0 | 2.30× faster |
| log1p | 3 elements | 413.5 | 179.5 | 2.30× faster |
| divide | 3 elements | 408.5 | 177.2 | 2.31× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,900.0 | 2.31× faster |
| 2D vector addition | pre-existing rows | 456.6 | 197.6 | 2.31× faster |
| log | 3 elements | 442.0 | 191.0 | 2.31× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 810.0 | 350.0 | 2.31× faster |
| radians | 3 elements | 387.3 | 167.3 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,550.0 | 9,300.0 | 2.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,990.0 | 1,290.0 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,200.0 | 2.32× faster |
| arcsinh | 3 elements | 454.5 | 196.0 | 2.32× faster |
| exp | 3 elements | 410.5 | 177.0 | 2.32× faster |
| 3D vector component-wise multiplication | pre-existing rows | 457.9 | 197.3 | 2.32× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,330.0 | 2,290.0 | 2.33× faster |
| cumprod | 1,024 elements | 5,040.0 | 2,165.0 | 2.33× faster |
| true divide | 3 elements | 413.0 | 177.3 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,900.0 | 8,100.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,600.0 | 8,400.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 750.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,000.0 | 9,400.0 | 2.34× faster |
| 3D vector addition | pre-existing rows | 465.4 | 198.3 | 2.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,300.0 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,450.0 | 5,300.0 | 2.35× faster |
| 2D vector component-wise multiplication | pre-existing rows | 456.9 | 194.5 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,500.0 | 10,000.0 | 2.35× faster |
| Output reuse: take | 8 × 3, float64 | 1,740.0 | 740.0 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,050.0 | 9,800.0 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 340.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| fmin.different | 3 elements | 438.5 | 186.0 | 2.36× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,130.0 | 5,565.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 800.0 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,550.0 | 9,900.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,900.0 | 2.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,400.0 | 10,250.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,850.0 | 7,900.0 | 2.39× faster |
| dot | 1,024 elements | 807.8 | 338.2 | 2.39× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,050.0 | 4,200.0 | 2.39× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,510.0 | 630.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,177.2 | 490.4 | 2.40× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,490.0 | 620.0 | 2.40× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 23,000.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 2,100.0 | 2.40× faster |
| floor divide | 3 elements | 458.3 | 190.4 | 2.41× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 220.0 | 2.41× faster |
| sqrt out | 8 elements | 410.0 | 170.0 | 2.41× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 170.0 | 2.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.0 | 2,300.0 | 2.41× faster |
| array split | 1,024 elements | 6,912.0 | 2,864.0 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,910.0 | 2,440.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| logical xor | 3 elements | 419.2 | 172.6 | 2.43× faster |
| 3D vector subtraction | pre-existing rows | 461.6 | 189.8 | 2.43× faster |
| count nonzero | 3 elements | 309.0 | 127.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| negative | 1,024 elements | 701.1 | 287.2 | 2.44× faster |
| integer divide | 1,024 elements, int64 | 3,522.9 | 1,443.0 | 2.44× faster |
| arctan2 | 3 elements | 462.7 | 189.5 | 2.44× faster |
| floor divide | 1,024 elements | 14,747.0 | 6,037.1 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,000.0 | 22,500.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,450.0 | 1,000.0 | 2.45× faster |
| empty like | 1,024 elements | 376.5 | 153.0 | 2.46× faster |
| split | 1,024 elements | 7,507.0 | 3,042.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| operator.left shift | 1,024 elements | 1,778.7 | 718.1 | 2.48× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 670.0 | 2.48× faster |
| signbit | 3 elements | 421.0 | 169.5 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,950.0 | 4,000.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,500.0 | 11,400.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,250.0 | 500.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.negative | 1,024 elements, int64 | 720.9 | 288.2 | 2.50× faster |
| interp.periodic | 1,024 elements | 51,481.0 | 20,575.5 | 2.50× faster |
| 2D vector subtraction | pre-existing rows | 468.2 | 187.0 | 2.50× faster |
| sinh | 3 elements | 481.0 | 192.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.0 | 3,100.0 | 2.52× faster |
| logical or | 3 elements | 423.1 | 168.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| isnan | 3 elements | 397.5 | 157.5 | 2.52× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,469.1 | 581.8 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,900.0 | 2.53× faster |
| isinf | 3 elements | 412.0 | 163.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 1,800.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| absolute | 1,024 elements | 722.2 | 285.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,400.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 2,400.0 | 2.54× faster |
| abs | 1,024 elements | 730.3 | 286.2 | 2.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,350.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| bitwise not | 3 elements | 384.6 | 150.3 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,050.0 | 800.0 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 2,300.0 | 2.57× faster |
| squeeze | 1 × 16 × 64 | 369.5 | 144.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| copy | 3 elements | 507.5 | 196.5 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,150.0 | 1,600.0 | 2.59× faster |
| matmul | 1,024 elements | 1,230.3 | 474.2 | 2.59× faster |
| arange | 3 elements | 437.1 | 168.3 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| isfinite | 3 elements | 412.5 | 158.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| Output reuse: concatenate | 8 × 3, float64 | 940.0 | 360.0 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| squared length | 1,024 elements | 863.9 | 330.3 | 2.62× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,600.0 | 7,100.0 | 2.62× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,025.0 | 390.0 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,740.0 | 660.0 | 2.64× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,530.0 | 580.0 | 2.64× faster |
| shape | 1,024 elements | 239.0 | 90.5 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 295.0 | 2.64× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,950.0 | 1,870.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| shape | 3 elements | 239.0 | 90.0 | 2.66× faster |
| in-place mod | 1,024 elements | 8,500.0 | 3,200.0 | 2.66× faster |
| column stack | 1,024 elements | 3,204.0 | 1,205.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,650.0 | 7,000.0 | 2.66× faster |
| Array method: astype | 3 elements | 378.3 | 141.9 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,950.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,950.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 750.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,760.0 | 660.0 | 2.67× faster |
| Array method: copy | 1,024 elements | 513.2 | 192.3 | 2.67× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,700.0 | 10,000.0 | 2.67× faster |
| arccos | 3 elements | 411.5 | 154.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,650.0 | 1,740.0 | 2.67× faster |
| 2D vector absolute value | pre-existing rows | 393.2 | 147.1 | 2.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 2,350.0 | 2.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,275.0 | 2,340.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,200.0 | 6,400.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| result type | 3 elements | 233.9 | 87.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| array split | 3 elements | 6,050.0 | 2,245.0 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,050.0 | 1,500.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,050.0 | 1,500.0 | 2.70× faster |
| sin | 3 elements | 396.5 | 146.8 | 2.70× faster |
| integer mod | 1,024 elements, int64 | 8,523.3 | 3,155.2 | 2.70× faster |
| arange | 1,024 elements | 786.4 | 290.8 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,150.0 | 1,900.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,100.0 | 6,300.0 | 2.71× faster |
| floor | 3 elements | 430.6 | 158.4 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 8,576.7 | 3,154.5 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 2,900.0 | 2.72× faster |
| tan | 3 elements | 403.8 | 148.2 | 2.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| result type | 1,024 elements | 219.5 | 80.3 | 2.73× faster |
| ceil | 3 elements | 426.8 | 156.1 | 2.73× faster |
| Array method: flatten | 1,024 elements | 526.9 | 192.1 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 423.0 | 154.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| where | 1,024 elements | 2,183.3 | 793.7 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,265.9 | 3,001.1 | 2.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,020.0 | 370.0 | 2.76× faster |
| transpose | 16 × 64 | 398.5 | 144.5 | 2.76× faster |
| interp.unordered | 1,024 elements | 37,641.0 | 13,621.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,450.0 | 9,200.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| minimum | 3 elements | 436.7 | 157.5 | 2.77× faster |
| concatenate | 1,024 elements | 1,441.0 | 519.5 | 2.77× faster |
| maximum | 3 elements | 434.1 | 156.3 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| round.decimals | 3 elements | 2,488.0 | 893.5 | 2.78× faster |
| remainder | 1,024 elements | 14,568.0 | 5,230.2 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,600.0 | 9,900.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,500.0 | 9,500.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 2,400.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,750.0 | 1,700.0 | 2.79× faster |
| integer power | 3 elements, int64 | 424.0 | 151.6 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| integer pow | 3 elements, int64 | 421.7 | 150.5 | 2.80× faster |
| 3D vector component-wise division | pre-existing rows | 456.6 | 162.8 | 2.80× faster |
| transpose | 1 × 3 | 403.5 | 143.5 | 2.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,035.0 | 8,170.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,100.0 | 8,900.0 | 2.82× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,540.0 | 11,534.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,150.0 | 8,900.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,150.0 | 8,900.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,600.0 | 9,400.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,700.0 | 9,400.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| integer floor divide | 1,024 elements, int64 | 9,036.2 | 3,179.1 | 2.84× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 7,025.0 | 2,470.0 | 2.84× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.0 | 270.0 | 2.85× faster |
| inner | 1,024 elements | 1,047.5 | 367.0 | 2.85× faster |
| split | 3 elements | 6,719.5 | 2,354.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,400.0 | 2.86× faster |
| bitwise and | 3 elements | 427.1 | 149.4 | 2.86× faster |
| hypot | 3 elements | 420.6 | 147.0 | 2.86× faster |
| squared distance | 1,024 elements | 2,115.8 | 737.1 | 2.87× faster |
| 2D vector component-wise division | pre-existing rows | 456.6 | 159.0 | 2.87× faster |
| array equal | 1,024 elements | 2,139.5 | 745.0 | 2.87× faster |
| empty | 1,024 elements | 332.1 | 115.6 | 2.87× faster |
| integer remainder | 3 elements, int64 | 444.8 | 154.8 | 2.87× faster |
| integer greater | 3 elements, int64 | 427.3 | 148.6 | 2.88× faster |
| right shift | 3 elements | 421.1 | 146.4 | 2.88× faster |
| integer equal | 3 elements, int64 | 426.2 | 148.1 | 2.88× faster |
| operator.floordiv | 1,024 elements | 8,089.1 | 2,810.5 | 2.88× faster |
| integer less | 3 elements, int64 | 425.9 | 147.8 | 2.88× faster |
| mod | 1,024 elements | 14,974.0 | 5,193.4 | 2.88× faster |
| left shift | 3 elements | 422.4 | 146.2 | 2.89× faster |
| array equiv | 1,024 elements | 2,538.5 | 878.5 | 2.89× faster |
| integer greater equal | 3 elements, int64 | 429.9 | 148.7 | 2.89× faster |
| bitwise xor | 3 elements | 431.4 | 149.1 | 2.89× faster |
| integer less equal | 3 elements, int64 | 432.0 | 149.3 | 2.89× faster |
| Array protocol: iter | 1,024 int64 elements | 32,730.0 | 11,309.5 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,070.0 | 1,060.0 | 2.90× faster |
| integer not equal | 3 elements, int64 | 428.1 | 147.8 | 2.90× faster |
| nonzero | 3 elements | 584.0 | 201.5 | 2.90× faster |
| bitwise or | 3 elements | 426.7 | 147.2 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 330.0 | 2.91× faster |
| bitwise and | 1,024 elements | 993.7 | 341.2 | 2.91× faster |
| integer mod | 3 elements, int64 | 470.5 | 161.0 | 2.92× faster |
| around.decimals | 3 elements | 2,598.0 | 889.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,300.0 | 2.92× faster |
| integer floor divide | 3 elements, int64 | 479.3 | 163.9 | 2.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 820.0 | 280.0 | 2.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| Arguments: tobytes order | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| Array method: all | 1,024 elements | 2,648.9 | 899.3 | 2.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| cos | 3 elements | 441.0 | 149.4 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,200.0 | 2.96× faster |
| equal | 3 elements | 435.4 | 146.9 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,400.0 | 2.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,400.0 | 2.96× faster |
| integer add | 3 elements, int64 | 410.8 | 138.4 | 2.97× faster |
| integer divmod | 3 elements, int64 | 1,091.9 | 367.4 | 2.97× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 380.0 | 2.97× faster |
| less | 3 elements | 437.2 | 146.1 | 2.99× faster |
| logical and | 3 elements | 435.9 | 145.3 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,020.0 | 340.0 | 3.00× faster |
| operator.divmod | 3 elements | 1,165.7 | 388.5 | 3.00× faster |
| integer multiply | 3 elements, int64 | 449.3 | 149.4 | 3.01× faster |
| greater | 3 elements | 437.6 | 145.5 | 3.01× faster |
| sign | 3 elements | 397.5 | 131.9 | 3.01× faster |
| integer positive | 3 elements, int64 | 393.7 | 130.2 | 3.02× faster |
| unravel index | 3 elements | 907.5 | 299.5 | 3.03× faster |
| bitwise invert | 3 elements | 385.4 | 127.1 | 3.03× faster |
| integer abs | 1,024 elements, int64 | 1,044.2 | 344.1 | 3.03× faster |
| less equal | 3 elements | 440.2 | 145.0 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| greater equal | 3 elements | 442.6 | 145.4 | 3.04× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| Output reuse: subtract | 8 × 3, float64 | 640.0 | 210.0 | 3.05× faster |
| invert | 3 elements | 416.6 | 136.6 | 3.05× faster |
| Output reuse: invert | 512 × 3, int64 | 1,220.0 | 400.0 | 3.05× faster |
| positive | 3 elements | 387.8 | 127.0 | 3.05× faster |
| not equal | 3 elements | 451.9 | 147.7 | 3.06× faster |
| Arguments: index range | 512 × 3, float64 | 29,560.0 | 9,645.0 | 3.06× faster |
| integer negative | 3 elements, int64 | 401.1 | 130.7 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,200.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,750.0 | 5,100.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| take | 1,024 elements | 4,450.5 | 1,434.5 | 3.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,300.0 | 3.12× faster |
| integer absolute | 3 elements, int64 | 395.7 | 127.0 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,600.0 | 3.12× faster |
| integer abs | 3 elements, int64 | 394.7 | 126.3 | 3.13× faster |
| 3D vector absolute value | pre-existing rows | 395.8 | 126.4 | 3.13× faster |
| bitwise xor | 1,024 elements | 1,058.2 | 337.9 | 3.13× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,915.0 | 1,250.0 | 3.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| in-place floor divide | 3 elements | 1,100.0 | 350.0 | 3.14× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,800.0 | 3.15× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,045.0 | 650.0 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,000.0 | 3.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 200.0 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,300.0 | 3.15× faster |
| reshape | 1,024 elements | 769.0 | 243.5 | 3.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 695.0 | 220.0 | 3.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,300.0 | 4,200.0 | 3.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,073.7 | 338.1 | 3.18× faster |
| bitwise or | 1,024 elements | 1,121.8 | 352.5 | 3.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,610.0 | 820.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 1,900.0 | 3.18× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,800.0 | 4,950.0 | 3.19× faster |
| integer absolute | 1,024 elements, int64 | 1,096.6 | 342.7 | 3.20× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| logical not | 3 elements | 396.1 | 123.7 | 3.20× faster |
| integer subtract | 1,024 elements, int64 | 1,209.5 | 377.7 | 3.20× faster |
| where(condition): 1d | 512 elements | 1,890.0 | 590.0 | 3.20× faster |
| integer maximum | 3 elements, int64 | 434.2 | 135.1 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| integer operator.power | 3 elements, int64 | 469.1 | 145.5 | 3.22× faster |
| fliplr | 3 elements | 398.5 | 123.5 | 3.23× faster |
| integer minimum | 3 elements, int64 | 431.8 | 133.8 | 3.23× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,105.0 | 4,370.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,730.0 | 1,150.0 | 3.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| in-place power | 1,024 elements | 1,300.0 | 400.0 | 3.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,120.0 | 650.0 | 3.26× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 300.0 | 3.27× faster |
| reshape | 3 elements | 747.5 | 228.0 | 3.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 700.0 | 3.29× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 700.0 | 3.29× faster |
| integer add | 1,024 elements, int64 | 1,071.6 | 325.9 | 3.29× faster |
| diag | 3 elements | 1,125.0 | 341.0 | 3.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| diff | 1,024 elements | 2,562.0 | 775.5 | 3.30× faster |
| bool | scalar 3 | 287.5 | 87.0 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,450.0 | 3.31× faster |
| integer operator.bitwise and | 3 elements, int64 | 469.6 | 141.8 | 3.31× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,650.0 | 800.0 | 3.31× faster |
| fliplr | 1,024 elements | 412.5 | 124.5 | 3.31× faster |
| integer operator.remainder | 3 elements, int64 | 484.4 | 146.1 | 3.32× faster |
| bool | scalar 1,024 | 287.5 | 86.5 | 3.32× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| copy | 1,024 elements | 869.0 | 260.5 | 3.34× faster |
| abs | 3 elements | 397.8 | 119.1 | 3.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| nonzero | 1,024 elements | 4,461.0 | 1,325.0 | 3.37× faster |
| broadcast arrays | 3 elements | 1,284.5 | 381.5 | 3.37× faster |
| integer operator.equal | 3 elements, int64 | 473.5 | 140.1 | 3.38× faster |
| operator.floordiv | 3 elements | 496.4 | 146.8 | 3.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| sqrt | 3 elements | 384.9 | 113.6 | 3.39× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,085.0 | 320.0 | 3.39× faster |
| operator.xor | 3 elements | 477.1 | 140.7 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,204.7 | 354.3 | 3.40× faster |
| negative | 3 elements | 395.3 | 115.9 | 3.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 871.4 | 255.2 | 3.41× faster |
| integer operator.less equal | 3 elements, int64 | 477.5 | 139.7 | 3.42× faster |
| integer operator.not equal | 3 elements, int64 | 479.3 | 140.1 | 3.42× faster |
| integer operator.invert | 3 elements, int64 | 420.3 | 122.7 | 3.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| absolute | 3 elements | 401.2 | 116.9 | 3.43× faster |
| integer operator.less | 3 elements, int64 | 485.2 | 141.1 | 3.44× faster |
| integer operator.greater equal | 3 elements, int64 | 479.5 | 139.3 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.add | 3 elements, int64 | 455.5 | 132.1 | 3.45× faster |
| operator.right shift | 3 elements | 493.1 | 143.0 | 3.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| integer operator.add | 1,024 elements, int64 | 1,168.6 | 338.5 | 3.45× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,315.0 | 670.0 | 3.46× faster |
| integer operator.greater | 3 elements, int64 | 483.4 | 139.5 | 3.47× faster |
| integer operator.negative | 3 elements, int64 | 427.1 | 123.0 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| integer subtract | 3 elements, int64 | 456.4 | 131.0 | 3.48× faster |
| integer operator.bitwise or | 3 elements, int64 | 488.0 | 140.0 | 3.49× faster |
| Array method: prod | 3 elements | 746.0 | 214.0 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| in-place mod | 3 elements | 1,050.0 | 300.0 | 3.50× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 700.0 | 200.0 | 3.50× faster |
| flatnonzero | 1,024 elements | 5,059.5 | 1,445.5 | 3.50× faster |
| matmul | 3 elements | 1,039.2 | 296.5 | 3.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,745.0 | 8,175.0 | 3.52× faster |
| broadcast arrays | 1,024 elements | 1,341.0 | 381.0 | 3.52× faster |
| Output reuse: sum | 512 × 3, float64 | 7,090.0 | 2,010.0 | 3.53× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,330.0 | 660.0 | 3.53× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,560.0 | 725.0 | 3.53× faster |
| integer operator.multiply | 3 elements, int64 | 470.3 | 133.0 | 3.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,100.0 | 3.55× faster |
| invert | 1,024 elements | 988.4 | 278.1 | 3.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector unary plus | pre-existing rows | 431.0 | 121.2 | 3.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,170.0 | 610.0 | 3.56× faster |
| operator.left shift | 3 elements | 492.7 | 138.1 | 3.57× faster |
| diag | 32 elements | 1,601.5 | 448.5 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| integer operator.absolute | 3 elements, int64 | 425.2 | 118.8 | 3.58× faster |
| sort | 3 elements, non-monotonic | 984.5 | 275.0 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Output reuse: clip | 8 × 3, float64 | 2,080.0 | 580.0 | 3.59× faster |
| isneginf | 1,024 elements | 2,673.5 | 744.5 | 3.59× faster |
| bitwise invert | 1,024 elements | 1,031.5 | 287.1 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,345.0 | 2,600.0 | 3.59× faster |
| operator.xor | 1,024 elements | 1,230.6 | 342.0 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector unary plus | pre-existing rows | 437.2 | 121.4 | 3.60× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,252.9 | 347.7 | 3.60× faster |
| moveaxis | 1 × 3 | 2,357.5 | 654.0 | 3.60× faster |
| column stack | 3 elements | 1,946.5 | 539.0 | 3.61× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,300.0 | 3.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,730.0 | 2,690.0 | 3.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,244.5 | 342.5 | 3.63× faster |
| eye | 32 × 32 | 1,423.5 | 391.5 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 1,650.0 | 3.64× faster |
| integer operator.subtract | 3 elements, int64 | 486.3 | 133.7 | 3.64× faster |
| integer operator.positive | 3 elements, int64 | 440.2 | 121.0 | 3.64× faster |
| Array method: sum | 1,024 elements | 959.2 | 262.3 | 3.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,000.0 | 270.0 | 3.70× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,170.0 | 855.0 | 3.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,970.0 | 1,070.0 | 3.71× faster |
| bitwise not | 1,024 elements | 1,071.1 | 288.4 | 3.71× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,540.0 | 2,560.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| distance | 1,024 elements | 2,653.3 | 710.4 | 3.73× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,280.0 | 610.0 | 3.74× faster |
| vstack | 1,024 elements | 3,055.5 | 817.0 | 3.74× faster |
| moveaxis | 16 × 64 | 2,421.5 | 646.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,590.0 | 690.0 | 3.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 359.0 | 95.5 | 3.76× faster |
| array equal | 3 elements | 1,444.5 | 383.5 | 3.77× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,070.0 | 1,875.0 | 3.77× faster |
| cumsum | 1,024 elements | 3,937.0 | 1,044.0 | 3.77× faster |
| vstack | 3 elements | 2,118.0 | 561.5 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,350.0 | 3.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 450.0 | 3.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| Arguments: interp period | 512 elements | 22,065.0 | 5,830.0 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,400.0 | 3.79× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,600.0 | 950.0 | 3.79× faster |
| Output reuse: stack | 8 × 3, float64 | 2,655.0 | 700.0 | 3.79× faster |
| Array method: min | 3 elements | 672.4 | 177.2 | 3.79× faster |
| random.rand | 3 elements | 696.5 | 183.5 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,170.0 | 2,150.0 | 3.80× faster |
| Arguments: index range | 8 × 3, float64 | 2,320.0 | 610.0 | 3.80× faster |
| 2D vector negation | pre-existing rows | 429.1 | 112.8 | 3.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,850.0 | 1,800.0 | 3.81× faster |
| intp | scalar 3 | 323.5 | 85.0 | 3.81× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,220.0 | 320.0 | 3.81× faster |
| int64 | scalar 1,024 | 324.5 | 85.0 | 3.82× faster |
| intp | scalar 1,024 | 324.5 | 85.0 | 3.82× faster |
| 3D vector negation | pre-existing rows | 433.0 | 113.3 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| Array method: max | 3 elements | 676.7 | 176.7 | 3.83× faster |
| array equiv | 3 elements | 1,913.0 | 499.5 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| int64 | scalar 3 | 333.5 | 87.0 | 3.83× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,040.0 | 270.0 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 590.0 | 3.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,300.0 | 3,400.0 | 3.91× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| linspace: dtype=int64 | 512 samples | 7,805.0 | 1,990.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| frombuffer.offset | 3 elements | 530.0 | 134.5 | 3.94× faster |
| flatnonzero | 3 elements | 1,104.5 | 279.0 | 3.96× faster |
| identity | 2 × 2 | 1,533.5 | 387.0 | 3.96× faster |
| Array protocol: iter | 3 int64 elements | 613.0 | 154.6 | 3.97× faster |
| frombuffer.offset | 1,024 elements | 545.5 | 137.5 | 3.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,350.0 | 1,600.0 | 3.97× faster |
| positive | 1,024 elements | 764.3 | 192.1 | 3.98× faster |
| trace | 32 × 32 | 1,239.5 | 311.5 | 3.98× faster |
| all | 1,024 elements | 3,305.7 | 830.1 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| stack | 1,024 elements | 3,026.2 | 755.4 | 4.01× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,850.0 | 460.0 | 4.02× faster |
| isposinf | 1,024 elements | 3,053.5 | 755.0 | 4.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,100.0 | 4.05× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| rollaxis | 1 × 3 | 708.5 | 174.5 | 4.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,400.0 | 4.07× faster |
| diff | 3 elements | 2,015.0 | 494.5 | 4.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,200.0 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,750.0 | 1,400.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,800.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,715.0 | 660.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| unique: return counts | 512 elements | 14,715.0 | 3,570.0 | 4.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 400.0 | 4.12× faster |
| integer operator.invert | 1,024 elements, int64 | 988.0 | 239.2 | 4.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,650.0 | 3,300.0 | 4.14× faster |
| cross | 1,024 × 3 | 26,630.5 | 6,438.1 | 4.14× faster |
| rollaxis | 16 × 64 | 743.5 | 179.5 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 958.7 | 230.6 | 4.16× faster |
| searchsorted | 1,024 elements | 15,849.5 | 3,808.0 | 4.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 981.5 | 234.2 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 975.5 | 232.5 | 4.20× faster |
| Array method: any | 3 elements | 1,452.5 | 345.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| Arguments: take clip | 512 × 3, float64 | 6,200.0 | 1,460.0 | 4.25× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,840.0 | 1,610.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,650.0 | 1,800.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 981.8 | 230.2 | 4.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 2,950.0 | 4.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,485.0 | 1,050.0 | 4.27× faster |
| 2D vector addition | indexed row, tuple as left operand | 989.0 | 231.2 | 4.28× faster |
| count nonzero | 1,024 elements | 1,062.0 | 248.0 | 4.28× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,305.0 | 1,470.0 | 4.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,480.0 | 810.0 | 4.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 987.4 | 229.2 | 4.31× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,021.6 | 237.0 | 4.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,200.0 | 4.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,450.0 | 800.0 | 4.31× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 968.9 | 224.3 | 4.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,550.0 | 2,900.0 | 4.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,850.0 | 3,200.0 | 4.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector addition | indexed row, tuple as right operand | 990.9 | 228.2 | 4.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,017.0 | 233.0 | 4.36× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 995.5 | 227.4 | 4.38× faster |
| expand dims | 3 elements | 1,482.0 | 338.0 | 4.38× faster |
| Output reuse: std | 512 × 3, float64 | 29,165.0 | 6,640.0 | 4.39× faster |
| divmod | 3 elements | 1,137.9 | 258.7 | 4.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| ix  | 1,024 elements | 2,233.2 | 506.9 | 4.41× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,037.0 | 234.8 | 4.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,200.0 | 4.42× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,031.4 | 233.1 | 4.42× faster |
| meshgrid | two 32-element vectors | 13,053.0 | 2,947.5 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,150.0 | 4.43× faster |
| ix  | 3 elements | 2,282.1 | 513.3 | 4.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,100.0 | 4.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.0 | 3,300.0 | 4.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,100.0 | 4.45× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,029.4 | 230.9 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,200.0 | 4.50× faster |
| trace | 1 × 3 | 1,269.0 | 282.0 | 4.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,041.6 | 231.2 | 4.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,063.6 | 235.9 | 4.51× faster |
| take | 3 elements | 1,004.0 | 222.5 | 4.51× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,400.0 | 310.0 | 4.52× faster |
| expand dims | 1,024 elements | 1,491.0 | 330.0 | 4.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,150.0 | 2,900.0 | 4.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,020.0 | 4.54× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 550.0 | 4.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 2,900.0 | 4.55× faster |
| ravel multi index | 3 elements | 1,090.0 | 239.0 | 4.56× faster |
| degrees | 1,024 elements | 2,348.7 | 514.9 | 4.56× faster |
| integer positive | 1,024 elements, int64 | 925.1 | 202.8 | 4.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,600.0 | 3,200.0 | 4.56× faster |
| rad2deg | 1,024 elements | 2,107.0 | 460.7 | 4.57× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,310.0 | 6,400.0 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 2,900.0 | 4.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,300.0 | 2,900.0 | 4.59× faster |
| broadcast to | 3 elements | 2,278.5 | 496.0 | 4.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,950.0 | 2,600.0 | 4.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,750.0 | 3,200.0 | 4.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,800.0 | 1,250.0 | 4.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 3,100.0 | 4.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 2,600.0 | 4.65× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,130.0 | 1,530.0 | 4.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,850.0 | 1,040.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| eye | 2 × 2 | 1,405.5 | 300.5 | 4.68× faster |
| broadcast shapes | 3 elements | 1,329.5 | 284.0 | 4.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,605.0 | 770.0 | 4.68× faster |
| broadcast shapes | 1,024 elements | 1,338.5 | 285.0 | 4.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,650.0 | 2,900.0 | 4.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,790.0 | 380.0 | 4.71× faster |
| Arguments: searchsorted right | 512 elements | 1,225.0 | 260.0 | 4.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,650.0 | 3,100.0 | 4.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 2,600.0 | 4.73× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 5,200.0 | 4.73× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,345.0 | 6,620.0 | 4.73× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 200.0 | 4.75× faster |
| Output reuse: take | 512 × 3, float64 | 6,035.0 | 1,270.0 | 4.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,010.0 | 2,730.0 | 4.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,725.0 | 990.0 | 4.77× faster |
| identity | 32 × 32 | 1,993.0 | 417.0 | 4.78× faster |
| stack | 3 elements | 2,237.7 | 467.8 | 4.78× faster |
| Arguments: std correction | 512 × 3, float64 | 29,110.0 | 6,080.0 | 4.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,850.0 | 3,100.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 2,600.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,600.0 | 2,400.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,370.0 | 490.0 | 4.84× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,310.0 | 270.0 | 4.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,210.0 | 660.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,900.0 | 800.0 | 4.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| Output reuse: mean | 512 × 3, float64 | 10,445.0 | 2,130.0 | 4.90× faster |
| Output reuse: var | 512 × 3, float64 | 28,490.0 | 5,800.0 | 4.91× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,145.0 | 640.0 | 4.91× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,950.0 | 600.0 | 4.92× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,915.0 | 590.0 | 4.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,400.0 | 2,900.0 | 4.97× faster |
| Output reuse: radians | 512 × 3, float64 | 2,640.0 | 530.0 | 4.98× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,290.0 | 6,265.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,750.0 | 2,350.0 | 5.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,500.0 | 2,900.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,550.0 | 3,100.0 | 5.02× faster |
| broadcast to | 1,024 elements | 2,413.0 | 480.5 | 5.02× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,410.0 | 280.0 | 5.04× faster |
| integer operator.positive | 1,024 elements, int64 | 980.4 | 194.0 | 5.05× faster |
| Arguments: searchsorted right | 8 elements | 1,070.0 | 210.0 | 5.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 3,100.0 | 5.10× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,990.0 | 390.0 | 5.10× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,240.0 | 5,500.0 | 5.13× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,860.0 | 5,590.0 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,400.0 | 270.0 | 5.19× faster |
| determinant | 32 × 32 | 10,632.5 | 2,048.8 | 5.19× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,870.0 | 360.0 | 5.19× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,200.0 | 4,850.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 500.0 | 5.20× faster |
| where | 3 elements | 940.5 | 180.2 | 5.22× faster |
| Output reuse: amax | 512 × 3, float64 | 15,825.0 | 3,030.0 | 5.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,300.0 | 2,350.0 | 5.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,350.0 | 640.0 | 5.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 500.0 | 5.30× faster |
| ones | 1,024 elements | 1,382.4 | 260.8 | 5.30× faster |
| Array method: mean | 1,024 elements | 2,686.0 | 506.5 | 5.30× faster |
| unique: return index | 512 elements | 17,320.0 | 3,265.0 | 5.30× faster |
| interp.unordered | 3 elements | 920.5 | 173.5 | 5.31× faster |
| Arguments: var correction | 512 × 3, float64 | 28,500.0 | 5,370.0 | 5.31× faster |
| 2D vector subtraction | existing row, tuple as right operand | 776.2 | 145.8 | 5.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 900.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| linalg.det | 32 × 32 | 10,892.0 | 2,040.6 | 5.34× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 779.6 | 145.9 | 5.34× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,785.0 | 1,265.0 | 5.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 799.4 | 148.9 | 5.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| repeat | 1,024 elements | 6,867.0 | 1,270.5 | 5.40× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 767.0 | 141.9 | 5.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 769.3 | 142.1 | 5.41× faster |
| 2D vector addition | existing row, tuple as left operand | 788.9 | 145.7 | 5.41× faster |
| 2D vector addition | existing row, tuple as right operand | 773.3 | 142.3 | 5.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 900.0 | 5.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 819.1 | 150.4 | 5.45× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| vecdot | 3 elements | 845.5 | 155.0 | 5.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,130.0 | 390.0 | 5.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 811.7 | 148.5 | 5.47× faster |
| Array protocol: repr | 1,024 int64 elements | 32,800.0 | 5,974.4 | 5.49× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,460.0 | 630.0 | 5.49× faster |
| 3D vector addition | existing row, tuple as right operand | 795.2 | 144.7 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 1,200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 3D vector subtraction | existing row, tuple as left operand | 825.0 | 149.8 | 5.51× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,150.0 | 390.0 | 5.51× faster |
| hstack | 1,024 elements | 2,688.2 | 485.6 | 5.54× faster |
| linspace: dtype=float64 | 512 samples | 6,150.0 | 1,110.0 | 5.54× faster |
| ones like | 1,024 elements | 1,630.5 | 293.5 | 5.56× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| Arguments: unique equal nan | 512 elements | 13,895.0 | 2,500.0 | 5.56× faster |
| Output reuse: amin | 512 × 3, float64 | 15,655.0 | 2,805.0 | 5.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 3D vector addition | existing row, tuple as left operand | 826.5 | 147.5 | 5.60× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 819.9 | 145.8 | 5.62× faster |
| Array method: sum | 3 elements | 628.8 | 111.7 | 5.63× faster |
| interp | 3 elements | 1,033.0 | 183.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,150.0 | 5.65× faster |
| full | 3 elements | 786.0 | 139.0 | 5.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 818.9 | 144.5 | 5.67× faster |
| repeat | 3 elements | 1,035.5 | 182.5 | 5.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,500.0 | 440.0 | 5.68× faster |
| full like | 3 elements | 1,026.5 | 180.5 | 5.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,900.0 | 4,200.0 | 5.69× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 500.0 | 5.70× faster |
| 3D vector subtraction | existing row, tuple as right operand | 841.0 | 147.5 | 5.70× faster |
| meshgrid | two 3-element vectors | 11,629.0 | 2,034.5 | 5.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,265.0 | 570.0 | 5.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,900.0 | 1,030.0 | 5.73× faster |
| copysign | 1,024 elements | 2,772.0 | 483.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,900.0 | 1,200.0 | 5.75× faster |
| indices | 32 × 32 | 3,941.0 | 684.5 | 5.76× faster |
| outer | 1,024 elements | 16,720.5 | 2,897.0 | 5.77× faster |
| std | 1,024 elements | 11,939.0 | 2,068.5 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 827.2 | 142.9 | 5.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,300.0 | 570.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 500.0 | 5.80× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,550.0 | 1,300.0 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,150.0 | 5.83× faster |
| radians | 1,024 elements | 1,997.1 | 340.5 | 5.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,950.0 | 500.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,210.0 | 710.0 | 5.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 73,390.0 | 12,370.0 | 5.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,160.0 | 700.0 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,350.0 | 900.0 | 5.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,130.0 | 190.0 | 5.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,950.0 | 1,000.0 | 5.95× faster |
| integer true divide | 3 elements, int64 | 1,436.3 | 241.2 | 5.95× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,780.0 | 12,210.0 | 5.96× faster |
| argmax | 3 elements | 1,020.0 | 170.5 | 5.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,420.0 | 1,230.0 | 6.03× faster |
| integer divide | 3 elements, int64 | 1,101.6 | 182.5 | 6.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.0 | 1,100.0 | 6.05× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 2,100.0 | 6.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,575.0 | 750.0 | 6.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| sum | 1,024 elements | 1,711.6 | 279.3 | 6.13× faster |
| argmin | 3 elements | 1,097.0 | 179.0 | 6.13× faster |
| array | 1,024 elements | 36,508.0 | 5,944.0 | 6.14× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,450.0 | 1,050.0 | 6.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 900.0 | 6.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,700.0 | 600.0 | 6.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 1,200.0 | 6.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| Output reuse: prod | 512 × 3, float64 | 6,430.0 | 1,040.0 | 6.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,680.0 | 10,600.0 | 6.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,595.0 | 1,220.0 | 6.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,330.0 | 530.0 | 6.28× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,255.0 | 1,950.0 | 6.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,510.0 | 240.0 | 6.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,000.0 | 6.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,350.0 | 1,000.0 | 6.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| zeros like: dtype=bool | 8 elements | 1,150.0 | 180.0 | 6.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 67,930.0 | 10,610.0 | 6.40× faster |
| Array method: mean | 3 elements | 2,252.5 | 351.5 | 6.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 900.0 | 6.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,050.0 | 6.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,000.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,250.0 | 500.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 200.0 | 6.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,795.0 | 8,570.0 | 6.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 660.0 | 6.52× faster |
| integer operator.matmul | 3 elements, int64 | 972.5 | 148.7 | 6.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,490.0 | 1,450.0 | 6.54× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D vector cross product | pre-existing rows | 515.0 | 77.8 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.0 | 3,500.0 | 6.63× faster |
| linspace: dtype=bool | 512 samples | 7,065.0 | 1,060.0 | 6.67× faster |
| deg2rad | 1,024 elements | 2,577.1 | 386.3 | 6.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 8,750.0 | 1,300.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,750.0 | 1,000.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| around | 3 elements | 1,086.0 | 160.5 | 6.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 900.0 | 6.78× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 190.0 | 6.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,515.0 | 8,575.0 | 6.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,730.0 | 690.0 | 6.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 800.0 | 6.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 900.0 | 6.89× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,490.0 | 3,700.0 | 6.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| isclose | 1,024 elements | 19,472.0 | 2,822.0 | 6.90× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,110.0 | 450.0 | 6.91× faster |
| integer operator.true divide | 3 elements, int64 | 1,172.6 | 169.1 | 6.93× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,760.0 | 7,855.0 | 6.97× faster |
| argsort | 3 elements, non-monotonic | 1,373.5 | 197.0 | 6.97× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| Array protocol: contains | 1,024 int64 elements | 2,227.9 | 317.7 | 7.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,090.0 | 440.0 | 7.02× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,155.0 | 730.0 | 7.06× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,940.0 | 7,770.0 | 7.07× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,230.0 | 8,350.0 | 7.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,740.0 | 8,265.0 | 7.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 900.0 | 7.11× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,490.0 | 350.0 | 7.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 800.0 | 7.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 700.0 | 7.14× faster |
| zeros like: dtype=int | 512 elements | 1,430.0 | 200.0 | 7.15× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,570.0 | 2,735.0 | 7.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,450.0 | 900.0 | 7.17× faster |
| Array method: any | 1,024 elements | 2,455.5 | 342.5 | 7.17× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 170.0 | 7.18× faster |
| ones like | 3 elements | 1,318.5 | 183.0 | 7.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,125.0 | 8,320.0 | 7.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| zeros like: dtype=float | 512 elements | 1,380.0 | 190.0 | 7.26× faster |
| Array method: all | 3 elements | 1,360.7 | 186.8 | 7.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,325.0 | 7,590.0 | 7.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 900.0 | 7.33× faster |
| fabs | 1,024 elements | 2,503.0 | 341.0 | 7.34× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,545.0 | 2,660.0 | 7.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,540.0 | 8,170.0 | 7.41× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 55,915.0 | 7,540.0 | 7.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,150.0 | 1,500.0 | 7.43× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,240.0 | 8,210.0 | 7.46× faster |
| prod | 3 elements | 1,225.5 | 164.0 | 7.47× faster |
| searchsorted | 3 elements | 1,031.5 | 138.0 | 7.47× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,630.0 | 8,110.0 | 7.48× faster |
| operator.matmul | 3 elements | 925.5 | 123.5 | 7.49× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,270.0 | 7,600.0 | 7.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,870.0 | 900.0 | 7.63× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,890.0 | 640.0 | 7.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| Output reuse: sum | 8 × 3, float64 | 2,080.0 | 270.0 | 7.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,550.0 | 7,720.0 | 7.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| inner | 3 elements | 919.5 | 118.5 | 7.76× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,365.0 | 690.0 | 7.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 600.0 | 7.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,880.0 | 240.0 | 7.83× faster |
| ones | 3 elements | 1,066.1 | 136.0 | 7.84× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,070.0 | 770.0 | 7.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 900.0 | 7.89× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,420.0 | 180.0 | 7.89× faster |
| linspace: retstep=True | 512 samples | 5,650.0 | 715.0 | 7.90× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,980.0 | 250.0 | 7.92× faster |
| linspace: endpoint=False | 512 samples | 4,995.0 | 630.0 | 7.93× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,330.0 | 420.0 | 7.93× faster |
| zeros like | 1,024 elements | 1,409.0 | 177.2 | 7.95× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,830.0 | 230.0 | 7.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 59,810.0 | 7,510.0 | 7.96× faster |
| ravel multi index | 1,024 elements | 6,284.5 | 788.0 | 7.98× faster |
| Output reuse: prod | 8 × 3, float64 | 2,000.0 | 250.0 | 8.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,540.0 | 560.0 | 8.11× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,790.0 | 465.0 | 8.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,945.0 | 360.0 | 8.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,730.0 | 210.0 | 8.24× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 270.0 | 8.26× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,720.0 | 7,190.0 | 8.31× faster |
| Output reuse: amax | 8 × 3, float64 | 2,245.0 | 270.0 | 8.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,010.0 | 240.0 | 8.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| round | 3 elements | 1,087.7 | 126.7 | 8.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,495.0 | 640.0 | 8.59× faster |
| linspace | 1,024 elements | 6,860.4 | 796.3 | 8.62× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,530.0 | 870.0 | 8.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| mean | 1,024 elements | 2,904.0 | 334.5 | 8.68× faster |
| argwhere | 1,024 elements | 7,401.8 | 849.9 | 8.71× faster |
| cumsum | 3 elements | 1,499.5 | 171.5 | 8.74× faster |
| random.uniform | 3 elements | 2,088.0 | 238.0 | 8.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 850.0 | 8.82× faster |
| isneginf | 3 elements | 1,471.0 | 165.0 | 8.92× faster |
| tile | 1,024 elements | 3,192.5 | 358.0 | 8.92× faster |
| indices | 2 × 2 | 2,568.0 | 285.0 | 9.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,605.0 | 620.0 | 9.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,345.0 | 3,900.0 | 9.06× faster |
| nansum | 1,024 elements, finite/NaN | 9,561.0 | 1,041.5 | 9.18× faster |
| hstack | 3 elements | 1,805.4 | 196.6 | 9.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 500.0 | 9.20× faster |
| linspace: dtype=int64 | 8 samples | 6,280.0 | 680.0 | 9.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 1,600.0 | 9.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,680.0 | 180.0 | 9.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,880.0 | 200.0 | 9.40× faster |
| zeros like | 3 elements | 1,092.9 | 116.2 | 9.41× faster |
| dot | 3 elements | 700.1 | 74.3 | 9.42× faster |
| outer | 3 elements | 2,139.0 | 226.0 | 9.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,200.0 | 1,180.0 | 9.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,850.0 | 2,500.0 | 9.54× faster |
| diagflat | 32 elements | 4,890.5 | 510.0 | 9.59× faster |
| Arguments: interp period | 8 elements | 10,750.0 | 1,120.0 | 9.60× faster |
| unique: return index | 8 elements | 5,855.0 | 610.0 | 9.60× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,570.0 | 580.0 | 9.60× faster |
| Output reuse: all | 8 × 3, float64 | 2,260.0 | 235.0 | 9.62× faster |
| ptp | 3 elements | 2,135.5 | 222.0 | 9.62× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,690.0 | 590.0 | 9.64× faster |
| Output reuse: any | 8 × 3, float64 | 2,220.0 | 230.0 | 9.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| linspace: dtype=bool | 8 samples | 5,860.0 | 595.0 | 9.85× faster |
| Arguments: unique options | 512 elements | 35,625.0 | 3,600.0 | 9.90× faster |
| any | 3 elements | 2,030.5 | 205.0 | 9.90× faster |
| clip | 3 elements | 2,097.6 | 211.1 | 9.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 700.0 | 10.14× faster |
| 3D vector dot product | pre-existing rows | 786.7 | 77.4 | 10.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,835.0 | 180.0 | 10.19× faster |
| Output reuse: all | 512 × 3, float64 | 9,595.0 | 940.0 | 10.21× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,600.0 | 2,600.0 | 10.23× faster |
| diagflat | 3 elements | 4,227.0 | 411.5 | 10.27× faster |
| linspace: dtype=float64 | 8 samples | 5,305.0 | 510.0 | 10.40× faster |
| interp.periodic | 3 elements | 11,314.5 | 1,078.5 | 10.49× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,215.0 | 2,010.0 | 10.55× faster |
| allclose | 1,024 elements | 21,501.0 | 2,030.5 | 10.59× faster |
| isposinf | 3 elements | 1,897.5 | 178.0 | 10.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,340.0 | 1,900.0 | 10.71× faster |
| amin | 3 elements | 1,331.0 | 123.5 | 10.78× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,080.0 | 190.0 | 10.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,450.0 | 1,500.0 | 10.97× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,645.0 | 150.0 | 10.97× faster |
| cumprod | 3 elements | 1,483.3 | 134.9 | 11.00× faster |
| sum | 3 elements | 1,364.1 | 124.0 | 11.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,300.0 | 11.08× faster |
| 2D vector dot product | pre-existing rows | 794.3 | 71.4 | 11.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,095.0 | 1,890.0 | 11.16× faster |
| amax | 3 elements | 1,327.7 | 117.9 | 11.26× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,425.0 | 390.0 | 11.35× faster |
| unravel index | 1,024 elements | 15,093.5 | 1,322.0 | 11.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,500.0 | 11.53× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,360.0 | 375.0 | 11.63× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,220.0 | 190.0 | 11.68× faster |
| mean | 3 elements | 2,375.0 | 193.5 | 12.27× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,335.0 | 270.0 | 12.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 320,825.0 | 25,740.0 | 12.46× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,405.0 | 270.0 | 12.61× faster |
| nansum | 3 elements, finite/NaN | 3,801.0 | 300.0 | 12.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,630.0 | 205.0 | 12.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 300.0 | 13.00× faster |
| linspace: retstep=True | 8 samples | 4,835.0 | 370.0 | 13.07× faster |
| 2D vector squared length | pre-existing rows | 915.5 | 69.9 | 13.10× faster |
| linspace: endpoint=False | 8 samples | 4,720.0 | 350.0 | 13.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 400.0 | 13.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 1,000.0 | 13.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 400.0 | 13.62× faster |
| 3D vector squared length | pre-existing rows | 958.1 | 69.9 | 13.71× faster |
| tile | 3 elements | 2,675.5 | 192.5 | 13.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,000.0 | 1,000.0 | 14.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 1,000.0 | 14.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,385.0 | 1,205.0 | 14.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,750.0 | 1,000.0 | 14.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,300.0 | 900.0 | 14.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,850.0 | 1,000.0 | 14.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,100.0 | 15.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,100.0 | 15.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 950.0 | 15.47× faster |
| all | 3 elements | 2,082.8 | 134.3 | 15.51× faster |
| determinant | 3 × 3 | 2,875.8 | 184.3 | 15.60× faster |
| linalg.det | 3 × 3 | 2,913.6 | 182.8 | 15.94× faster |
| roll | 1,024 elements | 7,620.0 | 472.5 | 16.13× faster |
| distance | 3 elements | 1,962.9 | 121.6 | 16.14× faster |
| unique: axis=0, return counts | 512 × 2 | 227,520.0 | 13,970.0 | 16.29× faster |
| Output reuse: mean | 8 × 3, float64 | 4,400.0 | 270.0 | 16.30× faster |
| squared distance | 3 elements | 1,275.4 | 78.0 | 16.35× faster |
| 2D vector distance | pre-existing rows | 2,022.2 | 123.6 | 16.36× faster |
| linalg.norm | 3 elements | 1,416.5 | 86.4 | 16.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,050.0 | 900.0 | 16.72× faster |
| argwhere | 3 elements | 2,322.2 | 136.0 | 17.07× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,630.0 | 210.0 | 17.29× faster |
| any | 1,024 elements | 3,551.0 | 205.0 | 17.32× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,955.0 | 170.0 | 17.38× faster |
| random.randint | 3 elements | 5,166.0 | 296.0 | 17.45× faster |
| 3D vector length (norm) | pre-existing rows | 1,502.1 | 85.9 | 17.49× faster |
| unique: axis=0, return index | 512 × 2 | 241,100.0 | 13,510.0 | 17.85× faster |
| 3D vector distance | pre-existing rows | 2,265.3 | 126.4 | 17.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 700.0 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,600.0 | 700.0 | 18.00× faster |
| roll | 3 elements | 6,721.5 | 371.5 | 18.09× faster |
| 2D vector length (norm) | pre-existing rows | 1,542.4 | 84.8 | 18.19× faster |
| 3D vector squared distance | pre-existing rows | 1,510.8 | 82.1 | 18.40× faster |
| squared length | 3 elements | 1,553.1 | 84.3 | 18.42× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 265,735.0 | 14,115.0 | 18.83× faster |
| nanmax | 3 elements, finite/NaN | 2,880.5 | 152.0 | 18.95× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,605.0 | 190.0 | 18.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 700.0 | 19.00× faster |
| 2D vector squared distance | pre-existing rows | 1,560.6 | 80.1 | 19.48× faster |
| normalize | 3 elements | 2,489.5 | 126.7 | 19.65× faster |
| nanmin | 3 elements, finite/NaN | 2,903.0 | 146.5 | 19.82× faster |
| Output reuse: any | 512 × 3, float64 | 9,525.0 | 480.0 | 19.84× faster |
| Output reuse: var | 8 × 3, float64 | 10,955.0 | 550.0 | 19.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,100.0 | 700.0 | 20.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.0 | 700.0 | 20.29× faster |
| unique: return counts | 8 elements | 10,750.0 | 520.0 | 20.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,590.0 | 270.0 | 20.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,590.0 | 220.0 | 20.86× faster |
| Output reuse: std | 8 × 3, float64 | 11,375.0 | 540.0 | 21.06× faster |
| 3D vector normalization | pre-existing rows | 2,498.6 | 117.3 | 21.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 600.0 | 21.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,150.0 | 650.0 | 21.77× faster |
| 2D vector normalization | pre-existing rows | 2,490.5 | 113.0 | 22.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,845.0 | 700.0 | 22.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,600.0 | 600.0 | 22.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,350.0 | 500.0 | 22.70× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,995.0 | 880.0 | 22.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,700.0 | 500.0 | 23.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,705.0 | 450.0 | 23.79× faster |
| linspace | 3 elements | 5,679.6 | 237.1 | 23.95× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,100.0 | 500.0 | 24.20× faster |
| Arguments: var correction | 8 × 3, float64 | 10,290.0 | 420.0 | 24.50× faster |
| Arguments: unique equal nan | 8 elements | 9,600.0 | 390.0 | 24.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,350.0 | 500.0 | 24.70× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,500.0 | 500.0 | 25.00× faster |
| Array protocol: contains | 3 int64 elements | 1,744.1 | 67.3 | 25.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,430.0 | 430.0 | 26.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,400.0 | 500.0 | 26.80× faster |
| Arguments: unique options | 8 elements | 17,745.0 | 660.0 | 26.89× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,600.0 | 500.0 | 27.20× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,950.0 | 500.0 | 27.90× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,945.0 | 390.0 | 28.06× faster |
| Arguments: std correction | 8 × 3, float64 | 11,390.0 | 400.0 | 28.47× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,460.0 | 390.0 | 29.38× faster |
| unique | 3 elements | 7,500.0 | 233.0 | 32.19× faster |
| std | 3 elements | 10,036.0 | 284.5 | 35.28× faster |
| isclose | 3 elements | 14,988.5 | 394.5 | 37.99× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,915.0 | 820.0 | 51.12× faster |
| unique: axis=0, return index | 8 × 2 | 36,550.0 | 650.0 | 56.23× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,945.0 | 825.0 | 60.54× faster |
| unique: axis=0, return counts | 8 × 2 | 38,540.0 | 590.0 | 65.32× faster |
| allclose | 3 elements | 17,108.0 | 234.5 | 72.96× faster |
| cross | 3 elements | 17,109.5 | 118.5 | 144.38× faster |
| 3D vector cross product | pre-existing rows | 18,268.5 | 120.2 | 151.98× faster |
| Array protocol: repr | 3 int64 elements | 21,482.5 | 104.5 | 205.57× faster |
| coplanar | 4 points | 22,486.0 | 68.5 | 328.26× faster |
| coplanar | 1,024 points | 1,366,732.0 | 1,663.0 | 821.85× faster |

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
