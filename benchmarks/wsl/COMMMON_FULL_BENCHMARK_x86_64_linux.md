# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 16:58 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1916/1997**
Median nvarray vs NumPy: **2.63× faster** · Average nvarray vs NumPy: **4.74× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ceil **NumPy wins** | 1,024 elements | 702.9 | 2,589.2 | 3.68× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 1,000.0 | 2,580.1 | 2.58× slower |
| trunc **NumPy wins** | 1,024 elements | 746.0 | 1,829.5 | 2.45× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 1,000.0 | 2,400.1 | 2.40× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 1,020.0 | 2,440.0 | 2.39× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,715.1 | 4,030.1 | 2.35× slower |
| rint **NumPy wins** | 1,024 elements | 739.5 | 1,702.0 | 2.30× slower |
| minimum **NumPy wins** | 1,024 elements | 857.6 | 1,930.8 | 2.25× slower |
| floor **NumPy wins** | 1,024 elements | 739.4 | 1,638.5 | 2.22× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,705.0 | 3,630.0 | 2.13× slower |
| fmin.different **NumPy wins** | 1,024 elements | 802.5 | 1,506.0 | 1.88× slower |
| fmin **NumPy wins** | 1,024 elements | 819.0 | 1,518.5 | 1.85× slower |
| maximum **NumPy wins** | 1,024 elements | 805.8 | 1,460.9 | 1.81× slower |
| fmax **NumPy wins** | 1,024 elements | 840.5 | 1,499.0 | 1.78× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,700.0 | 2,870.1 | 1.69× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,925.1 | 3,050.1 | 1.58× slower |
| isnan **NumPy wins** | 1,024 elements | 610.5 | 863.5 | 1.41× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 925.0 | 1,305.0 | 1.41× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,475.7 | 3,470.5 | 1.40× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 1,760.0 | 2,380.0 | 1.35× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,800.0 | 23,650.0 | 1.33× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,610.0 | 2,130.1 | 1.32× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 14,555.2 | 18,930.3 | 1.30× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,950.0 | 2,520.0 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,300.0 | 21,001.0 | 1.29× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 15,470.2 | 19,865.3 | 1.28× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 709.5 | 888.7 | 1.25× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,280.1 | 2,830.0 | 1.24× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 2,940.5 | 3,637.7 | 1.24× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 708.2 | 874.7 | 1.24× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,100.5 | 18,400.0 | 1.22× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 715.6 | 868.9 | 1.21× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 720.0 | 873.0 | 1.21× slower |
| mod **NumPy wins** | 3 elements | 488.0 | 589.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,401.0 | 20,950.0 | 1.20× slower |
| vecdot **NumPy wins** | 1,024 elements | 819.5 | 982.5 | 1.20× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,000.0 | 20,300.0 | 1.19× slower |
| right shift **NumPy wins** | 1,024 elements | 858.5 | 1,019.9 | 1.19× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 754.2 | 888.3 | 1.18× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 25,200.0 | 29,400.0 | 1.17× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 886.7 | 1,029.3 | 1.16× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,300.0 | 29,201.0 | 1.15× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,246.6 | 7,205.6 | 1.15× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 763.8 | 873.4 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 25,900.5 | 29,500.0 | 1.14× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 764.1 | 869.9 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,300.0 | 19,601.0 | 1.13× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,775.0 | 2,010.0 | 1.13× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,600.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 26,100.0 | 29,501.0 | 1.13× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 764.9 | 858.9 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,900.0 | 17,850.5 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,601.0 | 17,300.0 | 1.11× slower |
| argmin **NumPy wins** | 1,024 elements | 1,627.5 | 1,801.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,000.0 | 19,800.0 | 1.10× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,076.7 | 1,183.1 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,450.5 | 18,001.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,850.5 | 19,400.0 | 1.09× slower |
| argmax **NumPy wins** | 1,024 elements | 1,619.0 | 1,730.5 | 1.07× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,690.0 | 5,000.1 | 1.07× slower |
| true divide **NumPy wins** | 1,024 elements | 949.8 | 1,012.4 | 1.07× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 14,815.2 | 15,685.2 | 1.06× slower |
| divide **NumPy wins** | 1,024 elements | 1,044.2 | 1,103.6 | 1.06× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 900.1 | 940.1 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 23,201.0 | 24,200.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,900.0 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 20,450.0 | 21,201.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 118.0 | 122.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 123.5 | 1.03× slower |
| Array method: tolist **NumPy wins** | 3 elements | 228.5 | 234.9 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 123.5 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,630.9 | 1,671.1 | 1.02× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,704.2 | 1,744.8 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 117.5 | 119.5 | 1.02× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 915.0 | 930.0 | 1.02× slower |
| log10 **NumPy wins** | 1,024 elements | 8,316.6 | 8,369.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 80.8 | 81.3 | 1.01× slower |
| Array method: max **NumPy wins** | 1,024 elements | 900.0 | 903.7 | 1.00× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 46,000.0 | 46,150.5 | 1.00× slower |
| isfinite **NumPy wins** | 1,024 elements | 672.0 | 673.0 | 1.00× slower |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,900.0 | same speed |
| Array method: min | 1,024 elements | 906.1 | 899.9 | 1.01× faster |
| left shift | 1,024 elements | 741.9 | 735.5 | 1.01× faster |
| isinf | 1,024 elements | 689.5 | 683.5 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 82.4 | 81.3 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 661.3 | 650.9 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 115,624.0 | 113,757.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 283.0 | 275.8 | 1.03× faster |
| arcsinh | 1,024 elements | 18,143.7 | 17,653.2 | 1.03× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,410.2 | 16,930.2 | 1.03× faster |
| sinh | 1,024 elements | 11,469.7 | 11,143.1 | 1.03× faster |
| integer not equal | 1,024 elements, int64 | 679.8 | 657.1 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,800.0 | 23,000.5 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 48,150.5 | 46,301.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,701.0 | 31,401.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 136,778.8 | 131,292.7 | 1.04× faster |
| log1p | 1,024 elements | 6,818.6 | 6,539.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,200.5 | 18,401.0 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 4,600.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,700.0 | 16,000.0 | 1.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.5 | 4,500.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,100.5 | 16,300.0 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,000.0 | 17,100.0 | 1.05× faster |
| remainder | 3 elements | 429.4 | 406.0 | 1.06× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.5 | 1,700.0 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,700.0 | 18,600.0 | 1.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 33,401.0 | 31,500.5 | 1.06× faster |
| exp | 1,024 elements | 5,352.6 | 5,007.1 | 1.07× faster |
| sin out | 512 elements | 3,455.0 | 3,230.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,950.0 | 20,500.0 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,400.0 | 1.07× faster |
| arctan2 | 1,024 elements | 15,461.2 | 14,411.2 | 1.07× faster |
| operator.left shift | 1,024 elements | 801.6 | 746.8 | 1.07× faster |
| integer operator.equal | 1,024 elements, int64 | 695.7 | 647.6 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,300.0 | 1.08× faster |
| power | 1,024 elements | 14,626.2 | 13,600.2 | 1.08× faster |
| arcsin | 1,024 elements | 6,497.6 | 6,030.1 | 1.08× faster |
| arctan | 1,024 elements | 6,396.6 | 5,929.1 | 1.08× faster |
| Output reuse: sin | 512 × 3, float64 | 9,355.1 | 8,670.1 | 1.08× faster |
| less | 1,024 elements | 600.1 | 556.1 | 1.08× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 18,250.5 | 16,900.0 | 1.08× faster |
| power | 3 elements | 441.9 | 409.2 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 17,000.0 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,900.0 | 15,600.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,100.5 | 13,000.0 | 1.08× faster |
| pow | 1,024 elements | 14,706.2 | 13,519.2 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 185.0 | 170.0 | 1.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 16,800.0 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 4,400.0 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,200.0 | 13,900.0 | 1.09× faster |
| arccos | 1,024 elements | 7,228.8 | 6,591.2 | 1.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,000.0 | 16,400.0 | 1.10× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,500.0 | 15,901.0 | 1.10× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,750.0 | 1,590.0 | 1.10× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,550.5 | 12,300.0 | 1.10× faster |
| pow | 3 elements | 443.0 | 401.4 | 1.10× faster |
| random.uniform | 1,024 elements | 8,144.1 | 7,352.6 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 445.2 | 401.6 | 1.11× faster |
| divmod | 1,024 elements | 9,431.9 | 8,492.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,900.0 | 19,700.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 15,100.0 | 1.11× faster |
| expm1 | 1,024 elements | 5,485.1 | 4,929.1 | 1.11× faster |
| less equal | 1,024 elements | 611.5 | 547.6 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 312.0 | 279.0 | 1.12× faster |
| integer operator.not equal | 1,024 elements, int64 | 728.5 | 650.6 | 1.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 3,300.0 | 1.12× faster |
| equal | 1,024 elements | 627.4 | 558.6 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 13,500.0 | 1.13× faster |
| sin | 1,024 elements | 6,523.6 | 5,789.2 | 1.13× faster |
| sign | 1,024 elements | 1,349.5 | 1,196.5 | 1.13× faster |
| Array method: tolist | 1,024 elements | 28,148.4 | 24,927.3 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 111,272.5 | 98,359.3 | 1.13× faster |
| greater | 1,024 elements | 617.5 | 544.8 | 1.13× faster |
| square | 3 elements | 398.0 | 350.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 89,107.7 | 78,331.5 | 1.14× faster |
| Output reuse: power | 512 × 3, float64 | 25,760.3 | 22,605.3 | 1.14× faster |
| interp | 1,024 elements | 6,363.6 | 5,577.1 | 1.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 12,500.0 | 1.14× faster |
| exp | 3 elements | 424.5 | 371.0 | 1.14× faster |
| round.decimals | 1,024 elements | 4,752.1 | 4,149.1 | 1.15× faster |
| log | 1,024 elements | 5,311.6 | 4,632.1 | 1.15× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,765.0 | 4,155.0 | 1.15× faster |
| bincount | 1,024 elements | 1,284.0 | 1,119.5 | 1.15× faster |
| around.decimals | 1,024 elements | 4,657.6 | 4,059.6 | 1.15× faster |
| greater equal | 1,024 elements | 629.9 | 548.3 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 4,700.0 | 1.15× faster |
| Output reuse: sign | 512 × 3, float64 | 2,070.0 | 1,800.1 | 1.15× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,305.1 | 8,950.1 | 1.15× faster |
| not equal | 1,024 elements | 626.9 | 543.0 | 1.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,680.0 | 2,320.0 | 1.16× faster |
| tan | 1,024 elements | 8,634.8 | 7,428.9 | 1.16× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 33,220.5 | 28,555.4 | 1.16× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,790.2 | 8,385.1 | 1.17× faster |
| log2 | 1,024 elements | 5,617.6 | 4,800.1 | 1.17× faster |
| Arguments: tobytes order | 512 × 3, float64 | 985.0 | 840.0 | 1.17× faster |
| trunc | 3 elements | 437.5 | 373.0 | 1.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,975.0 | 5,090.1 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 4,600.0 | 1.17× faster |
| around | 1,024 elements | 1,980.0 | 1,685.0 | 1.18× faster |
| round | 1,024 elements | 1,893.0 | 1,609.2 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,800.5 | 1.18× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,400.5 | 12,201.0 | 1.18× faster |
| Array method: transpose | 3 elements | 334.5 | 282.5 | 1.18× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 4,600.5 | 1.20× faster |
| Output reuse: sinh | 512 × 3, float64 | 19,435.2 | 16,230.2 | 1.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,330.2 | 7,790.1 | 1.20× faster |
| sqrt out | 512 elements | 890.0 | 740.0 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 15,400.0 | 12,800.0 | 1.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,900.0 | 1.21× faster |
| cos | 1,024 elements | 7,204.1 | 5,968.3 | 1.21× faster |
| Output reuse: log10 | 512 × 3, float64 | 14,145.1 | 11,715.1 | 1.21× faster |
| Array method: tobytes | 3 elements | 172.1 | 142.4 | 1.21× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,565.1 | 9,560.2 | 1.21× faster |
| Array method: reshape | 1,024 elements | 268.4 | 220.1 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 4,500.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: arccos | 512 × 3, float64 | 10,675.1 | 8,730.1 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,600.0 | 1.23× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 23,605.3 | 19,165.2 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| logical not | 1,024 elements | 1,218.3 | 985.6 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 242.0 | 195.5 | 1.24× faster |
| floor divide | 1,024 elements | 8,688.9 | 6,982.0 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 8,320.1 | 6,645.1 | 1.25× faster |
| floor divide | 3 elements | 426.7 | 339.0 | 1.26× faster |
| add | 1,024 elements | 734.1 | 581.3 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,390.0 | 1,100.0 | 1.26× faster |
| remainder | 1,024 elements | 8,621.9 | 6,795.0 | 1.27× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| Output reuse: clip | 512 × 3, float64 | 3,790.1 | 2,950.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,705.1 | 6,765.1 | 1.29× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 450.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 1,700.0 | 1.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,510.3 | 15,061.7 | 1.30× faster |
| Output reuse: exp | 512 × 3, float64 | 8,980.1 | 6,920.1 | 1.30× faster |
| Array method: transpose | 1,024 elements | 334.0 | 257.0 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 520.0 | 400.0 | 1.30× faster |
| Output reuse: tan | 512 × 3, float64 | 13,760.2 | 10,520.1 | 1.31× faster |
| subtract | 1,024 elements | 700.2 | 534.4 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 160.0 | 1.31× faster |
| Array method: ravel | 3 elements | 192.4 | 145.5 | 1.32× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 970.0 | 730.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 192.0 | 144.3 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,995.2 | 9,660.1 | 1.35× faster |
| Output reuse: log10 | 8 × 3, float64 | 700.0 | 520.0 | 1.35× faster |
| Array method: flatten | 3 elements | 292.9 | 217.2 | 1.35× faster |
| Output reuse: signbit | 512 × 3, float64 | 810.0 | 600.0 | 1.35× faster |
| mod | 1,024 elements | 9,689.6 | 7,132.5 | 1.36× faster |
| Output reuse: arctan | 8 × 3, float64 | 640.0 | 470.0 | 1.36× faster |
| zeros | 3 elements | 209.3 | 153.0 | 1.37× faster |
| Output reuse: less | 512 × 3, float64 | 1,040.0 | 760.0 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 757.6 | 552.3 | 1.37× faster |
| Output reuse: log1p | 8 × 3, float64 | 660.0 | 480.0 | 1.38× faster |
| Output reuse: expm1 | 8 × 3, float64 | 620.0 | 450.0 | 1.38× faster |
| nvarray | 3 elements | 210.3 | 152.3 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 4,200.0 | 1.38× faster |
| fromiter | 1,024 elements | 21,077.3 | 15,249.7 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 762.6 | 551.5 | 1.38× faster |
| Output reuse: sinh | 8 × 3, float64 | 810.0 | 585.0 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 610.0 | 440.0 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 500.0 | 360.0 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,570.0 | 1,130.0 | 1.39× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,668.8 | 14,854.7 | 1.39× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,710.0 | 1,220.0 | 1.40× faster |
| Output reuse: square | 512 × 3, float64 | 1,010.0 | 720.1 | 1.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 420.0 | 1.40× faster |
| Array method: reshape | 3 elements | 269.6 | 190.7 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 4,100.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| Output reuse: trunc | 8 × 3, float64 | 525.0 | 370.0 | 1.42× faster |
| squeeze | 1 × 3 | 349.5 | 246.0 | 1.42× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,080.0 | 760.0 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| flip | 3 elements | 564.5 | 393.5 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 3,200.0 | 1.44× faster |
| signbit | 1,024 elements | 619.5 | 430.5 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 5,090.1 | 3,530.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,500.0 | 1.44× faster |
| Output reuse: exp | 8 × 3, float64 | 650.0 | 450.0 | 1.44× faster |
| Output reuse: equal | 512 × 3, float64 | 1,070.0 | 740.1 | 1.45× faster |
| empty | 3 elements | 209.1 | 144.6 | 1.45× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,070.1 | 740.0 | 1.45× faster |
| Output reuse: arcsin | 8 × 3, float64 | 680.0 | 470.1 | 1.45× faster |
| Output reuse: greater | 512 × 3, float64 | 1,100.0 | 760.0 | 1.45× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,100.0 | 760.0 | 1.45× faster |
| multiply | 1,024 elements | 976.3 | 671.7 | 1.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 426.3 | 292.8 | 1.46× faster |
| Array method: astype | 1,024 elements | 895.1 | 611.6 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 630.0 | 430.0 | 1.47× faster |
| float64 | scalar 3 | 199.0 | 135.5 | 1.47× faster |
| square | 1,024 elements | 727.5 | 493.5 | 1.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 4,000.0 | 1.48× faster |
| unique | 1,024 elements | 12,463.2 | 8,439.7 | 1.48× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 4,100.0 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,340.0 | 900.0 | 1.49× faster |
| frombuffer.writable | 3 elements | 298.0 | 200.0 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 299.5 | 200.5 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,310.0 | 1,545.1 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 4,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 450.0 | 300.0 | 1.50× faster |
| in-place power | 1,024 elements | 900.0 | 600.0 | 1.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.5 | 1,000.0 | 1.50× faster |
| multiply | 3 elements | 433.7 | 288.3 | 1.50× faster |
| zeros | 1,024 elements | 346.4 | 230.0 | 1.51× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.0 | 730.0 | 1.51× faster |
| float64 | scalar 1,024 | 200.5 | 133.0 | 1.51× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,680.1 | 1,765.1 | 1.52× faster |
| deg2rad | 3 elements | 378.7 | 249.2 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,750.0 | 1.53× faster |
| Arguments: empty like shape | 512 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| Arguments: fromiter count | 512 Python integers | 10,765.2 | 7,035.1 | 1.53× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,125.1 | 7,900.1 | 1.53× faster |
| empty | 1,024 elements | 243.6 | 158.7 | 1.53× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,300.0 | 1.54× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,620.1 | 1,050.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| iterable | 3 elements | 178.5 | 115.5 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 2,650.0 | 1.55× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,100.0 | 710.0 | 1.55× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,490.0 | 960.0 | 1.55× faster |
| where(condition): 1d | 8 elements | 435.0 | 280.0 | 1.55× faster |
| iterable | 1,024 elements | 179.5 | 115.5 | 1.55× faster |
| Output reuse: floor divide | 8 × 3, float64 | 995.0 | 640.0 | 1.55× faster |
| hypot | 1,024 elements | 9,691.3 | 6,205.2 | 1.56× faster |
| divide | 3 elements | 391.3 | 250.4 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,495.2 | 9,900.2 | 1.57× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,900.1 | 2,490.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 828.0 | 527.9 | 1.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,720.0 | 2,985.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| concatenate | 1,024 elements | 1,108.5 | 700.0 | 1.58× faster |
| array | 3 elements | 363.2 | 229.0 | 1.59× faster |
| atleast 1d | 3 elements | 353.5 | 222.5 | 1.59× faster |
| atleast 1d | 1,024 elements | 354.5 | 223.0 | 1.59× faster |
| Array method: prod | 1,024 elements | 1,944.5 | 1,222.5 | 1.59× faster |
| take | 1,024 elements | 2,294.0 | 1,437.5 | 1.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,195.4 | 19,545.2 | 1.60× faster |
| integer operator.multiply | 1,024 elements, int64 | 834.1 | 521.6 | 1.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 6,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 2,810.0 | 1,750.1 | 1.61× faster |
| nvarray | 1,024 elements | 318.0 | 198.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.0 | 5,850.5 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| Array method: copy | 3 elements | 292.5 | 181.1 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,300.0 | 1.62× faster |
| concatenate | 3 elements | 648.0 | 400.5 | 1.62× faster |
| true divide | 3 elements | 393.4 | 243.0 | 1.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 960.0 | 590.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,300.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 4,100.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,100.5 | 12,900.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| random.seed | seed value | 1,731.0 | 1,057.0 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,600.0 | 2,800.0 | 1.64× faster |
| rad2deg | 3 elements | 372.1 | 226.4 | 1.64× faster |
| Output reuse: cos | 512 × 3, float64 | 12,500.1 | 7,600.1 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 4,300.0 | 1.65× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,850.1 | 1,720.0 | 1.66× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,578.1 | 3,365.2 | 1.66× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,340.1 | 7,435.1 | 1.66× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,895.9 | 37,855.5 | 1.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 4,200.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 920.0 | 550.0 | 1.67× faster |
| radians | 3 elements | 371.0 | 221.7 | 1.67× faster |
| add | 3 elements | 400.0 | 238.7 | 1.68× faster |
| degrees | 3 elements | 418.6 | 249.3 | 1.68× faster |
| subtract | 3 elements | 404.8 | 240.5 | 1.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 950.5 | 1.68× faster |
| flip | 1,024 elements | 630.5 | 374.5 | 1.68× faster |
| arcsin | 3 elements | 423.5 | 251.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 1,755.0 | 1,040.0 | 1.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,715.8 | 37,685.5 | 1.69× faster |
| where(condition): 1d | 512 elements | 1,505.1 | 890.0 | 1.69× faster |
| arcsinh | 3 elements | 468.0 | 276.5 | 1.69× faster |
| frombuffer | 1,024 elements | 344.5 | 203.5 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,500.0 | 2,650.0 | 1.70× faster |
| ptp | 1,024 elements | 2,833.0 | 1,667.0 | 1.70× faster |
| frombuffer | 3 elements | 345.0 | 203.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 595.1 | 350.0 | 1.70× faster |
| log10 | 3 elements | 455.5 | 267.0 | 1.71× faster |
| sinh | 3 elements | 466.0 | 273.0 | 1.71× faster |
| Output reuse: sin | 8 × 3, float64 | 650.0 | 380.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,200.0 | 4,200.0 | 1.71× faster |
| logical or | 1,024 elements | 1,616.2 | 941.3 | 1.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.5 | 2,300.0 | 1.72× faster |
| Arguments: fromiter count | 8 Python integers | 920.0 | 535.0 | 1.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 900.0 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.5 | 900.0 | 1.72× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,210.1 | 3,020.1 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,400.0 | 2,550.0 | 1.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,505.0 | 1,450.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,600.0 | 1.73× faster |
| sin out | 8 elements | 450.0 | 260.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,700.0 | 5,600.0 | 1.73× faster |
| fabs | 3 elements | 415.0 | 239.5 | 1.73× faster |
| Output reuse: logical not | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,650.5 | 2,100.0 | 1.74× faster |
| log | 3 elements | 447.0 | 257.0 | 1.74× faster |
| Output reuse: abs | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| Output reuse: invert | 512 × 3, int64 | 870.0 | 500.0 | 1.74× faster |
| var | 1,024 elements | 12,837.7 | 7,370.6 | 1.74× faster |
| copysign | 3 elements | 450.5 | 258.5 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,800.0 | 3,900.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| Arguments: transpose axes | 512 × 3, float64 | 665.0 | 380.0 | 1.75× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,400.1 | 1,940.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 860.0 | 490.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 2,500.0 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 340.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 2,600.0 | 1.77× faster |
| logical xor | 3 elements | 413.7 | 233.1 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,950.5 | 10,650.0 | 1.78× faster |
| log1p | 3 elements | 457.5 | 257.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,850.0 | 1.78× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 757.9 | 424.7 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,200.0 | 13,000.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 950.0 | 1.79× faster |
| arctan | 3 elements | 443.0 | 247.0 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 1,160.0 | 645.1 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 773.6 | 430.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: cos | 8 × 3, float64 | 650.1 | 360.0 | 1.81× faster |
| bitwise or | 1,024 elements | 710.8 | 393.4 | 1.81× faster |
| integer absolute | 1,024 elements, int64 | 677.7 | 375.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 7,100.0 | 3,900.0 | 1.82× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,370.1 | 2,400.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 5,600.0 | 1.82× faster |
| bitwise xor | 1,024 elements | 726.5 | 397.9 | 1.83× faster |
| bitwise and | 1,024 elements | 725.3 | 397.1 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,300.0 | 2,900.0 | 1.83× faster |
| integer negative | 1,024 elements, int64 | 603.1 | 329.6 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 1,800.0 | 1.83× faster |
| integer abs | 1,024 elements, int64 | 687.6 | 374.8 | 1.83× faster |
| diagonal | 1 × 3 | 848.5 | 462.0 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 680.1 | 370.0 | 1.84× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 71,190.9 | 38,685.5 | 1.84× faster |
| 2D vector subtraction | pre-existing rows | 433.1 | 235.0 | 1.84× faster |
| bincount | 3 elements | 429.0 | 232.0 | 1.85× faster |
| var | 3 elements | 11,175.1 | 6,038.6 | 1.85× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,815.2 | 7,450.1 | 1.85× faster |
| 3D vector subtraction | pre-existing rows | 433.9 | 233.8 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,200.0 | 2,800.0 | 1.86× faster |
| Output reuse: radians | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,401.0 | 12,600.0 | 1.86× faster |
| integer operator.subtract | 1,024 elements, int64 | 738.8 | 396.5 | 1.86× faster |
| where(condition): 2d | 512 × 2 | 5,270.0 | 2,825.0 | 1.87× faster |
| invert | 1,024 elements | 614.4 | 329.1 | 1.87× faster |
| arange | 1,024 elements | 769.9 | 411.2 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.0 | 12,200.0 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.5 | 2,800.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.5 | 800.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 12,200.0 | 1.88× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,375.9 | 37,480.5 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 693.0 | 369.0 | 1.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 420.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,100.0 | 12,800.0 | 1.88× faster |
| fmin | 3 elements | 479.5 | 254.5 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 5,110.1 | 2,710.7 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 436.8 | 231.7 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,100.0 | 2,700.0 | 1.89× faster |
| atleast 2d | 3 elements | 626.5 | 331.5 | 1.89× faster |
| matmul | 1,024 elements | 934.0 | 494.1 | 1.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.5 | 2,300.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 2,800.0 | 1.89× faster |
| integer add | 1,024 elements, int64 | 722.3 | 381.5 | 1.89× faster |
| 3D vector component-wise division | pre-existing rows | 426.6 | 225.1 | 1.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 437.7 | 230.7 | 1.90× faster |
| diagonal | 32 × 32 | 882.5 | 464.5 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 950.0 | 500.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 570.0 | 300.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,100.5 | 11,100.0 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 950.5 | 500.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,851.0 | 12,000.0 | 1.90× faster |
| 3D vector addition | pre-existing rows | 449.7 | 235.6 | 1.91× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 220.0 | 1.91× faster |
| logical or | 3 elements | 411.9 | 215.6 | 1.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 2,300.0 | 1.91× faster |
| sqrt out | 8 elements | 440.0 | 230.0 | 1.91× faster |
| operator.xor | 1,024 elements | 766.6 | 400.0 | 1.92× faster |
| Arguments: transpose axes | 8 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,200.5 | 12,600.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,700.0 | 5,050.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,500.0 | 780.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 500.1 | 260.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,201.0 | 10,500.5 | 1.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 400.0 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,038.0 | 4,159.3 | 1.93× faster |
| integer floor divide | 3 elements, int64 | 418.1 | 216.2 | 1.93× faster |
| fmax | 3 elements | 495.0 | 255.5 | 1.94× faster |
| rint | 3 elements | 430.5 | 222.0 | 1.94× faster |
| integer subtract | 1,024 elements, int64 | 744.3 | 383.8 | 1.94× faster |
| integer power | 3 elements, int64 | 394.5 | 203.1 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,050.0 | 540.0 | 1.94× faster |
| dot | 1,024 elements | 730.5 | 375.1 | 1.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,650.5 | 2,900.0 | 1.95× faster |
| Output reuse: divide | 8 × 3, float64 | 780.0 | 400.0 | 1.95× faster |
| fromiter | 3 elements | 813.5 | 417.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,100.0 | 10,800.0 | 1.95× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,270.0 | 650.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D vector addition | pre-existing rows | 445.0 | 227.4 | 1.96× faster |
| arctan2 | 3 elements | 442.3 | 225.9 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 4,900.0 | 1.96× faster |
| Output reuse: rint | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 765.1 | 390.1 | 1.96× faster |
| Output reuse: isinf | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Output reuse: negative | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| linalg.norm | 1,024 elements | 1,706.5 | 869.1 | 1.96× faster |
| Array method: astype | 3 elements | 390.2 | 198.7 | 1.96× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,280.0 | 650.0 | 1.97× faster |
| Array method: flatten | 1,024 elements | 557.7 | 283.0 | 1.97× faster |
| Output reuse: arccos | 8 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 380.1 | 1.97× faster |
| isscalar | 1,024 elements | 824.5 | 417.5 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,500.0 | 12,400.0 | 1.98× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,345.1 | 680.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,700.0 | 4,900.0 | 1.98× faster |
| ndim | 3 elements | 284.5 | 143.5 | 1.98× faster |
| Arguments: take clip | 8 × 3, float64 | 1,330.0 | 670.0 | 1.99× faster |
| expm1 | 3 elements | 445.0 | 224.0 | 1.99× faster |
| integer pow | 3 elements, int64 | 395.1 | 197.7 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 750.5 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,200.0 | 9,600.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,280.0 | 640.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.5 | 2,300.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,801.0 | 2,400.0 | 2.00× faster |
| integer operator.add | 1,024 elements, int64 | 792.0 | 395.8 | 2.00× faster |
| size | 1,024 elements | 311.5 | 155.0 | 2.01× faster |
| atleast 2d | 1,024 elements | 639.5 | 318.0 | 2.01× faster |
| bitwise invert | 1,024 elements | 610.8 | 303.1 | 2.02× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.0 | 2,600.0 | 2.02× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 36,655.5 | 18,145.2 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 4,900.0 | 2.02× faster |
| size | 3 elements | 311.5 | 154.0 | 2.02× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,320.0 | 1,640.0 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 653.8 | 322.9 | 2.02× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,377.4 | 679.6 | 2.03× faster |
| empty like | 3 elements | 396.0 | 195.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 354.0 | 174.0 | 2.03× faster |
| Array method: copy | 1,024 elements | 510.4 | 250.4 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,200.5 | 9,900.0 | 2.04× faster |
| isscalar | 3 elements | 848.0 | 415.0 | 2.04× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,410.0 | 690.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| in-place mod | 1,024 elements | 8,200.0 | 4,000.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,901.0 | 9,700.0 | 2.05× faster |
| logical and | 3 elements | 411.2 | 200.4 | 2.05× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,420.0 | 690.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 35,570.5 | 17,270.2 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 423.2 | 205.2 | 2.06× faster |
| floor | 3 elements | 437.2 | 211.8 | 2.06× faster |
| fmin.different | 3 elements | 417.0 | 202.0 | 2.06× faster |
| Array method: all | 1,024 elements | 1,645.7 | 797.0 | 2.06× faster |
| Output reuse: subtract | 8 × 3, float64 | 785.1 | 380.0 | 2.07× faster |
| log2 | 3 elements | 450.5 | 218.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 37,760.5 | 18,250.2 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 870.0 | 420.0 | 2.07× faster |
| sin | 3 elements | 373.9 | 180.5 | 2.07× faster |
| maximum | 3 elements | 428.3 | 206.7 | 2.07× faster |
| ndim | 1,024 elements | 284.0 | 137.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| Output reuse: sign | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| repeat | 1,024 elements | 2,709.0 | 1,302.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,700.0 | 2,250.0 | 2.09× faster |
| hypot | 3 elements | 420.7 | 201.3 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 2,700.0 | 2.09× faster |
| signbit | 3 elements | 416.0 | 198.5 | 2.10× faster |
| integer less equal | 3 elements, int64 | 399.1 | 190.1 | 2.10× faster |
| integer equal | 3 elements, int64 | 398.8 | 189.8 | 2.10× faster |
| integer greater | 3 elements, int64 | 398.6 | 189.4 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 1,900.0 | 2.11× faster |
| abs | 1,024 elements | 648.7 | 307.6 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 360.0 | 2.11× faster |
| bitwise and | 3 elements | 399.2 | 189.0 | 2.11× faster |
| integer multiply | 3 elements, int64 | 395.8 | 187.3 | 2.11× faster |
| right shift | 3 elements | 397.2 | 187.8 | 2.12× faster |
| bitwise or | 3 elements | 397.0 | 187.7 | 2.12× faster |
| isinf | 3 elements | 419.0 | 198.0 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 403.6 | 190.5 | 2.12× faster |
| Output reuse: floor | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| isfinite | 3 elements | 437.0 | 206.0 | 2.12× faster |
| integer mod | 1,024 elements, int64 | 7,826.3 | 3,684.6 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 800.0 | 2.12× faster |
| arange | 3 elements | 472.0 | 222.1 | 2.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,700.0 | 2.13× faster |
| tan | 3 elements | 381.8 | 179.3 | 2.13× faster |
| left shift | 3 elements | 399.7 | 187.7 | 2.13× faster |
| bitwise not | 3 elements | 370.6 | 174.0 | 2.13× faster |
| normalize | 1,024 elements | 3,567.2 | 1,674.7 | 2.13× faster |
| operator.divmod | 3 elements | 1,085.1 | 509.4 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,300.0 | 2.13× faster |
| integer remainder | 1,024 elements, int64 | 7,818.4 | 3,666.7 | 2.13× faster |
| negative | 1,024 elements | 627.4 | 294.2 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| less | 3 elements | 409.2 | 191.8 | 2.13× faster |
| integer less | 3 elements, int64 | 405.5 | 189.7 | 2.14× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,390.0 | 650.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,750.5 | 10,150.5 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,850.5 | 3,654.0 | 2.15× faster |
| absolute | 1,024 elements | 728.4 | 338.6 | 2.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 2,300.0 | 2.15× faster |
| integer add | 3 elements, int64 | 392.1 | 182.1 | 2.15× faster |
| arccos | 3 elements | 413.9 | 192.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,450.5 | 1,600.0 | 2.16× faster |
| not equal | 3 elements | 404.4 | 187.5 | 2.16× faster |
| invert | 3 elements | 356.2 | 165.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,150.5 | 4,700.0 | 2.16× faster |
| cos | 3 elements | 416.1 | 192.6 | 2.16× faster |
| Output reuse: add | 512 × 3, float64 | 1,405.0 | 650.0 | 2.16× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,951.0 | 11,500.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 359.6 | 165.5 | 2.17× faster |
| integer true divide | 1,024 elements, int64 | 2,440.4 | 1,122.8 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,650.5 | 4,900.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,000.0 | 2,300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| Array protocol: pickle | 3 int64 elements | 7,383.2 | 3,395.2 | 2.17× faster |
| integer mod | 3 elements, int64 | 418.6 | 192.4 | 2.18× faster |
| integer divide | 1,024 elements, int64 | 2,448.7 | 1,125.2 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| equal | 3 elements | 419.0 | 192.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,900.0 | 9,600.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 2,800.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 419.8 | 192.6 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,800.0 | 2,200.0 | 2.18× faster |
| operator.matmul | 1,024 elements | 854.0 | 390.0 | 2.19× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,940.1 | 1,340.0 | 2.19× faster |
| squared distance | 1,024 elements | 1,747.2 | 796.3 | 2.19× faster |
| Output reuse: add | 8 × 3, float64 | 790.0 | 360.0 | 2.19× faster |
| isnan | 3 elements | 407.5 | 185.5 | 2.20× faster |
| integer pow | 1,024 elements, int64 | 2,104.8 | 957.5 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,451.0 | 9,300.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 350.0 | 2.20× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,240.0 | 2,380.0 | 2.20× faster |
| sign | 3 elements | 379.3 | 172.2 | 2.20× faster |
| interp.periodic | 1,024 elements | 38,183.0 | 17,329.2 | 2.20× faster |
| greater | 3 elements | 429.2 | 194.6 | 2.21× faster |
| bitwise xor | 3 elements | 420.4 | 190.5 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,950.5 | 11,300.5 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,501.0 | 12,000.0 | 2.21× faster |
| integer operator.invert | 1,024 elements, int64 | 641.6 | 290.5 | 2.21× faster |
| integer not equal | 3 elements, int64 | 419.0 | 189.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,800.0 | 9,400.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,500.0 | 6,100.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,700.5 | 11,600.5 | 2.22× faster |
| minimum | 3 elements | 453.1 | 204.4 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| Output reuse: isfinite | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| integer abs | 3 elements, int64 | 365.0 | 164.5 | 2.22× faster |
| positive | 3 elements | 368.6 | 166.1 | 2.22× faster |
| ceil | 3 elements | 444.6 | 200.3 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| integer subtract | 3 elements, int64 | 403.6 | 181.4 | 2.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 660.0 | 2.23× faster |
| empty like | 1,024 elements | 419.5 | 188.0 | 2.23× faster |
| absolute | 3 elements | 465.0 | 208.3 | 2.23× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,730.0 | 1,220.0 | 2.24× faster |
| integer operator.power | 1,024 elements, int64 | 2,137.1 | 954.8 | 2.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 795.0 | 355.0 | 2.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,595.1 | 2,050.0 | 2.24× faster |
| integer power | 1,024 elements, int64 | 2,024.2 | 901.0 | 2.25× faster |
| nonzero | 1,024 elements | 3,137.0 | 1,396.0 | 2.25× faster |
| Output reuse: take | 8 × 3, float64 | 2,000.1 | 890.0 | 2.25× faster |
| squared length | 1,024 elements | 809.4 | 359.9 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| clip | 1,024 elements | 3,213.8 | 1,427.9 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 782.5 | 347.0 | 2.26× faster |
| logical not | 3 elements | 405.3 | 179.7 | 2.26× faster |
| Output reuse: stack | 512 × 3, float64 | 9,145.1 | 4,050.1 | 2.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| greater equal | 3 elements | 439.9 | 193.3 | 2.28× faster |
| less equal | 3 elements | 438.2 | 192.3 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,000.0 | 5,700.0 | 2.28× faster |
| integer absolute | 3 elements, int64 | 373.2 | 163.4 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| inner | 1,024 elements | 904.0 | 395.0 | 2.29× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,534.2 | 1,106.4 | 2.29× faster |
| copy | 3 elements | 547.5 | 239.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,250.0 | 3,600.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,400.5 | 8,900.0 | 2.29× faster |
| column stack | 1,024 elements | 3,071.5 | 1,339.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| bitwise invert | 3 elements | 391.4 | 170.6 | 2.29× faster |
| integer minimum | 3 elements, int64 | 404.7 | 175.8 | 2.30× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,950.0 | 2.31× faster |
| 3D vector absolute value | pre-existing rows | 376.3 | 163.0 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 970.0 | 420.0 | 2.31× faster |
| bitwise not | 1,024 elements | 749.5 | 323.7 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,200.0 | 2.32× faster |
| integer negative | 3 elements, int64 | 385.9 | 166.1 | 2.32× faster |
| integer maximum | 3 elements, int64 | 410.3 | 176.4 | 2.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.5 | 2,300.0 | 2.33× faster |
| integer operator.greater equal | 3 elements, int64 | 459.3 | 197.4 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,450.5 | 10,500.0 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 379.0 | 162.6 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,500.0 | 10,500.5 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,380.0 | 1,020.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,350.0 | 10,000.0 | 2.33× faster |
| integer divmod | 3 elements, int64 | 1,065.2 | 455.9 | 2.34× faster |
| amax | 1,024 elements | 1,925.7 | 823.8 | 2.34× faster |
| negative | 3 elements | 398.3 | 170.3 | 2.34× faster |
| operator.right shift | 3 elements | 460.6 | 196.6 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,900.5 | 10,200.0 | 2.34× faster |
| sqrt | 3 elements | 362.6 | 154.5 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,650.5 | 10,500.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,400.0 | 2,300.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,400.0 | 2,300.0 | 2.35× faster |
| Output reuse: isnan | 8 × 3, float64 | 540.0 | 230.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,900.5 | 10,150.5 | 2.35× faster |
| amin | 1,024 elements | 1,935.4 | 821.5 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 700.0 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,950.0 | 11,400.5 | 2.36× faster |
| integer operator.less equal | 3 elements, int64 | 457.0 | 193.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 2,300.0 | 2.37× faster |
| abs | 3 elements | 379.7 | 160.2 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,300.0 | 3,500.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,685.1 | 1,130.0 | 2.38× faster |
| integer operator.not equal | 3 elements, int64 | 459.0 | 193.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,551.0 | 12,000.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,850.0 | 11,700.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,900.0 | 11,300.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,350.0 | 3,500.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,500.0 | 9,800.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,200.0 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 457.3 | 189.7 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 459.3 | 190.1 | 2.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,600.0 | 2.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| result type | 3 elements | 270.5 | 111.2 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,800.0 | 3,200.0 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,950.5 | 800.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 290.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,100.0 | 3,300.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.5 | 2,200.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,300.0 | 4,600.0 | 2.46× faster |
| integer operator.less | 3 elements, int64 | 457.5 | 186.0 | 2.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,985.0 | 1,210.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: interp period | 512 elements | 17,680.2 | 7,155.1 | 2.47× faster |
| array split | 1,024 elements | 9,416.6 | 3,810.1 | 2.47× faster |
| integer operator.bitwise or | 3 elements, int64 | 462.3 | 186.7 | 2.48× faster |
| result type | 1,024 elements | 276.4 | 111.5 | 2.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 270.1 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,940.1 | 2,390.0 | 2.49× faster |
| integer operator.power | 3 elements, int64 | 467.6 | 188.1 | 2.49× faster |
| where | 1,024 elements | 1,830.4 | 734.0 | 2.49× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,970.1 | 790.0 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 411.5 | 164.8 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 471.0 | 188.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,750.0 | 2,300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 2,000.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 280.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.0 | 260.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 800.0 | 320.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 800.0 | 320.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 2,300.0 | 2.52× faster |
| 3D vector unary plus | pre-existing rows | 414.4 | 164.3 | 2.52× faster |
| copysign | 1,024 elements | 1,294.0 | 512.5 | 2.52× faster |
| operator.left shift | 3 elements | 470.6 | 185.9 | 2.53× faster |
| split | 1,024 elements | 10,276.1 | 4,057.5 | 2.53× faster |
| integer operator.bitwise and | 3 elements, int64 | 478.9 | 188.9 | 2.54× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 760.5 | 299.1 | 2.54× faster |
| operator.floordiv | 3 elements | 498.3 | 195.9 | 2.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,100.0 | 2,000.0 | 2.55× faster |
| bool | scalar 3 | 301.0 | 118.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 700.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 1,900.0 | 2.58× faster |
| operator.xor | 3 elements | 485.7 | 188.3 | 2.58× faster |
| cumprod | 1,024 elements | 5,720.0 | 2,215.6 | 2.58× faster |
| shape | 3 elements | 306.0 | 118.5 | 2.58× faster |
| copy | 1,024 elements | 840.5 | 325.0 | 2.59× faster |
| shape | 1,024 elements | 306.5 | 118.5 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| integer operator.positive | 3 elements, int64 | 414.5 | 159.7 | 2.60× faster |
| random.randint | 1,024 elements | 14,222.7 | 5,476.6 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| array equiv | 1,024 elements | 2,781.5 | 1,066.5 | 2.61× faster |
| flatnonzero | 1,024 elements | 3,943.5 | 1,511.5 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,100.0 | 7,700.0 | 2.61× faster |
| integer operator.invert | 3 elements, int64 | 419.5 | 160.7 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 464.5 | 177.8 | 2.61× faster |
| operator.divmod | 1,024 elements | 9,824.6 | 3,759.9 | 2.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 650.0 | 2.62× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,020.0 | 390.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: equal | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| integer operator.add | 3 elements, int64 | 466.6 | 177.7 | 2.63× faster |
| Array method: prod | 3 elements | 790.0 | 300.5 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,900.0 | 3,000.0 | 2.63× faster |
| integer divmod | 1,024 elements, int64 | 9,471.4 | 3,595.3 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,250.5 | 3,500.0 | 2.64× faster |
| nonzero | 3 elements | 719.0 | 272.0 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,850.5 | 700.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 900.0 | 340.0 | 2.65× faster |
| Array method: sum | 1,024 elements | 947.0 | 357.5 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| integer operator.absolute | 3 elements, int64 | 422.3 | 159.2 | 2.65× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,300.0 | 490.0 | 2.65× faster |
| integer operator.subtract | 3 elements, int64 | 467.4 | 176.1 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.5 | 1,300.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,250.0 | 1,600.0 | 2.66× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,130.0 | 800.0 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,650.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,600.0 | 3,600.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,950.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.5 | 1,800.0 | 2.67× faster |
| nanmax | 1,024 elements, finite/NaN | 3,774.0 | 1,410.5 | 2.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 670.0 | 250.0 | 2.68× faster |
| array equal | 1,024 elements | 2,200.5 | 821.0 | 2.68× faster |
| integer operator.negative | 3 elements, int64 | 433.2 | 161.5 | 2.68× faster |
| 2D vector negation | pre-existing rows | 423.5 | 157.8 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| in-place floor divide | 1,024 elements | 2,150.0 | 800.0 | 2.69× faster |
| Output reuse: not equal | 8 × 3, float64 | 645.0 | 240.0 | 2.69× faster |
| prod | 1,024 elements | 2,892.0 | 1,075.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 2,150.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,100.0 | 3,000.0 | 2.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.5 | 1,500.0 | 2.70× faster |
| random.rand | 3 elements | 725.5 | 268.0 | 2.71× faster |
| column stack | 3 elements | 1,912.5 | 706.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,950.0 | 3,300.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,900.5 | 7,700.0 | 2.71× faster |
| 3D vector negation | pre-existing rows | 427.4 | 157.2 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,700.0 | 4,300.0 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 3,735.5 | 1,367.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,701.0 | 9,400.0 | 2.73× faster |
| isneginf | 1,024 elements | 2,145.5 | 784.5 | 2.73× faster |
| integer floor divide | 1,024 elements, int64 | 7,864.0 | 2,875.4 | 2.73× faster |
| array split | 3 elements | 8,383.1 | 3,058.5 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,800.0 | 3,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| bool | scalar 1,024 | 331.0 | 120.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,650.5 | 7,100.0 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,100.0 | 6,900.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| operator.floordiv | 1,024 elements | 8,107.9 | 2,925.2 | 2.77× faster |
| divmod | 3 elements | 1,091.0 | 393.5 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| transpose | 1 × 3 | 515.5 | 185.5 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| transpose | 16 × 64 | 518.5 | 184.5 | 2.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,170.0 | 770.0 | 2.82× faster |
| vstack | 1,024 elements | 2,956.5 | 1,049.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,501.0 | 9,400.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,950.0 | 2.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,300.0 | 1,520.0 | 2.83× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,180.0 | 770.0 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.5 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.5 | 600.0 | 2.83× faster |
| reshape | 1,024 elements | 889.0 | 313.5 | 2.84× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,810.1 | 990.1 | 2.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 2,500.0 | 2.84× faster |
| around.decimals | 3 elements | 3,101.5 | 1,091.5 | 2.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,850.0 | 650.0 | 2.85× faster |
| diag | 32 elements | 1,584.5 | 555.5 | 2.85× faster |
| unravel index | 3 elements | 939.0 | 329.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 2,500.0 | 2.86× faster |
| Arguments: index range | 512 × 3, float64 | 27,745.4 | 9,690.1 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,600.5 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,350.5 | 3,600.0 | 2.88× faster |
| integer true divide | 3 elements, int64 | 916.9 | 318.1 | 2.88× faster |
| Array method: max | 3 elements | 669.3 | 231.8 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,215.0 | 1,110.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,300.5 | 8,701.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 650.0 | 2.92× faster |
| integer positive | 1,024 elements, int64 | 666.2 | 227.5 | 2.93× faster |
| Array method: min | 3 elements | 673.1 | 229.8 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| integer divide | 3 elements, int64 | 923.4 | 313.0 | 2.95× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,750.0 | 590.0 | 2.97× faster |
| Output reuse: take | 512 × 3, float64 | 4,510.1 | 1,520.1 | 2.97× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,200.0 | 740.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,600.0 | 8,600.0 | 2.98× faster |
| round.decimals | 3 elements | 3,346.5 | 1,118.0 | 2.99× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,120.1 | 1,375.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.5 | 1,300.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.5 | 1,300.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,251.0 | 9,700.0 | 3.02× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,870.1 | 950.0 | 3.02× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 466.0 | 153.5 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,900.0 | 9,500.0 | 3.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.5 | 8,800.0 | 3.06× faster |
| count nonzero | 3 elements | 418.5 | 136.5 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,050.5 | 3,600.0 | 3.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,820.1 | 1,570.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.5 | 1,400.0 | 3.07× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| integer operator.positive | 1,024 elements, int64 | 677.2 | 219.4 | 3.09× faster |
| diag | 3 elements | 1,315.5 | 426.0 | 3.09× faster |
| eye | 2 × 2 | 1,270.5 | 410.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| degrees | 1,024 elements | 1,983.7 | 639.1 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| Array method: any | 3 elements | 1,379.5 | 444.0 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.5 | 1,400.0 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 1,090.0 | 350.0 | 3.11× faster |
| split | 3 elements | 9,523.6 | 3,051.5 | 3.12× faster |
| reshape | 3 elements | 879.0 | 281.5 | 3.12× faster |
| Output reuse: greater | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| Output reuse: greater equal | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,900.5 | 8,600.0 | 3.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,150.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,950.0 | 1,900.0 | 3.13× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,755.0 | 560.0 | 3.13× faster |
| rad2deg | 1,024 elements | 1,787.6 | 570.2 | 3.14× faster |
| isposinf | 1,024 elements | 2,460.5 | 784.5 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| integer operator.true divide | 3 elements, int64 | 950.7 | 300.4 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| intp | scalar 1,024 | 365.5 | 115.0 | 3.18× faster |
| Output reuse: round | 8 × 3, float64 | 1,400.0 | 440.0 | 3.18× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,350.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| fliplr | 3 elements | 459.0 | 144.0 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.5 | 1,600.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 1,850.0 | 3.19× faster |
| interp | 3 elements | 921.0 | 288.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,960.0 | 610.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,150.0 | 3.22× faster |
| int64 | scalar 1,024 | 369.0 | 114.5 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,550.5 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,550.0 | 3.23× faster |
| intp | scalar 3 | 371.5 | 115.0 | 3.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,598.0 | 11,013.6 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 747.6 | 231.0 | 3.24× faster |
| sort | 3 elements, non-monotonic | 1,004.0 | 309.5 | 3.24× faster |
| array equiv | 3 elements | 1,965.5 | 605.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.5 | 1,400.0 | 3.25× faster |
| frombuffer.offset | 3 elements | 692.0 | 212.0 | 3.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,830.1 | 560.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 680.5 | 208.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| vstack | 3 elements | 2,417.5 | 737.5 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,420.1 | 1,040.1 | 3.29× faster |
| fliplr | 1,024 elements | 460.5 | 140.0 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 2,470.0 | 750.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,650.5 | 500.0 | 3.30× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,265.3 | 5,230.1 | 3.30× faster |
| int64 | scalar 3 | 380.0 | 115.0 | 3.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,430.0 | 430.0 | 3.33× faster |
| Output reuse: stack | 8 × 3, float64 | 2,960.0 | 890.0 | 3.33× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,138.8 | 342.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| eye | 32 × 32 | 1,629.0 | 487.5 | 3.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 1,150.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,750.0 | 1,700.0 | 3.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,200.0 | 650.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| distance | 1,024 elements | 2,877.1 | 844.9 | 3.41× faster |
| interp.unordered | 3 elements | 968.5 | 284.0 | 3.41× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,451.0 | 8,000.0 | 3.43× faster |
| Array protocol: iter | 1,024 int64 elements | 37,008.5 | 10,730.2 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.5 | 3.45× faster |
| stack | 1,024 elements | 3,417.5 | 989.7 | 3.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,900.5 | 8,300.0 | 3.48× faster |
| array equal | 3 elements | 1,687.0 | 482.5 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 840.0 | 240.0 | 3.50× faster |
| count nonzero | 1,024 elements | 911.0 | 260.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,800.0 | 4,200.0 | 3.52× faster |
| matmul | 3 elements | 810.6 | 229.2 | 3.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,500.0 | 3.57× faster |
| broadcast arrays | 1,024 elements | 1,602.5 | 449.0 | 3.57× faster |
| searchsorted | 1,024 elements | 13,891.7 | 3,882.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,600.5 | 3,800.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,450.5 | 4,000.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 2,100.0 | 3.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,880.0 | 795.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,068.0 | 294.7 | 3.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| broadcast arrays | 3 elements | 1,555.5 | 427.0 | 3.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,000.1 | 1,370.0 | 3.65× faster |
| Arguments: searchsorted right | 512 elements | 1,280.1 | 350.0 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,224.4 | 333.7 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,050.0 | 4,100.0 | 3.67× faster |
| positive | 1,024 elements | 855.5 | 231.9 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 3,900.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,700.0 | 3.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,750.0 | 1,280.0 | 3.71× faster |
| diff | 1,024 elements | 3,387.5 | 909.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 800.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 997.9 | 266.0 | 3.75× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,740.1 | 995.0 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,003.7 | 266.6 | 3.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.5 | 1,100.0 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,000.0 | 3,700.0 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,400.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| outer | 1,024 elements | 12,087.2 | 3,180.5 | 3.80× faster |
| all | 1,024 elements | 2,859.9 | 752.1 | 3.80× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,255.1 | 330.0 | 3.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,260.1 | 1,120.0 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,000.0 | 2,100.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 955.1 | 250.6 | 3.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,270.1 | 1,120.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,650.5 | 4,100.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,260.0 | 330.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.5 | 3,300.0 | 3.82× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,680.1 | 960.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,050.5 | 3,400.0 | 3.84× faster |
| trace | 32 × 32 | 1,477.0 | 383.0 | 3.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| ravel multi index | 3 elements | 1,037.0 | 268.5 | 3.86× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 3,060.0 | 790.0 | 3.87× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,100.1 | 2,090.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,038.4 | 267.3 | 3.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,600.0 | 3,500.0 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,600.5 | 3,500.0 | 3.89× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,700.1 | 950.0 | 3.89× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,801.0 | 3,800.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,930.1 | 2,795.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,650.0 | 4,000.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,500.5 | 3,450.0 | 3.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,700.0 | 3,500.0 | 3.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 769.9 | 196.2 | 3.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,500.0 | 1,400.0 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,064.7 | 270.4 | 3.94× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,870.1 | 2,760.1 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,123.5 | 284.0 | 3.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,250.0 | 3,600.0 | 3.96× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.0 | 250.0 | 3.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,900.0 | 3,500.0 | 3.97× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,500.0 | 3,650.5 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,090.0 | 274.4 | 3.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,085.1 | 1,280.0 | 3.97× faster |
| trace | 1 × 3 | 1,445.0 | 363.5 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 966.7 | 243.1 | 3.98× faster |
| full like | 1,024 elements | 1,333.0 | 335.0 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,105.5 | 277.4 | 3.99× faster |
| stack | 3 elements | 2,601.1 | 651.9 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,050.0 | 4.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 956.5 | 239.1 | 4.00× faster |
| Array method: sum | 3 elements | 663.7 | 164.9 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.0 | 3,100.0 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 995.5 | 245.8 | 4.05× faster |
| where | 3 elements | 882.0 | 217.5 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,985.2 | 2,705.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,004.2 | 247.2 | 4.06× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,200.1 | 540.0 | 4.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,950.5 | 3,900.0 | 4.09× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,350.0 | 330.0 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.5 | 3,200.0 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,150.5 | 3,700.0 | 4.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,600.0 | 3,550.0 | 4.11× faster |
| broadcast shapes | 3 elements | 1,450.5 | 352.5 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 800.0 | 4.12× faster |
| rollaxis | 16 × 64 | 877.0 | 212.5 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.0 | 3,100.0 | 4.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,091.6 | 264.1 | 4.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,100.0 | 750.0 | 4.13× faster |
| 3D vector addition | existing row, tuple as left operand | 808.8 | 195.5 | 4.14× faster |
| rollaxis | 1 × 3 | 840.0 | 203.0 | 4.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,700.0 | 3,550.5 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| integer operator.matmul | 3 elements, int64 | 799.7 | 192.7 | 4.15× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,370.0 | 330.0 | 4.15× faster |
| flatnonzero | 3 elements | 1,537.0 | 370.0 | 4.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| ix  | 1,024 elements | 3,077.2 | 737.5 | 4.17× faster |
| full | 1,024 elements | 1,177.0 | 282.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,050.5 | 3,600.5 | 4.18× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,380.0 | 330.0 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,300.0 | 4.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,550.0 | 1,085.0 | 4.19× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,590.1 | 2,285.1 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,550.5 | 3,700.0 | 4.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,400.0 | 3,900.0 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 833.2 | 198.0 | 4.21× faster |
| 2D vector addition | existing row, tuple as left operand | 777.8 | 184.7 | 4.21× faster |
| linspace: dtype=int64 | 512 samples | 8,605.1 | 2,040.0 | 4.22× faster |
| Array method: any | 1,024 elements | 1,875.0 | 444.0 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 805.6 | 190.0 | 4.24× faster |
| ix  | 3 elements | 2,994.5 | 705.3 | 4.25× faster |
| moveaxis | 16 × 64 | 3,670.5 | 864.5 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,315.1 | 1,250.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 830.7 | 195.3 | 4.25× faster |
| interp.unordered | 1,024 elements | 55,484.7 | 13,041.2 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 3,600.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,760.4 | 7,630.1 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,700.0 | 4.29× faster |
| cumsum | 1,024 elements | 4,555.6 | 1,060.5 | 4.30× faster |
| diff | 3 elements | 2,616.5 | 608.0 | 4.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| broadcast shapes | 1,024 elements | 1,461.0 | 338.5 | 4.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,750.5 | 1,100.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,050.5 | 1,400.0 | 4.32× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,810.1 | 1,110.0 | 4.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,220.0 | 740.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.5 | 700.0 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.5 | 700.0 | 4.36× faster |
| Output reuse: cumsum | 512 × 3, float64 | 10,460.2 | 2,400.0 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,500.0 | 800.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,640.1 | 830.0 | 4.39× faster |
| moveaxis | 1 × 3 | 3,597.1 | 817.5 | 4.40× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,205.2 | 2,090.0 | 4.40× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,690.0 | 610.0 | 4.41× faster |
| 2D vector subtraction | existing row, tuple as left operand | 871.1 | 197.2 | 4.42× faster |
| Output reuse: radians | 512 × 3, float64 | 2,740.1 | 620.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.5 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.5 | 700.0 | 4.43× faster |
| identity | 32 × 32 | 2,320.0 | 523.0 | 4.44× faster |
| ones | 1,024 elements | 1,333.0 | 300.3 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,795.1 | 1,080.0 | 4.44× faster |
| vecdot | 3 elements | 751.5 | 169.0 | 4.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.5 | 1,100.0 | 4.46× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,725.2 | 3,305.1 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 518.6 | 116.1 | 4.47× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 908.0 | 202.4 | 4.49× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,155.0 | 480.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,150.0 | 700.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.5 | 700.0 | 4.50× faster |
| identity | 2 × 2 | 1,984.0 | 439.0 | 4.52× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,610.4 | 6,770.1 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,700.0 | 4.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| unique: return counts | 512 elements | 14,975.2 | 3,290.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| fabs | 1,024 elements | 1,809.0 | 393.5 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,250.0 | 700.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,250.0 | 700.0 | 4.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.5 | 700.0 | 4.64× faster |
| full | 3 elements | 834.0 | 179.5 | 4.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,650.0 | 1,000.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,500.0 | 750.0 | 4.67× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: searchsorted right | 8 elements | 1,260.0 | 270.0 | 4.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,405.1 | 1,800.1 | 4.67× faster |
| Arguments: std correction | 512 × 3, float64 | 30,750.4 | 6,585.1 | 4.67× faster |
| Arguments: index range | 8 × 3, float64 | 3,050.0 | 650.0 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.5 | 1,000.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 260.0 | 4.73× faster |
| unique: return index | 512 elements | 15,350.2 | 3,240.1 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| hstack | 1,024 elements | 2,465.8 | 518.2 | 4.76× faster |
| full like | 3 elements | 1,045.0 | 219.5 | 4.76× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,060.0 | 850.0 | 4.78× faster |
| array | 1,024 elements | 28,589.4 | 5,984.5 | 4.78× faster |
| deg2rad | 1,024 elements | 1,841.9 | 383.5 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,401.0 | 5,250.0 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 878.1 | 181.3 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.5 | 650.0 | 4.85× faster |
| broadcast to | 3 elements | 2,974.0 | 613.5 | 4.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,880.1 | 800.0 | 4.85× faster |
| repeat | 3 elements | 1,124.0 | 231.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,700.0 | 350.0 | 4.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,700.0 | 350.0 | 4.86× faster |
| 2D vector addition | existing row, tuple as right operand | 867.1 | 178.2 | 4.87× faster |
| radians | 1,024 elements | 1,785.7 | 366.5 | 4.87× faster |
| expand dims | 1,024 elements | 2,112.5 | 433.5 | 4.87× faster |
| Arguments: var correction | 512 × 3, float64 | 29,605.4 | 6,070.1 | 4.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,515.1 | 310.0 | 4.89× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,450.5 | 5,200.5 | 4.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| take | 3 elements | 1,316.5 | 265.0 | 4.97× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,915.1 | 1,390.0 | 4.97× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,140.0 | 430.0 | 4.98× faster |
| Arguments: unique equal nan | 512 elements | 13,390.2 | 2,690.0 | 4.98× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,730.1 | 950.0 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 919.3 | 184.2 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.5 | 1,300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.5 | 600.0 | 5.00× faster |
| cross | 1,024 × 3 | 29,484.4 | 5,892.4 | 5.00× faster |
| broadcast to | 1,024 elements | 3,031.0 | 603.0 | 5.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 4,035.0 | 800.0 | 5.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.0 | 840.0 | 5.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,240.1 | 840.0 | 5.05× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,575.0 | 510.0 | 5.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 955.7 | 189.2 | 5.05× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,525.4 | 6,040.1 | 5.05× faster |
| expand dims | 3 elements | 2,191.5 | 433.0 | 5.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 650.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.5 | 600.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.5 | 1,200.0 | 5.13× faster |
| Output reuse: sum | 512 × 3, float64 | 10,210.2 | 1,990.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.5 | 1,200.0 | 5.17× faster |
| indices | 32 × 32 | 3,973.1 | 761.5 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.5 | 900.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.5 | 1,300.0 | 5.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.5 | 600.0 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,150.5 | 600.0 | 5.25× faster |
| inner | 3 elements | 795.5 | 151.0 | 5.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,640.1 | 1,450.0 | 5.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,585.0 | 680.0 | 5.27× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,270.0 | 430.0 | 5.28× faster |
| determinant | 32 × 32 | 10,230.6 | 1,934.1 | 5.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.5 | 1,300.0 | 5.31× faster |
| zeros like: dtype=float | 8 elements | 1,250.0 | 235.0 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,530.0 | 470.0 | 5.38× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,750.0 | 510.0 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,100.0 | 5.41× faster |
| operator.matmul | 3 elements | 798.5 | 147.5 | 5.41× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,200.0 | 4,100.0 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.5 | 600.0 | 5.42× faster |
| 3D vector addition | existing row, tuple as right operand | 995.0 | 183.6 | 5.42× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 962.2 | 177.3 | 5.43× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 977.5 | 180.1 | 5.43× faster |
| 2D vector dot product | pre-existing rows | 638.0 | 117.4 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 900.0 | 5.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 5,025.0 | 920.0 | 5.46× faster |
| 3D vector dot product | pre-existing rows | 642.6 | 117.3 | 5.48× faster |
| linalg.det | 32 × 32 | 11,614.7 | 2,117.3 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| zeros like: dtype=int | 8 elements | 1,320.0 | 240.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.5 | 600.0 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 1,380.0 | 250.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| Array method: all | 3 elements | 1,312.0 | 235.5 | 5.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,900.5 | 700.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.5 | 1,100.0 | 5.59× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,280.4 | 5,410.0 | 5.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D vector subtraction | existing row, tuple as right operand | 997.4 | 178.1 | 5.60× faster |
| meshgrid | two 32-element vectors | 17,572.7 | 3,110.0 | 5.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.5 | 1,000.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,200.5 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,160.1 | 1,440.0 | 5.67× faster |
| Output reuse: std | 512 × 3, float64 | 34,935.4 | 6,145.1 | 5.69× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,810.4 | 5,220.1 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| dot | 3 elements | 635.0 | 110.7 | 5.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,845.0 | 840.0 | 5.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.5 | 1,000.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| zeros like: dtype=int | 512 elements | 1,580.0 | 270.0 | 5.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,050.0 | 5.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| ravel multi index | 1,024 elements | 4,801.1 | 810.5 | 5.92× faster |
| 3D vector squared length | pre-existing rows | 727.1 | 122.5 | 5.94× faster |
| ones like | 1,024 elements | 1,830.5 | 308.0 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,950.0 | 1,000.0 | 5.95× faster |
| zeros like: dtype=float | 512 elements | 1,610.0 | 270.0 | 5.96× faster |
| Array method: mean | 1,024 elements | 3,278.0 | 547.5 | 5.99× faster |
| linspace: dtype=float64 | 512 samples | 6,960.1 | 1,160.0 | 6.00× faster |
| Output reuse: var | 512 × 3, float64 | 33,570.5 | 5,595.0 | 6.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,800.1 | 1,130.0 | 6.02× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 69,925.9 | 11,555.1 | 6.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,820.1 | 1,280.1 | 6.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 59,945.8 | 9,605.1 | 6.24× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,560.0 | 570.0 | 6.25× faster |
| outer | 3 elements | 2,220.0 | 355.0 | 6.25× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,565.1 | 570.0 | 6.25× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,875.9 | 10,995.1 | 6.26× faster |
| sum | 1,024 elements | 2,126.4 | 338.7 | 6.28× faster |
| 2D vector squared length | pre-existing rows | 747.8 | 119.0 | 6.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 10,750.2 | 1,700.0 | 6.32× faster |
| ptp | 3 elements | 2,246.5 | 353.5 | 6.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,085.1 | 800.0 | 6.36× faster |
| random.uniform | 3 elements | 2,054.0 | 321.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| ones | 3 elements | 975.9 | 150.8 | 6.47× faster |
| Array protocol: contains | 1,024 int64 elements | 2,372.4 | 365.4 | 6.49× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 200.0 | 6.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 200.0 | 6.50× faster |
| Output reuse: sum | 8 × 3, float64 | 2,210.1 | 340.0 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 700.0 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,075.8 | 9,535.1 | 6.62× faster |
| meshgrid | two 3-element vectors | 15,993.2 | 2,405.5 | 6.65× faster |
| std | 1,024 elements | 13,818.2 | 2,058.5 | 6.71× faster |
| Output reuse: ptp | 512 × 3, float64 | 40,415.6 | 5,995.1 | 6.74× faster |
| Arguments: interp period | 8 elements | 10,800.2 | 1,600.1 | 6.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,270.1 | 780.0 | 6.76× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,000.1 | 295.0 | 6.78× faster |
| squared length | 3 elements | 720.0 | 106.0 | 6.79× faster |
| argmax | 3 elements | 1,354.5 | 199.0 | 6.81× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,740.0 | 990.0 | 6.81× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,600.5 | 3,600.0 | 6.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,055.0 | 300.0 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,800.0 | 700.0 | 6.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,915.0 | 420.0 | 6.94× faster |
| linspace: dtype=bool | 512 samples | 7,785.1 | 1,120.0 | 6.95× faster |
| Output reuse: nansum | 512 × 3, float64 | 16,065.2 | 2,300.0 | 6.98× faster |
| around | 3 elements | 1,427.5 | 204.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| nansum | 1,024 elements, finite/NaN | 8,249.6 | 1,176.5 | 7.01× faster |
| argmin | 3 elements | 1,448.5 | 205.0 | 7.07× faster |
| argwhere | 1,024 elements | 6,382.8 | 901.6 | 7.08× faster |
| Array method: mean | 3 elements | 3,017.5 | 425.5 | 7.09× faster |
| Output reuse: prod | 8 × 3, float64 | 2,130.0 | 300.0 | 7.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,430.1 | 760.0 | 7.14× faster |
| Output reuse: mean | 512 × 3, float64 | 14,145.2 | 1,970.0 | 7.18× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.5 | 400.0 | 7.25× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,315.8 | 7,850.1 | 7.30× faster |
| Output reuse: amax | 8 × 3, float64 | 2,410.0 | 330.0 | 7.30× faster |
| searchsorted | 3 elements | 1,216.5 | 166.0 | 7.33× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,480.1 | 1,020.0 | 7.33× faster |
| argsort | 3 elements, non-monotonic | 1,641.5 | 222.5 | 7.38× faster |
| isneginf | 3 elements | 1,450.5 | 195.5 | 7.42× faster |
| hstack | 3 elements | 1,750.1 | 234.3 | 7.47× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,720.0 | 230.0 | 7.48× faster |
| zeros like | 3 elements | 1,153.8 | 154.1 | 7.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,155.3 | 3,760.1 | 7.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| zeros like | 1,024 elements | 1,563.9 | 208.0 | 7.52× faster |
| ones like | 3 elements | 1,493.0 | 197.5 | 7.56× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,460.0 | 720.0 | 7.58× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,370.0 | 310.0 | 7.65× faster |
| diagflat | 32 elements | 4,822.1 | 627.0 | 7.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,400.0 | 2,000.0 | 7.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,850.5 | 500.0 | 7.70× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,010.0 | 260.0 | 7.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,700.0 | 1,900.0 | 7.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| linspace: endpoint=False | 512 samples | 5,590.1 | 720.0 | 7.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,100.0 | 1,800.0 | 7.83× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,590.1 | 330.0 | 7.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,735.0 | 730.0 | 7.86× faster |
| Output reuse: all | 8 × 3, float64 | 2,280.1 | 290.0 | 7.86× faster |
| Output reuse: prod | 512 × 3, float64 | 9,910.1 | 1,250.1 | 7.93× faster |
| Output reuse: amin | 8 × 3, float64 | 2,460.0 | 310.0 | 7.94× faster |
| interp.periodic | 3 elements | 11,197.6 | 1,402.0 | 7.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| linspace: dtype=int64 | 8 samples | 7,050.1 | 880.0 | 8.01× faster |
| Output reuse: amax | 512 × 3, float64 | 21,010.3 | 2,620.1 | 8.02× faster |
| Output reuse: nanmin | 512 × 3, float64 | 22,585.3 | 2,805.1 | 8.05× faster |
| Array protocol: repr | 1,024 int64 elements | 45,823.3 | 5,674.4 | 8.08× faster |
| Output reuse: amin | 512 × 3, float64 | 21,055.3 | 2,590.0 | 8.13× faster |
| Output reuse: nanmax | 512 × 3, float64 | 22,645.3 | 2,775.0 | 8.16× faster |
| Output reuse: any | 8 × 3, float64 | 2,340.1 | 285.0 | 8.21× faster |
| indices | 2 × 2 | 2,738.5 | 333.0 | 8.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| round | 3 elements | 1,398.4 | 168.2 | 8.31× faster |
| diagflat | 3 elements | 4,461.6 | 535.5 | 8.33× faster |
| linspace: retstep=True | 512 samples | 6,360.0 | 760.0 | 8.37× faster |
| linspace | 1,024 elements | 6,897.0 | 823.7 | 8.37× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,950.1 | 710.0 | 8.38× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,350.2 | 1,340.0 | 8.47× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,215.0 | 260.0 | 8.52× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,390.1 | 280.0 | 8.54× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,670.9 | 7,330.1 | 8.55× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,735.0 | 435.0 | 8.59× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,025.8 | 6,990.1 | 8.59× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,520.1 | 755.1 | 8.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,405.8 | 7,415.1 | 8.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,300.8 | 6,890.1 | 8.75× faster |
| prod | 3 elements | 1,718.5 | 196.0 | 8.77× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,930.8 | 7,045.1 | 8.79× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,100.8 | 6,800.1 | 8.84× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,985.8 | 6,980.1 | 8.88× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,650.8 | 6,455.0 | 8.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 64,190.8 | 7,175.1 | 8.95× faster |
| 2D vector squared distance | pre-existing rows | 1,226.2 | 135.8 | 9.03× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 67,660.9 | 7,470.1 | 9.06× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,715.8 | 6,355.1 | 9.08× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,830.8 | 7,130.1 | 9.09× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,765.7 | 6,350.1 | 9.10× faster |
| isposinf | 3 elements | 1,785.5 | 195.0 | 9.16× faster |
| cumsum | 3 elements | 1,955.5 | 213.5 | 9.16× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,480.9 | 7,015.1 | 9.19× faster |
| 3D vector squared distance | pre-existing rows | 1,230.3 | 133.8 | 9.20× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,100.1 | 660.0 | 9.24× faster |
| unique: return index | 8 elements | 6,220.1 | 660.0 | 9.42× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,395.0 | 250.0 | 9.58× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,160.4 | 3,750.0 | 9.64× faster |
| sum | 3 elements | 1,803.2 | 184.4 | 9.78× faster |
| clip | 3 elements | 2,449.7 | 249.9 | 9.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,025.9 | 6,500.1 | 9.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,400.0 | 9.86× faster |
| isclose | 1,024 elements | 23,382.3 | 2,369.5 | 9.87× faster |
| Arguments: unique options | 512 elements | 35,180.4 | 3,550.0 | 9.91× faster |
| amax | 3 elements | 1,649.5 | 166.0 | 9.94× faster |
| mean | 1,024 elements | 3,736.5 | 376.0 | 9.94× faster |
| amin | 3 elements | 1,660.7 | 166.0 | 10.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,535.1 | 350.0 | 10.10× faster |
| tile | 1,024 elements | 4,597.6 | 455.0 | 10.10× faster |
| cumprod | 3 elements | 1,943.9 | 192.0 | 10.12× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,620.0 | 355.0 | 10.20× faster |
| squared distance | 3 elements | 1,204.9 | 117.8 | 10.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,130.1 | 300.0 | 10.43× faster |
| any | 3 elements | 2,528.0 | 241.0 | 10.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.5 | 1,500.0 | 10.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,700.5 | 1,300.0 | 10.54× faster |
| linspace: dtype=float64 | 8 samples | 6,250.1 | 590.0 | 10.59× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,550.1 | 240.0 | 10.63× faster |
| determinant | 3 × 3 | 3,556.3 | 333.9 | 10.65× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,800.5 | 2,600.0 | 10.69× faster |
| linspace: dtype=bool | 8 samples | 6,725.0 | 620.0 | 10.85× faster |
| linspace: endpoint=False | 8 samples | 5,315.0 | 490.0 | 10.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,065.0 | 190.0 | 10.87× faster |
| linspace: retstep=True | 8 samples | 5,670.0 | 520.0 | 10.90× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 10,610.1 | 965.0 | 10.99× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,850.5 | 2,700.0 | 11.06× faster |
| 3D vector distance | pre-existing rows | 2,027.6 | 180.7 | 11.22× faster |
| linalg.det | 3 × 3 | 4,564.3 | 395.0 | 11.56× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,630.1 | 400.1 | 11.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 29,370.3 | 2,500.1 | 11.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,101.0 | 1,200.0 | 11.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 30,920.4 | 2,630.1 | 11.76× faster |
| 2D vector length (norm) | pre-existing rows | 1,567.2 | 132.8 | 11.80× faster |
| allclose | 1,024 elements | 24,432.3 | 2,041.0 | 11.97× faster |
| Output reuse: any | 512 × 3, float64 | 9,000.2 | 750.0 | 12.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 31,785.4 | 2,640.0 | 12.04× faster |
| 2D vector distance | pre-existing rows | 2,143.2 | 177.3 | 12.09× faster |
| any | 1,024 elements | 2,915.0 | 240.5 | 12.12× faster |
| Output reuse: all | 512 × 3, float64 | 9,930.1 | 805.1 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,801.0 | 1,200.0 | 12.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,225.1 | 420.0 | 12.44× faster |
| distance | 3 elements | 2,101.1 | 167.1 | 12.57× faster |
| 3D vector length (norm) | pre-existing rows | 1,575.3 | 124.5 | 12.65× faster |
| linalg.norm | 3 elements | 1,588.0 | 123.9 | 12.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 1,200.0 | 13.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,750.0 | 1,200.0 | 13.12× faster |
| all | 3 elements | 2,405.4 | 182.3 | 13.19× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,840.1 | 290.0 | 13.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,650.0 | 1,100.5 | 13.31× faster |
| nansum | 3 elements, finite/NaN | 4,952.6 | 371.0 | 13.35× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,790.1 | 280.0 | 13.54× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,700.1 | 270.0 | 13.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,150.0 | 1,100.0 | 13.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,700.0 | 1,100.0 | 14.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| Output reuse: mean | 8 × 3, float64 | 4,795.0 | 330.0 | 14.53× faster |
| unravel index | 1,024 elements | 14,801.2 | 1,017.5 | 14.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,980.3 | 1,490.0 | 14.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,300.5 | 900.0 | 14.78× faster |
| mean | 3 elements | 3,445.1 | 228.0 | 15.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,600.0 | 900.0 | 15.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 900.0 | 15.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 347,074.7 | 22,055.3 | 15.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.5 | 900.0 | 16.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,700.1 | 230.0 | 16.09× faster |
| argwhere | 3 elements | 3,006.1 | 186.7 | 16.10× faster |
| normalize | 3 elements | 2,589.6 | 158.9 | 16.30× faster |
| 2D vector normalization | pre-existing rows | 2,570.0 | 155.4 | 16.54× faster |
| 3D vector normalization | pre-existing rows | 2,619.1 | 156.9 | 16.69× faster |
| Output reuse: var | 8 × 3, float64 | 11,100.1 | 660.0 | 16.82× faster |
| linspace | 3 elements | 5,557.3 | 328.2 | 16.93× faster |
| tile | 3 elements | 3,872.6 | 227.5 | 17.02× faster |
| roll | 1,024 elements | 10,307.1 | 603.5 | 17.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,600.5 | 900.0 | 17.33× faster |
| Output reuse: std | 8 × 3, float64 | 11,520.2 | 655.0 | 17.59× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,820.1 | 320.0 | 18.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.5 | 800.0 | 18.38× faster |
| Array protocol: contains | 3 int64 elements | 1,871.2 | 101.3 | 18.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,000.0 | 850.0 | 18.82× faster |
| nanmax | 3 elements, finite/NaN | 3,447.0 | 179.5 | 19.20× faster |
| Arguments: unique equal nan | 8 elements | 10,765.2 | 560.0 | 19.22× faster |
| nanmin | 3 elements, finite/NaN | 3,356.0 | 174.0 | 19.29× faster |
| random.randint | 3 elements | 6,763.6 | 337.5 | 20.04× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,500.2 | 560.0 | 20.54× faster |
| unique: axis=0, return counts | 512 × 2 | 244,183.2 | 11,810.2 | 20.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,550.5 | 600.0 | 20.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.5 | 600.0 | 21.00× faster |
| Arguments: var correction | 8 × 3, float64 | 11,565.1 | 545.0 | 21.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,150.5 | 800.0 | 21.44× faster |
| roll | 3 elements | 9,342.1 | 435.5 | 21.45× faster |
| unique: return counts | 8 elements | 11,940.1 | 540.0 | 22.11× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,620.2 | 880.0 | 22.30× faster |
| unique: axis=0, return index | 512 × 2 | 256,208.4 | 11,470.1 | 22.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,450.0 | 600.0 | 22.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,450.5 | 600.0 | 22.42× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,480.1 | 510.0 | 22.51× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 279,853.8 | 12,190.1 | 22.96× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,965.2 | 520.1 | 23.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,245.2 | 530.0 | 23.10× faster |
| Arguments: std correction | 8 × 3, float64 | 11,910.2 | 500.0 | 23.82× faster |
| unique | 3 elements | 9,000.0 | 348.7 | 25.81× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,375.3 | 840.0 | 26.64× faster |
| Arguments: unique options | 8 elements | 22,680.3 | 830.0 | 27.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,500.0 | 600.0 | 27.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,350.0 | 550.0 | 27.91× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,500.0 | 600.0 | 29.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,201.0 | 500.0 | 30.40× faster |
| isclose | 3 elements | 17,566.7 | 552.5 | 31.79× faster |
| std | 3 elements | 11,781.7 | 324.0 | 36.36× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 55,470.7 | 1,015.0 | 54.65× faster |
| allclose | 3 elements | 20,292.8 | 359.5 | 56.45× faster |
| unique: axis=0, return index | 8 × 2 | 46,125.6 | 740.0 | 62.33× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 64,935.9 | 930.0 | 69.82× faster |
| unique: axis=0, return counts | 8 × 2 | 53,350.7 | 740.0 | 72.10× faster |
| 3D vector cross product | pre-existing rows | 21,953.3 | 167.3 | 131.22× faster |
| cross | 3 elements | 21,105.3 | 155.0 | 136.16× faster |
| Array protocol: repr | 3 int64 elements | 32,547.4 | 174.4 | 186.62× faster |
| coplanar | 4 points | 29,792.4 | 76.5 | 389.44× faster |
| coplanar | 1,024 points | 1,333,525.2 | 1,768.5 | 754.04× faster |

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
