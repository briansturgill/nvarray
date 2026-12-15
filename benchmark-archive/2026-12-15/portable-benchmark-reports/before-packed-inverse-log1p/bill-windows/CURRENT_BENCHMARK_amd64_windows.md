# nvarray full benchmark (amd64, windows)

**2026-12-15 13:07 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1965/1997**
Median nvarray vs NumPy: **2.58× faster** · Average nvarray vs NumPy: **4.70× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,570.0 | 3,130.0 | 1.99× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,300.0 | 1,630.0 | 1.25× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,740.0 | 12,750.0 | 1.19× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 21,630.5 | 25,043.5 | 1.16× slower |
| log1p **NumPy wins** | 1,024 elements | 8,133.5 | 9,382.0 | 1.15× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,445.0 | 8,580.0 | 1.15× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,475.0 | 10,780.0 | 1.14× slower |
| arctan **NumPy wins** | 1,024 elements | 6,230.0 | 7,059.0 | 1.13× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 3,800.0 | 1.12× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,219.0 | 8,001.5 | 1.11× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 700.0 | 770.0 | 1.10× slower |
| divide **NumPy wins** | 1,024 elements | 966.9 | 1,057.5 | 1.09× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,025.0 | 8,730.0 | 1.09× slower |
| true divide **NumPy wins** | 1,024 elements | 987.1 | 1,057.5 | 1.07× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 4,750.0 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,135.0 | 22,280.0 | 1.05× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,050.0 | 9,530.0 | 1.05× slower |
| log **NumPy wins** | 1,024 elements | 5,901.5 | 6,183.0 | 1.05× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 9,700.0 | 1.04× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,430.0 | 20,260.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.5 | 86.0 | 1.03× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,910.0 | 18,410.0 | 1.03× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 900.0 | 925.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 84.5 | 86.5 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 9,350.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 81.5 | 82.5 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 7,150.5 | 7,207.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.0 | 84.5 | 1.01× slower |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 4,400.0 | same speed |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.2 | 53.2 | same speed |
| log10 | 1,024 elements | 6,279.0 | 6,271.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.3 | 52.5 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,400.0 | 8,260.0 | 1.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,095.0 | 3,040.0 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 4,200.0 | 1.02× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,750.0 | 3,650.0 | 1.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 73,005.0 | 70,830.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 99.0 | 96.0 | 1.03× faster |
| Output reuse: less | 512 × 3, float64 | 920.0 | 890.0 | 1.03× faster |
| divmod | 1,024 elements | 13,832.0 | 13,380.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 10,900.0 | 1.04× faster |
| Output reuse: greater | 512 × 3, float64 | 890.0 | 850.0 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 4,200.0 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,300.0 | 9,800.0 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 344.4 | 327.1 | 1.05× faster |
| bincount | 1,024 elements | 1,559.5 | 1,478.5 | 1.05× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,525.0 | 71,460.0 | 1.06× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 3,200.0 | 1.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,853.5 | 24,216.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 251.8 | 235.7 | 1.07× faster |
| integer negative | 1,024 elements, int64 | 656.8 | 614.5 | 1.07× faster |
| Array method: tolist | 3 elements | 137.8 | 128.2 | 1.07× faster |
| not equal | 1,024 elements | 705.6 | 656.2 | 1.08× faster |
| operator.divmod | 1,024 elements | 8,959.4 | 8,323.6 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| integer divmod | 1,024 elements, int64 | 9,238.1 | 8,553.4 | 1.08× faster |
| exp | 1,024 elements | 5,652.0 | 5,189.5 | 1.09× faster |
| equal | 1,024 elements | 709.6 | 651.5 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 8,800.0 | 1.09× faster |
| hypot | 1,024 elements | 5,145.5 | 4,711.0 | 1.09× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,500.0 | 11,400.0 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 4,100.0 | 1.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,475.0 | 75,835.0 | 1.10× faster |
| less equal | 1,024 elements | 718.1 | 652.1 | 1.10× faster |
| logical not | 1,024 elements | 1,292.7 | 1,172.8 | 1.10× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,600.0 | 1.11× faster |
| Output reuse: not equal | 512 × 3, float64 | 900.0 | 810.0 | 1.11× faster |
| less | 1,024 elements | 716.9 | 644.8 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,719.0 | 81,144.0 | 1.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,200.0 | 1.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,575.0 | 72,690.0 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| integer equal | 1,024 elements, int64 | 764.1 | 677.6 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,813.0 | 68,019.5 | 1.13× faster |
| Output reuse: exp | 512 × 3, float64 | 7,250.0 | 6,415.0 | 1.13× faster |
| vecdot | 1,024 elements | 926.5 | 817.5 | 1.13× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,370.0 | 6,500.0 | 1.13× faster |
| greater equal | 1,024 elements | 737.2 | 649.8 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,303.5 | 15,238.5 | 1.14× faster |
| arctan2 | 1,024 elements | 13,244.0 | 11,645.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| random.uniform | 1,024 elements | 9,319.0 | 8,106.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 3,200.0 | 1.16× faster |
| integer operator.negative | 1,024 elements, int64 | 693.9 | 599.7 | 1.16× faster |
| Output reuse: isnan | 512 × 3, float64 | 660.0 | 570.0 | 1.16× faster |
| integer not equal | 1,024 elements, int64 | 788.8 | 677.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,680.0 | 48,527.5 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 900.0 | 760.0 | 1.18× faster |
| integer greater | 1,024 elements, int64 | 748.5 | 631.9 | 1.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 4,800.0 | 1.19× faster |
| integer less | 1,024 elements, int64 | 805.1 | 677.4 | 1.19× faster |
| Output reuse: greater equal | 512 × 3, float64 | 880.0 | 740.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 256.0 | 214.5 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,701.8 | 2,258.6 | 1.20× faster |
| integer less equal | 1,024 elements, int64 | 812.4 | 677.6 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,906.5 | 60,747.5 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 1,470.0 | 1,220.0 | 1.20× faster |
| integer greater equal | 1,024 elements, int64 | 777.5 | 642.6 | 1.21× faster |
| expm1 | 1,024 elements | 6,480.5 | 5,348.5 | 1.21× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 3,300.0 | 1.21× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,250.0 | 18,250.0 | 1.22× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,020.0 | 3,295.0 | 1.22× faster |
| floor divide | 1,024 elements | 14,330.0 | 11,742.5 | 1.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,800.0 | 17,000.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,300.0 | 7,600.0 | 1.22× faster |
| Array method: transpose | 3 elements | 254.0 | 207.5 | 1.22× faster |
| Output reuse: signbit | 512 × 3, float64 | 650.0 | 530.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,500.0 | 1.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,500.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,650.0 | 1.23× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,785.0 | 19,265.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,200.0 | 8,250.0 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,815.0 | 11,130.0 | 1.24× faster |
| logical and | 1,024 elements | 1,532.0 | 1,233.8 | 1.24× faster |
| isfinite | 1,024 elements | 935.0 | 751.0 | 1.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,250.0 | 10,600.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,300.0 | 17,800.0 | 1.25× faster |
| Output reuse: power | 512 × 3, float64 | 27,005.0 | 21,545.0 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,630.0 | 10,860.0 | 1.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 4,200.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 3,600.0 | 1.26× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,900.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,100.0 | 17,450.0 | 1.27× faster |
| interp | 1,024 elements | 8,164.5 | 6,446.5 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 4,100.0 | 1.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,700.0 | 17,100.0 | 1.27× faster |
| pow | 1,024 elements | 17,132.5 | 13,491.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,700.0 | 1.27× faster |
| power | 1,024 elements | 17,131.5 | 13,474.0 | 1.27× faster |
| integer operator.not equal | 1,024 elements, int64 | 800.0 | 629.1 | 1.27× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,890.0 | 4,630.0 | 1.27× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,280.0 | 7,290.0 | 1.27× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,600.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,000.0 | 16,450.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 3,600.0 | 1.28× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,200.0 | 1.28× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,410.0 | 1,100.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 3,500.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,900.0 | 6,900.0 | 1.29× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,200.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,450.0 | 17,350.0 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 765.0 | 590.0 | 1.30× faster |
| Output reuse: log1p | 8 × 3, float64 | 545.0 | 420.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,100.0 | 17,000.0 | 1.30× faster |
| fmin | 1,024 elements | 885.0 | 679.0 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 850.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 175.0 | 134.0 | 1.31× faster |
| integer operator.less | 1,024 elements, int64 | 824.8 | 629.7 | 1.31× faster |
| integer operator.equal | 1,024 elements, int64 | 825.9 | 630.4 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 7,400.0 | 1.31× faster |
| Output reuse: cos | 512 × 3, float64 | 4,425.0 | 3,370.0 | 1.31× faster |
| integer operator.greater equal | 1,024 elements, int64 | 826.7 | 629.3 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.0 | 7,300.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 4,450.0 | 1.33× faster |
| sinh | 1,024 elements | 9,023.0 | 6,802.0 | 1.33× faster |
| fmax | 1,024 elements | 886.0 | 667.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| integer floor divide | 1,024 elements, int64 | 8,153.3 | 6,095.9 | 1.34× faster |
| Output reuse: trunc | 512 × 3, float64 | 830.0 | 620.0 | 1.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,300.0 | 12,900.0 | 1.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,500.0 | 1.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,200.0 | 1.34× faster |
| Output reuse: rint | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,600.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 7,400.0 | 1.35× faster |
| Output reuse: floor | 512 × 3, float64 | 800.0 | 590.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,200.0 | 1.36× faster |
| maximum | 1,024 elements | 787.6 | 579.1 | 1.36× faster |
| fmin.different | 1,024 elements | 855.0 | 628.0 | 1.36× faster |
| integer operator.greater | 1,024 elements, int64 | 857.7 | 629.6 | 1.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,300.0 | 1.36× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,490.0 | 1,090.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 3,800.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,150.0 | 8,100.0 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 370.0 | 1.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,700.0 | 12,100.0 | 1.38× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,800.0 | 1.39× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 360.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,700.0 | 7,700.0 | 1.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,300.0 | 1.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 878.9 | 629.6 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 4,000.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 4,000.0 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 3,000.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,440.0 | 4,600.0 | 1.40× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,260.0 | 4,460.0 | 1.40× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,200.0 | 8,690.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 4,200.0 | 1.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,200.0 | 4,400.0 | 1.41× faster |
| copysign | 1,024 elements | 2,884.0 | 2,046.5 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,800.0 | 12,600.0 | 1.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,600.0 | 13,150.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 4,100.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,274.9 | 2,314.3 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,400.0 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,574.8 | 6,052.3 | 1.42× faster |
| bitwise or | 1,024 elements | 1,028.5 | 724.5 | 1.42× faster |
| float64 | scalar 3 | 138.5 | 97.5 | 1.42× faster |
| float64 | scalar 1,024 | 138.0 | 97.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 4,350.0 | 1.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,800.0 | 1.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,110.0 | 4,270.0 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,900.0 | 12,500.0 | 1.43× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,550.0 | 11,550.0 | 1.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,785.0 | 2,640.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 2,300.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,600.0 | 1,800.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 4,150.0 | 1.45× faster |
| minimum | 1,024 elements | 848.2 | 586.6 | 1.45× faster |
| Array method: reshape | 1,024 elements | 212.4 | 146.6 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 4,000.0 | 1.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,350.0 | 3,000.0 | 1.45× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,610.0 | 1,110.0 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,900.0 | 13,700.0 | 1.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,385.0 | 18,155.0 | 1.45× faster |
| Output reuse: sin | 512 × 3, float64 | 4,930.0 | 3,390.0 | 1.45× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 370.0 | 1.46× faster |
| Output reuse: tan | 512 × 3, float64 | 6,150.0 | 4,210.0 | 1.46× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,750.0 | 1,880.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,850.0 | 13,400.0 | 1.48× faster |
| random.seed | seed value | 1,471.0 | 993.0 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,900.0 | 1.48× faster |
| integer maximum | 1,024 elements, int64 | 761.5 | 513.3 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,300.0 | 1.48× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,570.0 | 3,070.0 | 1.49× faster |
| integer minimum | 1,024 elements, int64 | 757.3 | 507.9 | 1.49× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 3,600.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 4,000.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 2,300.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 950.0 | 1.51× faster |
| sqrt | 1,024 elements | 1,137.5 | 754.4 | 1.51× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,880.0 | 1,910.0 | 1.51× faster |
| iterable | 3 elements | 133.5 | 88.5 | 1.51× faster |
| iterable | 1,024 elements | 133.5 | 88.5 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 4,500.0 | 1.51× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 350.0 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,600.0 | 13,600.0 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 500.0 | 330.0 | 1.52× faster |
| random.randint | 1,024 elements | 12,517.0 | 8,251.0 | 1.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,900.0 | 1.52× faster |
| trunc | 1,024 elements | 795.0 | 521.0 | 1.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,350.0 | 16,550.0 | 1.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 10,300.0 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,350.0 | 13,250.0 | 1.54× faster |
| log2 | 1,024 elements | 9,198.0 | 5,986.5 | 1.54× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,230.0 | 1,450.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,900.0 | 1.54× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,700.0 | 10,200.0 | 1.54× faster |
| around.decimals | 1,024 elements | 3,907.0 | 2,535.5 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,500.0 | 1.54× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 8,800.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,200.0 | 1.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,425.0 | 19,015.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 3,100.0 | 1.55× faster |
| fromiter | 1,024 elements | 18,123.5 | 11,699.0 | 1.55× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,200.0 | 9,150.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,350.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 3,400.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 3,900.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,600.0 | 1.57× faster |
| Output reuse: divide | 512 × 3, float64 | 1,425.0 | 910.0 | 1.57× faster |
| right shift | 1,024 elements | 1,884.8 | 1,202.3 | 1.57× faster |
| pow | 3 elements | 465.2 | 296.7 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 3,500.0 | 1.57× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,800.0 | 12,600.0 | 1.57× faster |
| Array method: prod | 1,024 elements | 1,848.0 | 1,176.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,900.0 | 13,900.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| Arguments: fromiter count | 512 Python integers | 8,790.0 | 5,575.0 | 1.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| arange | 1,024 elements | 757.1 | 480.1 | 1.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,150.0 | 15,300.0 | 1.58× faster |
| power | 3 elements | 467.4 | 296.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,800.0 | 13,800.0 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,710.0 | 1,715.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,600.0 | 1.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,220.0 | 770.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,550.0 | 3,500.0 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,850.0 | 3,680.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,750.0 | 13,050.0 | 1.59× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,280.0 | 805.0 | 1.59× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,640.0 | 1,030.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,950.0 | 3,100.0 | 1.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,750.0 | 15,500.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,750.0 | 3,600.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,750.0 | 3,600.0 | 1.60× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,900.0 | 11,200.0 | 1.60× faster |
| sqrt out | 512 elements | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,500.0 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 1,600.0 | 1,000.0 | 1.60× faster |
| round.decimals | 1,024 elements | 3,974.5 | 2,478.5 | 1.60× faster |
| atleast 1d | 3 elements | 274.5 | 170.5 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,600.0 | 15,900.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 3,600.0 | 1.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 12,880.0 | 7,990.0 | 1.61× faster |
| operator.right shift | 1,024 elements | 1,918.4 | 1,189.7 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,400.0 | 15,750.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 3,900.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 800.0 | 495.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 3,700.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 274.5 | 169.0 | 1.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,350.0 | 15,600.0 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| count nonzero | 1,024 elements | 1,093.0 | 672.5 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,300.0 | 14,950.0 | 1.63× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,320.0 | 810.0 | 1.63× faster |
| rint | 1,024 elements | 778.5 | 477.5 | 1.63× faster |
| Array method: ravel | 3 elements | 145.9 | 89.4 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,800.0 | 10,900.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 3,000.0 | 1.63× faster |
| Array method: ravel | 1,024 elements | 145.7 | 89.2 | 1.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,210.0 | 740.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 3,600.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 261.5 | 159.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,400.0 | 1.65× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 285.0 | 1.65× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,650.0 | 1,000.0 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 710.0 | 430.0 | 1.65× faster |
| logical xor | 1,024 elements | 2,069.9 | 1,252.4 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,700.0 | 11,300.0 | 1.65× faster |
| subtract | 1,024 elements | 752.7 | 454.7 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,000.0 | 15,700.0 | 1.66× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| isinf | 1,024 elements | 916.0 | 553.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 3,500.0 | 1.66× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| floor | 1,024 elements | 765.8 | 461.8 | 1.66× faster |
| flip | 3 elements | 479.5 | 289.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,600.0 | 10,600.0 | 1.66× faster |
| flip | 1,024 elements | 468.5 | 282.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,950.0 | 1.66× faster |
| bitwise invert | 1,024 elements | 1,072.7 | 644.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,700.0 | 11,200.0 | 1.67× faster |
| var | 1,024 elements | 11,448.5 | 6,846.5 | 1.67× faster |
| multiply | 3 elements | 407.4 | 243.2 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,300.0 | 13,300.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,100.0 | 1.68× faster |
| subtract | 3 elements | 410.4 | 244.5 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,150.0 | 12,600.0 | 1.68× faster |
| invert | 1,024 elements | 1,083.1 | 645.2 | 1.68× faster |
| bitwise not | 1,024 elements | 1,085.0 | 645.3 | 1.68× faster |
| add | 3 elements | 411.2 | 244.3 | 1.68× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,150.0 | 15,530.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 3,500.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 3,550.0 | 1.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,950.0 | 11,800.0 | 1.69× faster |
| linalg.norm | 1,024 elements | 1,420.6 | 838.2 | 1.69× faster |
| ceil | 1,024 elements | 761.9 | 449.5 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,550.0 | 12,700.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 13,300.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| remainder | 3 elements | 460.6 | 270.7 | 1.70× faster |
| mod | 3 elements | 452.3 | 265.8 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,810.0 | 1,650.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,600.0 | 4,450.0 | 1.71× faster |
| Array method: reshape | 3 elements | 221.0 | 129.4 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| nvarray | 3 elements | 190.1 | 110.8 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 3,550.0 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 1,034.0 | 601.7 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 3,200.0 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,095.7 | 636.8 | 1.72× faster |
| frombuffer.writable | 3 elements | 266.0 | 154.5 | 1.72× faster |
| fromiter | 3 elements | 631.0 | 366.0 | 1.72× faster |
| diagonal | 1 × 3 | 732.0 | 424.5 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 935.0 | 540.0 | 1.73× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,320.0 | 15,175.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| zeros | 3 elements | 193.3 | 110.5 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,300.0 | 3,600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 700.0 | 400.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,811.7 | 3,888.9 | 1.75× faster |
| fabs | 3 elements | 403.0 | 230.0 | 1.75× faster |
| multiply | 1,024 elements | 803.6 | 458.4 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,002.2 | 570.7 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,010.0 | 7,375.0 | 1.76× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,735.0 | 980.0 | 1.77× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,138.7 | 2,335.7 | 1.77× faster |
| empty | 3 elements | 190.2 | 107.3 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,050.0 | 15,235.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 4,500.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,800.0 | 1.78× faster |
| logical or | 1,024 elements | 1,534.5 | 862.4 | 1.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,200.0 | 1.78× faster |
| Output reuse: invert | 512 × 3, int64 | 1,140.0 | 640.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,425.0 | 6,970.0 | 1.78× faster |
| Output reuse: stack | 512 × 3, float64 | 7,260.0 | 4,070.0 | 1.78× faster |
| frombuffer | 1,024 elements | 275.5 | 154.0 | 1.79× faster |
| unique | 1,024 elements | 14,033.0 | 7,838.3 | 1.79× faster |
| frombuffer | 3 elements | 277.0 | 154.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 720.0 | 400.0 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 1,034.9 | 574.2 | 1.80× faster |
| zeros | 1,024 elements | 340.0 | 188.5 | 1.80× faster |
| atleast 2d | 3 elements | 506.0 | 280.5 | 1.80× faster |
| diagonal | 32 × 32 | 775.5 | 429.5 | 1.81× faster |
| copysign | 3 elements | 449.0 | 248.5 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 1,050.0 | 580.0 | 1.81× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,555.0 | 15,210.0 | 1.81× faster |
| cos | 1,024 elements | 4,364.0 | 2,408.5 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,672.5 | 1,474.5 | 1.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| add | 1,024 elements | 756.5 | 417.3 | 1.81× faster |
| negative | 1,024 elements | 735.5 | 405.1 | 1.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,900.0 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 990.0 | 545.0 | 1.82× faster |
| greater | 1,024 elements | 1,240.1 | 682.2 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 1,100.0 | 1.82× faster |
| floor divide | 3 elements | 450.4 | 246.5 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,800.0 | 1.83× faster |
| trunc | 3 elements | 434.5 | 237.0 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,678.0 | 1,459.8 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,050.0 | 2,200.0 | 1.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,600.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,250.0 | 2,300.0 | 1.85× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,260.0 | 1,220.0 | 1.85× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,558.8 | 1,379.5 | 1.85× faster |
| sign | 1,024 elements | 1,515.9 | 816.7 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Array protocol: unpickle | 3 int64 elements | 3,676.0 | 1,975.4 | 1.86× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| sin | 1,024 elements | 4,092.9 | 2,192.5 | 1.87× faster |
| Arguments: take clip | 8 × 3, float64 | 1,130.0 | 605.0 | 1.87× faster |
| ndim | 3 elements | 217.0 | 116.0 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,037.0 | 553.9 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,050.0 | 5,900.0 | 1.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| squeeze | 1 × 3 | 375.0 | 200.0 | 1.88× faster |
| ndim | 1,024 elements | 217.5 | 116.0 | 1.88× faster |
| empty like | 3 elements | 295.0 | 157.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,500.0 | 1.88× faster |
| true divide | 3 elements | 403.6 | 214.5 | 1.88× faster |
| fmin | 3 elements | 477.0 | 253.5 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| isscalar | 3 elements | 665.0 | 353.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| isscalar | 1,024 elements | 648.0 | 342.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 2,900.0 | 1.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 740.0 | 390.0 | 1.90× faster |
| var | 3 elements | 9,454.0 | 4,972.5 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,350.0 | 710.0 | 1.90× faster |
| absolute | 1,024 elements | 749.8 | 394.3 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,100.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 3,100.0 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,100.0 | 1.90× faster |
| size | 3 elements | 254.5 | 133.5 | 1.91× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,850.0 | 15,650.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 3,300.0 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Array method: min | 1,024 elements | 885.2 | 462.6 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,300.0 | 5,900.0 | 1.92× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,140.0 | 595.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| fmax | 3 elements | 475.0 | 247.5 | 1.92× faster |
| Output reuse: multiply | 512 × 3, float64 | 980.0 | 510.0 | 1.92× faster |
| size | 1,024 elements | 249.0 | 129.5 | 1.92× faster |
| concatenate | 3 elements | 702.5 | 364.5 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,100.0 | 4,200.0 | 1.93× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| rint | 3 elements | 429.5 | 222.5 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,181.6 | 1,129.9 | 1.93× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| abs | 1,024 elements | 767.8 | 396.0 | 1.94× faster |
| Array method: max | 1,024 elements | 876.2 | 451.5 | 1.94× faster |
| integer power | 1,024 elements, int64 | 2,176.8 | 1,119.9 | 1.94× faster |
| interp.periodic | 1,024 elements | 51,277.0 | 26,379.5 | 1.94× faster |
| normalize | 1,024 elements | 3,070.4 | 1,579.5 | 1.94× faster |
| nvarray | 1,024 elements | 322.2 | 165.5 | 1.95× faster |
| expm1 | 3 elements | 443.5 | 227.5 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 446.5 | 228.8 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,100.0 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,100.0 | 1.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| bitwise xor | 1,024 elements | 1,130.2 | 574.2 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 445.9 | 226.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,300.0 | 3,700.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,300.0 | 4,200.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,300.0 | 4,200.0 | 1.98× faster |
| log1p | 3 elements | 426.5 | 215.0 | 1.98× faster |
| where(condition): 2d | 8 × 2 | 715.0 | 360.0 | 1.99× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,895.0 | 950.0 | 1.99× faster |
| remainder | 1,024 elements | 14,277.0 | 7,145.1 | 2.00× faster |
| divide | 3 elements | 419.9 | 210.1 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,950.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: add | 512 × 3, float64 | 1,040.0 | 520.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,460.0 | 730.0 | 2.00× faster |
| arcsin | 3 elements | 443.5 | 221.5 | 2.00× faster |
| 3D vector addition | pre-existing rows | 447.9 | 222.9 | 2.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 7,200.0 | 2.01× faster |
| empty | 1,024 elements | 239.1 | 118.7 | 2.01× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,570.0 | 1,770.0 | 2.02× faster |
| 3D vector subtraction | pre-existing rows | 457.5 | 226.5 | 2.02× faster |
| mod | 1,024 elements | 14,291.0 | 7,073.9 | 2.02× faster |
| arctan | 3 elements | 442.5 | 219.0 | 2.02× faster |
| left shift | 1,024 elements | 1,578.6 | 781.2 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,800.0 | 8,800.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,500.0 | 4,200.0 | 2.02× faster |
| array | 3 elements | 366.6 | 181.0 | 2.03× faster |
| sin out | 512 elements | 2,880.0 | 1,420.0 | 2.03× faster |
| 2D vector addition | pre-existing rows | 449.0 | 221.2 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 3,300.0 | 2.03× faster |
| log | 3 elements | 432.5 | 213.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 8,400.0 | 2.04× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,555.0 | 11,070.0 | 2.04× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,040.0 | 510.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,950.0 | 8,800.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 16,750.0 | 8,200.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 230.0 | 2.04× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| atleast 2d | 1,024 elements | 504.5 | 246.5 | 2.05× faster |
| log10 | 3 elements | 418.0 | 204.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D vector subtraction | pre-existing rows | 456.8 | 222.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,460.0 | 710.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,000.0 | 3,400.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 2,183.5 | 1,060.0 | 2.06× faster |
| exp | 3 elements | 412.0 | 200.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| log2 | 3 elements | 419.0 | 203.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,100.0 | 2.06× faster |
| sinh | 3 elements | 472.0 | 228.5 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| bitwise and | 1,024 elements | 1,108.7 | 536.4 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,091.9 | 524.9 | 2.08× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,300.0 | 2.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,520.0 | 2,650.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,800.0 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,815.0 | 2,310.0 | 2.08× faster |
| fmin.different | 3 elements | 436.0 | 209.0 | 2.09× faster |
| isnan | 1,024 elements | 867.0 | 415.5 | 2.09× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| operator.left shift | 1,024 elements | 1,579.6 | 755.2 | 2.09× faster |
| degrees | 3 elements | 389.4 | 186.1 | 2.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: take | 8 × 3, float64 | 1,725.0 | 820.0 | 2.10× faster |
| bincount | 3 elements | 435.5 | 207.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,900.0 | 2,800.0 | 2.11× faster |
| Array method: flatten | 3 elements | 272.8 | 129.4 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,300.0 | 8,200.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 3,500.0 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,750.0 | 11,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| Array method: copy | 3 elements | 271.2 | 128.0 | 2.12× faster |
| logical xor | 3 elements | 414.7 | 195.6 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,240.0 | 2,470.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,300.0 | 11,400.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,400.0 | 11,900.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,900.0 | 3,700.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,900.0 | 3,700.0 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 5,841.9 | 2,732.7 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| sin out | 8 elements | 430.0 | 200.0 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 430.7 | 200.2 | 2.15× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,400.0 | 650.0 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,390.0 | 645.0 | 2.16× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| logical or | 3 elements | 419.9 | 194.4 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,100.0 | 3,750.0 | 2.16× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,168.1 | 540.3 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,100.0 | 11,600.0 | 2.16× faster |
| integer multiply | 1,024 elements, int64 | 1,155.3 | 533.7 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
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
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,500.0 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 390.0 | 180.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,750.0 | 2.17× faster |
| array equal | 1,024 elements | 2,065.5 | 949.5 | 2.18× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,480.0 | 1,140.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| deg2rad | 3 elements | 390.6 | 179.3 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,500.0 | 11,700.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,100.0 | 11,050.0 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,300.0 | 3,800.0 | 2.18× faster |
| Output reuse: abs | 8 × 3, float64 | 415.0 | 190.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,150.0 | 11,050.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,100.0 | 3,700.0 | 2.19× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,380.0 | 630.0 | 2.19× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,560.0 | 710.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 2,700.0 | 2.20× faster |
| isfinite | 3 elements | 381.5 | 173.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,750.0 | 1,700.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,450.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,000.0 | 11,300.0 | 2.21× faster |
| empty like | 1,024 elements | 337.5 | 152.5 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 460.8 | 208.1 | 2.21× faster |
| matmul | 1,024 elements | 1,017.5 | 459.1 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| tan | 1,024 elements | 6,023.8 | 2,708.7 | 2.22× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,525.0 | 13,715.0 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,200.0 | 2.23× faster |
| square | 1,024 elements | 792.0 | 355.5 | 2.23× faster |
| arcsinh | 3 elements | 478.0 | 214.5 | 2.23× faster |
| Arguments: bincount weights | 8 elements | 580.0 | 260.0 | 2.23× faster |
| Output reuse: left shift | 8 × 3, int64 | 725.0 | 325.0 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,340.0 | 600.0 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,970.0 | 880.0 | 2.24× faster |
| nanmax | 1,024 elements, finite/NaN | 3,324.0 | 1,477.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| array split | 1,024 elements | 6,741.0 | 2,992.0 | 2.25× faster |
| bitwise xor | 3 elements | 424.1 | 187.4 | 2.26× faster |
| array equiv | 1,024 elements | 2,498.5 | 1,103.5 | 2.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| signbit | 3 elements | 419.5 | 185.0 | 2.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,700.0 | 7,800.0 | 2.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 750.0 | 330.0 | 2.27× faster |
| Array method: astype | 1,024 elements | 991.6 | 435.9 | 2.27× faster |
| dot | 1,024 elements | 804.7 | 353.7 | 2.28× faster |
| integer mod | 1,024 elements, int64 | 8,203.3 | 3,602.7 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| prod | 1,024 elements | 2,364.0 | 1,036.5 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,400.0 | 2,800.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 175.0 | 2.29× faster |
| in-place mod | 1,024 elements | 8,700.0 | 3,800.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| isinf | 3 elements | 390.5 | 170.0 | 2.30× faster |
| operator.xor | 1,024 elements | 1,301.9 | 566.6 | 2.30× faster |
| Array method: tolist.rows | 3 × 3 float64 | 401.0 | 174.5 | 2.30× faster |
| integer remainder | 1,024 elements, int64 | 8,239.4 | 3,583.6 | 2.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,841.8 | 3,410.0 | 2.30× faster |
| rad2deg | 3 elements | 453.7 | 197.0 | 2.30× faster |
| Output reuse: isnan | 8 × 3, float64 | 415.0 | 180.0 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,090.0 | 1,340.0 | 2.31× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 6,800.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| not equal | 3 elements | 425.9 | 184.1 | 2.31× faster |
| hypot | 3 elements | 414.9 | 179.3 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| Output reuse: amax | 512 × 3, float64 | 15,480.0 | 6,680.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,200.0 | 2.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| square | 3 elements | 482.0 | 207.0 | 2.33× faster |
| left shift | 3 elements | 415.7 | 178.5 | 2.33× faster |
| bitwise and | 3 elements | 405.3 | 173.9 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,635.0 | 700.0 | 2.34× faster |
| integer equal | 3 elements, int64 | 444.2 | 189.9 | 2.34× faster |
| greater equal | 3 elements | 421.5 | 180.1 | 2.34× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,430.0 | 610.0 | 2.34× faster |
| arctan2 | 3 elements | 449.3 | 191.2 | 2.35× faster |
| equal | 3 elements | 427.0 | 181.7 | 2.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| integer pow | 3 elements, int64 | 440.1 | 187.0 | 2.35× faster |
| signbit | 1,024 elements | 978.0 | 415.5 | 2.35× faster |
| cumprod | 1,024 elements | 5,115.0 | 2,172.4 | 2.35× faster |
| nanmin | 1,024 elements, finite/NaN | 3,381.5 | 1,436.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| integer not equal | 3 elements, int64 | 443.1 | 188.0 | 2.36× faster |
| integer less | 3 elements, int64 | 446.5 | 189.4 | 2.36× faster |
| integer add | 3 elements, int64 | 422.3 | 178.9 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 446.9 | 189.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| ceil | 3 elements | 403.6 | 170.3 | 2.37× faster |
| argmax | 1,024 elements | 1,362.0 | 574.5 | 2.37× faster |
| greater | 3 elements | 428.1 | 180.4 | 2.37× faster |
| isnan | 3 elements | 387.0 | 163.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| less | 3 elements | 428.7 | 180.4 | 2.38× faster |
| integer mod | 3 elements, int64 | 461.8 | 194.1 | 2.38× faster |
| split | 1,024 elements | 7,473.0 | 3,140.0 | 2.38× faster |
| arange | 3 elements | 428.3 | 179.5 | 2.39× faster |
| cos | 3 elements | 395.4 | 165.7 | 2.39× faster |
| right shift | 3 elements | 427.5 | 179.1 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,100.0 | 2.39× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer less equal | 3 elements, int64 | 447.5 | 187.3 | 2.39× faster |
| integer greater equal | 3 elements, int64 | 423.0 | 176.8 | 2.39× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 6,600.0 | 2.39× faster |
| bitwise or | 3 elements | 422.2 | 176.3 | 2.39× faster |
| integer power | 3 elements, int64 | 447.2 | 186.4 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| in-place power | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 7,400.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 1,600.0 | 2.41× faster |
| less equal | 3 elements | 430.4 | 178.7 | 2.41× faster |
| Array method: astype | 3 elements | 365.2 | 151.6 | 2.41× faster |
| round.decimals | 3 elements | 2,620.0 | 1,087.5 | 2.41× faster |
| floor | 3 elements | 408.4 | 169.4 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: remainder | 8 × 3, float64 | 990.0 | 410.0 | 2.41× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| tan | 3 elements | 380.1 | 157.1 | 2.42× faster |
| maximum | 3 elements | 427.6 | 176.7 | 2.42× faster |
| arccos | 3 elements | 409.5 | 169.2 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,900.0 | 2.42× faster |
| integer remainder | 3 elements, int64 | 463.4 | 191.4 | 2.42× faster |
| operator.matmul | 1,024 elements | 1,022.5 | 421.5 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,385.0 | 570.0 | 2.43× faster |
| Output reuse: amin | 512 × 3, float64 | 15,210.0 | 6,230.0 | 2.44× faster |
| sin | 3 elements | 377.7 | 154.6 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| column stack | 1,024 elements | 3,240.0 | 1,323.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,600.0 | 3,100.0 | 2.45× faster |
| minimum | 3 elements | 427.5 | 174.3 | 2.45× faster |
| copy | 3 elements | 518.0 | 211.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,750.0 | 2.46× faster |
| 2D vector component-wise division | pre-existing rows | 455.0 | 184.8 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,800.0 | 5,600.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| logical and | 3 elements | 420.6 | 170.2 | 2.47× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 990.0 | 400.0 | 2.48× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,750.0 | 1,515.0 | 2.48× faster |
| Output reuse: concatenate | 8 × 3, float64 | 920.0 | 370.0 | 2.49× faster |
| integer multiply | 3 elements, int64 | 441.7 | 177.6 | 2.49× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,500.0 | 7,400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place floor divide | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| concatenate | 1,024 elements | 1,382.0 | 552.0 | 2.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,950.0 | 1,175.0 | 2.51× faster |
| integer subtract | 3 elements, int64 | 448.6 | 178.6 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,500.0 | 2.52× faster |
| positive | 3 elements | 394.9 | 156.5 | 2.52× faster |
| integer divmod | 3 elements, int64 | 1,102.0 | 435.1 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.0 | 1,950.0 | 2.54× faster |
| radians | 3 elements | 486.0 | 191.4 | 2.54× faster |
| around.decimals | 3 elements | 2,597.5 | 1,022.5 | 2.54× faster |
| squared distance | 1,024 elements | 1,828.3 | 717.2 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| array split | 3 elements | 5,962.0 | 2,328.0 | 2.56× faster |
| squeeze | 1 × 16 × 64 | 376.5 | 147.0 | 2.56× faster |
| indices | 32 × 32 | 4,026.0 | 1,571.0 | 2.56× faster |
| squared length | 1,024 elements | 854.9 | 333.4 | 2.56× faster |
| inner | 1,024 elements | 1,077.5 | 419.5 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| operator.divmod | 3 elements | 1,130.1 | 436.9 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,950.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,680.0 | 1,790.0 | 2.61× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 290.0 | 2.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| Output reuse: fmax | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 6,540.0 | 2,470.0 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Arguments: searchsorted right | 512 elements | 1,120.0 | 420.0 | 2.67× faster |
| bitwise not | 3 elements | 390.3 | 146.1 | 2.67× faster |
| nonzero | 1,024 elements | 4,736.5 | 1,772.5 | 2.67× faster |
| shape | 3 elements | 246.0 | 92.0 | 2.67× faster |
| integer greater | 3 elements, int64 | 447.9 | 167.5 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,700.0 | 2.68× faster |
| operator.floordiv | 3 elements | 515.9 | 192.4 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,775.0 | 5,130.0 | 2.69× faster |
| transpose | 1 × 3 | 427.5 | 159.0 | 2.69× faster |
| result type | 1,024 elements | 210.8 | 78.4 | 2.69× faster |
| transpose | 16 × 64 | 429.5 | 159.5 | 2.69× faster |
| bitwise invert | 3 elements | 391.2 | 145.2 | 2.69× faster |
| Array method: flatten | 1,024 elements | 519.9 | 192.9 | 2.70× faster |
| Output reuse: multiply | 8 × 3, float64 | 620.0 | 230.0 | 2.70× faster |
| invert | 3 elements | 392.7 | 145.5 | 2.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,556.0 | 12,403.0 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| split | 3 elements | 6,635.5 | 2,450.5 | 2.71× faster |
| Output reuse: add | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| result type | 3 elements | 211.8 | 78.1 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 350.0 | 2.71× faster |
| Arguments: interp period | 512 elements | 20,430.0 | 7,505.0 | 2.72× faster |
| Output reuse: divide | 8 × 3, float64 | 640.0 | 235.0 | 2.72× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 444.5 | 163.0 | 2.73× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 550.0 | 2.73× faster |
| integer positive | 3 elements, int64 | 380.4 | 139.2 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| Array method: copy | 1,024 elements | 524.8 | 191.3 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,200.0 | 6,600.0 | 2.76× faster |
| nonzero | 3 elements | 601.0 | 217.5 | 2.76× faster |
| shape | 1,024 elements | 246.0 | 89.0 | 2.76× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 220.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| arcsinh | 1,024 elements | 19,767.5 | 7,115.0 | 2.78× faster |
| logical not | 3 elements | 399.7 | 143.5 | 2.79× faster |
| flatnonzero | 1,024 elements | 5,117.5 | 1,833.5 | 2.79× faster |
| sqrt | 3 elements | 371.5 | 132.8 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,750.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,750.0 | 2.80× faster |
| count nonzero | 3 elements | 322.0 | 115.0 | 2.80× faster |
| unravel index | 3 elements | 910.0 | 325.0 | 2.80× faster |
| integer negative | 3 elements, int64 | 386.2 | 137.9 | 2.80× faster |
| 3D vector absolute value | pre-existing rows | 362.6 | 129.4 | 2.80× faster |
| Output reuse: subtract | 8 × 3, float64 | 645.0 | 230.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 476.8 | 169.4 | 2.81× faster |
| Array protocol: iter | 1,024 int64 elements | 33,570.5 | 11,910.0 | 2.82× faster |
| integer maximum | 3 elements, int64 | 416.2 | 147.5 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,700.0 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 464.1 | 163.9 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 461.9 | 163.0 | 2.83× faster |
| integer absolute | 3 elements, int64 | 379.2 | 133.7 | 2.84× faster |
| integer abs | 3 elements, int64 | 381.9 | 134.5 | 2.84× faster |
| integer operator.not equal | 3 elements, int64 | 457.3 | 161.0 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 461.6 | 162.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 467.7 | 164.2 | 2.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,850.0 | 1,700.0 | 2.85× faster |
| operator.xor | 3 elements | 496.7 | 173.9 | 2.86× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| sign | 3 elements | 391.3 | 136.9 | 2.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,450.0 | 8,200.0 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,374.8 | 480.5 | 2.86× faster |
| integer operator.power | 3 elements, int64 | 461.3 | 161.2 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 471.8 | 164.7 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 464.3 | 161.9 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 464.9 | 161.2 | 2.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| Output reuse: round | 8 × 3, float64 | 1,040.0 | 360.0 | 2.89× faster |
| reshape | 1,024 elements | 738.0 | 255.0 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| integer minimum | 3 elements, int64 | 419.8 | 144.9 | 2.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| operator.right shift | 3 elements | 476.0 | 163.8 | 2.91× faster |
| integer subtract | 1,024 elements, int64 | 1,142.0 | 392.8 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,600.0 | 550.0 | 2.91× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 640.0 | 220.0 | 2.91× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,600.0 | 8,400.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 2,000.0 | 2.95× faster |
| interp.unordered | 1,024 elements | 42,841.0 | 14,507.5 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| absolute | 3 elements | 405.6 | 137.1 | 2.96× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,885.0 | 975.0 | 2.96× faster |
| integer operator.add | 3 elements, int64 | 450.7 | 152.3 | 2.96× faster |
| abs | 3 elements | 412.5 | 139.3 | 2.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,650.0 | 2.97× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,490.0 | 1,170.0 | 2.98× faster |
| integer operator.subtract | 3 elements, int64 | 471.8 | 157.8 | 2.99× faster |
| negative | 3 elements | 410.0 | 137.1 | 2.99× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,700.0 | 6,250.0 | 2.99× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,920.0 | 1,310.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,640.0 | 8,880.0 | 3.00× faster |
| linspace: dtype=float64 | 512 samples | 6,405.0 | 2,130.0 | 3.01× faster |
| integer add | 1,024 elements, int64 | 1,127.6 | 374.9 | 3.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,950.0 | 980.0 | 3.01× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,215.0 | 1,065.0 | 3.02× faster |
| where | 1,024 elements | 2,211.0 | 731.4 | 3.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 1,850.0 | 3.03× faster |
| integer operator.multiply | 3 elements, int64 | 493.3 | 162.9 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,850.0 | 3,900.0 | 3.04× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,900.0 | 3,900.0 | 3.05× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 941.7 | 307.7 | 3.06× faster |
| diag | 3 elements | 1,179.5 | 382.0 | 3.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,070.0 | 670.0 | 3.09× faster |
| Output reuse: fmin | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| reshape | 3 elements | 744.0 | 240.5 | 3.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 47,250.0 | 15,150.0 | 3.12× faster |
| Array method: prod | 3 elements | 679.5 | 217.5 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,000.0 | 320.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,900.0 | 2,200.0 | 3.14× faster |
| operator.left shift | 3 elements | 498.7 | 158.5 | 3.15× faster |
| 2D vector absolute value | pre-existing rows | 405.0 | 128.7 | 3.15× faster |
| copy | 1,024 elements | 868.5 | 275.5 | 3.15× faster |
| Output reuse: argmax | 8 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| unique: return counts | 512 elements | 13,795.0 | 4,345.0 | 3.17× faster |
| integer operator.invert | 3 elements, int64 | 403.5 | 126.9 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| Output reuse: clip | 8 × 3, float64 | 2,060.0 | 645.0 | 3.19× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 888.9 | 278.3 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,500.0 | 3,600.0 | 3.19× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,270.0 | 710.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| array equiv | 3 elements | 1,870.5 | 584.5 | 3.20× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,100.0 | 1,900.0 | 3.21× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,280.0 | 710.0 | 3.21× faster |
| Arguments: index range | 512 × 3, float64 | 29,310.0 | 9,100.0 | 3.22× faster |
| bool | scalar 3 | 285.5 | 88.5 | 3.23× faster |
| integer operator.negative | 3 elements, int64 | 413.7 | 128.0 | 3.23× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| isneginf | 1,024 elements | 2,588.0 | 798.0 | 3.24× faster |
| take | 1,024 elements | 4,474.5 | 1,377.5 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| bool | scalar 1,024 | 286.0 | 88.0 | 3.25× faster |
| integer operator.positive | 3 elements, int64 | 411.4 | 126.5 | 3.25× faster |
| argmin | 1,024 elements | 1,395.5 | 429.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 565.0 | 173.5 | 3.26× faster |
| distance | 1,024 elements | 2,631.6 | 805.4 | 3.27× faster |
| arccos | 1,024 elements | 6,691.5 | 2,045.7 | 3.27× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 966.5 | 295.3 | 3.27× faster |
| 2D vector unary plus | pre-existing rows | 403.5 | 123.2 | 3.28× faster |
| 3D vector unary plus | pre-existing rows | 404.5 | 123.3 | 3.28× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| sort | 3 elements, non-monotonic | 989.0 | 301.0 | 3.29× faster |
| random.rand | 3 elements | 660.5 | 200.5 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 3,700.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,200.0 | 3,700.0 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 962.5 | 291.9 | 3.30× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 1,500.0 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 4,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 962.2 | 291.2 | 3.30× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,220.0 | 2,790.0 | 3.30× faster |
| eye | 32 × 32 | 1,428.5 | 431.0 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,950.0 | 3.32× faster |
| array equal | 3 elements | 1,418.5 | 427.5 | 3.32× faster |
| 2D vector addition | indexed row, tuple as left operand | 956.2 | 287.9 | 3.32× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,300.0 | 5,200.0 | 3.33× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,119.2 | 335.9 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| Array method: all | 1,024 elements | 2,470.8 | 741.2 | 3.33× faster |
| linspace: dtype=bool | 512 samples | 7,510.0 | 2,250.0 | 3.34× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,405.0 | 720.0 | 3.34× faster |
| 2D vector addition | indexed row, tuple as right operand | 942.5 | 281.8 | 3.34× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| linspace: retstep=True | 512 samples | 5,900.0 | 1,760.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,550.0 | 3.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 7,300.0 | 3.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 754.7 | 224.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,800.0 | 3,500.0 | 3.37× faster |
| integer operator.absolute | 3 elements, int64 | 410.7 | 121.8 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,850.0 | 3.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,000.5 | 296.3 | 3.38× faster |
| broadcast arrays | 1,024 elements | 1,324.0 | 392.0 | 3.38× faster |
| column stack | 3 elements | 1,970.5 | 583.0 | 3.38× faster |
| broadcast arrays | 3 elements | 1,325.0 | 390.5 | 3.39× faster |
| Output reuse: equal | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| frombuffer.offset | 3 elements | 578.5 | 170.0 | 3.40× faster |
| linspace: dtype=int64 | 512 samples | 8,115.0 | 2,380.0 | 3.41× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,525.0 | 1,910.0 | 3.42× faster |
| Array method: min | 3 elements | 663.0 | 193.5 | 3.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,008.5 | 293.1 | 3.44× faster |
| Array method: max | 3 elements | 671.3 | 194.9 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| isclose | 1,024 elements | 19,673.5 | 5,705.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 981.1 | 284.3 | 3.45× faster |
| 3D vector subtraction | existing row, tuple as left operand | 820.4 | 236.8 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,350.0 | 3,850.0 | 3.47× faster |
| 3D vector addition | indexed row, tuple as right operand | 990.2 | 285.3 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| fliplr | 1,024 elements | 406.5 | 117.0 | 3.47× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 5,000.0 | 3.48× faster |
| moveaxis | 16 × 64 | 2,165.0 | 621.5 | 3.48× faster |
| fliplr | 3 elements | 409.5 | 117.5 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,200.0 | 3,200.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,190.0 | 340.0 | 3.50× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| integer operator.add | 1,024 elements, int64 | 1,164.1 | 332.5 | 3.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,140.0 | 610.0 | 3.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,730.0 | 490.0 | 3.53× faster |
| diag | 32 elements | 1,628.5 | 461.0 | 3.53× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 382.0 | 108.0 | 3.54× faster |
| vstack | 3 elements | 2,119.5 | 599.0 | 3.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,200.0 | 7,100.0 | 3.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| around | 1,024 elements | 1,604.0 | 450.5 | 3.56× faster |
| linspace: endpoint=False | 512 samples | 5,235.0 | 1,470.0 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,000.0 | 3,650.0 | 3.56× faster |
| Arguments: take clip | 512 × 3, float64 | 6,055.0 | 1,700.0 | 3.56× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,600.0 | 3.56× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,070.0 | 580.0 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,850.0 | 3,600.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 4,000.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,800.0 | 3,300.0 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| ptp | 1,024 elements | 2,651.0 | 739.5 | 3.58× faster |
| round | 1,024 elements | 1,449.8 | 402.8 | 3.60× faster |
| Output reuse: prod | 512 × 3, float64 | 6,300.0 | 1,750.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,050.0 | 3,900.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,900.0 | 3,300.0 | 3.61× faster |
| Array method: sum | 1,024 elements | 952.9 | 264.1 | 3.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,070.0 | 850.0 | 3.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,565.0 | 710.0 | 3.61× faster |
| cumsum | 1,024 elements | 3,709.5 | 1,026.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: take | 512 × 3, float64 | 5,880.0 | 1,620.0 | 3.63× faster |
| Arguments: index range | 8 × 3, float64 | 2,290.0 | 630.0 | 3.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,650.0 | 3.64× faster |
| diff | 3 elements | 2,026.5 | 556.5 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,700.0 | 3,200.0 | 3.66× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 925.0 | 252.3 | 3.67× faster |
| 3D vector negation | pre-existing rows | 413.7 | 112.6 | 3.67× faster |
| vstack | 1,024 elements | 2,979.0 | 808.0 | 3.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,620.0 | 710.0 | 3.69× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 650.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 1,800.0 | 3.69× faster |
| int64 | scalar 1,024 | 321.5 | 87.0 | 3.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,210.0 | 1,680.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,250.0 | 3,850.0 | 3.70× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,630.0 | 710.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,750.0 | 3,700.0 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,400.0 | 3,600.0 | 3.72× faster |
| 2D vector negation | pre-existing rows | 420.6 | 112.4 | 3.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,600.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,500.0 | 930.0 | 3.76× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,540.0 | 940.0 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,450.0 | 650.0 | 3.77× faster |
| stack | 1,024 elements | 3,058.7 | 810.6 | 3.77× faster |
| intp | scalar 3 | 330.5 | 87.5 | 3.78× faster |
| divmod | 3 elements | 1,138.9 | 301.2 | 3.78× faster |
| clip | 1,024 elements | 2,667.6 | 705.1 | 3.78× faster |
| intp | scalar 1,024 | 328.0 | 86.5 | 3.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 747.8 | 196.7 | 3.80× faster |
| Array protocol: iter | 3 int64 elements | 621.6 | 163.5 | 3.80× faster |
| trace | 32 × 32 | 1,249.5 | 328.5 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,660.0 | 3,325.0 | 3.81× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,800.0 | 5,200.0 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 5,400.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,300.0 | 3.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 731.1 | 191.0 | 3.83× faster |
| allclose | 1,024 elements | 21,531.0 | 5,623.5 | 3.83× faster |
| rollaxis | 1 × 3 | 731.5 | 191.0 | 3.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,485.0 | 1,170.0 | 3.83× faster |
| amin | 1,024 elements | 1,553.2 | 404.2 | 3.84× faster |
| unique: return index | 512 elements | 16,335.0 | 4,250.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,150.0 | 3.85× faster |
| eye | 2 × 2 | 1,250.5 | 324.5 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| amax | 1,024 elements | 1,531.5 | 396.2 | 3.87× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,780.0 | 460.0 | 3.87× faster |
| int64 | scalar 3 | 335.0 | 86.5 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| Output reuse: stack | 8 × 3, float64 | 2,560.0 | 660.0 | 3.88× faster |
| cross | 1,024 × 3 | 25,902.0 | 6,677.3 | 3.88× faster |
| moveaxis | 1 × 3 | 2,359.5 | 607.5 | 3.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 784.0 | 200.9 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 1,095.0 | 280.0 | 3.91× faster |
| Output reuse: sum | 512 × 3, float64 | 7,040.0 | 1,800.0 | 3.91× faster |
| flatnonzero | 3 elements | 1,180.0 | 301.5 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,700.0 | 3,500.0 | 3.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 5,150.0 | 3.92× faster |
| diff | 1,024 elements | 2,841.5 | 723.0 | 3.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| meshgrid | two 32-element vectors | 13,263.0 | 3,361.5 | 3.95× faster |
| Array method: any | 3 elements | 1,503.0 | 380.5 | 3.95× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| rollaxis | 16 × 64 | 745.5 | 188.5 | 3.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,650.0 | 2,440.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,850.0 | 3,500.0 | 3.96× faster |
| 2D vector subtraction | existing row, tuple as right operand | 780.3 | 197.0 | 3.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,350.0 | 5,100.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| identity | 2 × 2 | 1,481.5 | 366.5 | 4.04× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,490.0 | 1,110.0 | 4.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,370.0 | 1,820.0 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,013.4 | 250.2 | 4.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 5,100.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,550.0 | 4.06× faster |
| identity | 32 × 32 | 1,931.5 | 475.0 | 4.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,200.0 | 3,000.0 | 4.07× faster |
| positive | 1,024 elements | 880.1 | 216.4 | 4.07× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,000.6 | 246.0 | 4.07× faster |
| 2D vector addition | existing row, tuple as right operand | 782.3 | 192.3 | 4.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,750.0 | 5,100.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| rad2deg | 1,024 elements | 2,458.9 | 603.4 | 4.08× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,865.0 | 1,680.0 | 4.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,550.0 | 1,600.0 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,400.0 | 3,500.0 | 4.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,051.3 | 255.5 | 4.11× faster |
| argsort | 3 elements, non-monotonic | 1,325.0 | 322.0 | 4.11× faster |
| Array protocol: contains | 1,024 int64 elements | 2,161.7 | 525.3 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 775.0 | 187.1 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,550.0 | 3,500.0 | 4.16× faster |
| isposinf | 1,024 elements | 3,269.0 | 786.0 | 4.16× faster |
| take | 3 elements | 1,044.5 | 251.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| expand dims | 1,024 elements | 1,469.5 | 352.5 | 4.17× faster |
| ix  | 1,024 elements | 2,085.6 | 499.4 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,060.5 | 253.3 | 4.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| 3D vector addition | existing row, tuple as right operand | 823.6 | 195.8 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,600.0 | 2,750.0 | 4.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 863.6 | 204.6 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,400.0 | 2,700.0 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,310.0 | 310.0 | 4.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,305.0 | 545.0 | 4.23× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,640.0 | 1,565.0 | 4.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,655.0 | 390.0 | 4.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,700.0 | 5,800.0 | 4.26× faster |
| trace | 1 × 3 | 1,257.0 | 294.0 | 4.28× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,755.0 | 410.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,350.0 | 315.0 | 4.29× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,415.0 | 330.0 | 4.29× faster |
| 2D vector addition | existing row, tuple as left operand | 748.0 | 174.1 | 4.30× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,570.0 | 830.0 | 4.30× faster |
| ix  | 3 elements | 2,079.7 | 482.4 | 4.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,725.0 | 400.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 4,700.0 | 4.32× faster |
| ravel multi index | 3 elements | 1,140.5 | 264.0 | 4.32× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,390.0 | 2,170.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| integer positive | 1,024 elements, int64 | 879.7 | 203.0 | 4.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 825.0 | 190.0 | 4.34× faster |
| 3D vector addition | existing row, tuple as left operand | 770.2 | 176.9 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,310.0 | 530.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as right operand | 833.2 | 191.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 875.0 | 200.0 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,730.0 | 1,080.0 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 862.1 | 196.5 | 4.39× faster |
| broadcast to | 3 elements | 2,301.0 | 521.5 | 4.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| vecdot | 3 elements | 835.5 | 188.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,650.0 | 1,500.0 | 4.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,380.0 | 310.0 | 4.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,050.0 | 460.0 | 4.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,165.0 | 710.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,420.0 | 2,320.0 | 4.49× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 838.9 | 186.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,105.0 | 690.0 | 4.50× faster |
| in-place bitwise and | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise or | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place left shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place right shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,380.0 | 1,630.0 | 4.53× faster |
| degrees | 1,024 elements | 2,091.4 | 461.8 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 750.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,200.0 | 4.54× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,050.0 | 5,500.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,110.0 | 460.0 | 4.59× faster |
| interp.unordered | 3 elements | 919.0 | 200.0 | 4.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| full | 3 elements | 781.0 | 169.5 | 4.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,500.0 | 5,100.0 | 4.61× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,760.0 | 1,680.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,800.0 | 4,500.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| integer true divide | 3 elements, int64 | 1,010.6 | 217.9 | 4.64× faster |
| stack | 3 elements | 2,299.7 | 495.7 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| expand dims | 3 elements | 1,549.0 | 333.5 | 4.64× faster |
| full like | 3 elements | 1,028.5 | 221.0 | 4.65× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,450.0 | 1,600.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 750.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 750.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| Output reuse: radians | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| broadcast shapes | 1,024 elements | 1,337.0 | 285.0 | 4.69× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,100.0 | 4,700.0 | 4.70× faster |
| integer divide | 3 elements, int64 | 1,020.8 | 216.8 | 4.71× faster |
| broadcast shapes | 3 elements | 1,347.0 | 286.0 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,500.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 845.2 | 178.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| integer operator.positive | 1,024 elements, int64 | 913.0 | 191.5 | 4.77× faster |
| Output reuse: var | 512 × 3, float64 | 27,670.0 | 5,800.0 | 4.77× faster |
| determinant | 32 × 32 | 10,415.0 | 2,177.3 | 4.78× faster |
| broadcast to | 1,024 elements | 2,509.0 | 524.5 | 4.78× faster |
| linalg.det | 32 × 32 | 10,579.0 | 2,206.4 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 750.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| all | 1,024 elements | 3,276.1 | 682.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 600.0 | 4.83× faster |
| matmul | 3 elements | 882.5 | 182.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,050.0 | 4,300.0 | 4.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,450.0 | 500.0 | 4.90× faster |
| outer | 1,024 elements | 16,904.0 | 3,439.5 | 4.91× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| full | 1,024 elements | 1,041.0 | 211.5 | 4.92× faster |
| full like | 1,024 elements | 1,285.5 | 260.5 | 4.93× faster |
| interp | 3 elements | 1,061.0 | 215.0 | 4.93× faster |
| Output reuse: std | 512 × 3, float64 | 28,635.0 | 5,800.0 | 4.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,510.0 | 710.0 | 4.94× faster |
| hstack | 1,024 elements | 2,268.9 | 457.3 | 4.96× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,350.0 | 4.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,995.0 | 400.0 | 4.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 27,955.0 | 5,600.0 | 4.99× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,745.0 | 5,550.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,960.0 | 5,780.0 | 5.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,600.0 | 4,100.0 | 5.02× faster |
| searchsorted | 1,024 elements | 16,004.5 | 3,177.5 | 5.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,350.0 | 5.04× faster |
| Array method: mean | 1,024 elements | 2,682.5 | 532.0 | 5.04× faster |
| where | 3 elements | 960.8 | 190.4 | 5.05× faster |
| Arguments: var correction | 512 × 3, float64 | 27,650.0 | 5,465.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| repeat | 3 elements | 1,029.0 | 202.5 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 4,200.0 | 5.10× faster |
| Arguments: std correction | 512 × 3, float64 | 28,260.0 | 5,530.0 | 5.11× faster |
| searchsorted | 3 elements | 1,046.0 | 204.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,395.0 | 660.0 | 5.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,350.0 | 650.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,150.0 | 4,100.0 | 5.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,740.0 | 5,550.0 | 5.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,140.0 | 1,760.0 | 5.19× faster |
| Array protocol: repr | 1,024 int64 elements | 31,807.0 | 6,040.3 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,000.0 | 5.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,000.0 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,750.0 | 4,100.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| integer operator.true divide | 3 elements, int64 | 1,008.5 | 188.7 | 5.34× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,070.0 | 200.0 | 5.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 550.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| integer operator.matmul | 3 elements, int64 | 887.7 | 164.6 | 5.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,435.0 | 450.0 | 5.41× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,060.0 | 1,300.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| Arguments: unique equal nan | 512 elements | 13,635.0 | 2,490.0 | 5.48× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,835.0 | 700.0 | 5.48× faster |
| array | 1,024 elements | 35,143.0 | 6,403.6 | 5.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: mean | 512 × 3, float64 | 9,955.0 | 1,800.0 | 5.53× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,370.0 | 790.0 | 5.53× faster |
| argmax | 3 elements | 1,073.5 | 193.5 | 5.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.0 | 770.0 | 5.56× faster |
| fabs | 1,024 elements | 2,663.0 | 477.5 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 27,500.0 | 4,900.0 | 5.61× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,075.0 | 2,150.0 | 5.62× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,855.0 | 1,040.0 | 5.63× faster |
| std | 1,024 elements | 12,021.5 | 2,128.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,490.0 | 260.0 | 5.73× faster |
| repeat | 1,024 elements | 6,955.5 | 1,213.0 | 5.73× faster |
| 2D vector cross product | pre-existing rows | 463.4 | 80.8 | 5.74× faster |
| meshgrid | two 3-element vectors | 11,724.0 | 2,043.5 | 5.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,050.0 | 700.0 | 5.79× faster |
| argmin | 3 elements | 1,117.0 | 193.0 | 5.79× faster |
| sum | 1,024 elements | 1,669.7 | 287.2 | 5.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,860.0 | 490.0 | 5.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,330.0 | 740.0 | 5.85× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 210.0 | 5.86× faster |
| Array method: sum | 3 elements | 643.1 | 108.3 | 5.94× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,830.0 | 12,320.0 | 5.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,375.0 | 730.0 | 5.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.0 | 1,000.0 | 6.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,080.0 | 10,640.0 | 6.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,890.0 | 12,110.0 | 6.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 1,122.5 | 180.0 | 6.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,200.0 | 8,300.0 | 6.29× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| zeros like: dtype=bool | 512 elements | 1,335.0 | 210.0 | 6.36× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,925.0 | 460.0 | 6.36× faster |
| zeros like: dtype=float | 8 elements | 1,215.0 | 190.0 | 6.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,855.0 | 10,375.0 | 6.44× faster |
| Output reuse: amin | 8 × 3, float64 | 2,130.0 | 330.0 | 6.45× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,270.0 | 970.0 | 6.46× faster |
| Output reuse: amax | 8 × 3, float64 | 2,140.0 | 330.0 | 6.48× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,250.0 | 960.0 | 6.51× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,205.0 | 490.0 | 6.54× faster |
| Array method: mean | 3 elements | 2,311.5 | 352.0 | 6.57× faster |
| zeros like: dtype=float | 512 elements | 1,445.0 | 220.0 | 6.57× faster |
| radians | 1,024 elements | 2,241.7 | 340.4 | 6.59× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 30,650.0 | 4,650.0 | 6.59× faster |
| deg2rad | 1,024 elements | 2,091.4 | 316.2 | 6.61× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,980.0 | 450.0 | 6.62× faster |
| argwhere | 1,024 elements | 7,114.5 | 1,072.2 | 6.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,800.0 | 2,825.0 | 6.65× faster |
| ravel multi index | 1,024 elements | 6,351.0 | 949.5 | 6.69× faster |
| ones | 1,024 elements | 1,209.0 | 180.5 | 6.70× faster |
| zeros like: dtype=int | 512 elements | 1,490.0 | 220.0 | 6.77× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,870.0 | 2,750.0 | 6.86× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,910.0 | 860.0 | 6.87× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,345.0 | 340.0 | 6.90× faster |
| Array method: any | 1,024 elements | 2,537.0 | 367.5 | 6.90× faster |
| Array method: all | 3 elements | 1,361.4 | 196.2 | 6.94× faster |
| operator.matmul | 3 elements | 983.0 | 141.5 | 6.95× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,900.0 | 7,600.0 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,820.0 | 260.0 | 7.00× faster |
| unique with inverse indices | 512 elements, int64, reversed | 31,000.0 | 4,400.0 | 7.05× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,835.0 | 260.0 | 7.06× faster |
| ones like | 1,024 elements | 1,493.5 | 211.5 | 7.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,880.0 | 690.0 | 7.07× faster |
| inner | 3 elements | 945.0 | 133.5 | 7.08× faster |
| nansum | 1,024 elements, finite/NaN | 9,387.0 | 1,319.0 | 7.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| prod | 3 elements | 1,265.5 | 177.0 | 7.15× faster |
| ones like | 3 elements | 1,182.5 | 164.0 | 7.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: unique options | 512 elements | 32,945.0 | 4,535.0 | 7.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,915.0 | 400.0 | 7.29× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,780.0 | 4,630.0 | 7.30× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,690.0 | 230.0 | 7.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| indices | 2 × 2 | 2,634.0 | 356.5 | 7.39× faster |
| Output reuse: sum | 8 × 3, float64 | 1,925.0 | 260.0 | 7.40× faster |
| Arguments: interp period | 8 elements | 10,240.0 | 1,380.0 | 7.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,100.0 | 1,900.0 | 7.42× faster |
| zeros like | 1,024 elements | 1,425.2 | 192.0 | 7.42× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,310.0 | 580.0 | 7.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| random.uniform | 3 elements | 1,930.0 | 257.0 | 7.51× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 650.0 | 7.54× faster |
| Output reuse: prod | 8 × 3, float64 | 1,960.0 | 260.0 | 7.54× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,970.0 | 260.0 | 7.58× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,855.0 | 640.0 | 7.59× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,920.0 | 250.0 | 7.68× faster |
| ones | 3 elements | 902.9 | 117.0 | 7.72× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,420.0 | 7,220.0 | 7.81× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 304,870.0 | 38,655.0 | 7.89× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,320.0 | 420.0 | 7.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,760.0 | 600.0 | 7.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,245.0 | 7,580.0 | 7.95× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,405.0 | 930.0 | 7.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 10,600.0 | 1,300.0 | 8.15× faster |
| mean | 1,024 elements | 2,940.5 | 360.0 | 8.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,560.0 | 7,290.0 | 8.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,910.0 | 7,565.0 | 8.18× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,555.0 | 190.0 | 8.18× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,765.0 | 580.0 | 8.22× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,205.0 | 7,350.0 | 8.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.0 | 600.0 | 8.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,695.0 | 680.0 | 8.38× faster |
| outer | 3 elements | 2,173.5 | 258.5 | 8.41× faster |
| hstack | 3 elements | 1,581.5 | 187.8 | 8.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,615.0 | 6,950.0 | 8.43× faster |
| cumsum | 3 elements | 1,457.5 | 172.0 | 8.47× faster |
| linspace | 1,024 elements | 5,977.1 | 704.7 | 8.48× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,100.0 | 600.0 | 8.50× faster |
| clip | 3 elements | 2,014.5 | 237.0 | 8.50× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,575.0 | 6,985.0 | 8.53× faster |
| 3D vector dot product | pre-existing rows | 693.6 | 81.2 | 8.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,100.0 | 1,650.0 | 8.55× faster |
| diagflat | 32 elements | 4,751.5 | 555.0 | 8.56× faster |
| isneginf | 3 elements | 1,414.5 | 164.0 | 8.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D vector dot product | pre-existing rows | 698.4 | 80.4 | 8.69× faster |
| zeros like | 3 elements | 1,135.3 | 130.6 | 8.69× faster |
| dot | 3 elements | 709.9 | 81.4 | 8.72× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,660.0 | 190.0 | 8.74× faster |
| Output reuse: all | 8 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| unique: return index | 8 elements | 5,610.0 | 640.0 | 8.77× faster |
| interp.periodic | 3 elements | 11,117.0 | 1,248.0 | 8.91× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,770.0 | 645.0 | 8.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,195.0 | 6,820.0 | 8.97× faster |
| linspace: dtype=int64 | 8 samples | 6,325.0 | 700.0 | 9.04× faster |
| tile | 3 elements | 2,715.5 | 300.0 | 9.05× faster |
| tile | 1,024 elements | 3,325.5 | 366.0 | 9.09× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,730.0 | 190.0 | 9.11× faster |
| diagflat | 3 elements | 4,128.5 | 450.0 | 9.17× faster |
| Output reuse: any | 8 × 3, float64 | 2,210.0 | 240.0 | 9.21× faster |
| round | 3 elements | 1,182.1 | 127.8 | 9.25× faster |
| any | 3 elements | 2,047.0 | 220.0 | 9.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,800.0 | 9.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.0 | 1,800.0 | 9.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,800.0 | 9.39× faster |
| ptp | 3 elements | 2,144.5 | 227.0 | 9.45× faster |
| amin | 3 elements | 1,288.1 | 132.3 | 9.74× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,660.0 | 170.0 | 9.76× faster |
| Output reuse: all | 512 × 3, float64 | 9,380.0 | 960.0 | 9.77× faster |
| linspace: dtype=float64 | 8 samples | 5,700.0 | 580.0 | 9.83× faster |
| amax | 3 elements | 1,326.2 | 134.6 | 9.85× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,860.0 | 590.0 | 9.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,700.0 | 10.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,100.0 | 210.0 | 10.00× faster |
| cumprod | 3 elements | 1,510.1 | 148.7 | 10.16× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,395.0 | 530.0 | 10.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 400.0 | 10.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,175.0 | 210.0 | 10.36× faster |
| unique: axis=0, return counts | 512 × 2 | 228,535.0 | 21,715.0 | 10.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,935.0 | 1,980.0 | 10.57× faster |
| sum | 3 elements | 1,357.8 | 127.3 | 10.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,200.0 | 2,060.0 | 10.78× faster |
| linspace: dtype=bool | 8 samples | 6,145.0 | 570.0 | 10.78× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,220.0 | 390.0 | 10.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,240.0 | 390.0 | 10.87× faster |
| 3D vector squared length | pre-existing rows | 760.3 | 69.9 | 10.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,470.0 | 1,970.0 | 10.90× faster |
| isposinf | 3 elements | 1,892.0 | 173.0 | 10.94× faster |
| squared length | 3 elements | 768.6 | 70.1 | 10.96× faster |
| 2D vector squared length | pre-existing rows | 771.5 | 69.0 | 11.18× faster |
| mean | 3 elements | 2,380.5 | 209.5 | 11.36× faster |
| unique: axis=0, return index | 512 × 2 | 252,245.0 | 21,970.0 | 11.48× faster |
| nansum | 3 elements, finite/NaN | 3,884.0 | 328.0 | 11.84× faster |
| linspace: retstep=True | 8 samples | 5,125.0 | 430.0 | 11.92× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,630.0 | 220.0 | 11.95× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 269,980.0 | 22,050.0 | 12.24× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,865.0 | 1,455.0 | 12.28× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,330.0 | 270.0 | 12.33× faster |
| linspace: endpoint=False | 8 samples | 4,685.0 | 375.0 | 12.49× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,380.0 | 270.0 | 12.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,350.0 | 1,050.0 | 12.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 1,000.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,050.0 | 1,000.0 | 13.05× faster |
| unravel index | 1,024 elements | 15,451.5 | 1,132.0 | 13.65× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,830.0 | 4,440.0 | 13.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,015.0 | 4,300.0 | 13.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,430.0 | 4,315.0 | 14.00× faster |
| 3D vector distance | pre-existing rows | 1,929.3 | 137.3 | 14.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,100.0 | 1,000.0 | 14.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,100.0 | 1,000.0 | 14.10× faster |
| distance | 3 elements | 1,957.5 | 137.5 | 14.24× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,560.0 | 250.0 | 14.24× faster |
| linalg.norm | 3 elements | 1,316.0 | 91.7 | 14.35× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,465.0 | 4,190.0 | 14.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,050.0 | 900.0 | 14.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 1,000.0 | 14.50× faster |
| 2D vector distance | pre-existing rows | 1,942.6 | 133.6 | 14.54× faster |
| all | 3 elements | 2,011.8 | 138.1 | 14.57× faster |
| 3D vector squared distance | pre-existing rows | 1,251.4 | 85.9 | 14.57× faster |
| squared distance | 3 elements | 1,253.8 | 85.7 | 14.63× faster |
| 3D vector length (norm) | pre-existing rows | 1,337.2 | 90.7 | 14.74× faster |
| 2D vector squared distance | pre-existing rows | 1,249.6 | 82.9 | 15.07× faster |
| 2D vector length (norm) | pre-existing rows | 1,341.7 | 88.9 | 15.09× faster |
| argwhere | 3 elements | 2,262.5 | 147.6 | 15.33× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,965.0 | 190.0 | 15.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 1,000.0 | 15.80× faster |
| roll | 1,024 elements | 7,807.5 | 494.0 | 15.80× faster |
| determinant | 3 × 3 | 2,811.1 | 175.3 | 16.04× faster |
| linalg.det | 3 × 3 | 2,834.5 | 175.6 | 16.14× faster |
| Output reuse: mean | 8 × 3, float64 | 4,220.0 | 260.0 | 16.23× faster |
| random.randint | 3 elements | 4,824.0 | 295.5 | 16.32× faster |
| any | 1,024 elements | 3,515.0 | 215.0 | 16.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,825.0 | 3,465.0 | 16.40× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,130.0 | 975.0 | 16.54× faster |
| Output reuse: any | 512 × 3, float64 | 8,965.0 | 540.0 | 16.60× faster |
| normalize | 3 elements | 2,153.9 | 126.7 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 750.0 | 17.07× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,590.0 | 210.0 | 17.10× faster |
| nanmax | 3 elements, finite/NaN | 2,840.5 | 163.5 | 17.37× faster |
| 3D vector normalization | pre-existing rows | 2,207.8 | 124.0 | 17.80× faster |
| roll | 3 elements | 6,551.0 | 367.5 | 17.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 700.0 | 18.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,600.0 | 700.0 | 18.00× faster |
| nanmin | 3 elements, finite/NaN | 2,877.5 | 158.0 | 18.21× faster |
| Output reuse: std | 8 × 3, float64 | 10,920.0 | 590.0 | 18.51× faster |
| 2D vector normalization | pre-existing rows | 2,217.8 | 119.7 | 18.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,100.0 | 700.0 | 18.71× faster |
| Output reuse: var | 8 × 3, float64 | 10,680.0 | 570.0 | 18.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,350.0 | 700.0 | 19.07× faster |
| unique: return counts | 8 elements | 10,200.0 | 530.0 | 19.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,435.0 | 230.0 | 19.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,600.0 | 700.0 | 19.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,645.0 | 2,850.0 | 19.52× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,650.0 | 800.0 | 19.56× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,850.0 | 700.0 | 19.79× faster |
| linspace | 3 elements | 4,787.3 | 240.5 | 19.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,250.0 | 700.0 | 20.36× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,340.0 | 2,755.0 | 20.45× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,650.0 | 800.0 | 20.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,700.0 | 700.0 | 21.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 52,700.0 | 2,480.0 | 21.25× faster |
| Arguments: unique equal nan | 8 elements | 9,450.0 | 440.0 | 21.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,925.0 | 880.0 | 21.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,000.0 | 500.0 | 22.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,910.0 | 265.0 | 22.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,525.0 | 460.0 | 22.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,450.0 | 500.0 | 22.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,750.0 | 600.0 | 22.92× faster |
| Array protocol: contains | 3 int64 elements | 1,627.8 | 67.9 | 23.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 500.0 | 24.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 500.0 | 24.00× faster |
| Arguments: var correction | 8 × 3, float64 | 10,550.0 | 430.0 | 24.53× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,000.0 | 440.0 | 25.00× faster |
| Arguments: unique options | 8 elements | 18,890.0 | 755.0 | 25.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,420.0 | 410.0 | 25.41× faster |
| Arguments: std correction | 8 × 3, float64 | 10,970.0 | 410.0 | 26.76× faster |
| unique | 3 elements | 7,500.0 | 274.5 | 27.32× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,005.0 | 400.0 | 27.51× faster |
| std | 3 elements | 10,182.0 | 292.5 | 34.81× faster |
| isclose | 3 elements | 15,125.0 | 430.5 | 35.13× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,325.0 | 945.0 | 43.73× faster |
| unique: axis=0, return index | 8 × 2 | 33,570.0 | 650.0 | 51.65× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,760.0 | 900.0 | 57.51× faster |
| unique: axis=0, return counts | 8 × 2 | 40,420.0 | 650.0 | 62.18× faster |
| allclose | 3 elements | 16,939.5 | 267.0 | 63.44× faster |
| cross | 3 elements | 16,835.5 | 134.7 | 124.99× faster |
| 3D vector cross product | pre-existing rows | 16,741.0 | 129.5 | 129.27× faster |
| Array protocol: repr | 3 int64 elements | 20,962.5 | 104.9 | 199.83× faster |
| coplanar | 4 points | 22,736.5 | 72.5 | 313.61× faster |
| coplanar | 1,024 points | 1,526,620.5 | 1,931.5 | 790.38× faster |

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
