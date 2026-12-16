# nvarray full benchmark (amd64, windows)

**2026-12-16 01:31 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.80× faster** · Average nvarray vs NumPy: **4.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 859.5 | 1,294.2 | 1.51× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,340.0 | 8,750.0 | 1.05× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,840.0 | 8,155.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 94.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 94.5 | 1.03× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,025.0 | 5,160.0 | 1.03× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 12,775.0 | 13,080.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 94.0 | 95.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 93.5 | 94.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.9 | 52.2 | 1.01× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,375.0 | 10,390.0 | 1.00× slower |
| log | 1,024 elements | 5,607.0 | 5,591.5 | 1.00× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,050.0 | 12,000.0 | 1.00× faster |
| sin out | 512 elements | 2,945.0 | 2,930.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 52.0 | 51.6 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,195.0 | 12,020.0 | 1.01× faster |
| pow | 1,024 elements | 17,580.5 | 17,148.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 16,850.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,940.0 | 8,650.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 98.4 | 95.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,130.0 | 7,820.0 | 1.04× faster |
| power | 1,024 elements | 17,707.0 | 16,920.5 | 1.05× faster |
| divmod | 1,024 elements | 14,387.5 | 13,727.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,860.0 | 18,910.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 26,880.0 | 25,435.0 | 1.06× faster |
| sinh | 1,024 elements | 8,786.0 | 8,305.5 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,240.0 | 8,730.0 | 1.06× faster |
| expm1 | 1,024 elements | 6,652.5 | 6,234.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| log10 | 1,024 elements | 5,968.5 | 5,559.5 | 1.07× faster |
| Output reuse: tan | 512 × 3, float64 | 6,440.0 | 5,990.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| arccos | 1,024 elements | 6,563.4 | 6,056.2 | 1.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,275.0 | 72,905.0 | 1.09× faster |
| tan | 1,024 elements | 6,208.7 | 5,685.9 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,050.0 | 8,200.0 | 1.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,000.0 | 73,025.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,699.5 | 79,023.0 | 1.11× faster |
| Array method: tolist | 3 elements | 133.7 | 120.1 | 1.11× faster |
| hypot | 1,024 elements | 5,366.0 | 4,817.1 | 1.11× faster |
| bincount | 1,024 elements | 1,567.0 | 1,406.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,863.0 | 16,915.5 | 1.12× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,445.0 | 21,020.0 | 1.12× faster |
| log2 | 1,024 elements | 9,142.5 | 8,175.0 | 1.12× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,450.0 | 24,535.0 | 1.12× faster |
| Array method: tobytes | 1,024 elements | 251.8 | 223.9 | 1.12× faster |
| cos | 1,024 elements | 4,247.1 | 3,770.9 | 1.13× faster |
| log1p | 1,024 elements | 7,996.0 | 7,068.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 330.9 | 292.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,073.0 | 66,942.5 | 1.14× faster |
| Output reuse: isnan | 512 × 3, float64 | 650.0 | 570.0 | 1.14× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,390.0 | 6,480.0 | 1.14× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,725.0 | 8,515.0 | 1.14× faster |
| copysign | 1,024 elements | 2,477.0 | 2,167.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,592.1 | 2,266.8 | 1.14× faster |
| arctan | 1,024 elements | 6,649.0 | 5,796.5 | 1.15× faster |
| arctan2 | 1,024 elements | 13,599.0 | 11,819.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: cos | 512 × 3, float64 | 4,655.0 | 4,020.0 | 1.16× faster |
| Output reuse: rint | 512 × 3, float64 | 800.0 | 690.0 | 1.16× faster |
| exp | 1,024 elements | 5,561.5 | 4,789.0 | 1.16× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,580.0 | 1,360.0 | 1.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 4,000.0 | 1.16× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 16,821.0 | 14,392.0 | 1.17× faster |
| floor divide | 1,024 elements | 14,831.0 | 12,669.0 | 1.17× faster |
| arcsin | 1,024 elements | 7,391.0 | 6,268.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,890.0 | 57,571.0 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 1,950.0 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.0 | 177.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,918.0 | 45,994.0 | 1.19× faster |
| integer less | 1,024 elements, int64 | 783.3 | 654.1 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,880.0 | 4,900.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,900.0 | 1.20× faster |
| vecdot | 1,024 elements | 924.0 | 763.5 | 1.21× faster |
| logical and | 1,024 elements | 1,573.5 | 1,287.5 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 13,650.0 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 1,520.0 | 1,240.0 | 1.23× faster |
| Array method: transpose | 3 elements | 241.5 | 197.0 | 1.23× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,490.0 | 10,980.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 240.5 | 195.5 | 1.23× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,340.0 | 2,700.0 | 1.24× faster |
| Arguments: astype copy | 512 × 3, float64 | 155.0 | 125.0 | 1.24× faster |
| integer greater | 1,024 elements, int64 | 814.3 | 655.6 | 1.24× faster |
| integer less equal | 1,024 elements, int64 | 817.7 | 656.6 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| integer greater equal | 1,024 elements, int64 | 824.5 | 655.4 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,555.0 | 10,770.0 | 1.26× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,600.0 | 13,900.0 | 1.27× faster |
| sin | 1,024 elements | 4,335.9 | 3,411.5 | 1.27× faster |
| Output reuse: signbit | 512 × 3, float64 | 650.0 | 510.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 7,400.0 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,000.0 | 14,000.0 | 1.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,350.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 173.5 | 134.5 | 1.29× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,880.0 | 2,230.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,600.0 | 12,800.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 4,000.0 | 1.30× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,550.0 | 13,500.0 | 1.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,300.0 | 1.30× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,250.0 | 4,770.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,200.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,500.0 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 13,000.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.0 | 3,300.0 | 1.32× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 840.0 | 1.32× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,965.0 | 3,000.0 | 1.32× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,670.0 | 1,260.0 | 1.33× faster |
| Output reuse: trunc | 512 × 3, float64 | 840.0 | 630.0 | 1.33× faster |
| bitwise invert | 1,024 elements | 1,027.6 | 770.0 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 12,050.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,950.0 | 7,400.0 | 1.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 2,900.0 | 1.34× faster |
| Output reuse: exp | 512 × 3, float64 | 9,010.0 | 6,660.0 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 790.0 | 580.0 | 1.36× faster |
| bitwise not | 1,024 elements | 1,062.7 | 776.6 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 7,000.0 | 1.37× faster |
| fmin | 1,024 elements | 856.5 | 623.5 | 1.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 856.2 | 623.0 | 1.37× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,250.0 | 12,500.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 6,950.0 | 1.38× faster |
| invert | 1,024 elements | 1,068.5 | 771.4 | 1.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,700.0 | 13,500.0 | 1.39× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,200.0 | 12,400.0 | 1.39× faster |
| integer operator.greater | 1,024 elements, int64 | 865.7 | 619.7 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| logical not | 1,024 elements | 1,223.6 | 871.4 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,000.0 | 6,400.0 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,400.0 | 4,550.0 | 1.41× faster |
| fmax | 1,024 elements | 860.0 | 609.5 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,350.0 | 13,000.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,200.0 | 5,100.0 | 1.41× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 410.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,600.0 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,435.0 | 4,540.0 | 1.42× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,355.0 | 17,885.0 | 1.42× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,350.0 | 15,750.0 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 810.0 | 570.0 | 1.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,550.0 | 3,200.0 | 1.42× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,575.0 | 1,105.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 3,000.0 | 2,100.0 | 1.43× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 4,400.0 | 1.43× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,260.0 | 880.0 | 1.43× faster |
| true divide | 1,024 elements | 992.7 | 693.2 | 1.43× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.0 | 370.0 | 1.43× faster |
| Array method: reshape | 1,024 elements | 217.0 | 150.8 | 1.44× faster |
| maximum | 1,024 elements | 885.3 | 613.7 | 1.44× faster |
| ceil | 1,024 elements | 746.4 | 517.4 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,800.0 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,280.0 | 4,340.0 | 1.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,100.0 | 12,500.0 | 1.45× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 400.0 | 1.45× faster |
| integer operator.less equal | 1,024 elements, int64 | 966.2 | 666.1 | 1.45× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,443.3 | 2,367.6 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 350.0 | 1.46× faster |
| integer operator.invert | 1,024 elements, int64 | 1,063.8 | 729.3 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,500.0 | 6,500.0 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,600.0 | 15,400.0 | 1.47× faster |
| float64 | scalar 3 | 123.5 | 84.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| divide | 1,024 elements | 1,039.0 | 704.0 | 1.48× faster |
| float64 | scalar 1,024 | 124.0 | 84.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,600.0 | 1,080.0 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 415.0 | 280.0 | 1.48× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 350.0 | 1.49× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 370.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 3,600.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| fromiter | 1,024 elements | 17,521.0 | 11,651.0 | 1.50× faster |
| power | 3 elements | 475.2 | 315.7 | 1.51× faster |
| add | 3 elements | 421.3 | 279.8 | 1.51× faster |
| pow | 3 elements | 472.1 | 313.0 | 1.51× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,600.0 | 15,600.0 | 1.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,650.0 | 18,930.0 | 1.51× faster |
| multiply | 3 elements | 426.5 | 281.8 | 1.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,680.0 | 1,110.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,500.0 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.0 | 700.0 | 1.51× faster |
| iterable | 1,024 elements | 142.5 | 93.5 | 1.52× faster |
| operator.floordiv | 1,024 elements | 8,130.2 | 5,327.2 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,600.0 | 1,700.0 | 1.53× faster |
| iterable | 3 elements | 141.5 | 92.5 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 3,100.0 | 1.53× faster |
| integer floor divide | 1,024 elements, int64 | 8,010.4 | 5,227.2 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 2,800.0 | 1.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,800.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 6,100.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 3,400.0 | 1.54× faster |
| Output reuse: exp | 8 × 3, float64 | 495.0 | 320.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 1,550.0 | 1.55× faster |
| Arguments: fromiter count | 512 Python integers | 8,710.0 | 5,625.0 | 1.55× faster |
| Output reuse: round | 512 × 3, float64 | 1,550.0 | 1,000.0 | 1.55× faster |
| trunc | 1,024 elements | 765.5 | 492.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,350.0 | 6,000.0 | 1.56× faster |
| sqrt | 1,024 elements | 1,169.8 | 749.1 | 1.56× faster |
| Output reuse: divide | 512 × 3, float64 | 1,440.0 | 920.0 | 1.57× faster |
| Array method: ravel | 1,024 elements | 148.1 | 94.6 | 1.57× faster |
| mod | 3 elements | 495.8 | 316.3 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,550.0 | 2,900.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,445.0 | 920.0 | 1.57× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,215.0 | 1,410.0 | 1.57× faster |
| Array method: ravel | 3 elements | 148.3 | 94.4 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,300.0 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,185.0 | 3,920.0 | 1.58× faster |
| sqrt out | 512 elements | 790.0 | 500.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,600.0 | 1.58× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 480.0 | 1.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,745.0 | 2,360.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 3,400.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,400.0 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| subtract | 3 elements | 429.9 | 268.7 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 630.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 3,300.0 | 1.61× faster |
| Array method: reshape | 3 elements | 215.7 | 134.1 | 1.61× faster |
| atleast 1d | 1,024 elements | 300.5 | 186.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| atleast 1d | 3 elements | 301.5 | 186.0 | 1.62× faster |
| Output reuse: clip | 512 × 3, float64 | 2,700.0 | 1,665.0 | 1.62× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,720.0 | 1,060.0 | 1.62× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,630.0 | 1,620.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,000.0 | 1.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 750.0 | 1.63× faster |
| arange | 1,024 elements | 792.7 | 486.1 | 1.63× faster |
| round.decimals | 1,024 elements | 4,008.0 | 2,456.5 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,450.0 | 1.63× faster |
| around.decimals | 1,024 elements | 3,973.5 | 2,432.5 | 1.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,800.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 805.0 | 490.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 3,200.0 | 1.66× faster |
| Array method: prod | 1,024 elements | 1,863.0 | 1,120.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| integer maximum | 1,024 elements, int64 | 859.8 | 515.2 | 1.67× faster |
| rint | 1,024 elements | 746.0 | 445.5 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,000.0 | 13,700.0 | 1.68× faster |
| minimum | 1,024 elements | 1,080.9 | 643.8 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| floor | 1,024 elements | 740.1 | 439.9 | 1.68× faster |
| logical xor | 1,024 elements | 2,158.3 | 1,282.3 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,450.0 | 13,900.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,050.0 | 2,400.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,900.0 | 14,750.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,900.0 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 710.0 | 420.0 | 1.69× faster |
| flip | 3 elements | 472.5 | 279.0 | 1.69× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 730.0 | 430.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.0 | 3,150.0 | 1.70× faster |
| flip | 1,024 elements | 472.5 | 278.0 | 1.70× faster |
| frombuffer.writable | 3 elements | 262.0 | 154.0 | 1.70× faster |
| frombuffer.writable | 1,024 elements | 262.0 | 154.0 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,400.0 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 480.0 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,800.0 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,718.1 | 3,914.8 | 1.72× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 908.0 | 528.2 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,250.0 | 1.72× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,920.0 | 2,855.0 | 1.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,350.0 | 3,100.0 | 1.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,350.0 | 13,400.0 | 1.74× faster |
| nvarray | 3 elements | 191.0 | 109.5 | 1.74× faster |
| remainder | 3 elements | 473.8 | 271.6 | 1.74× faster |
| bitwise and | 1,024 elements | 1,162.6 | 666.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 440.0 | 1.75× faster |
| Output reuse: isinf | 512 × 3, float64 | 700.0 | 400.0 | 1.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,650.0 | 7,225.0 | 1.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,435.0 | 15,075.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 930.0 | 530.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,029.0 | 2,294.5 | 1.76× faster |
| ndim | 1,024 elements | 211.0 | 120.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| linalg.norm | 1,024 elements | 1,518.4 | 862.3 | 1.76× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,450.0 | 14,990.0 | 1.76× faster |
| ndim | 3 elements | 210.0 | 119.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,650.0 | 3,200.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,950.0 | 2,800.0 | 1.77× faster |
| frombuffer | 3 elements | 271.5 | 153.5 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| bitwise xor | 1,024 elements | 1,182.6 | 667.8 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,850.0 | 12,900.0 | 1.77× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 780.0 | 440.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| logical or | 1,024 elements | 1,596.5 | 898.8 | 1.78× faster |
| squeeze | 1 × 3 | 369.5 | 208.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| frombuffer | 1,024 elements | 274.5 | 154.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 410.0 | 230.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,750.0 | 13,300.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,600.0 | 13,200.0 | 1.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| zeros | 3 elements | 186.9 | 104.4 | 1.79× faster |
| copysign | 3 elements | 401.0 | 223.5 | 1.79× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 390.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 4,400.0 | 1.80× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,210.0 | 1,230.0 | 1.80× faster |
| true divide | 3 elements | 417.0 | 231.8 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,100.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,600.0 | 5,300.0 | 1.81× faster |
| trunc | 3 elements | 414.0 | 228.5 | 1.81× faster |
| empty | 3 elements | 188.2 | 103.8 | 1.81× faster |
| divide | 3 elements | 411.4 | 226.9 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.0 | 1,900.0 | 1.82× faster |
| add | 1,024 elements | 812.6 | 447.5 | 1.82× faster |
| fabs | 3 elements | 406.0 | 223.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,315.0 | 14,975.0 | 1.82× faster |
| zeros | 1,024 elements | 327.6 | 179.5 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,500.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,400.0 | 1.83× faster |
| Output reuse: tan | 8 × 3, float64 | 495.0 | 270.0 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 476.6 | 259.8 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 4,300.0 | 1.84× faster |
| integer true divide | 1,024 elements, int64 | 2,645.3 | 1,438.9 | 1.84× faster |
| integer abs | 1,024 elements, int64 | 1,031.6 | 560.3 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| negative | 1,024 elements | 723.1 | 392.2 | 1.84× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,211.6 | 656.3 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,300.0 | 1.85× faster |
| 3D vector addition | pre-existing rows | 470.7 | 254.4 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 2,636.3 | 1,423.7 | 1.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,750.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,100.0 | 12,400.0 | 1.86× faster |
| Output reuse: take | 8 × 3, float64 | 1,770.0 | 950.0 | 1.86× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| unique | 1,024 elements | 13,760.0 | 7,376.3 | 1.87× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,923.0 | 1,566.9 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,100.0 | 10,750.0 | 1.87× faster |
| 2D vector component-wise multiplication | pre-existing rows | 475.3 | 254.1 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,600.0 | 10,450.0 | 1.88× faster |
| fmin | 3 elements | 446.5 | 238.0 | 1.88× faster |
| operator.xor | 1,024 elements | 1,228.0 | 654.4 | 1.88× faster |
| sign | 1,024 elements | 1,570.8 | 836.7 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,720.0 | 6,775.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,200.0 | 3,300.0 | 1.88× faster |
| Output reuse: stack | 512 × 3, float64 | 7,290.0 | 3,880.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,600.0 | 5,100.0 | 1.88× faster |
| fromiter | 3 elements | 636.5 | 338.0 | 1.88× faster |
| empty like | 3 elements | 331.5 | 176.0 | 1.88× faster |
| size | 3 elements | 260.0 | 138.0 | 1.88× faster |
| size | 1,024 elements | 260.5 | 138.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 5,100.0 | 2,700.0 | 1.89× faster |
| nvarray | 1,024 elements | 342.5 | 181.2 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 11,900.0 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 370.0 | 1.89× faster |
| var | 1,024 elements | 11,608.0 | 6,127.5 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| floor divide | 3 elements | 478.9 | 252.3 | 1.90× faster |
| 2D vector addition | pre-existing rows | 470.0 | 247.6 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| integer absolute | 1,024 elements, int64 | 1,066.8 | 561.4 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 3,640.8 | 1,910.7 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,200.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,500.0 | 11,800.0 | 1.91× faster |
| fmax | 3 elements | 432.0 | 226.5 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,450.0 | 760.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| absolute | 1,024 elements | 732.0 | 383.2 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,850.0 | 10,900.0 | 1.91× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 925.0 | 1.91× faster |
| var | 3 elements | 9,179.0 | 4,792.5 | 1.92× faster |
| subtract | 1,024 elements | 863.7 | 450.9 | 1.92× faster |
| Array method: min | 1,024 elements | 919.9 | 480.2 | 1.92× faster |
| interp.periodic | 1,024 elements | 48,677.0 | 25,407.5 | 1.92× faster |
| in-place power | 1,024 elements | 1,150.0 | 600.0 | 1.92× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,870.0 | 2,540.0 | 1.92× faster |
| Output reuse: sin | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| square | 3 elements | 412.0 | 214.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,100.0 | 12,000.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,850.0 | 2,000.0 | 1.93× faster |
| abs | 1,024 elements | 738.2 | 383.2 | 1.93× faster |
| not equal | 1,024 elements | 714.6 | 370.2 | 1.93× faster |
| Arguments: take clip | 8 × 3, float64 | 1,160.0 | 600.0 | 1.93× faster |
| 3D vector subtraction | pre-existing rows | 492.0 | 253.6 | 1.94× faster |
| Output reuse: add | 512 × 3, float64 | 1,010.0 | 520.0 | 1.94× faster |
| diagonal | 1 × 3 | 748.5 | 385.0 | 1.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| Array method: max | 1,024 elements | 906.6 | 465.9 | 1.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,150.0 | 590.0 | 1.95× faster |
| normalize | 1,024 elements | 3,166.7 | 1,624.6 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,150.0 | 10,850.0 | 1.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,200.0 | 1.95× faster |
| isscalar | 3 elements | 631.0 | 322.5 | 1.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,065.0 | 14,335.0 | 1.96× faster |
| 2D vector subtraction | pre-existing rows | 492.7 | 251.6 | 1.96× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,700.0 | 4,950.0 | 1.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,950.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 3,700.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 3,700.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,700.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 3,800.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,900.0 | 11,600.0 | 1.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.0 | 2,300.0 | 1.98× faster |
| Output reuse: less equal | 512 × 3, float64 | 910.0 | 460.0 | 1.98× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,800.0 | 14,000.0 | 1.99× faster |
| arcsinh | 3 elements | 450.5 | 226.5 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 11,400.0 | 1.99× faster |
| isscalar | 1,024 elements | 616.5 | 309.5 | 1.99× faster |
| concatenate | 3 elements | 823.5 | 412.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 3,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,800.0 | 11,900.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| sin out | 8 elements | 420.0 | 210.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 250.0 | 2.00× faster |
| array | 3 elements | 374.6 | 186.9 | 2.00× faster |
| multiply | 1,024 elements | 895.5 | 444.5 | 2.01× faster |
| arcsin | 3 elements | 417.0 | 206.5 | 2.02× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,030.0 | 510.0 | 2.02× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,107.5 | 547.1 | 2.02× faster |
| remainder | 1,024 elements | 14,574.0 | 7,194.1 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 11,200.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 3,400.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 3,400.0 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,700.0 | 2.03× faster |
| less equal | 1,024 elements | 739.4 | 363.4 | 2.03× faster |
| atleast 2d | 3 elements | 556.5 | 273.5 | 2.03× faster |
| atleast 2d | 1,024 elements | 558.0 | 274.0 | 2.04× faster |
| fmin.different | 3 elements | 399.5 | 196.0 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,750.0 | 3,300.0 | 2.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: rint | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 3,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 900.0 | 2.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 740.0 | 360.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,650.0 | 800.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 6,300.0 | 2.06× faster |
| rint | 3 elements | 394.5 | 191.0 | 2.07× faster |
| log1p | 3 elements | 406.0 | 196.5 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,250.0 | 12,700.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,325.0 | 2,575.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,450.0 | 700.0 | 2.07× faster |
| isnan | 1,024 elements | 861.0 | 415.5 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 7,050.0 | 3,400.0 | 2.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,480.0 | 2,640.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,950.0 | 1,900.0 | 2.08× faster |
| empty | 1,024 elements | 237.5 | 114.2 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,735.0 | 10,890.0 | 2.09× faster |
| expm1 | 3 elements | 425.0 | 203.5 | 2.09× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,716.4 | 4,173.1 | 2.09× faster |
| logical xor | 3 elements | 426.2 | 204.0 | 2.09× faster |
| integer mod | 1,024 elements, int64 | 8,139.9 | 3,894.7 | 2.09× faster |
| rad2deg | 3 elements | 379.8 | 181.4 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,900.0 | 13,800.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 5,679.9 | 2,712.1 | 2.09× faster |
| integer remainder | 1,024 elements, int64 | 8,186.7 | 3,907.4 | 2.10× faster |
| logical or | 3 elements | 426.6 | 203.4 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,300.0 | 9,200.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 450.4 | 214.6 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,060.0 | 1,450.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,600.0 | 2.12× faster |
| exp | 3 elements | 431.0 | 203.5 | 2.12× faster |
| log | 3 elements | 417.5 | 197.0 | 2.12× faster |
| log2 | 3 elements | 433.5 | 204.5 | 2.12× faster |
| degrees | 3 elements | 384.3 | 181.2 | 2.12× faster |
| sinh | 3 elements | 461.5 | 217.5 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| bitwise or | 1,024 elements | 1,165.3 | 548.0 | 2.13× faster |
| equal | 1,024 elements | 725.3 | 340.9 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 490.0 | 230.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,800.0 | 8,350.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.0 | 2.14× faster |
| less | 1,024 elements | 724.9 | 339.2 | 2.14× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 360.0 | 2.14× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 430.0 | 2.14× faster |
| arctan | 3 elements | 412.0 | 192.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,480.0 | 690.0 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,500.0 | 9,050.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,700.0 | 4,500.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,200.0 | 2.16× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer multiply | 1,024 elements, int64 | 1,116.1 | 516.2 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,850.0 | 2.16× faster |
| Output reuse: concatenate | 8 × 3, float64 | 930.0 | 430.0 | 2.16× faster |
| log10 | 3 elements | 424.0 | 196.0 | 2.16× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,450.0 | 670.0 | 2.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| fmin.different | 1,024 elements | 1,222.5 | 562.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,900.0 | 4,550.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| prod | 1,024 elements | 2,586.5 | 1,186.5 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 2,500.0 | 2.18× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 220.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 6,350.0 | 2,900.0 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 8,800.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 3,100.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,150.0 | 2,800.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| greater equal | 1,024 elements | 747.5 | 339.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 430.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,450.0 | 8,350.0 | 2.21× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 950.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,450.0 | 9,250.0 | 2.21× faster |
| greater | 1,024 elements | 747.4 | 338.0 | 2.21× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,460.0 | 660.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,800.0 | 2.21× faster |
| in-place mod | 1,024 elements | 8,200.0 | 3,700.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,200.0 | 2.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 730.0 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 437.3 | 196.9 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,400.0 | 630.0 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| deg2rad | 3 elements | 391.2 | 175.8 | 2.23× faster |
| radians | 3 elements | 388.8 | 174.6 | 2.23× faster |
| matmul | 1,024 elements | 1,078.8 | 484.2 | 2.23× faster |
| around.decimals | 3 elements | 2,464.5 | 1,105.5 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,360.0 | 610.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,650.0 | 11,950.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,200.0 | 8,600.0 | 2.23× faster |
| concatenate | 1,024 elements | 1,409.5 | 631.0 | 2.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| isinf | 3 elements | 406.0 | 181.5 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| diagonal | 32 × 32 | 753.5 | 336.5 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,500.0 | 2.24× faster |
| arctan2 | 3 elements | 454.9 | 202.7 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,000.0 | 4,450.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 405.0 | 180.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,500.0 | 12,200.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,500.0 | 12,200.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 3,500.0 | 2.26× faster |
| Array method: copy | 3 elements | 285.5 | 126.4 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,700.0 | 11,800.0 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,250.0 | 8,500.0 | 2.26× faster |
| bincount | 3 elements | 470.0 | 207.5 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,750.0 | 11,800.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| square | 1,024 elements | 778.5 | 341.5 | 2.28× faster |
| empty like | 1,024 elements | 383.0 | 168.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 2,850.0 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| Array method: flatten | 3 elements | 293.5 | 128.3 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| argmax | 1,024 elements | 1,277.5 | 557.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| dot | 1,024 elements | 846.8 | 368.5 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,565.0 | 680.0 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,650.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,300.0 | 11,400.0 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,900.0 | 11,650.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| signbit | 1,024 elements | 926.5 | 400.5 | 2.31× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,355.0 | 13,545.0 | 2.31× faster |
| bitwise xor | 3 elements | 416.0 | 179.5 | 2.32× faster |
| bitwise and | 3 elements | 409.9 | 176.8 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,800.0 | 2.32× faster |
| left shift | 3 elements | 421.3 | 181.3 | 2.32× faster |
| signbit | 3 elements | 412.5 | 177.5 | 2.32× faster |
| integer power | 3 elements, int64 | 413.8 | 177.9 | 2.33× faster |
| isfinite | 1,024 elements | 959.5 | 412.5 | 2.33× faster |
| integer power | 1,024 elements, int64 | 2,160.9 | 928.9 | 2.33× faster |
| integer pow | 3 elements, int64 | 415.3 | 178.3 | 2.33× faster |
| integer not equal | 3 elements, int64 | 429.1 | 184.1 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| where(condition): 1d | 512 elements | 1,960.0 | 840.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| integer pow | 1,024 elements, int64 | 2,163.9 | 927.3 | 2.33× faster |
| integer remainder | 3 elements, int64 | 430.9 | 184.5 | 2.34× faster |
| Array method: astype | 1,024 elements | 1,033.9 | 442.3 | 2.34× faster |
| isnan | 3 elements | 393.0 | 168.0 | 2.34× faster |
| integer mod | 3 elements, int64 | 432.2 | 184.5 | 2.34× faster |
| nanmax | 1,024 elements, finite/NaN | 3,100.5 | 1,322.5 | 2.34× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 260.0 | 2.35× faster |
| nanmin | 1,024 elements, finite/NaN | 3,157.0 | 1,345.5 | 2.35× faster |
| isfinite | 3 elements | 419.0 | 178.5 | 2.35× faster |
| round.decimals | 3 elements | 2,491.0 | 1,060.5 | 2.35× faster |
| right shift | 3 elements | 417.2 | 177.6 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| cumprod | 1,024 elements | 5,127.1 | 2,172.8 | 2.36× faster |
| integer add | 3 elements, int64 | 412.7 | 174.4 | 2.37× faster |
| 3D vector component-wise division | pre-existing rows | 478.7 | 202.2 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| where(condition): 2d | 512 × 2 | 6,490.0 | 2,735.0 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 320.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,300.0 | 2,650.0 | 2.38× faster |
| integer greater | 3 elements, int64 | 420.5 | 176.8 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,100.0 | 2.38× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,270.6 | 533.2 | 2.38× faster |
| Output reuse: equal | 512 × 3, float64 | 930.0 | 390.0 | 2.38× faster |
| Output reuse: not equal | 512 × 3, float64 | 930.0 | 390.0 | 2.38× faster |
| Output reuse: less | 512 × 3, float64 | 930.0 | 390.0 | 2.38× faster |
| bitwise or | 3 elements | 428.6 | 179.6 | 2.39× faster |
| minimum | 3 elements | 440.1 | 184.4 | 2.39× faster |
| floor | 3 elements | 389.3 | 163.1 | 2.39× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,480.0 | 620.0 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer equal | 3 elements, int64 | 417.2 | 174.3 | 2.39× faster |
| integer less equal | 3 elements, int64 | 417.0 | 173.8 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| integer less | 3 elements, int64 | 417.5 | 173.8 | 2.40× faster |
| integer operator.power | 1,024 elements, int64 | 2,256.3 | 939.0 | 2.40× faster |
| greater equal | 3 elements | 435.0 | 180.4 | 2.41× faster |
| less equal | 3 elements | 437.2 | 181.3 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,800.0 | 2.42× faster |
| not equal | 3 elements | 426.1 | 176.2 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,300.0 | 2,600.0 | 2.42× faster |
| hypot | 3 elements | 417.7 | 172.3 | 2.42× faster |
| equal | 3 elements | 439.8 | 181.4 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| maximum | 3 elements | 443.8 | 182.7 | 2.43× faster |
| logical and | 3 elements | 427.1 | 175.7 | 2.43× faster |
| sign | 3 elements | 389.9 | 160.2 | 2.43× faster |
| greater | 3 elements | 440.2 | 180.8 | 2.43× faster |
| integer multiply | 3 elements, int64 | 419.4 | 172.1 | 2.44× faster |
| column stack | 1,024 elements | 3,506.0 | 1,436.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| integer greater equal | 3 elements, int64 | 428.4 | 175.1 | 2.45× faster |
| Output reuse: amax | 512 × 3, float64 | 15,735.0 | 6,410.0 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 382.0 | 155.5 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 640.0 | 260.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| ceil | 3 elements | 402.9 | 163.1 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,200.0 | 2,500.0 | 2.48× faster |
| integer subtract | 3 elements, int64 | 424.2 | 170.9 | 2.48× faster |
| integer equal | 1,024 elements, int64 | 772.7 | 310.8 | 2.49× faster |
| operator.matmul | 1,024 elements | 1,032.5 | 414.0 | 2.49× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 59,150.0 | 23,700.0 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 491.7 | 196.8 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| less | 3 elements | 458.7 | 182.1 | 2.52× faster |
| integer negative | 1,024 elements, int64 | 709.9 | 281.3 | 2.52× faster |
| arange | 3 elements | 454.9 | 179.9 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,900.0 | 5,100.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| inner | 1,024 elements | 995.5 | 393.5 | 2.53× faster |
| copy | 3 elements | 558.5 | 220.0 | 2.54× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 60,300.0 | 23,700.0 | 2.54× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 7,100.0 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| transpose | 1 × 3 | 398.0 | 155.5 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| Array method: astype | 3 elements | 394.3 | 153.9 | 2.56× faster |
| transpose | 16 × 64 | 400.5 | 156.0 | 2.57× faster |
| Output reuse: amin | 512 × 3, float64 | 15,970.0 | 6,220.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,250.0 | 10,600.0 | 2.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,440.0 | 560.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,400.0 | 10,250.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,700.0 | 2,600.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,700.0 | 2,600.0 | 2.58× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,900.0 | 2.58× faster |
| in-place bitwise xor | 1,024 elements | 1,550.0 | 600.0 | 2.58× faster |
| nonzero | 3 elements | 533.5 | 206.5 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,500.0 | 10,200.0 | 2.60× faster |
| indices | 32 × 32 | 3,743.5 | 1,440.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,170.0 | 450.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,950.0 | 1,900.0 | 2.61× faster |
| result type | 1,024 elements | 212.3 | 81.3 | 2.61× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,520.0 | 1,730.0 | 2.61× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,815.0 | 1,460.0 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 650.0 | 2.62× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 2,100.0 | 2.62× faster |
| shape | 3 elements | 233.5 | 89.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,500.0 | 10,100.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 400.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,050.0 | 2.63× faster |
| shape | 1,024 elements | 234.5 | 89.0 | 2.63× faster |
| operator.floordiv | 3 elements | 490.9 | 186.2 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,200.0 | 10,300.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,550.0 | 2,100.0 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 428.5 | 162.0 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,850.0 | 2.65× faster |
| interp.unordered | 1,024 elements | 37,565.0 | 14,181.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,000.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,500.0 | 6,600.0 | 2.65× faster |
| count nonzero | 3 elements | 308.0 | 116.0 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,050.0 | 1,900.0 | 2.66× faster |
| squared length | 1,024 elements | 935.8 | 352.0 | 2.66× faster |
| integer not equal | 1,024 elements, int64 | 825.3 | 310.1 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,050.0 | 7,150.0 | 2.66× faster |
| result type | 3 elements | 221.7 | 83.2 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 450.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,650.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| arccos | 3 elements | 403.8 | 151.1 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,750.0 | 10,000.0 | 2.68× faster |
| bitwise not | 3 elements | 379.5 | 141.7 | 2.68× faster |
| squared distance | 1,024 elements | 1,968.4 | 734.8 | 2.68× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,300.0 | 9,800.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| Arguments: searchsorted right | 512 elements | 1,075.0 | 400.0 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,400.0 | 2,000.0 | 2.70× faster |
| Output reuse: invert | 512 × 3, int64 | 1,190.0 | 440.0 | 2.70× faster |
| invert | 3 elements | 383.3 | 141.7 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| sin | 3 elements | 382.2 | 141.2 | 2.71× faster |
| Array method: copy | 1,024 elements | 542.5 | 200.4 | 2.71× faster |
| tan | 3 elements | 389.6 | 143.8 | 2.71× faster |
| logical not | 3 elements | 387.7 | 142.9 | 2.71× faster |
| in-place bitwise and | 1,024 elements | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: clip | 8 × 3, float64 | 2,010.0 | 740.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,400.0 | 4,900.0 | 2.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,315.0 | 1,210.0 | 2.74× faster |
| cos | 3 elements | 384.8 | 140.4 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 6,600.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| operator.right shift | 3 elements | 454.6 | 165.3 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,450.0 | 9,600.0 | 2.76× faster |
| integer operator.negative | 1,024 elements, int64 | 713.3 | 258.6 | 2.76× faster |
| reshape | 1,024 elements | 750.5 | 272.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 381.1 | 137.8 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 491.4 | 177.6 | 2.77× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 650.0 | 2.77× faster |
| Arguments: interp period | 512 elements | 20,660.0 | 7,450.0 | 2.77× faster |
| operator.divmod | 3 elements | 1,235.5 | 445.4 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| integer negative | 3 elements, int64 | 391.2 | 140.8 | 2.78× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 640.0 | 230.0 | 2.78× faster |
| Output reuse: argmin | 8 × 3, float64 | 990.0 | 355.0 | 2.79× faster |
| bitwise invert | 3 elements | 393.7 | 141.1 | 2.79× faster |
| integer divmod | 3 elements, int64 | 1,164.5 | 417.2 | 2.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| operator.left shift | 3 elements | 476.0 | 170.2 | 2.80× faster |
| Array method: flatten | 1,024 elements | 548.1 | 195.9 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,500.0 | 2.80× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| unravel index | 3 elements | 856.0 | 304.5 | 2.81× faster |
| Output reuse: minimum | 8 × 3, float64 | 675.0 | 240.0 | 2.81× faster |
| integer abs | 3 elements, int64 | 381.1 | 135.4 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| operator.xor | 3 elements | 471.9 | 166.6 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| isinf | 1,024 elements | 968.0 | 341.5 | 2.83× faster |
| integer operator.bitwise and | 3 elements, int64 | 469.6 | 165.3 | 2.84× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 625.0 | 220.0 | 2.84× faster |
| integer absolute | 3 elements, int64 | 381.3 | 134.2 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| positive | 3 elements | 388.7 | 136.6 | 2.85× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,060.0 | 1,075.0 | 2.85× faster |
| integer minimum | 3 elements, int64 | 424.5 | 148.6 | 2.86× faster |
| integer operator.power | 3 elements, int64 | 470.7 | 163.9 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| integer maximum | 3 elements, int64 | 423.6 | 147.1 | 2.88× faster |
| linspace: dtype=float64 | 512 samples | 6,160.0 | 2,130.0 | 2.89× faster |
| Output reuse: positive | 512 × 3, float64 | 955.0 | 330.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 469.7 | 162.1 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 479.5 | 165.3 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,550.0 | 2.90× faster |
| random.rand | 1,024 elements | 7,056.5 | 2,424.0 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| integer operator.multiply | 3 elements, int64 | 463.6 | 159.1 | 2.91× faster |
| integer operator.equal | 1,024 elements, int64 | 820.3 | 281.5 | 2.91× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,020.0 | 350.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 483.1 | 165.6 | 2.92× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,403.7 | 480.2 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 450.0 | 153.9 | 2.92× faster |
| take | 1,024 elements | 4,285.5 | 1,463.5 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 235.0 | 2.94× faster |
| integer operator.not equal | 3 elements, int64 | 451.0 | 153.6 | 2.94× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,000.0 | 340.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,900.0 | 2.95× faster |
| integer operator.not equal | 1,024 elements, int64 | 819.0 | 277.7 | 2.95× faster |
| array equal | 3 elements | 1,414.5 | 479.5 | 2.95× faster |
| integer operator.add | 3 elements, int64 | 459.9 | 155.9 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 2,000.0 | 2.95× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,950.0 | 1,000.0 | 2.95× faster |
| integer subtract | 1,024 elements, int64 | 1,076.0 | 364.7 | 2.95× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,300.0 | 440.0 | 2.95× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,810.0 | 1,280.0 | 2.98× faster |
| Output reuse: less | 8 × 3, float64 | 685.0 | 230.0 | 2.98× faster |
| argmin | 1,024 elements | 1,299.0 | 435.0 | 2.99× faster |
| integer operator.greater equal | 3 elements, int64 | 459.9 | 154.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| abs | 3 elements | 399.5 | 131.9 | 3.03× faster |
| 3D vector absolute value | pre-existing rows | 401.7 | 132.6 | 3.03× faster |
| 2D vector absolute value | pre-existing rows | 401.0 | 132.0 | 3.04× faster |
| sqrt | 3 elements | 377.9 | 124.3 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| absolute | 3 elements | 403.7 | 132.3 | 3.05× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,490.0 | 815.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| frombuffer.offset | 3 elements | 565.5 | 184.5 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,500.0 | 4,400.0 | 3.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 230.0 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,980.0 | 1,280.0 | 3.11× faster |
| reshape | 3 elements | 796.0 | 256.0 | 3.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| unique: return counts | 512 elements | 13,350.0 | 4,285.0 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.0 | 725.0 | 3.13× faster |
| integer operator.subtract | 3 elements, int64 | 489.9 | 156.0 | 3.14× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,105.0 | 4,490.0 | 3.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,600.0 | 2,100.0 | 3.14× faster |
| Array method: prod | 3 elements | 691.5 | 220.0 | 3.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 4,000.0 | 3.15× faster |
| negative | 3 elements | 420.9 | 133.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: index range | 512 × 3, float64 | 29,050.0 | 9,150.0 | 3.17× faster |
| linspace: retstep=True | 512 samples | 5,610.0 | 1,760.0 | 3.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,300.0 | 2,600.0 | 3.19× faster |
| bool | scalar 3 | 255.5 | 80.0 | 3.19× faster |
| Array method: min | 3 elements | 675.3 | 211.1 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| bool | scalar 1,024 | 255.0 | 79.5 | 3.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,350.0 | 3,850.0 | 3.21× faster |
| diag | 3 elements | 1,211.0 | 376.5 | 3.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,300.0 | 3.22× faster |
| integer add | 1,024 elements, int64 | 1,135.8 | 352.4 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| fliplr | 3 elements | 408.5 | 126.0 | 3.24× faster |
| linspace: dtype=bool | 512 samples | 7,350.0 | 2,265.0 | 3.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,900.0 | 5,200.0 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,300.0 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 559.5 | 171.5 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 550.0 | 3.27× faster |
| operator.divmod | 1,024 elements | 9,260.2 | 2,824.2 | 3.28× faster |
| where | 1,024 elements | 2,294.4 | 697.6 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,270.0 | 690.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| integer operator.equal | 3 elements, int64 | 496.7 | 150.7 | 3.30× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,220.0 | 370.0 | 3.30× faster |
| moveaxis | 16 × 64 | 2,373.5 | 719.5 | 3.30× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,500.0 | 5,000.0 | 3.30× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,380.0 | 1,930.0 | 3.31× faster |
| array equal | 1,024 elements | 2,178.5 | 659.0 | 3.31× faster |
| integer divmod | 1,024 elements, int64 | 9,211.0 | 2,786.3 | 3.31× faster |
| 3D vector unary plus | pre-existing rows | 419.0 | 126.5 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D vector unary plus | pre-existing rows | 418.5 | 126.3 | 3.31× faster |
| integer operator.positive | 3 elements, int64 | 401.6 | 121.1 | 3.32× faster |
| Array method: max | 3 elements | 676.5 | 203.8 | 3.32× faster |
| isclose | 1,024 elements | 19,379.5 | 5,831.0 | 3.32× faster |
| moveaxis | 1 × 3 | 2,405.0 | 723.0 | 3.33× faster |
| copy | 1,024 elements | 953.5 | 286.5 | 3.33× faster |
| integer operator.invert | 3 elements, int64 | 408.2 | 122.5 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,500.0 | 3.36× faster |
| linspace: dtype=int64 | 512 samples | 7,900.0 | 2,350.0 | 3.36× faster |
| Output reuse: stack | 8 × 3, float64 | 2,590.0 | 770.0 | 3.36× faster |
| integer operator.negative | 3 elements, int64 | 413.2 | 122.5 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,355.0 | 2,765.0 | 3.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 996.3 | 294.4 | 3.38× faster |
| diff | 3 elements | 2,032.5 | 598.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,750.0 | 3,750.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| count nonzero | 1,024 elements | 1,031.0 | 302.5 | 3.41× faster |
| fliplr | 1,024 elements | 414.5 | 121.5 | 3.41× faster |
| integer operator.add | 1,024 elements, int64 | 1,170.4 | 343.0 | 3.41× faster |
| vstack | 1,024 elements | 3,337.5 | 973.0 | 3.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,370.0 | 690.0 | 3.43× faster |
| distance | 1,024 elements | 2,745.5 | 798.4 | 3.44× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,170.0 | 340.0 | 3.44× faster |
| diag | 32 elements | 1,637.0 | 475.5 | 3.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| Array method: all | 1,024 elements | 2,644.4 | 767.4 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 917.0 | 265.6 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,530.0 | 730.0 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,800.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,920.0 | 840.0 | 3.48× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.0 | 106.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,200.0 | 3,500.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,900.0 | 3.49× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,050.0 | 4,600.0 | 3.49× faster |
| linspace: endpoint=False | 512 samples | 4,990.0 | 1,430.0 | 3.49× faster |
| integer operator.absolute | 3 elements, int64 | 407.1 | 116.5 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 400.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| array equiv | 3 elements | 1,890.0 | 540.0 | 3.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,017.8 | 290.0 | 3.51× faster |
| flatnonzero | 3 elements | 1,064.5 | 303.0 | 3.51× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,425.0 | 690.0 | 3.51× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,250.0 | 640.0 | 3.52× faster |
| 2D vector addition | indexed row, tuple as left operand | 980.9 | 278.7 | 3.52× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,216.2 | 344.9 | 3.53× faster |
| Array method: sum | 1,024 elements | 958.3 | 271.7 | 3.53× faster |
| sort | 3 elements, non-monotonic | 980.0 | 277.5 | 3.53× faster |
| 2D vector addition | indexed row, tuple as right operand | 987.2 | 279.4 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 995.4 | 281.1 | 3.54× faster |
| random.rand | 3 elements | 687.0 | 194.0 | 3.54× faster |
| column stack | 3 elements | 2,220.5 | 627.0 | 3.54× faster |
| random.uniform | 1,024 elements | 9,267.5 | 2,607.5 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,800.0 | 3,600.0 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 450.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 961.4 | 269.8 | 3.56× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,977.0 | 8,950.9 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| clip | 1,024 elements | 2,800.9 | 781.7 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 987.1 | 275.4 | 3.58× faster |
| mod | 1,024 elements | 27,824.0 | 7,756.2 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 998.9 | 278.1 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 3,700.0 | 3.59× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,410.0 | 670.0 | 3.60× faster |
| vstack | 3 elements | 2,374.0 | 659.5 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,032.5 | 285.5 | 3.62× faster |
| Output reuse: prod | 512 × 3, float64 | 6,430.0 | 1,775.0 | 3.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| ptp | 1,024 elements | 2,961.0 | 816.5 | 3.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 7,000.0 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,800.0 | 3.63× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,021.6 | 281.1 | 3.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,029.3 | 282.9 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,750.0 | 3,500.0 | 3.64× faster |
| eye | 32 × 32 | 1,706.5 | 467.5 | 3.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,790.0 | 490.0 | 3.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,024.6 | 279.1 | 3.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,690.0 | 730.0 | 3.68× faster |
| Arguments: index range | 8 × 3, float64 | 2,325.0 | 630.0 | 3.69× faster |
| broadcast arrays | 1,024 elements | 1,327.0 | 359.0 | 3.70× faster |
| broadcast arrays | 3 elements | 1,333.5 | 360.5 | 3.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,850.0 | 500.0 | 3.70× faster |
| Array protocol: iter | 1,024 int64 elements | 32,226.0 | 8,694.0 | 3.71× faster |
| int64 | scalar 3 | 289.5 | 78.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,900.0 | 3,200.0 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,050.0 | 3,500.0 | 3.73× faster |
| int64 | scalar 1,024 | 289.0 | 77.5 | 3.73× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 966.5 | 258.8 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,100.0 | 1,900.0 | 3.74× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,160.0 | 845.0 | 3.74× faster |
| intp | scalar 3 | 290.0 | 77.5 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,039.4 | 277.2 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector negation | pre-existing rows | 432.7 | 115.3 | 3.75× faster |
| intp | scalar 1,024 | 289.0 | 77.0 | 3.75× faster |
| amin | 1,024 elements | 1,587.3 | 422.8 | 3.75× faster |
| outer | 1,024 elements | 17,050.5 | 4,538.0 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 3,800.0 | 3.76× faster |
| trace | 32 × 32 | 1,153.0 | 306.0 | 3.77× faster |
| around | 1,024 elements | 1,710.0 | 453.5 | 3.77× faster |
| Output reuse: sum | 512 × 3, float64 | 7,055.0 | 1,870.0 | 3.77× faster |
| rollaxis | 1 × 3 | 709.0 | 187.5 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| round | 1,024 elements | 1,581.7 | 417.5 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,900.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,450.0 | 1,700.0 | 3.79× faster |
| cumsum | 1,024 elements | 4,045.0 | 1,065.0 | 3.80× faster |
| unique: return index | 512 elements | 16,015.0 | 4,215.0 | 3.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector negation | pre-existing rows | 441.1 | 115.8 | 3.81× faster |
| array equiv | 1,024 elements | 2,612.5 | 685.0 | 3.81× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,670.0 | 700.0 | 3.81× faster |
| rollaxis | 16 × 64 | 713.5 | 187.0 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,010.4 | 264.8 | 3.82× faster |
| Arguments: searchsorted right | 8 elements | 1,070.0 | 280.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| divmod | 3 elements | 1,225.6 | 320.2 | 3.83× faster |
| diff | 1,024 elements | 2,990.0 | 780.5 | 3.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.0 | 1,750.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,100.0 | 1,840.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,350.0 | 3,200.0 | 3.86× faster |
| allclose | 1,024 elements | 21,522.0 | 5,568.0 | 3.87× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,160.0 | 300.0 | 3.87× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,520.0 | 910.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,300.0 | 3.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,300.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,800.0 | 3,800.0 | 3.89× faster |
| Array protocol: iter | 3 int64 elements | 598.7 | 153.5 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,350.0 | 3.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,100.0 | 5,900.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 3,800.0 | 3.92× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.0 | 920.0 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,400.0 | 3.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,785.0 | 2,490.0 | 3.93× faster |
| take | 3 elements | 940.0 | 239.0 | 3.93× faster |
| eye | 2 × 2 | 1,443.5 | 367.0 | 3.93× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| stack | 1,024 elements | 3,222.4 | 817.2 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 756.7 | 191.8 | 3.95× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,400.0 | 3.96× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,595.0 | 3,180.0 | 3.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.0 | 3,150.0 | 3.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,650.0 | 5,700.0 | 3.97× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,070.0 | 520.0 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,950.0 | 3,000.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,000.0 | 3,000.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 650.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,245.0 | 560.0 | 4.01× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,685.0 | 420.0 | 4.01× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,560.0 | 1,635.0 | 4.01× faster |
| Output reuse: take | 512 × 3, float64 | 5,940.0 | 1,480.0 | 4.01× faster |
| positive | 1,024 elements | 836.6 | 207.1 | 4.04× faster |
| trace | 1 × 3 | 1,128.0 | 278.5 | 4.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 795.7 | 196.4 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,400.0 | 3,300.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 764.4 | 187.7 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 798.9 | 195.9 | 4.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 3,600.0 | 4.08× faster |
| Arguments: take clip | 512 × 3, float64 | 5,970.0 | 1,460.0 | 4.09× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,270.0 | 310.0 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 757.2 | 184.7 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,900.0 | 2,900.0 | 4.10× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,730.0 | 420.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,500.0 | 1,090.0 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,550.0 | 4.13× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,735.0 | 420.0 | 4.13× faster |
| ix  | 1,024 elements | 2,140.9 | 518.0 | 4.13× faster |
| 2D vector addition | existing row, tuple as left operand | 765.9 | 185.1 | 4.14× faster |
| identity | 2 × 2 | 1,681.5 | 406.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as right operand | 794.6 | 191.5 | 4.15× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,450.0 | 590.0 | 4.15× faster |
| 2D vector addition | existing row, tuple as right operand | 779.0 | 187.3 | 4.16× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,785.0 | 910.0 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Array method: any | 3 elements | 1,540.0 | 369.5 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| Array protocol: contains | 1,024 int64 elements | 2,245.7 | 537.3 | 4.18× faster |
| ix  | 3 elements | 2,106.3 | 503.6 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| cross | 1,024 × 3 | 26,523.5 | 6,333.2 | 4.19× faster |
| 3D vector addition | existing row, tuple as right operand | 797.4 | 190.4 | 4.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 3,700.0 | 4.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,550.0 | 1,085.0 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 798.3 | 190.2 | 4.20× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 5,000.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,300.0 | 3,400.0 | 4.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,050.0 | 1,200.0 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| amax | 1,024 elements | 1,680.5 | 398.2 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,350.0 | 3,400.0 | 4.22× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,220.0 | 2,180.0 | 4.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,700.0 | 1,110.0 | 4.23× faster |
| 3D vector addition | existing row, tuple as left operand | 797.2 | 187.8 | 4.24× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,360.0 | 320.0 | 4.25× faster |
| expand dims | 3 elements | 1,466.5 | 344.5 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,320.0 | 310.0 | 4.26× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,320.0 | 310.0 | 4.26× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 788.0 | 184.8 | 4.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,250.0 | 1,700.0 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as left operand | 818.2 | 191.5 | 4.27× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 350.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 650.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| identity | 32 × 32 | 2,221.5 | 514.5 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 753.6 | 174.2 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,475.0 | 340.0 | 4.34× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,930.0 | 2,510.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 3,300.0 | 4.36× faster |
| right shift | 1,024 elements | 1,928.6 | 441.0 | 4.37× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 791.6 | 180.6 | 4.38× faster |
| full | 3 elements | 864.5 | 197.0 | 4.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 4,800.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 788.5 | 179.0 | 4.41× faster |
| expand dims | 1,024 elements | 1,500.5 | 340.5 | 4.41× faster |
| full like | 3 elements | 1,129.0 | 256.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,080.0 | 470.0 | 4.43× faster |
| meshgrid | two 32-element vectors | 13,137.5 | 2,967.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,295.0 | 1,420.0 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,500.0 | 5,300.0 | 4.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,500.0 | 5,300.0 | 4.43× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,475.0 | 1,680.0 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 23,600.0 | 5,300.0 | 4.45× faster |
| broadcast to | 1,024 elements | 2,354.5 | 527.5 | 4.46× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,835.0 | 1,750.0 | 4.48× faster |
| determinant | 32 × 32 | 10,561.0 | 2,353.9 | 4.49× faster |
| isneginf | 1,024 elements | 2,648.5 | 589.5 | 4.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 1,600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,400.0 | 3,200.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place left shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place right shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,540.0 | 1,675.0 | 4.50× faster |
| degrees | 1,024 elements | 2,031.1 | 451.1 | 4.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,650.0 | 4,800.0 | 4.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,710.0 | 600.0 | 4.52× faster |
| rad2deg | 1,024 elements | 2,033.3 | 449.8 | 4.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,650.0 | 5,000.0 | 4.53× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,400.0 | 5,600.0 | 4.54× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 650.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,700.0 | 2,130.0 | 4.55× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,790.0 | 1,050.0 | 4.56× faster |
| integer operator.multiply | 1,024 elements, int64 | 2,557.7 | 560.3 | 4.56× faster |
| stack | 3 elements | 2,377.6 | 520.8 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| searchsorted | 1,024 elements | 15,424.0 | 3,350.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,150.0 | 4.61× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 4,600.0 | 4.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 650.0 | 4.62× faster |
| broadcast shapes | 1,024 elements | 1,374.0 | 297.0 | 4.63× faster |
| all | 1,024 elements | 3,426.4 | 740.0 | 4.63× faster |
| integer divide | 3 elements, int64 | 989.1 | 213.2 | 4.64× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,910.0 | 1,700.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,050.0 | 1,300.0 | 4.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,450.0 | 4,600.0 | 4.66× faster |
| interp.unordered | 3 elements | 949.5 | 203.5 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| broadcast shapes | 3 elements | 1,377.0 | 294.5 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 1,400.0 | 4.68× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 962.7 | 205.7 | 4.68× faster |
| Output reuse: std | 512 × 3, float64 | 28,560.0 | 6,100.0 | 4.68× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,100.0 | 4,900.0 | 4.71× faster |
| Output reuse: var | 512 × 3, float64 | 27,810.0 | 5,895.0 | 4.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,800.0 | 4,400.0 | 4.73× faster |
| ravel multi index | 3 elements | 1,201.5 | 254.0 | 4.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 4,500.0 | 4.73× faster |
| integer true divide | 3 elements, int64 | 1,011.7 | 213.6 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| interp | 3 elements | 993.5 | 209.0 | 4.75× faster |
| linalg.det | 32 × 32 | 11,207.0 | 2,354.5 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,355.0 | 4,475.0 | 4.77× faster |
| broadcast to | 3 elements | 2,363.0 | 493.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,000.0 | 1,250.0 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 250.0 | 4.80× faster |
| Output reuse: radians | 512 × 3, float64 | 2,640.0 | 550.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| vecdot | 3 elements | 802.0 | 166.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,240.0 | 670.0 | 4.84× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,115.0 | 6,010.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,800.0 | 4,700.0 | 4.85× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 13,150.0 | 2,700.0 | 4.87× faster |
| repeat | 3 elements | 1,048.0 | 215.0 | 4.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,450.0 | 4,600.0 | 4.88× faster |
| full | 1,024 elements | 1,176.5 | 241.0 | 4.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,200.0 | 4,750.0 | 4.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,450.0 | 4.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,100.0 | 4,700.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,150.0 | 1,250.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| full like | 1,024 elements | 1,504.5 | 303.5 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 23,300.0 | 4,700.0 | 4.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,990.0 | 400.0 | 4.97× faster |
| operator.right shift | 1,024 elements | 2,076.5 | 416.2 | 4.99× faster |
| left shift | 1,024 elements | 1,658.9 | 332.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 650.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,000.0 | 2,600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,520.0 | 700.0 | 5.03× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,290.0 | 650.0 | 5.06× faster |
| isposinf | 1,024 elements | 3,139.5 | 620.0 | 5.06× faster |
| matmul | 3 elements | 964.2 | 190.0 | 5.07× faster |
| integer positive | 1,024 elements, int64 | 1,041.5 | 205.2 | 5.08× faster |
| Arguments: var correction | 512 × 3, float64 | 28,390.0 | 5,590.0 | 5.08× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,515.0 | 5,610.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,700.0 | 4,450.0 | 5.10× faster |
| Arguments: std correction | 512 × 3, float64 | 29,085.0 | 5,700.0 | 5.10× faster |
| flatnonzero | 1,024 elements | 5,163.5 | 1,010.0 | 5.11× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| searchsorted | 3 elements | 1,041.5 | 202.0 | 5.16× faster |
| nonzero | 1,024 elements | 4,687.5 | 908.5 | 5.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,440.0 | 5,695.0 | 5.17× faster |
| Array protocol: repr | 1,024 int64 elements | 31,894.0 | 6,169.5 | 5.17× faster |
| Array method: mean | 1,024 elements | 2,643.5 | 509.5 | 5.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 1,300.0 | 5.19× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,290.0 | 630.0 | 5.22× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,395.0 | 5,430.0 | 5.23× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| integer operator.true divide | 3 elements, int64 | 1,042.3 | 197.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,170.0 | 220.0 | 5.32× faster |
| argmax | 3 elements | 1,036.5 | 194.5 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 300.0 | 5.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,420.0 | 640.0 | 5.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,950.0 | 1,300.0 | 5.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,265.0 | 1,355.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| hstack | 1,024 elements | 2,427.0 | 447.0 | 5.43× faster |
| Arguments: unique equal nan | 512 elements | 13,640.0 | 2,510.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 550.0 | 5.45× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,050.0 | 2,200.0 | 5.48× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,705.0 | 3,230.0 | 5.48× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| where | 3 elements | 1,004.4 | 182.1 | 5.52× faster |
| integer operator.positive | 1,024 elements, int64 | 1,051.8 | 188.5 | 5.58× faster |
| Output reuse: mean | 512 × 3, float64 | 10,275.0 | 1,840.0 | 5.58× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,110.0 | 12,900.0 | 5.59× faster |
| argmin | 3 elements | 1,060.0 | 189.5 | 5.59× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 76,265.0 | 13,630.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| array | 1,024 elements | 35,819.0 | 6,382.3 | 5.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 780.0 | 5.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,890.0 | 690.0 | 5.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,910.0 | 515.0 | 5.65× faster |
| repeat | 1,024 elements | 7,131.0 | 1,262.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| random.randint | 1,024 elements | 12,113.5 | 2,132.0 | 5.68× faster |
| array split | 1,024 elements | 6,956.5 | 1,223.0 | 5.69× faster |
| fabs | 1,024 elements | 2,579.0 | 453.0 | 5.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,495.0 | 785.0 | 5.73× faster |
| 2D vector cross product | pre-existing rows | 486.2 | 84.9 | 5.73× faster |
| operator.left shift | 1,024 elements | 1,737.1 | 303.2 | 5.73× faster |
| array split | 3 elements | 6,183.0 | 1,074.5 | 5.75× faster |
| interp | 1,024 elements | 7,649.5 | 1,327.0 | 5.76× faster |
| meshgrid | two 3-element vectors | 12,036.0 | 2,086.5 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,605.0 | 450.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,930.0 | 1,020.0 | 5.81× faster |
| split | 1,024 elements | 7,736.0 | 1,329.0 | 5.82× faster |
| integer operator.matmul | 3 elements, int64 | 939.6 | 160.5 | 5.85× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,685.0 | 970.0 | 5.86× faster |
| argsort | 3 elements, non-monotonic | 1,194.5 | 202.0 | 5.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,410.5 | 3,450.0 | 5.92× faster |
| Output reuse: amin | 8 × 3, float64 | 2,250.0 | 380.0 | 5.92× faster |
| split | 3 elements | 6,820.5 | 1,146.0 | 5.95× faster |
| sum | 1,024 elements | 1,744.3 | 291.9 | 5.98× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 730.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,070.0 | 510.0 | 6.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,080.0 | 510.0 | 6.04× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 200.0 | 6.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,200.0 | 3,000.0 | 6.07× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,335.0 | 3,997.5 | 6.09× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,305.0 | 11,160.0 | 6.12× faster |
| around | 3 elements | 1,093.5 | 178.5 | 6.13× faster |
| Array method: sum | 3 elements | 661.3 | 107.5 | 6.15× faster |
| Output reuse: amax | 8 × 3, float64 | 2,340.0 | 380.0 | 6.16× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,540.0 | 250.0 | 6.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,490.0 | 710.0 | 6.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,400.0 | 1,800.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 600.0 | 6.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,345.0 | 525.0 | 6.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Array method: mean | 3 elements | 2,258.5 | 353.5 | 6.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 70,920.0 | 11,090.0 | 6.39× faster |
| radians | 1,024 elements | 2,043.9 | 319.6 | 6.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| zeros like: dtype=float | 8 elements | 1,240.0 | 190.0 | 6.53× faster |
| zeros like: dtype=int | 8 elements | 1,250.0 | 190.0 | 6.58× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,645.0 | 1,010.0 | 6.58× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,910.0 | 290.0 | 6.59× faster |
| deg2rad | 1,024 elements | 2,029.9 | 306.3 | 6.63× faster |
| Output reuse: prod | 8 × 3, float64 | 1,930.0 | 290.0 | 6.66× faster |
| zeros like: dtype=float | 512 elements | 1,470.0 | 220.0 | 6.68× faster |
| Array method: any | 1,024 elements | 2,450.5 | 366.0 | 6.70× faster |
| argwhere | 1,024 elements | 7,512.5 | 1,121.7 | 6.70× faster |
| zeros like: dtype=int | 512 elements | 1,410.0 | 210.0 | 6.71× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,950.0 | 3,700.0 | 6.74× faster |
| ravel multi index | 1,024 elements | 6,002.0 | 888.5 | 6.76× faster |
| ones | 1,024 elements | 1,269.1 | 187.4 | 6.77× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,375.0 | 350.0 | 6.79× faster |
| nansum | 1,024 elements, finite/NaN | 9,319.0 | 1,372.0 | 6.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,510.0 | 2,870.0 | 6.80× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.0 | 300.0 | 6.80× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,865.0 | 860.0 | 6.82× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 200.0 | 6.85× faster |
| Array method: all | 3 elements | 1,440.9 | 209.3 | 6.88× faster |
| std | 1,024 elements | 11,690.5 | 1,693.0 | 6.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,780.0 | 690.0 | 6.93× faster |
| random.uniform | 3 elements | 1,962.5 | 280.5 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,000.0 | 2,000.0 | 7.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,760.0 | 4,670.0 | 7.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,500.0 | 2,775.0 | 7.03× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,020.0 | 285.0 | 7.09× faster |
| ones like | 3 elements | 1,342.0 | 188.0 | 7.14× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,875.0 | 540.0 | 7.18× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,835.0 | 670.0 | 7.22× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,960.0 | 410.0 | 7.22× faster |
| Arguments: unique options | 512 elements | 32,895.0 | 4,555.0 | 7.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 200.0 | 7.25× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,740.0 | 650.0 | 7.29× faster |
| ones like | 1,024 elements | 1,724.0 | 235.5 | 7.32× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,690.0 | 230.0 | 7.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,930.0 | 260.0 | 7.42× faster |
| inner | 3 elements | 888.0 | 119.5 | 7.43× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,010.0 | 270.0 | 7.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 550.0 | 7.45× faster |
| prod | 3 elements | 1,433.0 | 191.5 | 7.48× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,700.0 | 3,700.0 | 7.49× faster |
| operator.matmul | 3 elements | 1,059.5 | 141.5 | 7.49× faster |
| cumsum | 3 elements | 1,494.0 | 199.5 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,820.0 | 1,040.0 | 7.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.0 | 2,000.0 | 7.60× faster |
| zeros like | 1,024 elements | 1,397.5 | 183.2 | 7.63× faster |
| indices | 2 × 2 | 2,370.5 | 309.0 | 7.67× faster |
| Arguments: interp period | 8 elements | 10,400.0 | 1,350.0 | 7.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,395.0 | 440.0 | 7.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 302,795.0 | 38,920.0 | 7.78× faster |
| round | 3 elements | 1,110.1 | 142.5 | 7.79× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,120.0 | 270.0 | 7.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,840.0 | 610.0 | 7.93× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,690.0 | 590.0 | 7.95× faster |
| ones | 3 elements | 930.3 | 116.3 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 600.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| Output reuse: all | 8 × 3, float64 | 2,170.0 | 270.0 | 8.04× faster |
| clip | 3 elements | 2,035.6 | 252.2 | 8.07× faster |
| mean | 1,024 elements | 3,173.0 | 393.0 | 8.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 600.0 | 8.17× faster |
| Output reuse: any | 8 × 3, float64 | 2,220.0 | 270.0 | 8.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| isneginf | 3 elements | 1,485.5 | 177.5 | 8.37× faster |
| linspace | 1,024 elements | 6,211.0 | 733.2 | 8.47× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,630.0 | 190.0 | 8.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,330.0 | 620.0 | 8.60× faster |
| zeros like | 3 elements | 1,047.0 | 121.7 | 8.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| unique: return index | 8 elements | 5,660.0 | 650.0 | 8.71× faster |
| interp.periodic | 3 elements | 10,183.0 | 1,166.0 | 8.73× faster |
| diagflat | 32 elements | 5,073.5 | 579.0 | 8.76× faster |
| linspace: dtype=int64 | 8 samples | 6,250.0 | 710.0 | 8.80× faster |
| hstack | 3 elements | 1,696.5 | 192.7 | 8.80× faster |
| tile | 1,024 elements | 3,330.0 | 377.5 | 8.82× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,790.0 | 200.0 | 8.95× faster |
| 3D vector dot product | pre-existing rows | 739.8 | 82.4 | 8.98× faster |
| dot | 3 elements | 733.9 | 81.5 | 9.00× faster |
| 2D vector dot product | pre-existing rows | 745.6 | 81.4 | 9.16× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,230.0 | 570.0 | 9.18× faster |
| amin | 3 elements | 1,294.6 | 140.2 | 9.23× faster |
| ptp | 3 elements | 2,398.0 | 258.5 | 9.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| outer | 3 elements | 2,311.5 | 247.5 | 9.34× faster |
| linspace: dtype=float64 | 8 samples | 5,340.0 | 570.0 | 9.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,800.0 | 2,000.0 | 9.40× faster |
| Output reuse: all | 512 × 3, float64 | 9,300.0 | 980.0 | 9.49× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,285.0 | 240.0 | 9.52× faster |
| amax | 3 elements | 1,378.8 | 144.4 | 9.55× faster |
| any | 3 elements | 2,340.5 | 244.5 | 9.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,800.0 | 9.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,740.0 | 180.0 | 9.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 400.0 | 9.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,600.0 | 1,800.0 | 9.78× faster |
| diagflat | 3 elements | 4,477.0 | 456.0 | 9.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,700.0 | 1,900.0 | 9.84× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,280.0 | 530.0 | 9.96× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,000.0 | 200.0 | 10.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,515.0 | 550.0 | 10.03× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,865.0 | 2,060.0 | 10.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,170.0 | 1,970.0 | 10.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,630.0 | 5,560.0 | 10.37× faster |
| cumprod | 3 elements | 1,464.4 | 141.2 | 10.37× faster |
| sum | 3 elements | 1,408.8 | 135.7 | 10.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,210.0 | 1,940.0 | 10.42× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,975.0 | 5,510.0 | 10.52× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,110.0 | 390.0 | 10.54× faster |
| isposinf | 3 elements | 1,823.0 | 170.0 | 10.72× faster |
| linspace: dtype=bool | 8 samples | 5,910.0 | 550.0 | 10.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,260.0 | 5,575.0 | 10.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,680.0 | 5,680.0 | 10.86× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,420.0 | 310.0 | 11.03× faster |
| nansum | 3 elements, finite/NaN | 4,166.0 | 376.5 | 11.07× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,440.0 | 310.0 | 11.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,340.0 | 390.0 | 11.13× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,185.0 | 5,170.0 | 11.25× faster |
| squared length | 3 elements | 802.6 | 71.3 | 11.26× faster |
| 3D vector squared length | pre-existing rows | 808.4 | 71.6 | 11.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,385.0 | 5,160.0 | 11.31× faster |
| mean | 3 elements | 2,587.5 | 227.5 | 11.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,650.0 | 1,200.0 | 11.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,750.0 | 2,250.0 | 11.44× faster |
| unique: axis=0, return counts | 512 × 2 | 220,875.0 | 19,250.0 | 11.47× faster |
| 2D vector squared length | pre-existing rows | 810.6 | 70.6 | 11.48× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,650.0 | 2,400.0 | 11.52× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,840.0 | 5,070.0 | 11.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,665.0 | 5,110.0 | 11.68× faster |
| linspace: endpoint=False | 8 samples | 4,345.0 | 370.0 | 11.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,890.0 | 1,420.0 | 11.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,100.0 | 1,100.0 | 11.91× faster |
| unique: axis=0, return index | 512 × 2 | 239,725.0 | 19,630.0 | 12.21× faster |
| linspace: retstep=True | 8 samples | 5,030.0 | 400.0 | 12.57× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,700.0 | 210.0 | 12.86× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 260,250.0 | 20,205.0 | 12.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| tile | 3 elements | 2,724.0 | 209.5 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 1,000.0 | 13.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,450.0 | 1,000.0 | 13.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 1,100.0 | 13.45× faster |
| unravel index | 1,024 elements | 14,776.5 | 1,093.0 | 13.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 1,100.0 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,750.0 | 1,000.0 | 13.75× faster |
| distance | 3 elements | 2,054.2 | 144.0 | 14.27× faster |
| Output reuse: mean | 8 × 3, float64 | 4,290.0 | 300.0 | 14.30× faster |
| 2D vector distance | pre-existing rows | 2,044.1 | 141.3 | 14.47× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,620.0 | 250.0 | 14.48× faster |
| 3D vector distance | pre-existing rows | 2,098.8 | 143.9 | 14.59× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,775.0 | 190.0 | 14.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 1,000.0 | 14.70× faster |
| linalg.norm | 3 elements | 1,377.5 | 93.7 | 14.70× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,050.0 | 3,940.0 | 14.73× faster |
| all | 3 elements | 2,123.8 | 144.0 | 14.75× faster |
| 3D vector squared distance | pre-existing rows | 1,331.3 | 90.1 | 14.78× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,550.0 | 3,960.0 | 14.79× faster |
| squared distance | 3 elements | 1,339.8 | 89.5 | 14.97× faster |
| roll | 1,024 elements | 7,770.0 | 514.5 | 15.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 850.0 | 15.29× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,950.0 | 3,840.0 | 15.35× faster |
| any | 1,024 elements | 3,770.0 | 245.5 | 15.36× faster |
| argwhere | 3 elements | 2,342.2 | 151.9 | 15.42× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,540.0 | 3,750.0 | 15.61× faster |
| 2D vector length (norm) | pre-existing rows | 1,420.0 | 90.3 | 15.73× faster |
| 3D vector length (norm) | pre-existing rows | 1,441.2 | 91.6 | 15.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,400.0 | 850.0 | 15.76× faster |
| determinant | 3 × 3 | 2,831.0 | 177.4 | 15.96× faster |
| random.seed | seed value | 1,471.0 | 92.0 | 15.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,975.0 | 3,500.0 | 15.99× faster |
| 2D vector squared distance | pre-existing rows | 1,405.6 | 87.8 | 16.01× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,795.0 | 980.0 | 16.12× faster |
| linalg.det | 3 × 3 | 2,854.4 | 176.9 | 16.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 800.0 | 16.25× faster |
| Output reuse: var | 8 × 3, float64 | 10,700.0 | 650.0 | 16.46× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,465.0 | 210.0 | 16.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 300.0 | 16.67× faster |
| Output reuse: std | 8 × 3, float64 | 11,510.0 | 690.0 | 16.68× faster |
| random.randint | 3 elements | 4,886.5 | 292.5 | 16.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 800.0 | 16.88× faster |
| Output reuse: any | 512 × 3, float64 | 9,300.0 | 540.0 | 17.22× faster |
| nanmax | 3 elements, finite/NaN | 2,655.5 | 153.0 | 17.36× faster |
| nanmin | 3 elements, finite/NaN | 2,636.0 | 151.5 | 17.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,200.0 | 800.0 | 17.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,250.0 | 800.0 | 17.81× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,420.0 | 300.0 | 18.07× faster |
| normalize | 3 elements | 2,251.6 | 124.6 | 18.07× faster |
| unique: return counts | 8 elements | 9,900.0 | 540.0 | 18.33× faster |
| roll | 3 elements | 6,958.5 | 378.5 | 18.38× faster |
| 3D vector normalization | pre-existing rows | 2,401.7 | 124.7 | 19.26× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,885.0 | 250.0 | 19.54× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,075.0 | 3,830.0 | 19.60× faster |
| 2D vector normalization | pre-existing rows | 2,434.2 | 122.9 | 19.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,900.0 | 600.0 | 19.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,900.0 | 700.0 | 19.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,950.0 | 700.0 | 19.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,100.0 | 600.0 | 20.17× faster |
| linspace | 3 elements | 4,946.6 | 244.4 | 20.24× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,570.0 | 2,780.0 | 20.35× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 73,975.0 | 3,560.0 | 20.78× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,735.0 | 900.0 | 20.82× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,360.0 | 2,710.0 | 21.17× faster |
| Arguments: unique equal nan | 8 elements | 9,790.0 | 440.0 | 22.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,605.0 | 475.0 | 22.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,400.0 | 600.0 | 22.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,500.0 | 600.0 | 22.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,520.0 | 2,420.0 | 22.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,850.0 | 500.0 | 23.70× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,250.0 | 600.0 | 23.75× faster |
| Arguments: var correction | 8 × 3, float64 | 10,575.0 | 440.0 | 24.03× faster |
| Arguments: unique options | 8 elements | 18,285.0 | 760.0 | 24.06× faster |
| Array protocol: contains | 3 int64 elements | 1,672.6 | 69.2 | 24.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,600.0 | 600.0 | 24.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,350.0 | 500.0 | 24.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,670.0 | 450.0 | 25.93× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,585.0 | 400.0 | 26.46× faster |
| Arguments: std correction | 8 × 3, float64 | 11,415.0 | 420.0 | 27.18× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,685.0 | 405.0 | 28.85× faster |
| unique | 3 elements | 7,600.0 | 258.4 | 29.41× faster |
| std | 3 elements | 9,921.0 | 312.5 | 31.75× faster |
| isclose | 3 elements | 14,704.0 | 420.5 | 34.97× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,470.0 | 900.0 | 46.08× faster |
| unique: axis=0, return index | 8 × 2 | 31,730.0 | 630.0 | 50.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 48,845.0 | 890.0 | 54.88× faster |
| unique: axis=0, return counts | 8 × 2 | 38,595.0 | 630.0 | 61.26× faster |
| allclose | 3 elements | 16,809.0 | 259.0 | 64.90× faster |
| cross | 3 elements | 17,513.5 | 135.9 | 128.87× faster |
| 3D vector cross product | pre-existing rows | 18,113.0 | 135.5 | 133.68× faster |
| Array protocol: repr | 3 int64 elements | 21,176.5 | 103.9 | 203.82× faster |
| coplanar | 4 points | 22,745.0 | 71.0 | 320.35× faster |
| coplanar | 1,024 points | 1,406,207.5 | 2,153.0 | 653.14× faster |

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
