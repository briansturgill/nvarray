# nvarray full benchmark (amd64, windows)

**2026-12-15 17:06 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1956/1997**
Median nvarray vs NumPy: **2.55× faster** · Average nvarray vs NumPy: **4.55× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 2,300.0 | 2,950.0 | 1.28× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,290.0 | 1,640.0 | 1.27× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 140.0 | 170.0 | 1.21× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 22,168.0 | 26,218.5 | 1.18× slower |
| isfinite **NumPy wins** | 1,024 elements | 792.5 | 905.5 | 1.14× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 150.0 | 170.0 | 1.13× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,810.0 | 21,245.0 | 1.13× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,140.0 | 6,850.0 | 1.12× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,290.0 | 8,050.0 | 1.10× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 900.0 | 990.0 | 1.10× slower |
| true divide **NumPy wins** | 1,024 elements | 1,076.1 | 1,182.2 | 1.10× slower |
| divide **NumPy wins** | 1,024 elements | 985.4 | 1,077.7 | 1.09× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 3,800.0 | 1.09× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,000.0 | 14,100.0 | 1.08× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,930.0 | 3,145.0 | 1.07× slower |
| less equal **NumPy wins** | 1,024 elements | 694.1 | 741.2 | 1.07× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 160.0 | 170.0 | 1.06× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 170.0 | 180.0 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 22,395.0 | 23,525.0 | 1.05× slower |
| less **NumPy wins** | 1,024 elements | 704.8 | 737.8 | 1.05× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,500.0 | 3,650.0 | 1.04× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,700.0 | 14,200.0 | 1.04× slower |
| Arguments: astype copy **NumPy wins** | 8 × 3, float64 | 155.0 | 160.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,090.0 | 8,350.0 | 1.03× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 710.0 | 730.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 96.0 | 98.5 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,050.0 | 9,270.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 54.8 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 26,620.0 | 27,220.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 96.5 | 98.5 | 1.02× slower |
| vecdot **NumPy wins** | 1,024 elements | 898.5 | 915.5 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,500.0 | 8,600.0 | 1.01× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,800.0 | 8,900.0 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 82,130.0 | 82,890.0 | 1.01× slower |
| arcsinh **NumPy wins** | 1,024 elements | 19,747.5 | 19,905.0 | 1.01× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 11,930.0 | 12,020.0 | 1.01× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,981.5 | 7,019.5 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 100.0 | 100.5 | 1.00× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 75,630.0 | 75,675.0 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 4,400.0 | same speed |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 4,500.0 | same speed |
| equal | 1,024 elements | 696.1 | 694.0 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,700.0 | 19,600.0 | 1.01× faster |
| asarray | 1,024 elements | 100.0 | 99.0 | 1.01× faster |
| divmod | 1,024 elements | 14,085.0 | 13,940.0 | 1.01× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,350.0 | 4,300.0 | 1.01× faster |
| Output reuse: cos | 512 × 3, float64 | 4,575.0 | 4,520.0 | 1.01× faster |
| log1p | 1,024 elements | 7,264.5 | 7,166.5 | 1.01× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,940.0 | 8,810.0 | 1.01× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,010.0 | 12,810.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,440.0 | 9,285.0 | 1.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,899.0 | 24,444.5 | 1.02× faster |
| log10 | 1,024 elements | 5,721.0 | 5,595.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 101.5 | 99.1 | 1.02× faster |
| Output reuse: sin | 512 × 3, float64 | 4,645.0 | 4,535.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 26,815.0 | 26,130.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 18,500.0 | 1.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 3,600.0 | 1.03× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 3,300.0 | 1.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,100.0 | 8,800.0 | 1.03× faster |
| sin out | 512 elements | 3,390.0 | 3,250.0 | 1.04× faster |
| not equal | 1,024 elements | 691.8 | 662.8 | 1.04× faster |
| pow | 1,024 elements | 17,446.0 | 16,713.0 | 1.04× faster |
| greater | 1,024 elements | 697.8 | 667.5 | 1.05× faster |
| sinh | 1,024 elements | 9,024.5 | 8,632.0 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 339.1 | 324.3 | 1.05× faster |
| power | 1,024 elements | 17,514.0 | 16,748.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,380.0 | 18,510.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,600.0 | 10,100.0 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,305.0 | 9,815.0 | 1.05× faster |
| arcsin | 1,024 elements | 6,963.0 | 6,622.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 9,300.0 | 1.05× faster |
| Output reuse: log | 512 × 3, float64 | 7,620.0 | 7,220.0 | 1.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 3,600.0 | 1.06× faster |
| tan | 1,024 elements | 6,127.1 | 5,802.0 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 3,400.0 | 1.06× faster |
| expm1 | 1,024 elements | 6,471.5 | 6,105.5 | 1.06× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 87,760.0 | 82,690.0 | 1.06× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 160.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,961.5 | 83,249.0 | 1.07× faster |
| bincount | 1,024 elements | 1,502.0 | 1,404.0 | 1.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,010.0 | 7,460.0 | 1.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 88,730.0 | 82,615.0 | 1.07× faster |
| log2 | 1,024 elements | 8,963.0 | 8,342.5 | 1.07× faster |
| exp | 1,024 elements | 5,656.5 | 5,261.0 | 1.08× faster |
| arctan2 | 1,024 elements | 13,565.0 | 12,585.0 | 1.08× faster |
| log | 1,024 elements | 5,621.0 | 5,205.5 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,200.0 | 8,500.0 | 1.08× faster |
| greater equal | 1,024 elements | 706.0 | 647.6 | 1.09× faster |
| integer divmod | 1,024 elements, int64 | 9,060.5 | 8,289.9 | 1.09× faster |
| hypot | 1,024 elements | 5,183.2 | 4,741.3 | 1.09× faster |
| arctan | 1,024 elements | 5,922.0 | 5,408.5 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,200.0 | 10,200.0 | 1.10× faster |
| operator.divmod | 1,024 elements | 9,411.7 | 8,550.4 | 1.10× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,700.0 | 1.11× faster |
| cos | 1,024 elements | 4,235.8 | 3,794.6 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 660.0 | 590.0 | 1.12× faster |
| Array method: tolist | 3 elements | 139.9 | 124.5 | 1.12× faster |
| Output reuse: not equal | 512 × 3, float64 | 900.0 | 800.0 | 1.12× faster |
| Output reuse: greater equal | 512 × 3, float64 | 855.0 | 760.0 | 1.12× faster |
| arccos | 1,024 elements | 6,813.6 | 6,056.5 | 1.13× faster |
| integer not equal | 1,024 elements, int64 | 785.2 | 692.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,523.0 | 66,600.0 | 1.13× faster |
| integer equal | 1,024 elements, int64 | 732.7 | 645.5 | 1.14× faster |
| logical not | 1,024 elements | 1,295.3 | 1,140.9 | 1.14× faster |
| interp | 1,024 elements | 7,681.0 | 6,759.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 17,517.0 | 15,395.0 | 1.14× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,445.0 | 6,530.0 | 1.14× faster |
| Array protocol: len | 3 int64 elements | 61.8 | 54.2 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 273.8 | 237.7 | 1.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 1,300.0 | 1.15× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 840.0 | 1.15× faster |
| integer less equal | 1,024 elements, int64 | 766.7 | 658.5 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,290.0 | 5,365.0 | 1.17× faster |
| integer less | 1,024 elements, int64 | 756.7 | 644.7 | 1.17× faster |
| integer greater | 1,024 elements, int64 | 760.3 | 647.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 3,400.0 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 14,350.0 | 1.18× faster |
| Output reuse: sign | 512 × 3, float64 | 1,510.0 | 1,275.0 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 3,500.0 | 1.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 4,200.0 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 199.5 | 167.5 | 1.19× faster |
| integer greater equal | 1,024 elements, int64 | 772.7 | 646.3 | 1.20× faster |
| sin | 1,024 elements | 4,187.7 | 3,496.0 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,370.0 | 59,338.5 | 1.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 4,400.0 | 1.20× faster |
| Output reuse: signbit | 512 × 3, float64 | 640.0 | 530.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,550.0 | 1,280.0 | 1.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 4,200.0 | 1.21× faster |
| Array method: transpose | 3 elements | 244.5 | 201.0 | 1.22× faster |
| integer floor divide | 1,024 elements, int64 | 9,004.0 | 7,393.8 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 4,500.0 | 1.22× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,135.0 | 19,735.0 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 1,160.0 | 1.22× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,816.0 | 46,356.0 | 1.23× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,505.0 | 11,010.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,600.0 | 7,000.0 | 1.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,100.0 | 17,100.0 | 1.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 8,900.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,200.0 | 4,200.0 | 1.24× faster |
| logical and | 1,024 elements | 1,677.6 | 1,344.6 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,500.0 | 10,805.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| random.uniform | 1,024 elements | 9,271.0 | 7,411.0 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,900.0 | 16,700.0 | 1.25× faster |
| Array method: transpose | 1,024 elements | 246.0 | 196.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,300.0 | 16,950.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,000.0 | 17,500.0 | 1.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 3,500.0 | 1.26× faster |
| operator.floordiv | 1,024 elements | 8,694.0 | 6,912.9 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,950.0 | 7,100.0 | 1.26× faster |
| Output reuse: trunc | 512 × 3, float64 | 820.0 | 650.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,300.0 | 4,200.0 | 1.26× faster |
| integer operator.not equal | 1,024 elements, int64 | 809.1 | 641.1 | 1.26× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,175.0 | 3,305.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,400.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 3,200.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 4,100.0 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,505.9 | 2,763.5 | 1.27× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,800.0 | 13,200.0 | 1.27× faster |
| fmin | 1,024 elements | 864.0 | 677.0 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,228.4 | 2,513.7 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,000.0 | 7,000.0 | 1.29× faster |
| integer operator.less | 1,024 elements, int64 | 830.1 | 645.2 | 1.29× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 940.0 | 730.0 | 1.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,520.0 | 5,060.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,600.0 | 16,750.0 | 1.29× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 310.0 | 1.29× faster |
| floor divide | 1,024 elements | 15,016.5 | 11,614.5 | 1.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,400.0 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 950.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,400.0 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,800.0 | 16,800.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,500.0 | 7,300.0 | 1.30× faster |
| integer operator.equal | 1,024 elements, int64 | 818.3 | 627.1 | 1.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 3,900.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,550.0 | 7,300.0 | 1.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 13,600.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 4,500.0 | 1.31× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,885.0 | 4,480.0 | 1.31× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 2,650.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,750.0 | 17,200.0 | 1.32× faster |
| isinf | 1,024 elements | 794.5 | 600.5 | 1.32× faster |
| integer operator.greater equal | 1,024 elements, int64 | 850.1 | 640.9 | 1.33× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,035.0 | 780.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,350.0 | 16,800.0 | 1.33× faster |
| Output reuse: log10 | 8 × 3, float64 | 615.0 | 460.0 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 183.0 | 136.5 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,950.0 | 2,200.0 | 1.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,500.0 | 4,100.0 | 1.34× faster |
| maximum | 1,024 elements | 773.3 | 576.4 | 1.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,750.0 | 1.35× faster |
| Output reuse: ceil | 512 × 3, float64 | 810.0 | 600.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,600.0 | 7,100.0 | 1.35× faster |
| integer operator.greater | 1,024 elements, int64 | 866.0 | 639.4 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,900.0 | 7,300.0 | 1.36× faster |
| fmax | 1,024 elements | 863.0 | 635.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 3,600.0 | 1.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 915.8 | 672.0 | 1.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,060.0 | 4,440.0 | 1.36× faster |
| minimum | 1,024 elements | 797.1 | 583.9 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,150.0 | 6,700.0 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,600.0 | 1,900.0 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,275.0 | 930.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,500.0 | 1.37× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,200.0 | 12,500.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,450.0 | 2,500.0 | 1.38× faster |
| concatenate | 3 elements | 830.5 | 598.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 18,550.0 | 13,300.0 | 1.39× faster |
| Output reuse: rint | 512 × 3, float64 | 810.0 | 580.0 | 1.40× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,735.0 | 18,380.0 | 1.40× faster |
| Output reuse: exp | 8 × 3, float64 | 590.0 | 420.0 | 1.40× faster |
| fmin.different | 1,024 elements | 864.0 | 615.0 | 1.40× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 590.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 3,400.0 | 1.41× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 11,900.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,950.0 | 3,500.0 | 1.41× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,690.0 | 1,900.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,000.0 | 12,700.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,150.0 | 12,050.0 | 1.42× faster |
| float64 | scalar 1,024 | 129.0 | 90.5 | 1.43× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 350.0 | 1.43× faster |
| integer negative | 1,024 elements, int64 | 666.2 | 466.2 | 1.43× faster |
| Array method: reshape | 1,024 elements | 220.3 | 153.8 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,100.0 | 12,600.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 3,200.0 | 1.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,610.0 | 1,120.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 4,500.0 | 1.44× faster |
| float64 | scalar 3 | 130.0 | 90.0 | 1.44× faster |
| Output reuse: sinh | 8 × 3, float64 | 680.0 | 470.0 | 1.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 2,900.0 | 1.45× faster |
| copysign | 1,024 elements | 2,824.5 | 1,949.0 | 1.45× faster |
| count nonzero | 1,024 elements | 1,029.5 | 709.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 3,300.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,360.0 | 930.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 3,000.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 3,000.0 | 1.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 12,200.0 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 690.0 | 470.0 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,180.0 | 2,165.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,500.0 | 11,900.0 | 1.47× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,840.0 | 1,250.0 | 1.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 12,900.0 | 1.47× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,410.0 | 2,990.0 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 4,400.0 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 5,050.0 | 3,400.0 | 1.49× faster |
| Output reuse: arcsin | 8 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,400.0 | 940.0 | 1.49× faster |
| Arguments: fromiter count | 512 Python integers | 8,895.0 | 5,965.0 | 1.49× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 4,300.0 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,500.0 | 13,000.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,650.0 | 1,100.0 | 1.50× faster |
| Output reuse: isfinite | 512 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.0 | 13,500.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 4,250.0 | 1.51× faster |
| power | 3 elements | 470.5 | 312.2 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,550.0 | 3,000.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,550.0 | 3,000.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,700.0 | 1,120.0 | 1.52× faster |
| integer operator.negative | 1,024 elements, int64 | 684.6 | 450.9 | 1.52× faster |
| pow | 3 elements | 477.2 | 313.5 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 625.0 | 410.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 3,800.0 | 1.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,740.0 | 1,140.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.0 | 13,400.0 | 1.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,900.0 | 13,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| right shift | 1,024 elements | 1,874.8 | 1,222.3 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 4,300.0 | 1.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,045.0 | 18,910.0 | 1.54× faster |
| trunc | 1,024 elements | 706.5 | 459.5 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 19,550.0 | 12,700.0 | 1.54× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,250.0 | 1,460.0 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,500.0 | 1.54× faster |
| integer minimum | 1,024 elements, int64 | 787.3 | 509.6 | 1.54× faster |
| random.seed | seed value | 1,530.5 | 990.5 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 18,700.0 | 12,100.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 4,300.0 | 1.55× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,600.0 | 1,680.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,750.0 | 14,050.0 | 1.55× faster |
| sqrt out | 512 elements | 930.0 | 600.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,650.0 | 3,000.0 | 1.55× faster |
| isnan | 1,024 elements | 763.5 | 491.5 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 3,600.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 545.0 | 350.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 3,700.0 | 1.57× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,600.0 | 14,400.0 | 1.57× faster |
| integer maximum | 1,024 elements, int64 | 795.1 | 506.1 | 1.57× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 935.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 3,550.0 | 1.58× faster |
| around.decimals | 1,024 elements | 3,854.5 | 2,441.0 | 1.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,800.0 | 15,050.0 | 1.58× faster |
| ceil | 1,024 elements | 744.4 | 470.1 | 1.58× faster |
| random.randint | 1,024 elements | 12,624.0 | 7,961.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.0 | 3,300.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,200.0 | 1.59× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| signbit | 1,024 elements | 766.0 | 480.5 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,700.0 | 1.59× faster |
| fromiter | 1,024 elements | 17,605.0 | 11,039.5 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 4,200.0 | 1.60× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,790.0 | 4,250.0 | 1.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,300.0 | 12,700.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| round.decimals | 1,024 elements | 3,929.0 | 2,455.5 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,850.0 | 3,650.0 | 1.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,400.0 | 15,200.0 | 1.61× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,300.0 | 1.61× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,075.5 | 2,530.2 | 1.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,450.0 | 4,000.0 | 1.61× faster |
| Array method: reshape | 3 elements | 220.6 | 136.6 | 1.61× faster |
| logical xor | 1,024 elements | 2,169.4 | 1,343.2 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 630.0 | 390.0 | 1.62× faster |
| floor | 1,024 elements | 734.7 | 454.1 | 1.62× faster |
| atleast 1d | 3 elements | 316.5 | 195.5 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 3,700.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 151.9 | 93.6 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,100.0 | 13,600.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,855.0 | 2,370.0 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 620.0 | 380.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 3,000.0 | 1.63× faster |
| frombuffer.writable | 1,024 elements | 250.0 | 153.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,600.0 | 13,200.0 | 1.64× faster |
| Array method: ravel | 3 elements | 152.2 | 92.9 | 1.64× faster |
| Array method: prod | 1,024 elements | 1,837.5 | 1,121.5 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 2,500.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 500.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,800.0 | 13,250.0 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,580.0 | 960.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,850.0 | 15,700.0 | 1.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,700.0 | 15,600.0 | 1.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 740.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,050.0 | 15,100.0 | 1.66× faster |
| rint | 1,024 elements | 799.0 | 481.5 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,750.0 | 14,900.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,100.0 | 13,300.0 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,800.0 | 15,500.0 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,900.0 | 15,550.0 | 1.67× faster |
| add | 3 elements | 413.8 | 248.4 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,500.0 | 11,100.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 3,900.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,100.0 | 1.67× faster |
| multiply | 3 elements | 415.0 | 248.9 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,200.0 | 13,300.0 | 1.67× faster |
| frombuffer.writable | 3 elements | 253.0 | 151.5 | 1.67× faster |
| var | 1,024 elements | 10,842.5 | 6,489.5 | 1.67× faster |
| nvarray | 3 elements | 201.8 | 120.7 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,600.0 | 12,300.0 | 1.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 15,700.0 | 1.68× faster |
| Output reuse: round | 512 × 3, float64 | 1,795.0 | 1,070.0 | 1.68× faster |
| flip | 1,024 elements | 448.5 | 267.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,150.0 | 11,400.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,750.0 | 12,900.0 | 1.69× faster |
| remainder | 3 elements | 458.1 | 271.6 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| sqrt | 1,024 elements | 1,269.1 | 751.3 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,750.0 | 3,400.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 3,100.0 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 830.0 | 490.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| arange | 1,024 elements | 890.0 | 524.6 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| subtract | 3 elements | 422.2 | 248.5 | 1.70× faster |
| mod | 3 elements | 461.4 | 271.5 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,700.0 | 11,000.0 | 1.70× faster |
| iterable | 1,024 elements | 143.0 | 84.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,300.0 | 3,700.0 | 1.70× faster |
| Output reuse: arccos | 8 × 3, float64 | 630.0 | 370.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,800.0 | 3,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,200.0 | 4,200.0 | 1.71× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 1,400.0 | 1.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,400.0 | 15,950.0 | 1.72× faster |
| bitwise or | 1,024 elements | 1,125.6 | 655.0 | 1.72× faster |
| operator.right shift | 1,024 elements | 2,136.5 | 1,242.4 | 1.72× faster |
| unique | 1,024 elements | 13,214.5 | 7,682.2 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,900.0 | 1.72× faster |
| iterable | 3 elements | 144.0 | 83.5 | 1.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 2,000.0 | 1.72× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 23,500.0 | 13,600.0 | 1.73× faster |
| flip | 3 elements | 459.5 | 265.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 3,350.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 485.0 | 280.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,800.0 | 4,500.0 | 1.73× faster |
| logical or | 1,024 elements | 1,678.4 | 966.4 | 1.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| subtract | 1,024 elements | 757.3 | 435.6 | 1.74× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,100.0 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,477.7 | 848.3 | 1.74× faster |
| zeros | 1,024 elements | 314.2 | 180.3 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 1,260.0 | 720.0 | 1.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,635.0 | 7,780.0 | 1.75× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,000.0 | 15,400.0 | 1.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 720.0 | 410.0 | 1.76× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 720.0 | 410.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,595.6 | 4,324.1 | 1.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,870.0 | 15,290.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,800.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,350.0 | 5,300.0 | 1.76× faster |
| frombuffer | 1,024 elements | 263.5 | 149.0 | 1.77× faster |
| trunc | 3 elements | 377.0 | 213.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.0 | 4,400.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,450.0 | 4,200.0 | 1.77× faster |
| zeros | 3 elements | 185.2 | 104.4 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 3,161.3 | 1,781.3 | 1.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 2,950.0 | 1.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 14,040.0 | 7,885.0 | 1.78× faster |
| where(condition): 1d | 8 elements | 410.0 | 230.0 | 1.78× faster |
| multiply | 1,024 elements | 768.6 | 430.5 | 1.79× faster |
| empty | 3 elements | 184.1 | 103.1 | 1.79× faster |
| Output reuse: degrees | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: tan | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 2,950.0 | 1,650.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 950.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,900.0 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,590.0 | 14,825.0 | 1.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,660.0 | 925.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 7,000.0 | 3,900.0 | 1.79× faster |
| diagonal | 1 × 3 | 716.0 | 398.5 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,560.0 | 16,440.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| add | 1,024 elements | 774.6 | 430.2 | 1.80× faster |
| frombuffer | 3 elements | 271.0 | 150.5 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,270.0 | 705.0 | 1.80× faster |
| integer abs | 1,024 elements, int64 | 987.5 | 547.5 | 1.80× faster |
| absolute | 1,024 elements | 700.7 | 387.9 | 1.81× faster |
| diagonal | 32 × 32 | 705.5 | 390.5 | 1.81× faster |
| true divide | 3 elements | 404.2 | 223.6 | 1.81× faster |
| copysign | 3 elements | 429.5 | 237.5 | 1.81× faster |
| floor divide | 3 elements | 473.2 | 261.3 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 3,656.8 | 2,019.1 | 1.81× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,992.4 | 1,650.7 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,460.0 | 805.0 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| squeeze | 1 × 3 | 363.0 | 199.0 | 1.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,440.0 | 15,015.0 | 1.83× faster |
| abs | 1,024 elements | 707.6 | 386.7 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,900.0 | 5,400.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,650.0 | 900.0 | 1.83× faster |
| fmin | 3 elements | 458.0 | 249.5 | 1.84× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,455.0 | 790.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,000.0 | 3,800.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 3,200.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,200.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,300.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 5,300.0 | 1.85× faster |
| Output reuse: logical not | 8 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 410.0 | 1.85× faster |
| sign | 1,024 elements | 1,541.4 | 830.4 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 2,100.0 | 1.86× faster |
| divide | 3 elements | 402.5 | 216.5 | 1.86× faster |
| Array method: min | 1,024 elements | 953.8 | 512.8 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,200.0 | 1.86× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 370.0 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,000.0 | 1.87× faster |
| integer absolute | 1,024 elements, int64 | 1,093.0 | 585.4 | 1.87× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,199.7 | 642.4 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,300.0 | 1.87× faster |
| square | 3 elements | 467.5 | 249.5 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| var | 3 elements | 9,102.0 | 4,853.5 | 1.88× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,100.0 | 16,050.0 | 1.88× faster |
| interp.periodic | 1,024 elements | 50,308.5 | 26,822.5 | 1.88× faster |
| fabs | 3 elements | 447.5 | 238.0 | 1.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 490.0 | 260.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 7,100.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,600.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,530.0 | 810.0 | 1.89× faster |
| empty like | 3 elements | 346.5 | 183.0 | 1.89× faster |
| Array method: max | 1,024 elements | 952.9 | 503.1 | 1.89× faster |
| fromiter | 3 elements | 608.0 | 320.5 | 1.90× faster |
| fmax | 3 elements | 457.5 | 241.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| size | 3 elements | 238.0 | 125.0 | 1.90× faster |
| negative | 1,024 elements | 859.8 | 451.5 | 1.90× faster |
| ndim | 1,024 elements | 200.0 | 105.0 | 1.90× faster |
| mod | 1,024 elements | 14,581.5 | 7,653.7 | 1.91× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,565.0 | 2,920.0 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,200.0 | 1.91× faster |
| size | 1,024 elements | 236.5 | 124.0 | 1.91× faster |
| remainder | 1,024 elements | 14,598.0 | 7,648.9 | 1.91× faster |
| normalize | 1,024 elements | 3,376.6 | 1,769.1 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: cos | 8 × 3, float64 | 555.0 | 290.0 | 1.91× faster |
| integer power | 1,024 elements, int64 | 2,113.2 | 1,101.6 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,700.0 | 1.92× faster |
| ndim | 3 elements | 205.5 | 107.0 | 1.92× faster |
| arcsinh | 3 elements | 475.0 | 246.5 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,117.8 | 1,098.6 | 1.93× faster |
| Output reuse: sin | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,600.0 | 1.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,800.0 | 1.94× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,053.6 | 541.3 | 1.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,100.0 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 474.8 | 242.3 | 1.96× faster |
| sin out | 8 elements | 510.0 | 260.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 550.0 | 280.0 | 1.96× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,635.0 | 1,340.0 | 1.97× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,835.0 | 11,610.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,200.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,200.0 | 1.97× faster |
| Output reuse: invert | 512 × 3, int64 | 1,320.0 | 670.0 | 1.97× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 670.0 | 340.0 | 1.97× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,470.0 | 745.0 | 1.97× faster |
| integer mod | 1,024 elements, int64 | 7,771.3 | 3,919.4 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 473.3 | 238.7 | 1.98× faster |
| bitwise and | 1,024 elements | 1,060.3 | 534.4 | 1.98× faster |
| isscalar | 1,024 elements | 614.5 | 309.5 | 1.99× faster |
| isscalar | 3 elements | 627.5 | 315.0 | 1.99× faster |
| nvarray | 1,024 elements | 376.9 | 189.1 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 950.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 600.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,050.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 500.0 | 250.0 | 2.00× faster |
| matmul | 1,024 elements | 1,007.0 | 503.2 | 2.00× faster |
| integer remainder | 1,024 elements, int64 | 7,795.7 | 3,877.1 | 2.01× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,850.0 | 3,400.0 | 2.01× faster |
| Output reuse: power | 8 × 3, float64 | 1,250.0 | 620.0 | 2.02× faster |
| left shift | 1,024 elements | 1,570.8 | 776.6 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,800.0 | 3,850.0 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,900.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,700.0 | 2.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 29,000.0 | 14,300.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,500.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 3,200.0 | 2.03× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,200.0 | 1,575.0 | 2.03× faster |
| atleast 2d | 3 elements | 583.5 | 287.0 | 2.03× faster |
| atleast 2d | 1,024 elements | 582.5 | 286.5 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,800.0 | 2,850.0 | 2.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 9,089.2 | 4,464.9 | 2.04× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,315.0 | 2,610.0 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,300.0 | 2,600.0 | 2.04× faster |
| arcsin | 3 elements | 440.5 | 216.0 | 2.04× faster |
| 3D vector addition | pre-existing rows | 475.2 | 232.8 | 2.04× faster |
| bitwise xor | 1,024 elements | 1,090.4 | 534.1 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 710.0 | 2.04× faster |
| Output reuse: stack | 512 × 3, float64 | 8,260.0 | 4,040.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,000.0 | 8,800.0 | 2.05× faster |
| Array method: copy | 3 elements | 280.6 | 137.1 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 2,183.4 | 1,064.3 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| rad2deg | 3 elements | 406.9 | 198.2 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 900.0 | 2.06× faster |
| Output reuse: add | 512 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| degrees | 3 elements | 379.1 | 183.9 | 2.06× faster |
| Arguments: bincount weights | 8 elements | 660.0 | 320.0 | 2.06× faster |
| sinh | 3 elements | 447.0 | 216.5 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,900.0 | 2,850.0 | 2.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,450.0 | 700.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,800.0 | 2.07× faster |
| integer true divide | 1,024 elements, int64 | 3,469.0 | 1,672.9 | 2.07× faster |
| logical xor | 3 elements | 456.2 | 219.8 | 2.08× faster |
| Arguments: searchsorted right | 512 elements | 1,070.0 | 515.0 | 2.08× faster |
| 2D vector addition | pre-existing rows | 473.0 | 227.6 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,300.0 | 8,800.0 | 2.08× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,040.0 | 500.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,500.0 | 8,400.0 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 479.4 | 230.1 | 2.08× faster |
| arctan | 3 elements | 436.5 | 209.5 | 2.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 29,800.0 | 14,300.0 | 2.08× faster |
| Output reuse: square | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Output reuse: left shift | 8 × 3, int64 | 710.0 | 340.0 | 2.09× faster |
| Output reuse: right shift | 8 × 3, int64 | 710.0 | 340.0 | 2.09× faster |
| sqrt out | 8 elements | 460.0 | 220.0 | 2.09× faster |
| fmin.different | 3 elements | 432.0 | 206.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,150.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,000.0 | 2.10× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 500.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,200.0 | 3,900.0 | 2.10× faster |
| array equal | 1,024 elements | 2,284.0 | 1,086.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,900.0 | 2.10× faster |
| deg2rad | 3 elements | 379.4 | 180.3 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 3,800.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 190.0 | 2.11× faster |
| array | 3 elements | 420.7 | 199.7 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| expm1 | 3 elements | 409.0 | 193.5 | 2.11× faster |
| logical or | 3 elements | 497.3 | 235.0 | 2.12× faster |
| log1p | 3 elements | 396.0 | 187.0 | 2.12× faster |
| exp | 3 elements | 413.0 | 195.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,800.0 | 8,400.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| bitwise invert | 1,024 elements | 1,010.1 | 475.6 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,170.0 | 550.0 | 2.13× faster |
| Array method: flatten | 3 elements | 289.8 | 136.2 | 2.13× faster |
| integer not equal | 3 elements, int64 | 416.7 | 195.7 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,450.0 | 10,500.0 | 2.14× faster |
| log10 | 3 elements | 404.5 | 189.0 | 2.14× faster |
| bitwise not | 1,024 elements | 1,013.9 | 473.7 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,480.0 | 690.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,050.0 | 2.15× faster |
| invert | 1,024 elements | 1,089.0 | 507.0 | 2.15× faster |
| bincount | 3 elements | 412.5 | 192.0 | 2.15× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,665.0 | 1,240.0 | 2.15× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,440.0 | 670.0 | 2.15× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,440.0 | 670.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 3,300.0 | 2.15× faster |
| log | 3 elements | 399.5 | 185.5 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 473.1 | 219.5 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| rint | 3 elements | 432.5 | 200.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| in-place power | 1,024 elements | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: concatenate | 8 × 3, float64 | 900.0 | 415.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,250.0 | 3,800.0 | 2.17× faster |
| 2D vector subtraction | pre-existing rows | 497.9 | 229.3 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,750.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,900.0 | 2.17× faster |
| operator.left shift | 1,024 elements | 1,771.2 | 814.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 550.0 | 2.18× faster |
| Output reuse: floor | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| Output reuse: ceil | 8 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 1,214.5 | 555.9 | 2.18× faster |
| integer operator.invert | 1,024 elements, int64 | 1,029.3 | 471.1 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,700.0 | 11,750.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 800.0 | 2.19× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,095.0 | 500.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,750.0 | 11,300.0 | 2.19× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,050.0 | 2.19× faster |
| prod | 1,024 elements | 2,724.0 | 1,243.5 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,250.0 | 2,850.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,600.0 | 3,000.0 | 2.20× faster |
| in-place mod | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| square | 1,024 elements | 868.0 | 394.0 | 2.20× faster |
| argmax | 1,024 elements | 1,234.5 | 559.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,300.0 | 11,450.0 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 6,547.7 | 2,962.2 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,350.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,900.0 | 11,700.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,850.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,950.0 | 11,700.0 | 2.22× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,110.0 | 500.0 | 2.22× faster |
| dot | 1,024 elements | 791.1 | 356.3 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,100.0 | 11,300.0 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,000.0 | 2,250.0 | 2.22× faster |
| right shift | 3 elements | 415.3 | 186.6 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| Output reuse: negative | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,450.0 | 650.0 | 2.23× faster |
| radians | 3 elements | 390.9 | 175.2 | 2.23× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,430.0 | 640.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,300.0 | 11,300.0 | 2.24× faster |
| Array method: astype | 1,024 elements | 1,024.7 | 455.6 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,050.0 | 1,800.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 412.6 | 183.2 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,500.0 | 11,300.0 | 2.26× faster |
| integer power | 3 elements, int64 | 402.9 | 178.1 | 2.26× faster |
| integer less equal | 3 elements, int64 | 413.8 | 182.9 | 2.26× faster |
| integer greater | 3 elements, int64 | 413.3 | 182.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| integer equal | 3 elements, int64 | 412.2 | 181.8 | 2.27× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,790.0 | 2,550.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.0 | 2,000.0 | 2.27× faster |
| array split | 1,024 elements | 6,564.5 | 2,881.5 | 2.28× faster |
| where(condition): 1d | 512 elements | 1,960.0 | 860.0 | 2.28× faster |
| in-place mod | 1,024 elements | 9,800.0 | 4,300.0 | 2.28× faster |
| cumprod | 1,024 elements | 5,952.7 | 2,611.6 | 2.28× faster |
| integer remainder | 3 elements, int64 | 423.6 | 185.7 | 2.28× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,183.1 | 518.6 | 2.28× faster |
| empty | 1,024 elements | 233.7 | 102.3 | 2.28× faster |
| Arguments: interp period | 512 elements | 20,610.0 | 9,020.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,400.0 | 2,800.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| operator.xor | 1,024 elements | 1,345.2 | 588.4 | 2.29× faster |
| arctan2 | 3 elements | 448.6 | 196.0 | 2.29× faster |
| integer pow | 3 elements, int64 | 410.7 | 179.1 | 2.29× faster |
| empty like | 1,024 elements | 402.5 | 175.5 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| not equal | 3 elements | 426.6 | 185.8 | 2.30× faster |
| isinf | 3 elements | 464.5 | 202.0 | 2.30× faster |
| greater equal | 3 elements | 424.9 | 184.6 | 2.30× faster |
| signbit | 3 elements | 473.5 | 205.5 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,300.0 | 2,300.0 | 2.30× faster |
| isfinite | 3 elements | 465.5 | 202.0 | 2.30× faster |
| less | 3 elements | 426.5 | 184.6 | 2.31× faster |
| logical and | 3 elements | 452.3 | 195.2 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,900.0 | 5,550.0 | 2.32× faster |
| greater | 3 elements | 426.9 | 183.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 750.0 | 2.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 490.0 | 210.0 | 2.33× faster |
| equal | 3 elements | 428.8 | 183.5 | 2.34× faster |
| bitwise and | 3 elements | 410.7 | 174.9 | 2.35× faster |
| Output reuse: rint | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,950.0 | 2,100.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| left shift | 3 elements | 415.9 | 176.3 | 2.36× faster |
| integer less | 3 elements, int64 | 427.8 | 181.2 | 2.36× faster |
| 3D vector subtraction | pre-existing rows | 554.2 | 234.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 550.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,900.0 | 2.37× faster |
| integer multiply | 3 elements, int64 | 447.4 | 188.8 | 2.37× faster |
| integer add | 3 elements, int64 | 426.4 | 179.7 | 2.37× faster |
| bitwise xor | 3 elements | 415.9 | 175.0 | 2.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,300.0 | 13,160.0 | 2.38× faster |
| log2 | 3 elements | 718.5 | 301.5 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,550.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| isnan | 3 elements | 469.0 | 196.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,050.0 | 2,100.0 | 2.40× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,179.7 | 490.2 | 2.41× faster |
| operator.floordiv | 3 elements | 522.5 | 217.1 | 2.41× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,810.0 | 1,580.0 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| column stack | 1,024 elements | 3,678.5 | 1,522.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| Arguments: astype dtype | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| copy | 3 elements | 500.5 | 206.5 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| in-place bitwise or | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| in-place bitwise xor | 1,024 elements | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: sign | 8 × 3, float64 | 510.0 | 210.0 | 2.43× faster |
| Output reuse: amax | 512 × 3, float64 | 15,505.0 | 6,375.0 | 2.43× faster |
| array split | 3 elements | 5,574.0 | 2,289.0 | 2.44× faster |
| floor | 3 elements | 403.0 | 165.0 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 490.0 | 200.0 | 2.45× faster |
| Output reuse: isinf | 8 × 3, float64 | 490.0 | 200.0 | 2.45× faster |
| Output reuse: isfinite | 8 × 3, float64 | 490.0 | 200.0 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 650.0 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 650.0 | 2.46× faster |
| bitwise or | 3 elements | 430.3 | 174.7 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,060.0 | 430.0 | 2.47× faster |
| hypot | 3 elements | 414.7 | 168.0 | 2.47× faster |
| operator.matmul | 1,024 elements | 990.5 | 401.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| inner | 1,024 elements | 1,067.5 | 432.0 | 2.47× faster |
| around.decimals | 3 elements | 2,507.0 | 1,013.5 | 2.47× faster |
| concatenate | 1,024 elements | 1,703.5 | 688.5 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 2,950.0 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| random.rand | 3 elements | 606.5 | 244.0 | 2.49× faster |
| maximum | 3 elements | 453.2 | 181.8 | 2.49× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,770.0 | 710.0 | 2.49× faster |
| operator.divmod | 3 elements | 1,144.7 | 459.1 | 2.49× faster |
| round.decimals | 3 elements | 2,524.0 | 1,011.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,250.0 | 500.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| indices | 32 × 32 | 3,851.0 | 1,540.0 | 2.50× faster |
| ceil | 3 elements | 404.3 | 161.4 | 2.50× faster |
| minimum | 3 elements | 437.2 | 174.4 | 2.51× faster |
| where(condition): 2d | 512 × 2 | 6,395.0 | 2,550.0 | 2.51× faster |
| split | 3 elements | 6,229.5 | 2,478.5 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,550.0 | 2,600.0 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,900.0 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,100.0 | 2,800.0 | 2.54× faster |
| integer divmod | 3 elements, int64 | 1,067.7 | 420.7 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,600.0 | 2.54× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,495.0 | 1,770.0 | 2.54× faster |
| Array method: astype | 3 elements | 401.0 | 157.9 | 2.54× faster |
| Output reuse: amin | 512 × 3, float64 | 15,610.0 | 6,140.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,850.0 | 2,300.0 | 2.54× faster |
| squeeze | 1 × 16 × 64 | 365.5 | 143.5 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| nanmin | 1,024 elements, finite/NaN | 3,216.0 | 1,258.5 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| arange | 3 elements | 460.8 | 180.3 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,350.0 | 1,700.0 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,950.0 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 1,800.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,400.0 | 4,800.0 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 270.0 | 2.59× faster |
| less equal | 3 elements | 486.9 | 187.4 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| transpose | 16 × 64 | 370.5 | 142.5 | 2.60× faster |
| split | 1,024 elements | 7,620.5 | 2,930.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,600.0 | 3,300.0 | 2.61× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| integer mod | 3 elements, int64 | 468.4 | 179.2 | 2.61× faster |
| squared length | 1,024 elements | 925.9 | 354.1 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 650.0 | 2.62× faster |
| integer subtract | 3 elements, int64 | 484.9 | 185.3 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| in-place right shift | 1,024 elements | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,605.0 | 610.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,550.0 | 2,100.0 | 2.64× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| arccos | 3 elements | 396.5 | 150.0 | 2.64× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,525.0 | 955.0 | 2.64× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,990.0 | 5,290.0 | 2.64× faster |
| shape | 1,024 elements | 228.0 | 86.0 | 2.65× faster |
| Array method: flatten | 1,024 elements | 536.6 | 202.4 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 2,200.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| shape | 3 elements | 228.0 | 85.5 | 2.67× faster |
| Array method: copy | 1,024 elements | 539.7 | 202.2 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,900.0 | 5,200.0 | 2.67× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 418.5 | 156.5 | 2.67× faster |
| transpose | 1 × 3 | 373.5 | 139.5 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 510.0 | 190.0 | 2.68× faster |
| isneginf | 1,024 elements | 2,557.5 | 952.5 | 2.69× faster |
| result type | 3 elements | 233.6 | 87.0 | 2.69× faster |
| result type | 1,024 elements | 233.6 | 87.0 | 2.69× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,250.0 | 1,210.0 | 2.69× faster |
| squared distance | 1,024 elements | 1,989.6 | 740.7 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,650.0 | 2,100.0 | 2.69× faster |
| integer operator.remainder | 3 elements, int64 | 508.6 | 188.4 | 2.70× faster |
| bitwise not | 3 elements | 379.8 | 140.5 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,800.0 | 5,100.0 | 2.71× faster |
| bitwise invert | 3 elements | 381.1 | 140.8 | 2.71× faster |
| nonzero | 1,024 elements | 4,592.5 | 1,696.5 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 436.0 | 160.9 | 2.71× faster |
| tan | 3 elements | 384.4 | 141.8 | 2.71× faster |
| atleast 1d | 1,024 elements | 533.0 | 196.5 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| integer abs | 3 elements, int64 | 384.4 | 141.6 | 2.71× faster |
| integer absolute | 3 elements, int64 | 379.0 | 139.4 | 2.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,900.0 | 1,800.0 | 2.72× faster |
| flatnonzero | 1,024 elements | 4,834.0 | 1,775.5 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,050.0 | 2.73× faster |
| 3D vector component-wise division | pre-existing rows | 531.0 | 194.3 | 2.73× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,880.0 | 12,029.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| integer negative | 3 elements, int64 | 383.3 | 139.8 | 2.74× faster |
| count nonzero | 3 elements | 303.5 | 110.5 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,150.0 | 2,600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| Array protocol: iter | 1,024 int64 elements | 32,860.0 | 11,917.0 | 2.76× faster |
| integer add | 1,024 elements, int64 | 1,109.3 | 401.0 | 2.77× faster |
| cos | 3 elements | 395.3 | 142.8 | 2.77× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,362.9 | 491.2 | 2.77× faster |
| integer positive | 3 elements, int64 | 386.3 | 138.9 | 2.78× faster |
| array equiv | 1,024 elements | 2,771.0 | 995.5 | 2.78× faster |
| integer operator.less | 3 elements, int64 | 458.9 | 164.6 | 2.79× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,510.0 | 900.0 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,100.0 | 2,900.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,945.0 | 1,050.0 | 2.80× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 61,650.0 | 21,950.0 | 2.81× faster |
| invert | 3 elements | 425.3 | 151.4 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,180.0 | 420.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| integer operator.less equal | 3 elements, int64 | 479.5 | 170.4 | 2.81× faster |
| integer operator.bitwise or | 3 elements, int64 | 466.5 | 165.7 | 2.82× faster |
| Arguments: std correction | 512 × 3, float64 | 30,930.0 | 10,985.0 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 462.1 | 163.4 | 2.83× faster |
| integer maximum | 3 elements, int64 | 420.0 | 148.4 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 2,150.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 461.0 | 162.4 | 2.84× faster |
| integer minimum | 3 elements, int64 | 423.4 | 149.1 | 2.84× faster |
| argmin | 1,024 elements | 1,270.0 | 447.0 | 2.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.not equal | 3 elements, int64 | 460.6 | 162.0 | 2.84× faster |
| sign | 3 elements | 400.9 | 141.0 | 2.84× faster |
| unravel index | 3 elements | 964.5 | 338.5 | 2.85× faster |
| operator.right shift | 3 elements | 484.2 | 169.7 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,700.0 | 4,800.0 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 452.9 | 158.6 | 2.86× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,200.0 | 420.0 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 465.1 | 162.4 | 2.86× faster |
| Output reuse: hypot | 8 × 3, float64 | 890.0 | 310.0 | 2.87× faster |
| nonzero | 3 elements | 609.5 | 212.0 | 2.88× faster |
| reshape | 1,024 elements | 730.0 | 252.5 | 2.89× faster |
| integer operator.add | 1,024 elements, int64 | 1,098.5 | 379.4 | 2.90× faster |
| positive | 3 elements | 486.9 | 168.0 | 2.90× faster |
| sin | 3 elements | 404.5 | 139.2 | 2.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 6,700.0 | 2,300.0 | 2.91× faster |
| linspace: dtype=float64 | 512 samples | 6,270.0 | 2,150.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.multiply | 3 elements, int64 | 499.1 | 171.0 | 2.92× faster |
| integer operator.subtract | 3 elements, int64 | 499.4 | 171.0 | 2.92× faster |
| 2D vector component-wise division | pre-existing rows | 555.2 | 190.1 | 2.92× faster |
| logical not | 3 elements | 411.8 | 140.9 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 2,000.0 | 2.92× faster |
| interp.unordered | 1,024 elements | 42,891.0 | 14,649.0 | 2.93× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,705.0 | 1,265.0 | 2.93× faster |
| array equal | 3 elements | 1,606.0 | 546.5 | 2.94× faster |
| operator.left shift | 3 elements | 509.8 | 173.2 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 1,900.0 | 2.95× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,315.0 | 3,160.0 | 2.95× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,210.0 | 410.0 | 2.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,200.0 | 2.95× faster |
| unique: return counts | 512 elements | 12,820.0 | 4,330.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,370.0 | 795.0 | 2.98× faster |
| Arguments: index range | 512 × 3, float64 | 30,170.0 | 10,060.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.0 | 760.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| where | 1,024 elements | 2,130.1 | 709.6 | 3.00× faster |
| sqrt | 3 elements | 387.6 | 128.9 | 3.01× faster |
| Output reuse: round | 8 × 3, float64 | 1,270.0 | 420.0 | 3.02× faster |
| Output reuse: divide | 8 × 3, float64 | 760.0 | 250.0 | 3.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,050.0 | 5,900.0 | 3.06× faster |
| integer operator.add | 3 elements, int64 | 471.4 | 154.0 | 3.06× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,970.0 | 1,290.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| abs | 3 elements | 405.8 | 131.2 | 3.09× faster |
| reshape | 3 elements | 756.5 | 244.5 | 3.09× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,295.0 | 740.0 | 3.10× faster |
| absolute | 3 elements | 404.5 | 130.4 | 3.10× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 41,400.0 | 13,300.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| negative | 3 elements | 441.7 | 141.6 | 3.12× faster |
| Output reuse: add | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,200.0 | 3,900.0 | 3.13× faster |
| nanmax | 1,024 elements, finite/NaN | 3,721.0 | 1,189.5 | 3.13× faster |
| 2D vector absolute value | pre-existing rows | 405.0 | 129.2 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 4,300.0 | 3.14× faster |
| linspace: dtype=bool | 512 samples | 7,270.0 | 2,310.0 | 3.15× faster |
| integer subtract | 1,024 elements, int64 | 1,251.3 | 397.1 | 3.15× faster |
| operator.xor | 3 elements | 565.2 | 179.2 | 3.15× faster |
| 3D vector absolute value | pre-existing rows | 409.6 | 129.6 | 3.16× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,050.0 | 5,700.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| integer operator.invert | 3 elements, int64 | 403.5 | 127.4 | 3.17× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,219.2 | 384.7 | 3.17× faster |
| linspace: retstep=True | 512 samples | 5,820.0 | 1,830.0 | 3.18× faster |
| Arguments: index range | 8 × 3, float64 | 2,260.0 | 710.0 | 3.18× faster |
| full | 1,024 elements | 1,217.0 | 382.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,400.0 | 4,200.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 4,250.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,900.0 | 3.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 770.0 | 240.0 | 3.21× faster |
| copy | 1,024 elements | 874.5 | 272.5 | 3.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,200.0 | 3,800.0 | 3.21× faster |
| integer operator.positive | 3 elements, int64 | 402.3 | 124.9 | 3.22× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,400.0 | 5,400.0 | 3.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| bool | scalar 1,024 | 277.5 | 86.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,300.0 | 1,020.0 | 3.24× faster |
| linspace: endpoint=False | 512 samples | 5,000.0 | 1,545.0 | 3.24× faster |
| Array method: all | 1,024 elements | 2,573.2 | 795.0 | 3.24× faster |
| isclose | 1,024 elements | 18,592.5 | 5,743.5 | 3.24× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 680.0 | 210.0 | 3.24× faster |
| frombuffer.offset | 3 elements | 557.5 | 172.0 | 3.24× faster |
| Array method: prod | 3 elements | 713.0 | 219.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| linspace: dtype=int64 | 512 samples | 8,095.0 | 2,490.0 | 3.25× faster |
| bool | scalar 3 | 278.0 | 85.5 | 3.25× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 5,350.0 | 3.25× faster |
| Arguments: take clip | 512 × 3, float64 | 6,180.0 | 1,900.0 | 3.25× faster |
| take | 1,024 elements | 4,598.0 | 1,413.5 | 3.25× faster |
| Array method: min | 3 elements | 712.5 | 218.6 | 3.26× faster |
| Output reuse: greater | 512 × 3, float64 | 2,805.0 | 860.0 | 3.26× faster |
| diag | 3 elements | 1,153.0 | 353.5 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,610.0 | 800.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,100.0 | 4,300.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,500.0 | 3,800.0 | 3.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,350.0 | 410.0 | 3.29× faster |
| broadcast arrays | 1,024 elements | 1,242.0 | 376.5 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| moveaxis | 16 × 64 | 2,316.0 | 701.5 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 560.0 | 169.5 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,550.0 | 4,100.0 | 3.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,260.0 | 1,890.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| sort | 3 elements, non-monotonic | 1,015.5 | 306.0 | 3.32× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| broadcast arrays | 3 elements | 1,251.5 | 374.0 | 3.35× faster |
| vstack | 1,024 elements | 3,487.5 | 1,042.0 | 3.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 725.0 | 3.35× faster |
| integer operator.negative | 3 elements, int64 | 418.6 | 124.6 | 3.36× faster |
| 2D vector unary plus | pre-existing rows | 421.6 | 125.4 | 3.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,560.0 | 1,950.0 | 3.36× faster |
| Output reuse: sum | 512 × 3, float64 | 6,950.0 | 2,065.0 | 3.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: copysign | 8 × 3, float64 | 810.0 | 240.0 | 3.38× faster |
| Array method: max | 3 elements | 718.7 | 212.3 | 3.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| diag | 32 elements | 1,522.0 | 448.5 | 3.39× faster |
| vstack | 3 elements | 2,506.0 | 738.0 | 3.40× faster |
| array equiv | 3 elements | 2,090.5 | 615.5 | 3.40× faster |
| fliplr | 1,024 elements | 397.5 | 117.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| diff | 3 elements | 1,879.0 | 552.5 | 3.40× faster |
| Arguments: var correction | 512 × 3, float64 | 29,930.0 | 8,800.0 | 3.40× faster |
| fliplr | 3 elements | 396.5 | 116.5 | 3.40× faster |
| isposinf | 1,024 elements | 3,190.0 | 936.0 | 3.41× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 959.2 | 281.1 | 3.41× faster |
| eye | 32 × 32 | 1,724.0 | 505.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,600.0 | 3.42× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,640.0 | 480.0 | 3.42× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 87,700.0 | 25,500.0 | 3.44× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,030.0 | 590.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,050.0 | 3,500.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 1,900.0 | 3.45× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 550.0 | 3.45× faster |
| column stack | 3 elements | 2,336.0 | 675.0 | 3.46× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.5 | 106.5 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Output reuse: maximum | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| Arguments: searchsorted right | 8 elements | 1,150.0 | 330.0 | 3.48× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,930.0 | 3,995.0 | 3.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 3,900.0 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,650.0 | 4,200.0 | 3.49× faster |
| moveaxis | 1 × 3 | 2,159.5 | 618.0 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,900.0 | 3,400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,700.0 | 4,200.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 899.0 | 256.8 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 4,100.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 3,900.0 | 3.51× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,335.0 | 380.0 | 3.51× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,935.0 | 830.0 | 3.54× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,175.0 | 1,180.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,150.0 | 325.0 | 3.54× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,985.0 | 560.0 | 3.54× faster |
| ptp | 1,024 elements | 3,065.5 | 864.0 | 3.55× faster |
| outer | 1,024 elements | 15,606.5 | 4,394.0 | 3.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 450.0 | 3.56× faster |
| integer operator.absolute | 3 elements, int64 | 423.2 | 118.6 | 3.57× faster |
| Output reuse: stack | 8 × 3, float64 | 2,535.0 | 710.0 | 3.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 700.0 | 3.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,180.0 | 330.0 | 3.58× faster |
| allclose | 1,024 elements | 20,595.0 | 5,726.0 | 3.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,355.0 | 1,210.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector addition | indexed row, tuple as right operand | 988.1 | 274.2 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,535.0 | 980.0 | 3.61× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,335.0 | 370.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,400.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,780.0 | 490.0 | 3.63× faster |
| Array method: sum | 1,024 elements | 1,011.4 | 278.3 | 3.63× faster |
| Output reuse: minimum | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| Output reuse: clip | 8 × 3, float64 | 2,405.0 | 660.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 951.3 | 260.6 | 3.65× faster |
| 2D vector addition | indexed row, tuple as left operand | 954.7 | 261.5 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,750.0 | 3.65× faster |
| cumsum | 1,024 elements | 4,516.5 | 1,233.0 | 3.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,480.0 | 950.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 960.5 | 262.1 | 3.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,750.0 | 3,750.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 956.0 | 260.4 | 3.67× faster |
| 3D vector negation | pre-existing rows | 437.3 | 119.0 | 3.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| distance | 1,024 elements | 2,987.3 | 810.8 | 3.68× faster |
| divmod | 3 elements | 1,118.6 | 303.6 | 3.68× faster |
| diff | 1,024 elements | 2,677.5 | 726.0 | 3.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 650.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 3,300.0 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 964.5 | 260.5 | 3.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| around | 1,024 elements | 1,603.5 | 432.5 | 3.71× faster |
| unique: return index | 512 elements | 18,340.0 | 4,940.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,820.0 | 490.0 | 3.71× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,375.0 | 370.0 | 3.72× faster |
| 3D vector unary plus | pre-existing rows | 464.2 | 124.6 | 3.73× faster |
| Output reuse: less | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 970.6 | 260.3 | 3.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.0 | 1,230.0 | 3.73× faster |
| Array method: any | 3 elements | 1,376.0 | 368.5 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 991.6 | 265.2 | 3.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,620.0 | 700.0 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 999.9 | 266.8 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 597.7 | 159.4 | 3.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 991.6 | 263.8 | 3.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,003.7 | 266.6 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 997.4 | 264.9 | 3.77× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,035.0 | 2,130.0 | 3.77× faster |
| eye | 2 × 2 | 1,520.5 | 402.5 | 3.78× faster |
| intp | scalar 3 | 316.0 | 83.5 | 3.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,505.0 | 1,190.0 | 3.79× faster |
| Output reuse: not equal | 8 × 3, float64 | 795.0 | 210.0 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,900.0 | 3.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: equal | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| Output reuse: greater | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| stack | 1,024 elements | 3,110.6 | 815.7 | 3.81× faster |
| flatnonzero | 3 elements | 1,147.0 | 300.5 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 965.2 | 252.2 | 3.83× faster |
| int64 | scalar 3 | 314.5 | 82.0 | 3.84× faster |
| int64 | scalar 1,024 | 316.5 | 82.5 | 3.84× faster |
| 3D vector addition | existing row, tuple as right operand | 794.8 | 206.8 | 3.84× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 650.0 | 3.85× faster |
| 3D vector subtraction | existing row, tuple as right operand | 799.1 | 207.5 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,650.0 | 3,800.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| amax | 1,024 elements | 1,664.9 | 431.3 | 3.86× faster |
| amin | 1,024 elements | 1,617.6 | 418.4 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 749.1 | 193.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 23,300.0 | 6,000.0 | 3.88× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,910.0 | 490.0 | 3.90× faster |
| meshgrid | two 32-element vectors | 12,884.5 | 3,302.0 | 3.90× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,300.0 | 5,200.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,300.0 | 5,200.0 | 3.90× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,475.0 | 1,910.0 | 3.91× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 22,700.0 | 5,800.0 | 3.91× faster |
| rollaxis | 16 × 64 | 684.0 | 174.5 | 3.92× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,960.0 | 500.0 | 3.92× faster |
| intp | scalar 1,024 | 321.5 | 82.0 | 3.92× faster |
| 2D vector negation | pre-existing rows | 464.9 | 118.4 | 3.93× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,008.6 | 256.5 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,200.0 | 3,100.0 | 3.94× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 620.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 3,700.0 | 3.95× faster |
| trace | 32 × 32 | 1,258.0 | 318.5 | 3.95× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 23,750.0 | 6,000.0 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 737.9 | 186.1 | 3.97× faster |
| ix  | 1,024 elements | 2,133.8 | 537.1 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,700.0 | 3,700.0 | 3.97× faster |
| take | 3 elements | 1,061.5 | 267.0 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,750.0 | 3,700.0 | 3.99× faster |
| ravel multi index | 3 elements | 1,144.5 | 287.0 | 3.99× faster |
| integer true divide | 3 elements, int64 | 1,060.7 | 265.3 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| round | 1,024 elements | 1,690.5 | 421.9 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 790.8 | 197.2 | 4.01× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,490.0 | 2,105.0 | 4.03× faster |
| rollaxis | 1 × 3 | 705.5 | 173.5 | 4.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,685.0 | 1,150.0 | 4.07× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,450.0 | 600.0 | 4.08× faster |
| full like | 3 elements | 1,222.0 | 298.5 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 23,750.0 | 5,800.0 | 4.09× faster |
| identity | 2 × 2 | 1,739.0 | 424.5 | 4.10× faster |
| Output reuse: take | 512 × 3, float64 | 6,350.0 | 1,550.0 | 4.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 8,705.0 | 2,120.0 | 4.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 877.6 | 213.7 | 4.11× faster |
| cross | 1,024 × 3 | 29,114.0 | 7,088.2 | 4.11× faster |
| clip | 1,024 elements | 3,654.9 | 887.4 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| positive | 1,024 elements | 930.0 | 225.2 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,665.0 | 2,580.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as right operand | 766.0 | 184.6 | 4.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 24,100.0 | 5,800.0 | 4.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,250.0 | 300.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 2,900.0 | 4.17× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,075.0 | 2,410.0 | 4.18× faster |
| ix  | 3 elements | 2,151.4 | 514.6 | 4.18× faster |
| identity | 32 × 32 | 2,294.5 | 548.5 | 4.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,005.0 | 7,410.0 | 4.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,970.0 | 470.0 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 739.0 | 176.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,200.0 | 6,000.0 | 4.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,150.0 | 1,700.0 | 4.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| trace | 1 × 3 | 1,163.0 | 275.0 | 4.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,280.0 | 1,010.0 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,250.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| degrees | 1,024 elements | 1,977.1 | 462.4 | 4.28× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,275.0 | 2,400.0 | 4.28× faster |
| 2D vector addition | existing row, tuple as right operand | 746.4 | 174.3 | 4.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 350.0 | 4.29× faster |
| integer divide | 3 elements, int64 | 1,006.4 | 234.6 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,150.0 | 1,200.0 | 4.29× faster |
| Array protocol: contains | 1,024 int64 elements | 2,467.0 | 573.9 | 4.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,270.0 | 6,565.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as left operand | 763.5 | 177.0 | 4.31× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,150.0 | 730.0 | 4.32× faster |
| integer positive | 1,024 elements, int64 | 883.3 | 204.4 | 4.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 783.3 | 181.0 | 4.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 778.3 | 179.8 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 787.6 | 181.8 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| broadcast to | 3 elements | 2,223.5 | 510.5 | 4.36× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,300.0 | 5,800.0 | 4.36× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,360.0 | 770.0 | 4.36× faster |
| interp | 3 elements | 1,019.0 | 233.5 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 783.1 | 178.7 | 4.38× faster |
| broadcast to | 1,024 elements | 2,267.5 | 517.0 | 4.39× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 763.2 | 173.8 | 4.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,980.0 | 6,795.0 | 4.41× faster |
| expand dims | 3 elements | 1,408.5 | 319.0 | 4.42× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,065.0 | 6,580.0 | 4.42× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,900.0 | 5,400.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| rad2deg | 1,024 elements | 2,213.1 | 499.5 | 4.43× faster |
| 2D vector addition | existing row, tuple as left operand | 771.9 | 174.1 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,220.0 | 720.0 | 4.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,600.0 | 5,500.0 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,450.0 | 4.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,120.0 | 1,810.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| searchsorted | 1,024 elements | 15,240.0 | 3,385.5 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 24,600.0 | 5,450.0 | 4.51× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,600.0 | 5,000.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,150.0 | 4.52× faster |
| ones like | 1,024 elements | 1,754.5 | 387.5 | 4.53× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,450.0 | 320.0 | 4.53× faster |
| determinant | 32 × 32 | 10,850.5 | 2,392.2 | 4.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,450.0 | 1,200.0 | 4.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,235.0 | 710.0 | 4.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,005.0 | 2,190.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| stack | 3 elements | 2,345.7 | 512.8 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,520.0 | 550.0 | 4.58× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| broadcast shapes | 1,024 elements | 1,298.0 | 282.0 | 4.60× faster |
| expand dims | 1,024 elements | 1,495.5 | 324.0 | 4.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,100.0 | 5,000.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| vecdot | 3 elements | 825.0 | 178.0 | 4.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 690.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| all | 1,024 elements | 3,233.5 | 691.7 | 4.67× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,530.0 | 1,610.0 | 4.68× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,190.0 | 1,750.0 | 4.68× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,910.0 | 1,260.0 | 4.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| linalg.det | 32 × 32 | 11,254.5 | 2,385.4 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,700.0 | 1,200.0 | 4.75× faster |
| broadcast shapes | 3 elements | 1,292.5 | 272.0 | 4.75× faster |
| matmul | 3 elements | 882.5 | 185.6 | 4.75× faster |
| interp.unordered | 3 elements | 945.5 | 198.5 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| integer operator.positive | 1,024 elements, int64 | 917.6 | 190.3 | 4.82× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,100.0 | 4,350.0 | 4.85× faster |
| 3D vector addition | existing row, tuple as left operand | 864.9 | 177.7 | 4.87× faster |
| array | 1,024 elements | 37,066.0 | 7,594.8 | 4.88× faster |
| Output reuse: var | 512 × 3, float64 | 29,760.0 | 6,065.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 550.0 | 4.91× faster |
| Output reuse: mean | 512 × 3, float64 | 10,180.0 | 2,070.0 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,450.0 | 700.0 | 4.93× faster |
| Arguments: unique equal nan | 512 elements | 14,685.0 | 2,970.0 | 4.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,950.0 | 1,400.0 | 4.96× faster |
| Array method: mean | 1,024 elements | 2,534.5 | 507.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| Output reuse: radians | 512 × 3, float64 | 2,600.0 | 520.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,300.0 | 4,850.0 | 5.01× faster |
| Output reuse: std | 512 × 3, float64 | 31,025.0 | 6,180.0 | 5.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,100.0 | 4,000.0 | 5.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,395.0 | 870.0 | 5.05× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,295.0 | 850.0 | 5.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 24,300.0 | 4,800.0 | 5.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 24,300.0 | 4,800.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| where | 3 elements | 914.5 | 179.6 | 5.09× faster |
| integer operator.true divide | 3 elements, int64 | 1,164.7 | 227.7 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,650.0 | 1,300.0 | 5.12× faster |
| repeat | 3 elements | 1,002.5 | 195.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 4,200.0 | 5.17× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,490.0 | 480.0 | 5.19× faster |
| searchsorted | 3 elements | 1,030.5 | 198.5 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 1,200.0 | 5.21× faster |
| argmax | 3 elements | 1,015.5 | 194.5 | 5.22× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,540.0 | 480.0 | 5.29× faster |
| full | 3 elements | 1,098.5 | 206.5 | 5.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| Array protocol: repr | 1,024 int64 elements | 35,282.0 | 6,583.2 | 5.36× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,275.0 | 610.0 | 5.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 800.0 | 5.38× faster |
| hstack | 1,024 elements | 2,370.2 | 440.2 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,450.0 | 640.0 | 5.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,135.0 | 210.0 | 5.40× faster |
| meshgrid | two 3-element vectors | 11,396.0 | 2,106.5 | 5.41× faster |
| fabs | 1,024 elements | 2,842.5 | 523.5 | 5.43× faster |
| integer operator.matmul | 3 elements, int64 | 892.3 | 164.3 | 5.43× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 220.0 | 5.45× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,385.0 | 1,160.0 | 5.50× faster |
| full like | 1,024 elements | 1,745.0 | 315.5 | 5.53× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 15,100.0 | 2,700.0 | 5.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,080.0 | 550.0 | 5.60× faster |
| argmin | 3 elements | 1,034.0 | 184.5 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 1,180.0 | 210.0 | 5.62× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,330.0 | 770.0 | 5.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,205.0 | 1,280.0 | 5.63× faster |
| zeros like: dtype=int | 8 elements | 1,240.0 | 220.0 | 5.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,900.0 | 2,100.0 | 5.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,125.0 | 550.0 | 5.68× faster |
| Output reuse: prod | 512 × 3, float64 | 6,250.0 | 1,100.0 | 5.68× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| sum | 1,024 elements | 1,756.5 | 299.8 | 5.86× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 79,920.0 | 13,630.0 | 5.86× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 220.0 | 5.86× faster |
| repeat | 1,024 elements | 6,742.5 | 1,148.0 | 5.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,190.0 | 3,245.0 | 5.91× faster |
| argsort | 3 elements, non-monotonic | 1,355.0 | 227.0 | 5.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,950.0 | 490.0 | 6.02× faster |
| Array method: sum | 3 elements | 695.6 | 115.0 | 6.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,490.0 | 410.0 | 6.07× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,470.0 | 12,255.0 | 6.16× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,240.0 | 850.0 | 6.16× faster |
| zeros like: dtype=int | 512 elements | 1,420.0 | 230.0 | 6.17× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,995.0 | 970.0 | 6.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,030.0 | 1,940.0 | 6.20× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 73,545.0 | 11,830.0 | 6.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 800.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| around | 3 elements | 1,125.0 | 180.0 | 6.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,815.0 | 1,090.0 | 6.25× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 230.0 | 6.26× faster |
| Array method: all | 3 elements | 1,352.4 | 216.0 | 6.26× faster |
| radians | 1,024 elements | 1,966.7 | 311.9 | 6.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,050.0 | 800.0 | 6.31× faster |
| Array method: mean | 3 elements | 2,183.0 | 344.0 | 6.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 73,530.0 | 11,460.0 | 6.42× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,740.0 | 270.0 | 6.44× faster |
| Arguments: unique options | 512 elements | 32,720.0 | 5,065.0 | 6.46× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,690.0 | 570.0 | 6.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| std | 1,024 elements | 12,625.5 | 1,940.0 | 6.51× faster |
| deg2rad | 1,024 elements | 2,019.7 | 309.3 | 6.53× faster |
| nansum | 1,024 elements, finite/NaN | 10,451.0 | 1,593.0 | 6.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,900.0 | 4,050.0 | 6.64× faster |
| operator.matmul | 3 elements | 894.0 | 134.0 | 6.67× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,725.0 | 4,755.0 | 6.67× faster |
| ravel multi index | 1,024 elements | 6,420.5 | 962.0 | 6.67× faster |
| Array method: any | 1,024 elements | 2,485.0 | 370.0 | 6.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,375.0 | 790.0 | 6.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,390.0 | 200.0 | 6.95× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,090.0 | 1,160.0 | 6.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,900.0 | 700.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,600.0 | 790.0 | 7.09× faster |
| ones like | 3 elements | 1,397.5 | 197.0 | 7.09× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,980.0 | 700.0 | 7.11× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 322,650.0 | 45,145.0 | 7.15× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,495.0 | 2,860.0 | 7.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,650.0 | 230.0 | 7.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,800.0 | 2,200.0 | 7.18× faster |
| nanmax | 3 elements, finite/NaN | 2,814.5 | 391.5 | 7.19× faster |
| argwhere | 1,024 elements | 8,111.7 | 1,127.1 | 7.20× faster |
| prod | 3 elements | 1,433.0 | 197.5 | 7.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,850.0 | 4,100.0 | 7.28× faster |
| Output reuse: amax | 8 × 3, float64 | 2,560.0 | 350.0 | 7.31× faster |
| 2D vector cross product | pre-existing rows | 605.1 | 82.4 | 7.34× faster |
| inner | 3 elements | 959.0 | 130.5 | 7.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.38× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,320.0 | 450.0 | 7.38× faster |
| zeros like | 1,024 elements | 1,491.2 | 202.1 | 7.38× faster |
| Output reuse: amin | 8 × 3, float64 | 2,600.0 | 350.0 | 7.43× faster |
| ones | 1,024 elements | 1,414.8 | 190.1 | 7.44× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,840.0 | 650.0 | 7.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,395.0 | 320.0 | 7.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| mean | 1,024 elements | 3,140.5 | 418.5 | 7.50× faster |
| indices | 2 × 2 | 2,524.5 | 332.5 | 7.59× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,080.0 | 270.0 | 7.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,100.0 | 270.0 | 7.78× faster |
| round | 3 elements | 1,122.9 | 144.1 | 7.79× faster |
| Arguments: interp period | 8 elements | 11,800.0 | 1,510.0 | 7.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,700.0 | 1,750.0 | 7.83× faster |
| unique: return index | 8 elements | 6,100.0 | 770.0 | 7.92× faster |
| Output reuse: sum | 8 × 3, float64 | 2,320.0 | 290.0 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,965.0 | 620.0 | 8.01× faster |
| ones | 3 elements | 948.4 | 117.0 | 8.11× faster |
| isneginf | 3 elements | 1,585.0 | 194.5 | 8.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 500.0 | 8.20× faster |
| hstack | 3 elements | 1,607.4 | 195.6 | 8.22× faster |
| Output reuse: prod | 8 × 3, float64 | 2,220.0 | 270.0 | 8.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,070.0 | 250.0 | 8.28× faster |
| cumsum | 3 elements | 1,726.5 | 208.5 | 8.28× faster |
| outer | 3 elements | 1,956.5 | 236.0 | 8.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,240.0 | 270.0 | 8.30× faster |
| zeros like | 3 elements | 1,099.7 | 130.9 | 8.40× faster |
| linspace: dtype=int64 | 8 samples | 6,310.0 | 750.0 | 8.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,620.0 | 190.0 | 8.53× faster |
| diagflat | 32 elements | 4,627.0 | 541.0 | 8.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| linspace | 1,024 elements | 6,201.2 | 715.2 | 8.67× faster |
| random.uniform | 3 elements | 2,041.0 | 235.0 | 8.69× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,160.0 | 700.0 | 8.80× faster |
| tile | 1,024 elements | 3,229.0 | 361.5 | 8.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,090.0 | 680.0 | 8.96× faster |
| any | 3 elements | 2,399.0 | 267.5 | 8.97× faster |
| Output reuse: all | 8 × 3, float64 | 2,460.0 | 270.0 | 9.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,500.0 | 2,100.0 | 9.29× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 19,500.0 | 2,100.0 | 9.29× faster |
| clip | 3 elements | 2,583.6 | 278.2 | 9.29× faster |
| interp.periodic | 3 elements | 11,357.5 | 1,222.0 | 9.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| dot | 3 elements | 728.0 | 77.7 | 9.37× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,055.0 | 640.0 | 9.46× faster |
| diagflat | 3 elements | 4,064.0 | 429.0 | 9.47× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,210.0 | 230.0 | 9.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,120.0 | 220.0 | 9.64× faster |
| 3D vector dot product | pre-existing rows | 772.3 | 79.7 | 9.69× faster |
| ptp | 3 elements | 2,609.0 | 268.5 | 9.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,600.0 | 1,700.0 | 9.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,210.0 | 430.0 | 9.79× faster |
| amax | 3 elements | 1,331.3 | 135.9 | 9.80× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,320.0 | 440.0 | 9.82× faster |
| 2D vector dot product | pre-existing rows | 773.6 | 78.7 | 9.83× faster |
| Output reuse: any | 8 × 3, float64 | 2,560.0 | 260.0 | 9.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 19,700.0 | 2,000.0 | 9.85× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,435.0 | 2,070.0 | 9.87× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,570.0 | 260.0 | 9.88× faster |
| amin | 3 elements | 1,345.6 | 136.0 | 9.89× faster |
| cumprod | 3 elements | 1,536.5 | 153.6 | 10.00× faster |
| unique: axis=0, return counts | 512 × 2 | 228,725.0 | 22,775.0 | 10.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,330.0 | 2,000.0 | 10.16× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,850.0 | 2,105.0 | 10.38× faster |
| Output reuse: all | 512 × 3, float64 | 9,550.0 | 920.0 | 10.38× faster |
| linspace: dtype=float64 | 8 samples | 5,830.0 | 560.0 | 10.41× faster |
| sum | 3 elements | 1,385.5 | 130.9 | 10.58× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,725.0 | 5,715.0 | 10.63× faster |
| unique: axis=0, return index | 512 × 2 | 245,060.0 | 22,750.0 | 10.77× faster |
| linspace: dtype=bool | 8 samples | 6,090.0 | 560.0 | 10.88× faster |
| 2D vector squared length | pre-existing rows | 783.7 | 72.0 | 10.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,645.0 | 5,775.0 | 11.02× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,600.0 | 5,540.0 | 11.12× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,900.0 | 5,730.0 | 11.15× faster |
| squared length | 3 elements | 789.6 | 70.1 | 11.26× faster |
| isposinf | 3 elements | 2,133.5 | 189.0 | 11.29× faster |
| mean | 3 elements | 2,704.5 | 239.5 | 11.29× faster |
| 3D vector squared length | pre-existing rows | 779.4 | 68.9 | 11.31× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,310.0 | 1,530.0 | 11.31× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 264,615.0 | 23,275.0 | 11.37× faster |
| nansum | 3 elements, finite/NaN | 4,489.0 | 393.5 | 11.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 1,100.0 | 11.91× faster |
| linspace: endpoint=False | 8 samples | 4,535.0 | 380.0 | 11.93× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,740.0 | 5,000.0 | 11.95× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 67,325.0 | 5,630.0 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,300.0 | 1,100.0 | 12.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,400.0 | 1,100.0 | 12.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 1,100.0 | 12.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 1,200.0 | 12.33× faster |
| linspace: retstep=True | 8 samples | 5,185.0 | 420.0 | 12.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,965.0 | 310.0 | 12.79× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,950.0 | 230.0 | 12.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,200.0 | 4,745.0 | 12.90× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,960.0 | 4,765.0 | 13.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,085.0 | 310.0 | 13.18× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,975.0 | 300.0 | 13.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 64,035.0 | 4,820.0 | 13.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,650.0 | 1,100.0 | 13.32× faster |
| 2D vector length (norm) | pre-existing rows | 1,293.3 | 96.7 | 13.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,350.0 | 400.0 | 13.38× faster |
| tile | 3 elements | 2,617.0 | 195.0 | 13.42× faster |
| linalg.norm | 3 elements | 1,323.6 | 98.3 | 13.46× faster |
| unravel index | 1,024 elements | 16,121.0 | 1,195.0 | 13.49× faster |
| 3D vector length (norm) | pre-existing rows | 1,337.3 | 97.9 | 13.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,750.0 | 1,000.0 | 13.75× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,160.0 | 4,660.0 | 13.77× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,590.0 | 260.0 | 13.81× faster |
| any | 1,024 elements | 3,763.5 | 267.0 | 14.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,450.0 | 1,000.0 | 14.45× faster |
| argwhere | 3 elements | 2,381.8 | 163.3 | 14.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 64,710.0 | 4,405.0 | 14.69× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,810.0 | 4,065.0 | 14.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 64,820.0 | 4,320.0 | 15.00× faster |
| squared distance | 3 elements | 1,312.1 | 86.6 | 15.15× faster |
| linalg.det | 3 × 3 | 2,913.9 | 191.9 | 15.18× faster |
| determinant | 3 × 3 | 2,929.6 | 192.1 | 15.25× faster |
| roll | 1,024 elements | 8,666.5 | 567.5 | 15.27× faster |
| all | 3 elements | 2,195.0 | 143.1 | 15.34× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,800.0 | 1,030.0 | 15.34× faster |
| 3D vector squared distance | pre-existing rows | 1,297.0 | 84.0 | 15.44× faster |
| 2D vector squared distance | pre-existing rows | 1,316.3 | 83.0 | 15.86× faster |
| random.randint | 3 elements | 5,021.0 | 316.0 | 15.89× faster |
| distance | 3 elements | 2,218.0 | 137.9 | 16.08× faster |
| 3D vector distance | pre-existing rows | 2,232.2 | 135.0 | 16.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,250.0 | 800.0 | 16.56× faster |
| 2D vector distance | pre-existing rows | 2,229.3 | 133.0 | 16.76× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,220.0 | 250.0 | 16.88× faster |
| unique: return counts | 8 elements | 9,350.0 | 550.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,650.0 | 800.0 | 17.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| roll | 3 elements | 7,580.5 | 438.0 | 17.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,050.0 | 800.0 | 17.56× faster |
| Arguments: unique equal nan | 8 elements | 9,140.0 | 520.0 | 17.58× faster |
| nanmin | 3 elements, finite/NaN | 2,752.5 | 156.0 | 17.64× faster |
| normalize | 3 elements | 2,307.1 | 129.6 | 17.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,300.0 | 800.0 | 17.88× faster |
| Output reuse: mean | 8 × 3, float64 | 5,270.0 | 290.0 | 18.17× faster |
| Output reuse: any | 512 × 3, float64 | 9,105.0 | 500.0 | 18.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,650.0 | 800.0 | 18.31× faster |
| 2D vector normalization | pre-existing rows | 2,242.1 | 121.8 | 18.41× faster |
| 3D vector normalization | pre-existing rows | 2,261.1 | 122.7 | 18.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 750.0 | 19.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,700.0 | 700.0 | 19.57× faster |
| Output reuse: var | 8 × 3, float64 | 12,560.0 | 640.0 | 19.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,950.0 | 600.0 | 19.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 600.0 | 20.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,050.0 | 700.0 | 20.07× faster |
| linspace | 3 elements | 4,877.5 | 240.1 | 20.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,250.0 | 600.0 | 20.42× faster |
| Arguments: var correction | 8 × 3, float64 | 10,630.0 | 515.0 | 20.64× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,605.0 | 880.0 | 21.14× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,535.0 | 490.0 | 21.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,830.0 | 550.0 | 21.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,580.0 | 2,830.0 | 21.76× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 52,900.0 | 2,430.0 | 21.77× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,300.0 | 700.0 | 21.86× faster |
| Output reuse: std | 8 × 3, float64 | 13,120.0 | 600.0 | 21.87× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,890.0 | 2,745.0 | 22.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,445.0 | 290.0 | 22.22× faster |
| Arguments: unique options | 8 elements | 20,190.0 | 900.0 | 22.43× faster |
| Arguments: std correction | 8 × 3, float64 | 11,105.0 | 490.0 | 22.66× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,900.0 | 700.0 | 22.71× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,135.0 | 490.0 | 22.72× faster |
| Array protocol: contains | 3 int64 elements | 1,751.6 | 73.0 | 23.99× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,500.0 | 520.0 | 24.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 500.0 | 24.60× faster |
| unique | 3 elements | 7,700.0 | 268.1 | 28.72× faster |
| std | 3 elements | 9,730.5 | 294.0 | 33.10× faster |
| isclose | 3 elements | 14,684.0 | 410.0 | 35.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,680.0 | 1,100.0 | 36.98× faster |
| unique: axis=0, return index | 8 × 2 | 31,975.0 | 680.0 | 47.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,730.0 | 920.0 | 54.05× faster |
| unique: axis=0, return counts | 8 × 2 | 39,845.0 | 670.0 | 59.47× faster |
| allclose | 3 elements | 16,449.0 | 254.5 | 64.63× faster |
| cross | 3 elements | 18,939.0 | 147.5 | 128.40× faster |
| 3D vector cross product | pre-existing rows | 19,244.0 | 131.7 | 146.12× faster |
| Array protocol: repr | 3 int64 elements | 24,798.0 | 103.8 | 238.90× faster |
| coplanar | 4 points | 24,642.0 | 74.5 | 330.77× faster |
| coplanar | 1,024 points | 1,423,364.0 | 2,218.0 | 641.73× faster |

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
