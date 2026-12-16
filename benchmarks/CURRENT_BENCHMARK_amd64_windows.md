# nvarray full benchmark (amd64, windows)

**2026-12-15 18:54 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1974/1997**
Median nvarray vs NumPy: **2.53× faster** · Average nvarray vs NumPy: **4.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,440.0 | 1,660.0 | 1.15× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 4,000.0 | 1.14× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 9,199.5 | 10,273.0 | 1.12× slower |
| isfinite **NumPy wins** | 1,024 elements | 728.0 | 781.5 | 1.07× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,315.0 | 22,770.0 | 1.07× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,600.0 | 3,800.0 | 1.06× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 9,077.9 | 9,581.4 | 1.06× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,830.0 | 19,785.0 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,500.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 91.5 | 95.5 | 1.04× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,300.0 | 10,700.0 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,900.0 | 13,300.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 95.5 | 1.03× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 80,200.0 | 82,330.0 | 1.03× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,970.0 | 7,135.5 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,700.0 | 10,900.0 | 1.02× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 80,260.0 | 81,460.0 | 1.01× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 5,880.0 | 5,965.0 | 1.01× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 3,750.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 93.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.0 | 53.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 92.5 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,775.0 | 7,810.0 | 1.00× slower |
| Array method: tobytes | 1,024 elements | 248.6 | 248.3 | 1.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,250.0 | 10,200.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.7 | 53.4 | 1.01× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 3,700.0 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 9,050.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 4,200.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,225.0 | 28,495.0 | 1.03× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,400.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,155.0 | 9,850.0 | 1.03× faster |
| sin out | 512 elements | 2,870.0 | 2,780.0 | 1.03× faster |
| exp | 1,024 elements | 5,988.0 | 5,779.5 | 1.04× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 955.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 12,000.0 | 1.04× faster |
| pow | 1,024 elements | 17,773.5 | 17,105.0 | 1.04× faster |
| equal | 1,024 elements | 720.3 | 693.0 | 1.04× faster |
| greater equal | 1,024 elements | 714.8 | 687.2 | 1.04× faster |
| Array method: tobytes | 3 elements | 101.0 | 97.1 | 1.04× faster |
| not equal | 1,024 elements | 704.7 | 677.2 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,590.0 | 9,205.0 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,985.0 | 13,415.0 | 1.04× faster |
| log | 1,024 elements | 5,714.0 | 5,461.5 | 1.05× faster |
| power | 1,024 elements | 17,877.5 | 17,079.5 | 1.05× faster |
| sinh | 1,024 elements | 9,039.0 | 8,634.5 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,900.0 | 8,500.0 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 16,900.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 2,100.0 | 1.05× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 725.0 | 1.05× faster |
| divmod | 1,024 elements | 14,251.0 | 13,583.0 | 1.05× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,305.0 | 3,145.0 | 1.05× faster |
| less | 1,024 elements | 734.7 | 698.3 | 1.05× faster |
| arctan2 | 1,024 elements | 14,962.5 | 14,214.0 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 8,160.0 | 7,740.0 | 1.05× faster |
| arcsin | 1,024 elements | 7,736.5 | 7,293.0 | 1.06× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,680.0 | 8,180.0 | 1.06× faster |
| Output reuse: sinh | 512 × 3, float64 | 13,080.0 | 12,310.0 | 1.06× faster |
| less equal | 1,024 elements | 738.2 | 694.4 | 1.06× faster |
| Output reuse: tan | 512 × 3, float64 | 6,700.0 | 6,300.0 | 1.06× faster |
| greater | 1,024 elements | 714.7 | 671.5 | 1.06× faster |
| log10 | 1,024 elements | 6,140.0 | 5,764.0 | 1.07× faster |
| vecdot | 1,024 elements | 890.0 | 834.5 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 17,200.0 | 1.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,685.0 | 8,110.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,750.0 | 9,100.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 4,000.0 | 1.07× faster |
| Output reuse: power | 512 × 3, float64 | 28,780.0 | 26,720.0 | 1.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,800.0 | 1.08× faster |
| expm1 | 1,024 elements | 6,918.0 | 6,411.0 | 1.08× faster |
| Array method: tolist | 3 elements | 136.6 | 126.1 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 3,600.0 | 1.08× faster |
| bincount | 1,024 elements | 1,447.0 | 1,332.0 | 1.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 88,550.0 | 81,470.0 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,112.0 | 82,683.5 | 1.09× faster |
| arcsinh | 1,024 elements | 22,414.0 | 20,523.0 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,700.0 | 8,840.0 | 1.10× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,765.0 | 18,920.0 | 1.10× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,310.0 | 10,290.0 | 1.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,905.0 | 74,185.0 | 1.10× faster |
| hypot | 1,024 elements | 5,339.8 | 4,834.2 | 1.10× faster |
| log2 | 1,024 elements | 10,497.5 | 9,450.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 355.2 | 319.3 | 1.11× faster |
| logical not | 1,024 elements | 1,200.0 | 1,068.2 | 1.12× faster |
| arccos | 1,024 elements | 6,744.4 | 5,989.9 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,315.0 | 5,600.0 | 1.13× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 865.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,154.0 | 63,628.5 | 1.13× faster |
| Output reuse: cos | 512 × 3, float64 | 4,950.0 | 4,360.0 | 1.14× faster |
| sin | 1,024 elements | 4,294.2 | 3,764.8 | 1.14× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 8,500.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,263.0 | 68,336.0 | 1.15× faster |
| arctan | 1,024 elements | 6,689.0 | 5,816.5 | 1.15× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,675.0 | 11,875.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 17,306.5 | 15,019.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| cos | 1,024 elements | 4,355.8 | 3,774.3 | 1.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,550.0 | 1.15× faster |
| Output reuse: greater | 512 × 3, float64 | 1,000.0 | 860.0 | 1.16× faster |
| interp | 1,024 elements | 7,699.0 | 6,621.0 | 1.16× faster |
| tan | 1,024 elements | 7,027.8 | 6,017.3 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 213.0 | 181.5 | 1.17× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 830.0 | 1.17× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,725.3 | 2,303.5 | 1.18× faster |
| integer greater | 1,024 elements, int64 | 799.6 | 675.7 | 1.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 4,300.0 | 1.19× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 4,800.0 | 1.19× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 12,450.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,500.0 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,750.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: isnan | 512 × 3, float64 | 720.0 | 600.0 | 1.20× faster |
| integer less equal | 1,024 elements, int64 | 794.4 | 661.2 | 1.20× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,730.0 | 11,405.0 | 1.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,640.0 | 19,560.0 | 1.21× faster |
| integer less | 1,024 elements, int64 | 878.2 | 725.8 | 1.21× faster |
| integer greater equal | 1,024 elements, int64 | 782.5 | 645.5 | 1.21× faster |
| integer equal | 1,024 elements, int64 | 840.5 | 692.4 | 1.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,700.0 | 1.22× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,744.0 | 46,566.5 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,150.0 | 7,500.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,500.0 | 1.22× faster |
| floor divide | 1,024 elements | 15,053.5 | 12,304.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,400.0 | 8,500.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 875.0 | 715.0 | 1.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,250.0 | 5,100.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,500.0 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 249.0 | 202.0 | 1.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 3,000.0 | 1.23× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 850.0 | 1.24× faster |
| Output reuse: ceil | 512 × 3, float64 | 890.0 | 720.0 | 1.24× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,100.0 | 6,525.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,300.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,700.0 | 1.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,100.0 | 17,700.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,400.0 | 1.25× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,265.0 | 1,810.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,650.0 | 17,300.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,100.0 | 16,850.0 | 1.25× faster |
| Output reuse: less equal | 512 × 3, float64 | 980.0 | 780.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,650.0 | 3,700.0 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.0 | 650.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,600.0 | 18,700.0 | 1.26× faster |
| integer operator.equal | 1,024 elements, int64 | 834.6 | 660.4 | 1.26× faster |
| log1p | 1,024 elements | 9,744.5 | 7,704.5 | 1.26× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 8,300.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,900.0 | 16,500.0 | 1.27× faster |
| integer not equal | 1,024 elements, int64 | 962.0 | 758.1 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,680.0 | 1,320.0 | 1.27× faster |
| Array method: transpose | 3 elements | 251.5 | 197.0 | 1.28× faster |
| integer operator.less | 1,024 elements, int64 | 821.9 | 642.6 | 1.28× faster |
| logical and | 1,024 elements | 1,618.9 | 1,261.7 | 1.28× faster |
| random.uniform | 1,024 elements | 9,286.0 | 7,223.5 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sin | 512 × 3, float64 | 5,310.0 | 4,130.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 4,500.0 | 1.29× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 11,300.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,470.0 | 1,135.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,800.0 | 16,000.0 | 1.30× faster |
| Output reuse: sign | 512 × 3, float64 | 1,640.0 | 1,260.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,050.0 | 17,700.0 | 1.30× faster |
| Arguments: array copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| integer operator.not equal | 1,024 elements, int64 | 838.8 | 641.2 | 1.31× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,710.0 | 2,060.0 | 1.32× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,900.0 | 1.32× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,000.0 | 760.0 | 1.32× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 12,300.0 | 1.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,400.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,200.0 | 6,950.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,100.0 | 18,200.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,600.0 | 8,000.0 | 1.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 13,800.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.0 | 131.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,650.0 | 3,500.0 | 1.33× faster |
| add | 3 elements | 427.8 | 321.7 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,850.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.0 | 420.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,100.0 | 8,300.0 | 1.34× faster |
| Output reuse: trunc | 512 × 3, float64 | 870.0 | 650.0 | 1.34× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 530.0 | 1.34× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 12,300.0 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 11,900.0 | 1.34× faster |
| integer floor divide | 1,024 elements, int64 | 8,189.7 | 6,075.8 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,200.0 | 8,300.0 | 1.35× faster |
| isinf | 1,024 elements | 744.5 | 551.5 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,400.0 | 1.35× faster |
| integer operator.greater | 1,024 elements, int64 | 873.0 | 643.1 | 1.36× faster |
| fmax | 1,024 elements | 833.5 | 613.5 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,450.0 | 1,800.0 | 1.36× faster |
| operator.floordiv | 1,024 elements | 8,099.2 | 5,933.4 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,700.0 | 7,100.0 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 3,000.0 | 1.37× faster |
| integer operator.less equal | 1,024 elements, int64 | 876.3 | 640.7 | 1.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 13,300.0 | 1.37× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,565.0 | 18,670.0 | 1.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,900.0 | 11,600.0 | 1.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,550.0 | 1.37× faster |
| Arguments: bincount weights | 512 elements | 1,170.0 | 850.0 | 1.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 13,800.0 | 1.38× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 1,140.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,560.0 | 1,130.0 | 1.38× faster |
| fmin | 1,024 elements | 891.5 | 645.5 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,376.3 | 2,439.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,400.0 | 3,900.0 | 1.38× faster |
| fmin.different | 1,024 elements | 835.0 | 601.5 | 1.39× faster |
| Output reuse: invert | 512 × 3, int64 | 1,210.0 | 870.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,300.0 | 1.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 4,600.0 | 1.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,300.0 | 1.39× faster |
| copysign | 1,024 elements | 2,722.0 | 1,952.5 | 1.39× faster |
| integer operator.greater equal | 1,024 elements, int64 | 895.4 | 642.1 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 3,500.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 4,000.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| float64 | scalar 1,024 | 126.5 | 90.0 | 1.41× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,965.0 | 4,230.0 | 1.41× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,400.0 | 990.0 | 1.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,700.0 | 11,800.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,450.0 | 1.42× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 380.0 | 1.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 12,700.0 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,200.0 | 12,000.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,450.0 | 3,800.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,450.0 | 3,800.0 | 1.43× faster |
| integer negative | 1,024 elements, int64 | 692.8 | 482.5 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 12,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,250.0 | 11,300.0 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 410.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,750.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 11,500.0 | 1.44× faster |
| iterable | 1,024 elements | 135.0 | 93.5 | 1.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,090.0 | 2,140.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 13,900.0 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 3,800.0 | 1.45× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 380.0 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,350.0 | 13,300.0 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,500.0 | 13,400.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 3,500.0 | 1.46× faster |
| true divide | 1,024 elements | 1,028.4 | 704.5 | 1.46× faster |
| Arguments: fromiter count | 512 Python integers | 8,965.0 | 6,140.0 | 1.46× faster |
| isnan | 1,024 elements | 639.0 | 437.0 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 2,800.0 | 1.46× faster |
| maximum | 1,024 elements | 892.7 | 607.5 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,500.0 | 5,100.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 3,800.0 | 1.47× faster |
| divide | 1,024 elements | 1,041.3 | 703.2 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,750.0 | 3,200.0 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,600.0 | 13,200.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,500.0 | 1.49× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 350.0 | 1.49× faster |
| float64 | scalar 3 | 130.5 | 87.5 | 1.49× faster |
| Array method: reshape | 1,024 elements | 223.8 | 150.0 | 1.49× faster |
| sqrt | 1,024 elements | 1,291.1 | 865.1 | 1.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 3,800.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,800.0 | 5,200.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 3,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,900.0 | 13,900.0 | 1.50× faster |
| Output reuse: rint | 512 × 3, float64 | 880.0 | 585.0 | 1.50× faster |
| logical xor | 1,024 elements | 2,114.0 | 1,405.1 | 1.50× faster |
| random.randint | 1,024 elements | 12,057.0 | 8,012.5 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,300.0 | 1.51× faster |
| power | 3 elements | 477.8 | 315.9 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,900.0 | 1.51× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,370.0 | 905.0 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 350.0 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,700.0 | 14,300.0 | 1.52× faster |
| integer operator.negative | 1,024 elements, int64 | 715.6 | 471.1 | 1.52× faster |
| count nonzero | 1,024 elements | 1,039.0 | 683.5 | 1.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,280.0 | 840.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 3,800.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,400.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,255.9 | 2,773.2 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 4,300.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,900.0 | 1.54× faster |
| trunc | 1,024 elements | 803.5 | 522.0 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,500.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,500.0 | 4,850.0 | 1.55× faster |
| random.seed | seed value | 1,437.5 | 929.5 | 1.55× faster |
| operator.right shift | 1,024 elements | 2,134.7 | 1,376.0 | 1.55× faster |
| pow | 3 elements | 484.5 | 311.7 | 1.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,260.0 | 810.0 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,915.0 | 19,220.0 | 1.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 15,800.0 | 1.56× faster |
| integer maximum | 1,024 elements, int64 | 801.1 | 514.5 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 340.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,500.0 | 12,500.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,750.0 | 2,400.0 | 1.56× faster |
| fromiter | 1,024 elements | 18,137.0 | 11,576.0 | 1.57× faster |
| iterable | 3 elements | 146.0 | 93.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,500.0 | 1.57× faster |
| around.decimals | 1,024 elements | 4,011.5 | 2,550.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,300.0 | 1.58× faster |
| right shift | 1,024 elements | 1,931.0 | 1,225.4 | 1.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,655.0 | 1,050.0 | 1.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,300.0 | 16,050.0 | 1.58× faster |
| Array method: ravel | 1,024 elements | 151.4 | 95.6 | 1.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,110.0 | 1,960.0 | 1.59× faster |
| Output reuse: stack | 512 × 3, float64 | 7,460.0 | 4,700.0 | 1.59× faster |
| integer minimum | 1,024 elements, int64 | 827.8 | 520.2 | 1.59× faster |
| ceil | 1,024 elements | 725.8 | 455.6 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,700.0 | 1.59× faster |
| arange | 1,024 elements | 775.6 | 486.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 9,140.0 | 5,700.0 | 1.60× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,895.0 | 3,050.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| Output reuse: clip | 512 × 3, float64 | 2,865.0 | 1,780.0 | 1.61× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,160.0 | 720.0 | 1.61× faster |
| minimum | 1,024 elements | 1,039.8 | 644.5 | 1.61× faster |
| where(condition): 1d | 8 elements | 420.0 | 260.0 | 1.62× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,800.0 | 14,100.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,400.0 | 1.62× faster |
| Array method: ravel | 3 elements | 151.5 | 93.6 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,050.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 1,020.0 | 630.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,900.0 | 1.62× faster |
| sqrt out | 512 elements | 940.0 | 580.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,100.0 | 16,100.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.0 | 13,800.0 | 1.62× faster |
| round.decimals | 1,024 elements | 4,049.0 | 2,493.5 | 1.62× faster |
| atleast 1d | 1,024 elements | 301.0 | 185.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,400.0 | 7,000.0 | 1.63× faster |
| multiply | 3 elements | 429.1 | 263.3 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,250.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,500.0 | 15,000.0 | 1.63× faster |
| atleast 1d | 3 elements | 301.5 | 184.5 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,050.0 | 15,300.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,300.0 | 13,000.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,400.0 | 16,100.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,650.0 | 13,200.0 | 1.64× faster |
| Array method: reshape | 3 elements | 219.7 | 133.9 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,850.0 | 14,500.0 | 1.64× faster |
| subtract | 3 elements | 424.7 | 257.8 | 1.65× faster |
| mod | 3 elements | 498.1 | 301.7 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 3,300.0 | 1.65× faster |
| Array method: prod | 1,024 elements | 1,866.5 | 1,130.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.0 | 13,800.0 | 1.65× faster |
| floor | 1,024 elements | 729.6 | 441.6 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,500.0 | 13,600.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 3,500.0 | 1.66× faster |
| remainder | 3 elements | 463.0 | 279.3 | 1.66× faster |
| add | 1,024 elements | 998.1 | 600.3 | 1.66× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| var | 1,024 elements | 10,883.5 | 6,528.5 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,550.0 | 16,500.0 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 5,405.0 | 3,230.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| frombuffer.writable | 1,024 elements | 263.0 | 156.5 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,900.0 | 14,800.0 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| signbit | 1,024 elements | 682.5 | 404.5 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,050.0 | 2,400.0 | 1.69× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,100.0 | 11,300.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,100.0 | 4,200.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 1,590.0 | 940.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,600.0 | 1.69× faster |
| rint | 1,024 elements | 806.5 | 476.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: round | 512 × 3, float64 | 1,650.0 | 970.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 3,700.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,050.0 | 10,600.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,300.0 | 12,500.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,500.0 | 4,400.0 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,400.0 | 14,900.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,900.0 | 10,500.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 3,400.0 | 1.71× faster |
| Output reuse: isfinite | 512 × 3, float64 | 770.0 | 450.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| unique | 1,024 elements | 13,569.0 | 7,896.6 | 1.72× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,600.0 | 11,400.0 | 1.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,500.0 | 1.72× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| bitwise or | 1,024 elements | 1,154.2 | 669.3 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,800.0 | 5,100.0 | 1.73× faster |
| linalg.norm | 1,024 elements | 1,554.4 | 900.1 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 3,300.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,061.2 | 614.3 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 3,700.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 3,400.0 | 1.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,400.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 3,800.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,318.1 | 4,210.3 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,300.0 | 1.74× faster |
| nvarray | 3 elements | 192.2 | 110.4 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,900.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,600.0 | 12,400.0 | 1.74× faster |
| integer abs | 1,024 elements, int64 | 1,072.1 | 614.4 | 1.74× faster |
| Arguments: fromiter count | 8 Python integers | 760.0 | 435.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 3,690.2 | 2,107.0 | 1.75× faster |
| diagonal | 1 × 3 | 797.5 | 454.5 | 1.75× faster |
| Output reuse: square | 512 × 3, float64 | 860.0 | 490.0 | 1.76× faster |
| zeros | 1,024 elements | 331.6 | 188.9 | 1.76× faster |
| logical or | 1,024 elements | 1,576.2 | 897.5 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,500.0 | 1.76× faster |
| Output reuse: floor divide | 8 × 3, float64 | 970.0 | 550.0 | 1.76× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 850.0 | 1.76× faster |
| frombuffer | 1,024 elements | 277.5 | 157.0 | 1.77× faster |
| var | 3 elements | 9,086.0 | 5,117.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,600.0 | 5,400.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,145.0 | 2,330.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,300.0 | 1.78× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,350.0 | 3,000.0 | 1.78× faster |
| negative | 1,024 elements | 695.5 | 389.8 | 1.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,350.0 | 1.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,849.5 | 1,593.4 | 1.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 950.0 | 1.79× faster |
| frombuffer.writable | 3 elements | 273.0 | 152.5 | 1.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,110.0 | 15,130.0 | 1.79× faster |
| zeros | 3 elements | 191.2 | 106.3 | 1.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,710.0 | 950.0 | 1.80× faster |
| empty | 3 elements | 189.4 | 105.2 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,000.0 | 6,100.0 | 1.80× faster |
| ndim | 1,024 elements | 220.0 | 122.0 | 1.80× faster |
| diagonal | 32 × 32 | 821.0 | 454.5 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,100.0 | 1.81× faster |
| ndim | 3 elements | 220.5 | 122.0 | 1.81× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| floor divide | 3 elements | 462.7 | 255.9 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,625.1 | 1,450.8 | 1.81× faster |
| frombuffer | 3 elements | 276.0 | 152.5 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,630.2 | 1,452.9 | 1.81× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,415.0 | 15,120.0 | 1.81× faster |
| concatenate | 3 elements | 787.5 | 434.0 | 1.81× faster |
| matmul | 1,024 elements | 1,150.1 | 633.8 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,400.0 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,495.0 | 15,075.0 | 1.82× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,790.0 | 980.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| abs | 1,024 elements | 724.5 | 394.9 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,101.0 | 599.5 | 1.84× faster |
| trunc | 3 elements | 436.5 | 237.5 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,100.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| Arguments: take clip | 8 × 3, float64 | 1,160.0 | 630.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,000.0 | 3,800.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,250.0 | 6,100.0 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| sign | 1,024 elements | 1,581.1 | 855.2 | 1.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,000.0 | 5,400.0 | 1.85× faster |
| squeeze | 1 × 3 | 389.0 | 210.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 750.0 | 1.87× faster |
| absolute | 1,024 elements | 730.4 | 390.9 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,680.0 | 15,250.0 | 1.88× faster |
| normalize | 1,024 elements | 3,456.3 | 1,837.2 | 1.88× faster |
| fromiter | 3 elements | 650.0 | 345.5 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 492.7 | 261.3 | 1.89× faster |
| copysign | 3 elements | 449.5 | 238.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,700.0 | 1.89× faster |
| integer power | 1,024 elements, int64 | 2,207.2 | 1,166.5 | 1.89× faster |
| fmin | 3 elements | 457.0 | 241.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,175.0 | 620.0 | 1.90× faster |
| interp.periodic | 1,024 elements | 50,736.0 | 26,765.0 | 1.90× faster |
| isscalar | 3 elements | 618.0 | 326.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,900.0 | 1.90× faster |
| true divide | 3 elements | 432.9 | 228.2 | 1.90× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,950.0 | 1.90× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 390.0 | 1.90× faster |
| empty like | 3 elements | 333.0 | 175.5 | 1.90× faster |
| Array method: min | 1,024 elements | 913.5 | 481.3 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,207.8 | 1,162.9 | 1.90× faster |
| divide | 3 elements | 421.3 | 221.9 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| arcsinh | 3 elements | 503.0 | 264.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| rint | 3 elements | 402.0 | 210.5 | 1.91× faster |
| subtract | 1,024 elements | 834.2 | 436.4 | 1.91× faster |
| square | 3 elements | 433.0 | 226.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,300.0 | 1.91× faster |
| nvarray | 1,024 elements | 333.0 | 173.8 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,500.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,650.0 | 1,900.0 | 1.92× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,670.0 | 7,105.0 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,378.7 | 716.3 | 1.92× faster |
| Array method: max | 1,024 elements | 905.9 | 469.1 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 750.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 800.0 | 1.94× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| multiply | 1,024 elements | 835.0 | 430.9 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,050.0 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 469.9 | 240.8 | 1.95× faster |
| sin out | 8 elements | 410.0 | 210.0 | 1.95× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| bitwise xor | 1,024 elements | 1,110.7 | 563.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 3,700.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,700.0 | 3,900.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,100.0 | 4,100.0 | 1.98× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 410.0 | 1.98× faster |
| fmax | 3 elements | 481.5 | 243.5 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 468.6 | 236.4 | 1.98× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,705.0 | 11,915.0 | 1.99× faster |
| broadcast arrays | 3 elements | 1,390.0 | 698.0 | 1.99× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,415.0 | 710.0 | 1.99× faster |
| size | 3 elements | 270.5 | 135.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,200.0 | 4,100.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 950.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 250.0 | 2.00× faster |
| exp | 3 elements | 457.5 | 228.5 | 2.00× faster |
| left shift | 1,024 elements | 1,632.4 | 815.2 | 2.00× faster |
| 2D vector addition | pre-existing rows | 471.1 | 235.1 | 2.00× faster |
| bitwise and | 1,024 elements | 1,210.5 | 603.3 | 2.01× faster |
| isscalar | 1,024 elements | 630.5 | 314.0 | 2.01× faster |
| 3D vector addition | pre-existing rows | 481.1 | 238.9 | 2.01× faster |
| atleast 2d | 3 elements | 552.0 | 273.5 | 2.02× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 870.0 | 430.0 | 2.02× faster |
| Output reuse: negative | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| sinh | 3 elements | 454.5 | 224.5 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,950.0 | 12,800.0 | 2.03× faster |
| array | 3 elements | 379.6 | 187.0 | 2.03× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,340.0 | 660.0 | 2.03× faster |
| atleast 2d | 1,024 elements | 555.0 | 273.0 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 17,500.0 | 8,600.0 | 2.03× faster |
| empty | 1,024 elements | 236.6 | 116.2 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,750.0 | 3,800.0 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 480.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,200.0 | 8,900.0 | 2.04× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 840.0 | 410.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,800.0 | 3,800.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,720.0 | 2,780.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,350.0 | 2,600.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,265.0 | 2,070.0 | 2.06× faster |
| remainder | 1,024 elements | 14,944.5 | 7,252.5 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 16,900.0 | 8,200.0 | 2.06× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,340.0 | 650.0 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 12,800.0 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,415.0 | 1,170.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 492.4 | 238.2 | 2.07× faster |
| Output reuse: abs | 512 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| operator.left shift | 1,024 elements | 1,825.4 | 881.9 | 2.07× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,650.0 | 2.08× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,950.0 | 6,705.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,540.0 | 740.0 | 2.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| operator.xor | 1,024 elements | 1,128.5 | 541.6 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 235.0 | 2.09× faster |
| Array method: copy | 3 elements | 279.3 | 133.7 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| square | 1,024 elements | 810.5 | 387.0 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 2,584.9 | 1,234.1 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| Array method: flatten | 3 elements | 285.6 | 136.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| mod | 1,024 elements | 15,679.0 | 7,464.6 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,420.0 | 2,580.0 | 2.10× faster |
| Output reuse: take | 8 × 3, float64 | 1,850.0 | 880.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| arctan | 3 elements | 442.5 | 210.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| expm1 | 3 elements | 460.5 | 217.5 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,460.0 | 2,105.0 | 2.12× faster |
| arcsin | 3 elements | 468.5 | 220.5 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 3,150.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 439.6 | 206.6 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,300.0 | 2.13× faster |
| logical xor | 3 elements | 455.1 | 213.5 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| fmin.different | 3 elements | 428.0 | 200.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,900.0 | 3,700.0 | 2.14× faster |
| integer multiply | 1,024 elements, int64 | 1,136.4 | 531.7 | 2.14× faster |
| array equal | 1,024 elements | 2,469.5 | 1,155.0 | 2.14× faster |
| integer not equal | 3 elements, int64 | 434.3 | 203.1 | 2.14× faster |
| bincount | 3 elements | 413.5 | 193.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,095.0 | 510.0 | 2.15× faster |
| log2 | 3 elements | 452.5 | 210.5 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,200.0 | 8,000.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,500.0 | 8,600.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 3,300.0 | 2.15× faster |
| bitwise not | 1,024 elements | 1,036.5 | 481.7 | 2.15× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 650.0 | 2.15× faster |
| log10 | 3 elements | 446.0 | 207.0 | 2.15× faster |
| 3D vector component-wise division | pre-existing rows | 467.5 | 216.9 | 2.16× faster |
| fabs | 3 elements | 502.5 | 233.0 | 2.16× faster |
| concatenate | 1,024 elements | 1,373.5 | 634.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,350.0 | 11,700.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,140.0 | 2,370.0 | 2.17× faster |
| logical or | 3 elements | 434.4 | 200.2 | 2.17× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,150.0 | 14,345.0 | 2.17× faster |
| bitwise invert | 1,024 elements | 1,062.5 | 489.2 | 2.17× faster |
| log1p | 3 elements | 480.0 | 221.0 | 2.17× faster |
| invert | 1,024 elements | 1,042.4 | 479.7 | 2.17× faster |
| degrees | 3 elements | 389.1 | 179.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 910.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,110.0 | 510.0 | 2.18× faster |
| rad2deg | 3 elements | 390.2 | 178.6 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D vector component-wise division | pre-existing rows | 461.9 | 211.1 | 2.19× faster |
| Output reuse: signbit | 8 × 3, float64 | 405.0 | 185.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,100.0 | 2.19× faster |
| log | 3 elements | 441.5 | 201.5 | 2.19× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,570.0 | 715.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,150.0 | 2,800.0 | 2.20× faster |
| isinf | 3 elements | 405.5 | 184.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,475.0 | 1,125.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| dot | 1,024 elements | 812.1 | 367.8 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,300.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,550.0 | 12,000.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| deg2rad | 3 elements | 389.2 | 175.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,600.0 | 11,900.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,300.0 | 10,800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 1,170.0 | 520.0 | 2.25× faster |
| prod | 1,024 elements | 2,410.5 | 1,070.0 | 2.25× faster |
| radians | 3 elements | 397.7 | 176.4 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,400.0 | 10,800.0 | 2.26× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 270.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,650.0 | 2,500.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,650.0 | 10,900.0 | 2.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,900.0 | 5,700.0 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| integer remainder | 1,024 elements, int64 | 8,043.7 | 3,552.6 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,700.0 | 2.26× faster |
| Output reuse: amin | 512 × 3, float64 | 15,260.0 | 6,735.0 | 2.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,050.0 | 6,200.0 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 6,657.4 | 2,932.9 | 2.27× faster |
| integer equal | 3 elements, int64 | 455.4 | 200.6 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,850.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,950.0 | 3,500.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,500.0 | 11,650.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,350.0 | 10,700.0 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| integer remainder | 3 elements, int64 | 434.8 | 190.1 | 2.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,135.0 | 1,370.0 | 2.29× faster |
| in-place mod | 1,024 elements | 8,700.0 | 3,800.0 | 2.29× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,535.0 | 670.0 | 2.29× faster |
| integer greater | 3 elements, int64 | 423.3 | 184.6 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 6,200.0 | 2,700.0 | 2.30× faster |
| integer mod | 3 elements, int64 | 454.9 | 198.0 | 2.30× faster |
| flip | 3 elements | 695.0 | 302.5 | 2.30× faster |
| cumprod | 1,024 elements | 5,012.9 | 2,176.0 | 2.30× faster |
| integer operator.invert | 1,024 elements, int64 | 1,058.4 | 459.1 | 2.31× faster |
| argmax | 1,024 elements | 1,246.0 | 539.5 | 2.31× faster |
| empty like | 1,024 elements | 387.0 | 167.5 | 2.31× faster |
| integer less equal | 3 elements, int64 | 454.2 | 196.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| right shift | 3 elements | 421.6 | 182.0 | 2.32× faster |
| integer power | 3 elements, int64 | 420.4 | 181.4 | 2.32× faster |
| integer pow | 3 elements, int64 | 419.3 | 180.9 | 2.32× faster |
| signbit | 3 elements | 403.5 | 174.0 | 2.32× faster |
| integer floor divide | 3 elements, int64 | 472.2 | 203.5 | 2.32× faster |
| bitwise and | 3 elements | 450.6 | 194.0 | 2.32× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,580.0 | 680.0 | 2.32× faster |
| integer mod | 1,024 elements, int64 | 8,612.1 | 3,700.7 | 2.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,630.0 | 700.0 | 2.33× faster |
| left shift | 3 elements | 420.0 | 180.2 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 2,650.0 | 2.34× faster |
| Output reuse: remainder | 8 × 3, float64 | 960.0 | 410.0 | 2.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,750.0 | 2.34× faster |
| bitwise xor | 3 elements | 420.9 | 179.4 | 2.35× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,767.1 | 3,733.7 | 2.35× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,323.3 | 563.2 | 2.35× faster |
| isnan | 3 elements | 396.0 | 168.5 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,460.0 | 620.0 | 2.35× faster |
| array split | 1,024 elements | 7,496.5 | 3,180.0 | 2.36× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,220.9 | 517.6 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| arctan2 | 3 elements | 554.3 | 234.4 | 2.36× faster |
| equal | 3 elements | 443.3 | 187.3 | 2.37× faster |
| split | 1,024 elements | 8,167.0 | 3,447.5 | 2.37× faster |
| not equal | 3 elements | 440.9 | 186.1 | 2.37× faster |
| minimum | 3 elements | 447.7 | 188.8 | 2.37× faster |
| greater equal | 3 elements | 439.4 | 185.1 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 3,200.0 | 2.38× faster |
| isfinite | 3 elements | 436.5 | 183.5 | 2.38× faster |
| integer multiply | 3 elements, int64 | 422.9 | 177.1 | 2.39× faster |
| integer add | 3 elements, int64 | 424.0 | 177.5 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| sqrt out | 8 elements | 430.0 | 180.0 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: amax | 512 × 3, float64 | 15,675.0 | 6,560.0 | 2.39× faster |
| integer greater equal | 3 elements, int64 | 441.6 | 184.5 | 2.39× faster |
| column stack | 1,024 elements | 3,331.5 | 1,389.0 | 2.40× faster |
| less | 3 elements | 444.6 | 185.3 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 1,600.0 | 2.41× faster |
| integer subtract | 3 elements, int64 | 423.8 | 176.1 | 2.41× faster |
| Array method: astype | 3 elements | 400.5 | 166.3 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,950.0 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| greater | 3 elements | 447.0 | 185.3 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| less equal | 3 elements | 448.1 | 184.7 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| copy | 3 elements | 536.5 | 220.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,300.0 | 3,000.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,780.0 | 730.0 | 2.44× faster |
| ceil | 3 elements | 399.5 | 163.8 | 2.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,930.0 | 1,610.0 | 2.44× faster |
| Output reuse: right shift | 8 × 3, int64 | 830.0 | 340.0 | 2.44× faster |
| logical and | 3 elements | 436.6 | 178.5 | 2.45× faster |
| around.decimals | 3 elements | 2,619.0 | 1,070.5 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,900.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| integer operator.bitwise and | 3 elements, int64 | 508.3 | 207.3 | 2.45× faster |
| operator.left shift | 3 elements | 475.7 | 194.0 | 2.45× faster |
| Array method: astype | 1,024 elements | 1,089.0 | 444.0 | 2.45× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 330.0 | 2.45× faster |
| maximum | 3 elements | 470.9 | 191.7 | 2.46× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,450.0 | 590.0 | 2.46× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,650.0 | 1,480.0 | 2.47× faster |
| bitwise or | 3 elements | 445.8 | 180.6 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| floor | 3 elements | 400.2 | 161.9 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,800.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,900.0 | 2.47× faster |
| operator.matmul | 1,024 elements | 997.0 | 402.5 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,300.0 | 2.48× faster |
| hypot | 3 elements | 429.9 | 173.1 | 2.48× faster |
| where(condition): 2d | 512 × 2 | 6,385.0 | 2,570.0 | 2.48× faster |
| Array method: flatten | 1,024 elements | 519.2 | 208.9 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,350.0 | 2,150.0 | 2.49× faster |
| arange | 3 elements | 446.2 | 179.1 | 2.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 2,100.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 2,100.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,250.0 | 900.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 180.0 | 2.50× faster |
| integer divmod | 3 elements, int64 | 1,176.0 | 469.1 | 2.51× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,450.0 | 21,250.0 | 2.52× faster |
| inner | 1,024 elements | 1,001.0 | 397.5 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,900.0 | 2.53× faster |
| Array method: copy | 1,024 elements | 518.1 | 204.9 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| squared length | 1,024 elements | 903.7 | 357.0 | 2.53× faster |
| array equiv | 1,024 elements | 2,915.5 | 1,151.5 | 2.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 300.0 | 2.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,990.0 | 1,180.0 | 2.53× faster |
| round.decimals | 3 elements | 2,615.5 | 1,031.5 | 2.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| integer less | 3 elements, int64 | 566.8 | 223.3 | 2.54× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,400.0 | 21,800.0 | 2.54× faster |
| flatnonzero | 1,024 elements | 4,593.5 | 1,807.5 | 2.54× faster |
| size | 1,024 elements | 348.0 | 136.5 | 2.55× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| squared distance | 1,024 elements | 1,946.9 | 763.3 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,150.0 | 450.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 350.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| array split | 3 elements | 6,463.0 | 2,501.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 2,050.0 | 2.59× faster |
| nanmin | 1,024 elements, finite/NaN | 3,137.5 | 1,212.5 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.remainder | 3 elements, int64 | 490.3 | 188.3 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 438.0 | 168.0 | 2.61× faster |
| nanmax | 1,024 elements, finite/NaN | 3,174.5 | 1,217.5 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 466.8 | 178.3 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,200.0 | 2.64× faster |
| indices | 32 × 32 | 3,973.0 | 1,506.0 | 2.64× faster |
| operator.floordiv | 3 elements | 491.8 | 186.4 | 2.64× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 2,000.0 | 2.65× faster |
| integer operator.power | 3 elements, int64 | 482.3 | 182.0 | 2.65× faster |
| transpose | 1 × 3 | 434.0 | 163.5 | 2.65× faster |
| result type | 3 elements | 216.7 | 81.4 | 2.66× faster |
| result type | 1,024 elements | 217.1 | 81.5 | 2.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| arccos | 3 elements | 405.9 | 151.9 | 2.67× faster |
| tan | 3 elements | 399.1 | 149.2 | 2.67× faster |
| transpose | 16 × 64 | 425.5 | 159.0 | 2.68× faster |
| split | 3 elements | 7,195.5 | 2,683.0 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,900.0 | 2.68× faster |
| shape | 3 elements | 250.0 | 93.0 | 2.69× faster |
| shape | 1,024 elements | 251.5 | 93.0 | 2.70× faster |
| Arguments: searchsorted right | 512 elements | 1,110.0 | 410.0 | 2.71× faster |
| operator.right shift | 3 elements | 502.9 | 185.7 | 2.71× faster |
| sin | 3 elements | 392.2 | 144.8 | 2.71× faster |
| Arguments: interp period | 512 elements | 21,295.0 | 7,860.0 | 2.71× faster |
| integer operator.bitwise or | 3 elements, int64 | 496.6 | 183.2 | 2.71× faster |
| count nonzero | 3 elements | 310.5 | 114.5 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| cos | 3 elements | 399.8 | 147.0 | 2.72× faster |
| array equal | 3 elements | 1,568.5 | 576.5 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 4,700.0 | 2.72× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,145.0 | 420.0 | 2.73× faster |
| nonzero | 3 elements | 653.0 | 239.5 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| bitwise not | 3 elements | 386.9 | 141.2 | 2.74× faster |
| bitwise invert | 3 elements | 396.8 | 144.3 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,750.0 | 5,000.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,800.0 | 3,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,887.0 | 12,686.0 | 2.75× faster |
| unravel index | 3 elements | 863.5 | 313.0 | 2.76× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 1,040.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 391.4 | 141.5 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,200.0 | 2.77× faster |
| integer minimum | 3 elements, int64 | 422.3 | 152.1 | 2.78× faster |
| Output reuse: multiply | 8 × 3, float64 | 640.0 | 230.0 | 2.78× faster |
| invert | 3 elements | 393.3 | 141.3 | 2.78× faster |
| operator.xor | 3 elements | 468.4 | 168.2 | 2.78× faster |
| Output reuse: sum | 512 × 3, float64 | 7,655.0 | 2,745.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,850.0 | 4,600.0 | 2.79× faster |
| integer negative | 3 elements, int64 | 396.6 | 141.9 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,400.0 | 500.0 | 2.80× faster |
| operator.divmod | 3 elements | 1,261.0 | 450.2 | 2.80× faster |
| integer absolute | 3 elements, int64 | 392.4 | 140.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| positive | 3 elements | 394.5 | 140.3 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 2,200.0 | 2.82× faster |
| integer abs | 3 elements, int64 | 397.3 | 140.5 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 9,900.0 | 3,500.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,700.0 | 600.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| integer maximum | 3 elements, int64 | 430.4 | 151.9 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,550.0 | 2.84× faster |
| sign | 3 elements | 414.5 | 146.0 | 2.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,275.0 | 800.0 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,600.0 | 2.85× faster |
| in-place right shift | 1,024 elements | 1,850.0 | 650.0 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 472.3 | 165.8 | 2.85× faster |
| integer operator.greater equal | 3 elements, int64 | 478.9 | 168.1 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 472.7 | 165.7 | 2.85× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,406.8 | 492.6 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,400.0 | 2.86× faster |
| integer operator.greater | 3 elements, int64 | 470.2 | 164.3 | 2.86× faster |
| integer operator.subtract | 3 elements, int64 | 469.2 | 162.9 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.not equal | 3 elements, int64 | 470.3 | 162.7 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,250.0 | 2,500.0 | 2.90× faster |
| reshape | 1,024 elements | 907.0 | 311.5 | 2.91× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Array protocol: iter | 1,024 int64 elements | 37,592.0 | 12,886.0 | 2.92× faster |
| linspace: dtype=float64 | 512 samples | 6,360.0 | 2,180.0 | 2.92× faster |
| integer operator.add | 3 elements, int64 | 470.1 | 160.7 | 2.93× faster |
| nonzero | 1,024 elements | 4,935.0 | 1,682.5 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,700.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,100.0 | 6,150.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| interp.unordered | 1,024 elements | 42,735.5 | 14,469.0 | 2.95× faster |
| Output reuse: maximum | 8 × 3, float64 | 650.0 | 220.0 | 2.95× faster |
| Output reuse: minimum | 8 × 3, float64 | 650.0 | 220.0 | 2.95× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,100.0 | 6,100.0 | 2.97× faster |
| 2D vector unary plus | pre-existing rows | 424.9 | 143.1 | 2.97× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,150.0 | 5,100.0 | 2.97× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 780.0 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,700.0 | 4,600.0 | 2.98× faster |
| argmin | 1,024 elements | 1,210.0 | 405.5 | 2.98× faster |
| 3D vector absolute value | pre-existing rows | 406.5 | 135.7 | 3.00× faster |
| absolute | 3 elements | 403.6 | 134.7 | 3.00× faster |
| where | 1,024 elements | 2,187.9 | 729.5 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: round | 8 × 3, float64 | 1,200.0 | 400.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,700.0 | 5,200.0 | 3.02× faster |
| abs | 3 elements | 406.7 | 134.5 | 3.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,965.0 | 980.0 | 3.03× faster |
| 2D vector absolute value | pre-existing rows | 406.7 | 134.1 | 3.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,550.0 | 1,500.0 | 3.03× faster |
| integer subtract | 1,024 elements, int64 | 1,100.5 | 361.8 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,360.0 | 1,100.0 | 3.05× faster |
| negative | 3 elements | 402.7 | 131.4 | 3.06× faster |
| logical not | 3 elements | 407.3 | 132.4 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| squeeze | 1 × 16 × 64 | 488.5 | 158.0 | 3.09× faster |
| integer add | 1,024 elements, int64 | 1,128.7 | 364.2 | 3.10× faster |
| integer operator.less | 3 elements, int64 | 503.8 | 162.0 | 3.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| linspace: retstep=True | 512 samples | 5,780.0 | 1,855.0 | 3.12× faster |
| flip | 1,024 elements | 907.0 | 290.0 | 3.13× faster |
| unique: return counts | 512 elements | 14,430.0 | 4,610.0 | 3.13× faster |
| copy | 1,024 elements | 909.5 | 290.0 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| integer operator.positive | 3 elements, int64 | 412.8 | 130.6 | 3.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.0 | 4,200.0 | 3.17× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: divide | 8 × 3, float64 | 760.0 | 240.0 | 3.17× faster |
| bool | scalar 1,024 | 273.0 | 86.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,400.0 | 3,900.0 | 3.18× faster |
| 3D vector unary plus | pre-existing rows | 424.1 | 133.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,850.0 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,500.0 | 3,900.0 | 3.21× faster |
| vstack | 3 elements | 2,347.5 | 732.0 | 3.21× faster |
| diag | 3 elements | 1,276.5 | 398.0 | 3.21× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,140.0 | 4,390.0 | 3.22× faster |
| take | 1,024 elements | 4,289.5 | 1,331.5 | 3.22× faster |
| linspace: dtype=bool | 512 samples | 7,410.0 | 2,300.0 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 4,250.0 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,000.0 | 3.23× faster |
| Array method: all | 1,024 elements | 2,759.8 | 854.8 | 3.23× faster |
| array equiv | 3 elements | 1,954.5 | 605.0 | 3.23× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,180.0 | 365.0 | 3.23× faster |
| integer operator.invert | 3 elements, int64 | 414.1 | 127.9 | 3.24× faster |
| sqrt | 3 elements | 442.8 | 136.4 | 3.25× faster |
| linspace: endpoint=False | 512 samples | 5,035.0 | 1,550.0 | 3.25× faster |
| bool | scalar 3 | 274.5 | 84.5 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: less | 8 × 3, float64 | 685.0 | 210.0 | 3.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 950.0 | 3.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,870.0 | 1,185.0 | 3.27× faster |
| Arguments: index range | 512 × 3, float64 | 30,140.0 | 9,215.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 582.0 | 177.5 | 3.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,410.0 | 735.0 | 3.28× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| linspace: dtype=int64 | 512 samples | 8,130.0 | 2,470.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,850.0 | 3,600.0 | 3.29× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,350.0 | 2,840.0 | 3.29× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,139.4 | 345.6 | 3.30× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,090.0 | 330.0 | 3.30× faster |
| random.rand | 3 elements | 688.0 | 208.0 | 3.31× faster |
| flatnonzero | 3 elements | 1,101.5 | 333.0 | 3.31× faster |
| isclose | 1,024 elements | 19,377.0 | 5,847.0 | 3.31× faster |
| diff | 3 elements | 2,120.5 | 639.0 | 3.32× faster |
| Array method: prod | 3 elements | 726.0 | 218.0 | 3.33× faster |
| column stack | 3 elements | 1,963.5 | 589.5 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| integer operator.negative | 3 elements, int64 | 433.9 | 130.0 | 3.34× faster |
| isneginf | 1,024 elements | 2,690.0 | 805.0 | 3.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,350.0 | 1,900.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,700.0 | 3,500.0 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| integer operator.absolute | 3 elements, int64 | 419.5 | 124.6 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| sort | 3 elements, non-monotonic | 966.5 | 286.0 | 3.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| fliplr | 3 elements | 426.0 | 126.0 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,200.0 | 3,900.0 | 3.38× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,350.0 | 1,875.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,200.0 | 3,300.0 | 3.39× faster |
| frombuffer.offset | 3 elements | 576.0 | 169.5 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: index range | 8 × 3, float64 | 2,210.0 | 650.0 | 3.40× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| Array method: min | 3 elements | 680.0 | 199.3 | 3.41× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,425.0 | 710.0 | 3.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 820.0 | 240.0 | 3.42× faster |
| Array method: max | 3 elements | 685.4 | 200.0 | 3.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 700.0 | 3.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,190.0 | 930.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,700.0 | 3,400.0 | 3.44× faster |
| distance | 1,024 elements | 2,685.4 | 780.3 | 3.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| Array method: sum | 1,024 elements | 960.0 | 278.1 | 3.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,520.0 | 730.0 | 3.45× faster |
| vstack | 1,024 elements | 2,909.0 | 840.0 | 3.46× faster |
| diag | 32 elements | 1,746.0 | 504.0 | 3.46× faster |
| ptp | 1,024 elements | 2,745.0 | 792.0 | 3.47× faster |
| 3D vector negation | pre-existing rows | 451.0 | 130.1 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,600.0 | 4,200.0 | 3.48× faster |
| Output reuse: clip | 8 × 3, float64 | 2,230.0 | 640.0 | 3.48× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,220.0 | 350.0 | 3.49× faster |
| eye | 32 × 32 | 1,684.5 | 482.5 | 3.49× faster |
| integer operator.add | 1,024 elements, int64 | 1,193.4 | 341.6 | 3.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,660.0 | 760.0 | 3.50× faster |
| allclose | 1,024 elements | 20,075.0 | 5,716.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,400.0 | 4,100.0 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,100.0 | 4,000.0 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,400.0 | 3,800.0 | 3.53× faster |
| rollaxis | 16 × 64 | 741.0 | 210.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,950.0 | 1,400.0 | 3.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,500.0 | 1,270.0 | 3.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,000.0 | 1,975.0 | 3.54× faster |
| rollaxis | 1 × 3 | 744.5 | 210.0 | 3.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,270.0 | 640.0 | 3.55× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,515.0 | 990.0 | 3.55× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,415.0 | 680.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,650.0 | 4,100.0 | 3.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 979.1 | 273.9 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 983.0 | 274.6 | 3.58× faster |
| round | 1,024 elements | 1,471.3 | 410.7 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,600.0 | 3.58× faster |
| Arguments: take clip | 512 × 3, float64 | 6,275.0 | 1,750.0 | 3.59× faster |
| Output reuse: positive | 512 × 3, float64 | 1,040.0 | 290.0 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,950.0 | 3,600.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,890.0 | 525.0 | 3.60× faster |
| divmod | 3 elements | 1,156.8 | 320.4 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 962.6 | 266.4 | 3.61× faster |
| Arguments: searchsorted right | 8 elements | 1,050.0 | 290.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 989.2 | 273.2 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 3,700.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: take | 512 × 3, float64 | 6,005.0 | 1,655.0 | 3.63× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 407.0 | 112.0 | 3.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,490.0 | 960.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 994.2 | 272.8 | 3.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| moveaxis | 16 × 64 | 2,470.0 | 677.0 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 951.9 | 260.8 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,005.8 | 275.5 | 3.65× faster |
| Array protocol: iter | 3 int64 elements | 632.2 | 172.8 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,025.1 | 280.0 | 3.66× faster |
| moveaxis | 1 × 3 | 2,453.5 | 670.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,650.0 | 4,000.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,475.0 | 1,220.0 | 3.67× faster |
| 2D vector negation | pre-existing rows | 434.3 | 118.4 | 3.67× faster |
| trace | 32 × 32 | 1,360.5 | 370.5 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 990.5 | 269.5 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,550.0 | 3.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 650.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,001.2 | 271.1 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,200.0 | 3,300.0 | 3.70× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,020.8 | 275.9 | 3.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,705.0 | 1,270.0 | 3.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,490.0 | 1,750.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,025.4 | 276.0 | 3.72× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,008.8 | 271.2 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,034.6 | 278.0 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,023.8 | 274.8 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,300.0 | 3,300.0 | 3.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| stack | 1,024 elements | 3,079.9 | 818.1 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| amin | 1,024 elements | 1,599.3 | 423.1 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,045.3 | 275.6 | 3.79× faster |
| intp | scalar 1,024 | 315.0 | 83.0 | 3.80× faster |
| int64 | scalar 1,024 | 309.5 | 81.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,045.0 | 2,110.0 | 3.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 3,750.0 | 3.81× faster |
| around | 1,024 elements | 1,732.0 | 453.5 | 3.82× faster |
| unique: return index | 512 elements | 17,360.0 | 4,545.0 | 3.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,800.0 | 3.83× faster |
| Output reuse: stack | 8 × 3, float64 | 2,800.0 | 730.0 | 3.84× faster |
| clip | 1,024 elements | 2,717.6 | 708.5 | 3.84× faster |
| amax | 1,024 elements | 1,577.1 | 410.3 | 3.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| Output reuse: greater equal | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 770.0 | 200.0 | 3.85× faster |
| trace | 1 × 3 | 1,348.0 | 349.5 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| intp | scalar 3 | 314.5 | 81.5 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,450.0 | 4,000.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,950.0 | 3,600.0 | 3.88× faster |
| diff | 1,024 elements | 3,102.0 | 798.5 | 3.88× faster |
| int64 | scalar 3 | 313.5 | 80.5 | 3.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,080.0 | 790.0 | 3.90× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,860.0 | 3,550.0 | 3.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,655.0 | 1,190.0 | 3.91× faster |
| cumsum | 1,024 elements | 4,135.5 | 1,056.0 | 3.92× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,690.0 | 2,470.0 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 741.6 | 189.0 | 3.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,800.0 | 3,500.0 | 3.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,940.0 | 1,760.0 | 3.94× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,420.0 | 360.0 | 3.94× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,740.0 | 440.0 | 3.95× faster |
| positive | 1,024 elements | 836.0 | 209.4 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 870.6 | 216.8 | 4.02× faster |
| eye | 2 × 2 | 1,491.0 | 371.0 | 4.02× faster |
| 2D vector addition | existing row, tuple as right operand | 740.7 | 184.0 | 4.03× faster |
| determinant | 32 × 32 | 11,180.0 | 2,773.2 | 4.03× faster |
| Array protocol: contains | 1,024 int64 elements | 2,218.3 | 549.9 | 4.03× faster |
| fliplr | 1,024 elements | 509.0 | 126.0 | 4.04× faster |
| ix  | 3 elements | 2,193.3 | 541.9 | 4.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,500.0 | 1,850.0 | 4.05× faster |
| meshgrid | two 32-element vectors | 12,718.5 | 3,129.5 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,800.0 | 2,900.0 | 4.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,700.0 | 6,300.0 | 4.08× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,840.0 | 450.0 | 4.09× faster |
| Array method: any | 3 elements | 1,506.0 | 367.0 | 4.10× faster |
| Output reuse: var | 512 × 3, float64 | 28,015.0 | 6,825.0 | 4.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| identity | 2 × 2 | 1,686.0 | 408.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,370.0 | 330.0 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 776.0 | 186.9 | 4.15× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,310.0 | 2,480.0 | 4.16× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,540.0 | 610.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,850.0 | 1,400.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,850.0 | 1,400.0 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 780.5 | 186.6 | 4.18× faster |
| 2D vector addition | existing row, tuple as left operand | 775.6 | 185.3 | 4.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 320.0 | 4.19× faster |
| 2D vector subtraction | existing row, tuple as right operand | 784.0 | 186.9 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 798.0 | 190.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,500.0 | 4.20× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,900.0 | 690.0 | 4.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,540.0 | 600.0 | 4.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,450.0 | 2,700.0 | 4.24× faster |
| ravel multi index | 3 elements | 1,082.5 | 255.0 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| Output reuse: std | 512 × 3, float64 | 29,150.0 | 6,855.0 | 4.25× faster |
| identity | 32 × 32 | 2,251.0 | 529.0 | 4.26× faster |
| 2D vector subtraction | existing row, tuple as left operand | 801.3 | 188.2 | 4.26× faster |
| take | 3 elements | 1,024.5 | 240.5 | 4.26× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,505.0 | 1,760.0 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 819.7 | 191.7 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,700.0 | 1,800.0 | 4.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 818.6 | 191.3 | 4.28× faster |
| full | 3 elements | 837.0 | 195.5 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,760.0 | 410.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 1,700.0 | 4.29× faster |
| integer positive | 1,024 elements, int64 | 899.3 | 209.3 | 4.30× faster |
| linalg.det | 32 × 32 | 11,414.0 | 2,654.9 | 4.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 5,000.0 | 4.30× faster |
| cross | 1,024 × 3 | 27,023.0 | 6,275.1 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 791.7 | 183.4 | 4.32× faster |
| 3D vector addition | existing row, tuple as left operand | 816.0 | 189.0 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 792.3 | 182.9 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 5,100.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 835.8 | 192.2 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 1,700.0 | 4.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,800.0 | 4.35× faster |
| Output reuse: mean | 512 × 3, float64 | 10,765.0 | 2,465.0 | 4.37× faster |
| searchsorted | 1,024 elements | 14,896.5 | 3,411.0 | 4.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,795.0 | 410.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,450.0 | 1,700.0 | 4.38× faster |
| 3D vector addition | existing row, tuple as right operand | 820.8 | 187.1 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,300.0 | 4,850.0 | 4.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 4,800.0 | 4.40× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,400.0 | 5,550.0 | 4.40× faster |
| all | 1,024 elements | 3,124.8 | 709.6 | 4.40× faster |
| rad2deg | 1,024 elements | 2,044.6 | 463.1 | 4.42× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 5,000.0 | 4.42× faster |
| expand dims | 1,024 elements | 1,582.5 | 358.0 | 4.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,600.0 | 4.44× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,800.0 | 5,800.0 | 4.45× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 792.4 | 178.0 | 4.45× faster |
| Arguments: var correction | 512 × 3, float64 | 27,425.0 | 6,155.0 | 4.46× faster |
| degrees | 1,024 elements | 2,042.5 | 458.2 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,400.0 | 4,800.0 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 4,800.0 | 4.48× faster |
| integer divide | 3 elements, int64 | 979.6 | 218.3 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 4,700.0 | 4.51× faster |
| full like | 3 elements | 1,169.0 | 258.5 | 4.52× faster |
| integer true divide | 3 elements, int64 | 985.4 | 216.5 | 4.55× faster |
| broadcast to | 1,024 elements | 2,438.5 | 535.5 | 4.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| stack | 3 elements | 2,307.9 | 504.0 | 4.58× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,425.0 | 6,190.0 | 4.59× faster |
| ix  | 1,024 elements | 2,396.3 | 520.1 | 4.61× faster |
| broadcast to | 3 elements | 3,151.5 | 684.0 | 4.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,150.0 | 4,800.0 | 4.61× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,015.0 | 2,170.0 | 4.62× faster |
| vecdot | 3 elements | 794.5 | 172.0 | 4.62× faster |
| interp | 3 elements | 947.0 | 205.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,600.0 | 5,100.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,445.0 | 310.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,050.0 | 4,500.0 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,600.0 | 4.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,050.0 | 4,700.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 650.0 | 4.69× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,450.0 | 1,795.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| where | 3 elements | 936.0 | 196.7 | 4.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,600.0 | 4.76× faster |
| integer operator.positive | 1,024 elements, int64 | 941.5 | 197.7 | 4.76× faster |
| broadcast shapes | 3 elements | 1,408.0 | 295.0 | 4.77× faster |
| full | 1,024 elements | 1,175.0 | 245.5 | 4.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,400.0 | 710.0 | 4.79× faster |
| integer operator.true divide | 3 elements, int64 | 1,048.5 | 218.5 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 750.0 | 4.80× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,415.0 | 6,095.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| matmul | 3 elements | 1,042.1 | 215.3 | 4.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 4,500.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,350.0 | 1,100.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,300.0 | 1,500.0 | 4.87× faster |
| broadcast shapes | 1,024 elements | 1,429.0 | 293.5 | 4.87× faster |
| Arguments: std correction | 512 × 3, float64 | 29,435.0 | 6,025.0 | 4.89× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,810.0 | 6,085.0 | 4.90× faster |
| Output reuse: prod | 512 × 3, float64 | 6,205.0 | 1,260.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,095.0 | 830.0 | 4.93× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,270.0 | 460.0 | 4.93× faster |
| interp.unordered | 3 elements | 1,003.0 | 202.0 | 4.97× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,330.0 | 670.0 | 4.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,990.0 | 400.0 | 4.97× faster |
| broadcast arrays | 1,024 elements | 1,996.5 | 400.5 | 4.99× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,295.0 | 660.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 640.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,050.0 | 1,610.0 | 5.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,790.0 | 6,145.0 | 5.01× faster |
| full like | 1,024 elements | 1,532.0 | 305.5 | 5.01× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,310.0 | 460.0 | 5.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,400.0 | 5.02× faster |
| Array method: mean | 1,024 elements | 2,639.5 | 521.5 | 5.06× faster |
| searchsorted | 3 elements | 966.5 | 190.0 | 5.09× faster |
| array | 1,024 elements | 36,341.0 | 7,104.2 | 5.12× faster |
| mean | 1,024 elements | 2,961.5 | 577.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,500.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,030.0 | 1,165.0 | 5.18× faster |
| repeat | 3 elements | 1,152.0 | 220.5 | 5.22× faster |
| Array protocol: repr | 1,024 int64 elements | 32,741.0 | 6,248.8 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,700.0 | 700.0 | 5.29× faster |
| isposinf | 1,024 elements | 4,702.5 | 882.5 | 5.33× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,705.0 | 1,070.0 | 5.33× faster |
| 2D vector cross product | pre-existing rows | 496.4 | 93.1 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| hstack | 1,024 elements | 2,468.5 | 462.7 | 5.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,160.0 | 1,340.0 | 5.34× faster |
| Output reuse: nansum | 512 × 3, float64 | 11,295.0 | 2,100.0 | 5.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 800.0 | 5.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,430.0 | 820.0 | 5.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,415.0 | 12,650.0 | 5.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,550.0 | 470.0 | 5.43× faster |
| Output reuse: radians | 512 × 3, float64 | 2,880.0 | 530.0 | 5.43× faster |
| reshape | 3 elements | 1,384.0 | 252.0 | 5.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| integer operator.matmul | 3 elements, int64 | 917.1 | 166.0 | 5.52× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,510.0 | 270.0 | 5.59× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,693.0 | 3,693.0 | 5.60× faster |
| Array method: sum | 3 elements | 639.5 | 113.6 | 5.63× faster |
| meshgrid | two 3-element vectors | 11,231.0 | 1,993.0 | 5.64× faster |
| argsort | 3 elements, non-monotonic | 1,181.0 | 209.5 | 5.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,560.0 | 1,690.0 | 5.66× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,290.0 | 580.0 | 5.67× faster |
| sum | 1,024 elements | 1,694.1 | 298.5 | 5.68× faster |
| argmin | 3 elements | 965.5 | 170.0 | 5.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,320.0 | 760.0 | 5.68× faster |
| Arguments: unique equal nan | 512 elements | 14,495.0 | 2,545.0 | 5.70× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,850.0 | 4,700.0 | 5.71× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,545.0 | 620.0 | 5.72× faster |
| argmax | 3 elements | 1,006.5 | 175.0 | 5.75× faster |
| expand dims | 3 elements | 2,071.5 | 358.0 | 5.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| repeat | 1,024 elements | 7,523.0 | 1,293.0 | 5.82× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,170.0 | 200.0 | 5.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,980.0 | 12,460.0 | 5.86× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 210.0 | 5.86× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 79,775.0 | 13,550.0 | 5.89× faster |
| Array method: mean | 3 elements | 2,189.5 | 370.5 | 5.91× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,070.0 | 1,015.0 | 5.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,010.0 | 500.0 | 6.02× faster |
| outer | 1,024 elements | 19,704.0 | 3,268.0 | 6.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,475.0 | 740.0 | 6.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,910.0 | 800.0 | 6.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,030.0 | 490.0 | 6.18× faster |
| zeros like: dtype=bool | 512 elements | 1,300.0 | 210.0 | 6.19× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 190.0 | 6.32× faster |
| around | 3 elements | 1,133.0 | 179.0 | 6.33× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,750.0 | 4,700.0 | 6.33× faster |
| fabs | 1,024 elements | 3,178.0 | 500.0 | 6.36× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| radians | 1,024 elements | 2,022.3 | 315.5 | 6.41× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,208.0 | 3,932.0 | 6.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,550.0 | 1,800.0 | 6.42× faster |
| deg2rad | 1,024 elements | 2,051.4 | 319.4 | 6.42× faster |
| operator.matmul | 3 elements | 845.5 | 131.0 | 6.45× faster |
| ones | 1,024 elements | 1,234.5 | 191.0 | 6.46× faster |
| zeros like: dtype=int | 512 elements | 1,430.0 | 220.0 | 6.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,755.0 | 270.0 | 6.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,190.0 | 2,930.0 | 6.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 76,960.0 | 11,735.0 | 6.56× faster |
| zeros like: dtype=float | 512 elements | 1,450.0 | 220.0 | 6.59× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,780.0 | 270.0 | 6.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| Array method: all | 3 elements | 1,445.9 | 219.0 | 6.60× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,240.0 | 2,880.0 | 6.68× faster |
| std | 1,024 elements | 11,534.5 | 1,726.5 | 6.68× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,705.0 | 550.0 | 6.74× faster |
| ravel multi index | 1,024 elements | 5,981.5 | 885.5 | 6.75× faster |
| Output reuse: amax | 8 × 3, float64 | 2,405.0 | 350.0 | 6.87× faster |
| Arguments: unique options | 512 elements | 33,660.0 | 4,870.0 | 6.91× faster |
| argwhere | 1,024 elements | 7,281.9 | 1,048.0 | 6.95× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,050.0 | 4,590.0 | 6.98× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,075.0 | 870.0 | 6.98× faster |
| nansum | 1,024 elements, finite/NaN | 9,650.5 | 1,380.5 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,115.0 | 730.0 | 7.01× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,910.0 | 1,120.0 | 7.06× faster |
| Output reuse: amin | 8 × 3, float64 | 2,405.0 | 340.0 | 7.07× faster |
| Output reuse: sum | 8 × 3, float64 | 1,990.0 | 280.0 | 7.11× faster |
| Array method: any | 1,024 elements | 2,567.0 | 361.0 | 7.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,710.0 | 240.0 | 7.12× faster |
| prod | 3 elements | 1,314.0 | 183.5 | 7.16× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,530.0 | 350.0 | 7.23× faster |
| ones like | 3 elements | 1,350.5 | 186.5 | 7.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,100.0 | 700.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,100.0 | 700.0 | 7.29× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,555.0 | 625.0 | 7.29× faster |
| zeros like | 1,024 elements | 1,347.6 | 184.5 | 7.30× faster |
| Output reuse: prod | 8 × 3, float64 | 1,900.0 | 260.0 | 7.31× faster |
| 2D vector dot product | pre-existing rows | 720.6 | 98.2 | 7.34× faster |
| ones like | 1,024 elements | 1,725.5 | 234.5 | 7.36× faster |
| inner | 3 elements | 896.5 | 121.0 | 7.41× faster |
| 3D vector dot product | pre-existing rows | 716.4 | 96.2 | 7.45× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,060.0 | 410.0 | 7.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,075.0 | 270.0 | 7.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,535.0 | 590.0 | 7.69× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,750.0 | 1,900.0 | 7.76× faster |
| round | 3 elements | 1,103.2 | 142.1 | 7.76× faster |
| ones | 3 elements | 995.0 | 127.9 | 7.78× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 67,460.0 | 8,630.0 | 7.82× faster |
| cumsum | 3 elements | 1,483.0 | 189.5 | 7.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 317,730.0 | 40,495.0 | 7.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,740.0 | 600.0 | 7.90× faster |
| indices | 2 × 2 | 2,628.5 | 329.0 | 7.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| linspace | 1,024 elements | 6,697.2 | 836.5 | 8.01× faster |
| Arguments: interp period | 8 elements | 10,905.0 | 1,360.0 | 8.02× faster |
| isneginf | 3 elements | 1,447.5 | 180.5 | 8.02× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,765.0 | 220.0 | 8.02× faster |
| random.uniform | 3 elements | 2,011.0 | 247.0 | 8.14× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,550.0 | 190.0 | 8.16× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,045.0 | 250.0 | 8.18× faster |
| hstack | 3 elements | 1,644.0 | 200.4 | 8.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,940.0 | 720.0 | 8.25× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,630.0 | 440.0 | 8.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.0 | 600.0 | 8.33× faster |
| unique: return index | 8 elements | 5,670.0 | 680.0 | 8.34× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,650.0 | 195.0 | 8.46× faster |
| dot | 3 elements | 718.3 | 83.9 | 8.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 500.0 | 8.60× faster |
| clip | 3 elements | 2,078.6 | 241.3 | 8.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 1,700.0 | 8.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| diagflat | 32 elements | 5,235.5 | 596.5 | 8.78× faster |
| linspace: dtype=int64 | 8 samples | 6,525.0 | 740.0 | 8.82× faster |
| outer | 3 elements | 2,285.5 | 259.0 | 8.82× faster |
| amax | 3 elements | 1,348.0 | 151.0 | 8.93× faster |
| interp.periodic | 3 elements | 11,139.0 | 1,245.5 | 8.94× faster |
| tile | 1,024 elements | 3,590.0 | 400.0 | 8.97× faster |
| Output reuse: all | 8 × 3, float64 | 2,250.0 | 250.0 | 9.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,180.0 | 670.0 | 9.22× faster |
| any | 3 elements | 2,216.5 | 239.5 | 9.25× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,670.0 | 180.0 | 9.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,980.0 | 210.0 | 9.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,000.0 | 1,800.0 | 9.44× faster |
| ptp | 3 elements | 2,261.5 | 239.0 | 9.46× faster |
| linspace: dtype=float64 | 8 samples | 5,620.0 | 590.0 | 9.53× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,035.0 | 630.0 | 9.58× faster |
| diagflat | 3 elements | 4,638.0 | 480.5 | 9.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,450.0 | 1,800.0 | 9.69× faster |
| amin | 3 elements | 1,321.6 | 136.3 | 9.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,800.0 | 9.72× faster |
| Output reuse: any | 8 × 3, float64 | 2,385.0 | 245.0 | 9.73× faster |
| zeros like | 3 elements | 1,116.5 | 114.6 | 9.74× faster |
| Output reuse: all | 512 × 3, float64 | 9,175.0 | 930.0 | 9.87× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,985.0 | 605.0 | 9.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,950.0 | 1,800.0 | 9.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| cumprod | 3 elements | 1,436.7 | 142.5 | 10.08× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,645.0 | 360.0 | 10.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 700.0 | 10.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,155.0 | 2,080.0 | 10.17× faster |
| sum | 3 elements | 1,372.5 | 133.4 | 10.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,960.0 | 190.0 | 10.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,770.0 | 2,000.0 | 10.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,885.0 | 1,975.0 | 10.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 500.0 | 10.60× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,415.0 | 5,640.0 | 10.71× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,180.0 | 390.0 | 10.72× faster |
| 3D vector squared length | pre-existing rows | 809.5 | 75.4 | 10.74× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,190.0 | 390.0 | 10.74× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,500.0 | 2,700.0 | 10.93× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,400.0 | 2,500.0 | 10.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,380.0 | 5,310.0 | 10.99× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,640.0 | 5,500.0 | 11.03× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,080.0 | 5,385.0 | 11.16× faster |
| linspace: dtype=bool | 8 samples | 6,040.0 | 540.0 | 11.19× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,795.0 | 5,430.0 | 11.20× faster |
| 2D vector squared length | pre-existing rows | 839.5 | 74.9 | 11.21× faster |
| nansum | 3 elements, finite/NaN | 4,007.0 | 356.0 | 11.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 1,200.0 | 11.33× faster |
| isposinf | 3 elements | 2,051.5 | 181.0 | 11.33× faster |
| squared length | 3 elements | 812.5 | 71.5 | 11.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,390.0 | 210.0 | 11.38× faster |
| unique: axis=0, return counts | 512 × 2 | 235,605.0 | 20,300.0 | 11.61× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,775.0 | 5,580.0 | 11.61× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,560.0 | 220.0 | 11.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,675.0 | 1,510.0 | 11.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,580.0 | 300.0 | 11.93× faster |
| linspace: endpoint=False | 8 samples | 4,680.0 | 390.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,250.0 | 1,100.0 | 12.05× faster |
| linspace: retstep=True | 8 samples | 5,075.0 | 420.0 | 12.08× faster |
| 3D vector length (norm) | pre-existing rows | 1,385.0 | 111.7 | 12.40× faster |
| unique: axis=0, return index | 512 × 2 | 248,150.0 | 19,950.0 | 12.44× faster |
| mean | 3 elements | 2,589.0 | 204.5 | 12.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 450.0 | 12.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,050.0 | 1,000.0 | 13.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,400.0 | 1,100.0 | 13.09× faster |
| tile | 3 elements | 2,918.5 | 221.0 | 13.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 272,285.0 | 20,550.0 | 13.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,250.0 | 1,000.0 | 13.25× faster |
| unravel index | 1,024 elements | 14,667.0 | 1,077.5 | 13.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,390.0 | 4,730.0 | 13.61× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,545.0 | 260.0 | 13.63× faster |
| 2D vector length (norm) | pre-existing rows | 1,390.7 | 100.1 | 13.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,900.0 | 1,000.0 | 13.90× faster |
| roll | 1,024 elements | 7,647.5 | 549.5 | 13.92× faster |
| 3D vector distance | pre-existing rows | 2,032.1 | 143.2 | 14.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,975.0 | 4,290.0 | 14.21× faster |
| all | 3 elements | 2,030.6 | 141.6 | 14.34× faster |
| distance | 3 elements | 2,023.9 | 139.7 | 14.49× faster |
| 2D vector distance | pre-existing rows | 2,038.6 | 140.6 | 14.50× faster |
| squared distance | 3 elements | 1,297.4 | 88.8 | 14.61× faster |
| 3D vector squared distance | pre-existing rows | 1,376.3 | 93.8 | 14.67× faster |
| mean function: out | 512 × 4 × 3, float64 | 65,065.0 | 4,380.0 | 14.86× faster |
| 2D vector squared distance | pre-existing rows | 1,360.2 | 91.2 | 14.91× faster |
| argwhere | 3 elements | 2,292.5 | 153.7 | 14.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,500.0 | 900.0 | 15.00× faster |
| linalg.norm | 3 elements | 1,399.3 | 93.0 | 15.05× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,495.0 | 3,950.0 | 15.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 65,615.0 | 4,350.0 | 15.08× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,870.0 | 190.0 | 15.11× faster |
| random.randint | 3 elements | 4,626.5 | 302.5 | 15.29× faster |
| Output reuse: mean | 8 × 3, float64 | 4,455.0 | 290.0 | 15.36× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,860.0 | 1,030.0 | 15.40× faster |
| any | 1,024 elements | 3,483.0 | 219.5 | 15.87× faster |
| linalg.det | 3 × 3 | 2,922.8 | 183.3 | 15.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,000.0 | 800.0 | 16.25× faster |
| 2D vector normalization | pre-existing rows | 2,395.3 | 146.8 | 16.32× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,765.0 | 230.0 | 16.37× faster |
| nanmin | 3 elements, finite/NaN | 2,736.0 | 165.0 | 16.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 800.0 | 16.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 800.0 | 16.88× faster |
| determinant | 3 × 3 | 3,086.3 | 182.6 | 16.90× faster |
| 3D vector normalization | pre-existing rows | 2,409.8 | 136.3 | 17.68× faster |
| unique: return counts | 8 elements | 10,460.0 | 590.0 | 17.73× faster |
| Output reuse: var | 8 × 3, float64 | 11,515.0 | 640.0 | 17.99× faster |
| roll | 3 elements | 6,912.0 | 384.0 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,650.0 | 700.0 | 18.07× faster |
| nanmax | 3 elements, finite/NaN | 2,833.0 | 156.5 | 18.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,450.0 | 700.0 | 19.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,600.0 | 700.0 | 19.43× faster |
| Output reuse: any | 512 × 3, float64 | 8,955.0 | 460.0 | 19.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,700.0 | 600.0 | 19.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,800.0 | 700.0 | 19.71× faster |
| Output reuse: std | 8 × 3, float64 | 12,295.0 | 620.0 | 19.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,775.0 | 240.0 | 19.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,150.0 | 700.0 | 20.21× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,120.0 | 970.0 | 20.74× faster |
| normalize | 3 elements | 2,855.0 | 136.7 | 20.89× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,900.0 | 700.0 | 21.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,850.0 | 650.0 | 21.31× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,985.0 | 280.0 | 21.38× faster |
| linspace | 3 elements | 5,410.1 | 252.4 | 21.43× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,595.0 | 480.0 | 22.07× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,455.0 | 2,770.0 | 22.19× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,275.0 | 2,760.0 | 22.20× faster |
| Arguments: unique equal nan | 8 elements | 9,640.0 | 430.0 | 22.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,250.0 | 500.0 | 22.50× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,655.0 | 2,715.0 | 22.71× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,650.0 | 600.0 | 22.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,600.0 | 500.0 | 23.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,700.0 | 500.0 | 23.40× faster |
| Array protocol: contains | 3 int64 elements | 1,706.3 | 71.3 | 23.93× faster |
| Arguments: unique options | 8 elements | 18,435.0 | 770.0 | 23.94× faster |
| Arguments: var correction | 8 × 3, float64 | 10,840.0 | 450.0 | 24.09× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,465.0 | 470.0 | 24.39× faster |
| sum method: out | 512 × 4 × 3, float64 | 70,540.0 | 2,830.0 | 24.93× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,655.0 | 420.0 | 25.37× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,450.0 | 600.0 | 25.75× faster |
| Arguments: std correction | 8 × 3, float64 | 11,320.0 | 420.0 | 26.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,680.0 | 415.0 | 28.14× faster |
| unique | 3 elements | 7,700.0 | 262.5 | 29.33× faster |
| isclose | 3 elements | 14,624.5 | 432.5 | 33.81× faster |
| std | 3 elements | 9,647.5 | 281.0 | 34.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,690.0 | 990.0 | 42.11× faster |
| unique: axis=0, return index | 8 × 2 | 31,630.0 | 620.0 | 51.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,305.0 | 910.0 | 55.28× faster |
| unique: axis=0, return counts | 8 × 2 | 39,550.0 | 650.0 | 60.85× faster |
| allclose | 3 elements | 16,709.0 | 245.5 | 68.06× faster |
| cross | 3 elements | 17,187.0 | 138.0 | 124.54× faster |
| 3D vector cross product | pre-existing rows | 17,672.0 | 140.4 | 125.87× faster |
| Array protocol: repr | 3 int64 elements | 21,880.0 | 105.7 | 207.00× faster |
| coplanar | 4 points | 22,735.0 | 70.0 | 324.79× faster |
| coplanar | 1,024 points | 1,431,428.5 | 2,250.0 | 636.19× faster |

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
