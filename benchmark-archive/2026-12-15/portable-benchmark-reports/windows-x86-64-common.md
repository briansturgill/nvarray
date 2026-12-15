# nvarray common-path full benchmark (amd64, windows)

Measured on December 15, 2026 on Bill Windows x86-64 with MSVC and Zig 0.17.1. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:49 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1883/1997**
Median nvarray vs NumPy: **2.53× faster** · Average nvarray vs NumPy: **4.44× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 850.0 | 3,595.0 | 4.23× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 850.0 | 3,460.0 | 4.07× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 820.0 | 3,240.0 | 3.95× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 800.0 | 3,040.0 | 3.80× slower |
| minimum **NumPy wins** | 1,024 elements | 780.5 | 2,944.4 | 3.77× slower |
| maximum **NumPy wins** | 1,024 elements | 836.7 | 3,001.3 | 3.59× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,410.0 | 5,050.0 | 3.58× slower |
| argmin **NumPy wins** | 1,024 elements | 1,246.0 | 4,412.0 | 3.54× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,440.0 | 5,020.0 | 3.49× slower |
| ceil **NumPy wins** | 1,024 elements | 761.5 | 2,398.7 | 3.15× slower |
| argmax **NumPy wins** | 1,024 elements | 1,250.5 | 3,584.5 | 2.87× slower |
| floor **NumPy wins** | 1,024 elements | 751.1 | 1,889.1 | 2.52× slower |
| fmax **NumPy wins** | 1,024 elements | 877.0 | 2,204.0 | 2.51× slower |
| rint **NumPy wins** | 1,024 elements | 755.5 | 1,844.0 | 2.44× slower |
| fmin.different **NumPy wins** | 1,024 elements | 825.0 | 1,957.0 | 2.37× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,480.0 | 3,440.0 | 2.32× slower |
| fmin **NumPy wins** | 1,024 elements | 887.0 | 1,992.5 | 2.25× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,460.0 | 3,230.0 | 2.21× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,460.0 | 3,210.0 | 2.20× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 660.0 | 1,440.0 | 2.18× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 710.0 | 1,440.0 | 2.03× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 4,200.0 | 2.00× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,380.0 | 2,730.0 | 1.98× slower |
| trunc **NumPy wins** | 1,024 elements | 775.0 | 1,529.5 | 1.97× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,420.0 | 2,780.0 | 1.96× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,615.0 | 3,150.0 | 1.95× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 4,100.0 | 1.78× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 7,850.0 | 13,735.0 | 1.75× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 700.0 | 1,160.0 | 1.66× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,641.6 | 4,312.0 | 1.63× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 3,200.0 | 1.52× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,670.0 | 11,635.0 | 1.52× slower |
| Array method: max **NumPy wins** | 1,024 elements | 901.8 | 1,366.2 | 1.51× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,580.0 | 2,370.0 | 1.50× slower |
| Array method: min **NumPy wins** | 1,024 elements | 908.6 | 1,344.0 | 1.48× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,300.0 | 1,910.0 | 1.47× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 4,550.0 | 6,530.0 | 1.44× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 650.0 | 930.0 | 1.43× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,245.0 | 13,020.0 | 1.41× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,250.0 | 11,500.0 | 1.39× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,300.0 | 3,200.0 | 1.39× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,078.4 | 2,857.1 | 1.37× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 9,330.0 | 12,825.0 | 1.37× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 4,860.0 | 6,620.0 | 1.36× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,780.0 | 3,750.0 | 1.35× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,302.9 | 4,375.2 | 1.32× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 8,330.0 | 10,935.0 | 1.31× slower |
| sign **NumPy wins** | 1,024 elements | 1,594.6 | 2,062.1 | 1.29× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,150.0 | 5,210.0 | 1.26× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 6,400.0 | 1.25× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 7,000.0 | 1.25× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,278.7 | 1,594.7 | 1.25× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,105.5 | 18,259.0 | 1.21× slower |
| equal **NumPy wins** | 1,024 elements | 730.7 | 882.3 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 6,500.0 | 1.20× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 7,100.0 | 1.20× slower |
| not equal **NumPy wins** | 1,024 elements | 695.7 | 837.0 | 1.20× slower |
| sort **NumPy wins** | 1,024 elements, non-monotonic, repeated | 20,649.5 | 24,841.5 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 5,000.0 | 1.19× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,535.0 | 23,125.0 | 1.18× slower |
| around **NumPy wins** | 1,024 elements | 1,592.5 | 1,880.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 5,600.0 | 1.17× slower |
| round **NumPy wins** | 1,024 elements | 1,606.7 | 1,852.6 | 1.15× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 7,523.0 | 8,635.8 | 1.15× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 3,095.0 | 3,535.0 | 1.14× slower |
| logical or **NumPy wins** | 1,024 elements | 1,523.4 | 1,733.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 23,850.0 | 1.14× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 5,100.0 | 1.13× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 910.0 | 1,025.0 | 1.13× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,213.0 | 9,225.7 | 1.12× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 3,800.0 | 1.12× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 4,800.0 | 1.12× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 890.0 | 980.0 | 1.10× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,108.8 | 8,921.4 | 1.10× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,120.0 | 11,110.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,650.0 | 22,500.0 | 1.09× slower |
| divide **NumPy wins** | 1,024 elements | 1,037.7 | 1,125.3 | 1.08× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 920.0 | 995.0 | 1.08× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 6,310.0 | 6,820.0 | 1.08× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 12,260.0 | 13,235.0 | 1.08× slower |
| logical and **NumPy wins** | 1,024 elements | 1,415.6 | 1,526.4 | 1.08× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,440.0 | 10,170.0 | 1.08× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 910.0 | 980.0 | 1.08× slower |
| true divide **NumPy wins** | 1,024 elements | 1,011.8 | 1,087.3 | 1.07× slower |
| Output reuse: hypot **NumPy wins** | 512 × 3, float64 | 7,390.0 | 7,860.0 | 1.06× slower |
| sqrt out **NumPy wins** | 512 elements | 800.0 | 850.0 | 1.06× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,900.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 21,550.0 | 22,550.0 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,900.0 | 18,715.0 | 1.05× slower |
| log10 **NumPy wins** | 1,024 elements | 5,874.5 | 6,134.5 | 1.04× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 2,990.0 | 3,120.0 | 1.04× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 1,380.0 | 1,440.0 | 1.04× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,600.0 | 3,750.0 | 1.04× slower |
| log **NumPy wins** | 1,024 elements | 5,658.5 | 5,878.5 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,200.0 | 22,900.0 | 1.03× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 7,000.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 3,800.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 4,000.0 | 1.03× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,620.0 | 1,660.0 | 1.02× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,455.0 | 21,960.0 | 1.02× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,229.5 | 7,391.0 | 1.02× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,952.0 | 4,040.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,000.0 | 9,200.0 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,200.0 | 9,400.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 95.0 | 97.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 95.0 | 97.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.5 | 95.0 | 1.02× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 73,165.0 | 74,100.0 | 1.01× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 870.0 | 880.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 94.0 | 95.0 | 1.01× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,850.0 | 4,900.0 | 1.01× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 6,350.0 | 1.01× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,950.0 | 7,000.0 | 1.01× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| arctan | 1,024 elements | 5,994.0 | 5,938.0 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.0 | 5,200.0 | 1.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 4,950.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 51.9 | 51.3 | 1.01× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,295.0 | 3,255.0 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 6,300.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 243.4 | 239.5 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 5,700.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,100.0 | 8,900.0 | 1.02× faster |
| Output reuse: less equal | 512 × 3, float64 | 900.0 | 880.0 | 1.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,605.0 | 72,925.0 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 52.4 | 51.2 | 1.02× faster |
| round.decimals | 1,024 elements | 4,192.0 | 4,087.5 | 1.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 3,800.0 | 1.03× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,545.0 | 22,850.0 | 1.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,741.5 | 23,991.5 | 1.03× faster |
| Array method: tobytes | 3 elements | 103.7 | 99.7 | 1.04× faster |
| log1p | 1,024 elements | 7,406.0 | 7,114.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 8,700.0 | 1.05× faster |
| divmod | 1,024 elements | 14,470.0 | 13,807.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 7,480.0 | 7,100.0 | 1.05× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 3,300.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| ptp | 1,024 elements | 2,528.0 | 2,342.0 | 1.08× faster |
| Output reuse: power | 512 × 3, float64 | 26,930.0 | 24,925.0 | 1.08× faster |
| isnan | 1,024 elements | 923.0 | 853.5 | 1.08× faster |
| vecdot | 1,024 elements | 923.5 | 853.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 18,650.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 3,600.0 | 1.08× faster |
| arcsin | 1,024 elements | 7,107.5 | 6,557.5 | 1.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,800.0 | 3,500.0 | 1.09× faster |
| hypot | 1,024 elements | 5,446.4 | 4,973.2 | 1.10× faster |
| less | 1,024 elements | 724.5 | 660.3 | 1.10× faster |
| greater | 1,024 elements | 727.2 | 662.5 | 1.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 3,500.0 | 1.10× faster |
| logical not | 1,024 elements | 1,225.5 | 1,112.9 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,990.0 | 5,385.0 | 1.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 80,240.0 | 71,975.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,186.0 | 81,558.5 | 1.12× faster |
| isfinite | 1,024 elements | 978.0 | 873.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 344.4 | 306.9 | 1.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,480.0 | 71,610.0 | 1.12× faster |
| integer equal | 1,024 elements, int64 | 727.4 | 646.6 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 18,300.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,450.0 | 18,150.0 | 1.13× faster |
| integer divmod | 1,024 elements, int64 | 8,950.4 | 7,927.9 | 1.13× faster |
| exp | 1,024 elements | 5,613.0 | 4,943.0 | 1.14× faster |
| operator.divmod | 1,024 elements | 9,451.9 | 8,322.7 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,800.0 | 18,300.0 | 1.14× faster |
| Array method: tolist | 3 elements | 148.3 | 130.2 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,161.0 | 68,346.5 | 1.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,150.0 | 3,600.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,375.0 | 5,510.0 | 1.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,700.0 | 1.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,700.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,700.0 | 17,800.0 | 1.16× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 18,158.5 | 15,548.0 | 1.17× faster |
| floor divide | 1,024 elements | 15,137.5 | 12,945.0 | 1.17× faster |
| sin out | 512 elements | 2,930.0 | 2,500.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,749.0 | 59,453.5 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 3,300.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,862.0 | 47,207.0 | 1.18× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,450.0 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,200.0 | 17,800.0 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,200.0 | 17,750.0 | 1.19× faster |
| expm1 | 1,024 elements | 6,269.5 | 5,249.0 | 1.19× faster |
| left shift | 1,024 elements | 1,673.2 | 1,400.3 | 1.19× faster |
| integer not equal | 1,024 elements, int64 | 774.7 | 647.4 | 1.20× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,325.0 | 11,110.0 | 1.20× faster |
| integer less | 1,024 elements, int64 | 779.4 | 648.0 | 1.20× faster |
| integer greater | 1,024 elements, int64 | 781.2 | 645.1 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 205.0 | 169.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 3,050.0 | 1.21× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,700.0 | 1.22× faster |
| integer greater equal | 1,024 elements, int64 | 802.8 | 659.7 | 1.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,600.0 | 4,600.0 | 1.22× faster |
| integer less equal | 1,024 elements, int64 | 793.5 | 647.6 | 1.23× faster |
| amin | 1,024 elements | 1,550.7 | 1,264.9 | 1.23× faster |
| greater equal | 1,024 elements | 742.5 | 604.5 | 1.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 17,500.0 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,830.0 | 3,110.0 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 4,300.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 254.5 | 205.5 | 1.24× faster |
| interp | 1,024 elements | 7,832.5 | 6,299.0 | 1.24× faster |
| power | 1,024 elements | 17,200.0 | 13,798.0 | 1.25× faster |
| pow | 1,024 elements | 17,460.5 | 13,988.0 | 1.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: bincount weights | 512 elements | 1,075.0 | 860.0 | 1.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,400.0 | 17,100.0 | 1.25× faster |
| less equal | 1,024 elements | 744.4 | 594.5 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,950.0 | 1.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.0 | 17,600.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,400.0 | 17,800.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,900.0 | 17,400.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 4,050.0 | 1.26× faster |
| random.uniform | 1,024 elements | 9,412.5 | 7,468.0 | 1.26× faster |
| amax | 1,024 elements | 1,564.2 | 1,240.9 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,510.0 | 10,690.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.0 | 3,900.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,300.0 | 7,300.0 | 1.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,800.0 | 17,100.0 | 1.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 5,000.0 | 1.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 4,600.0 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,400.0 | 7,300.0 | 1.29× faster |
| operator.left shift | 1,024 elements | 1,751.9 | 1,358.7 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,600.0 | 16,750.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,550.0 | 7,400.0 | 1.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 831.6 | 644.2 | 1.29× faster |
| integer operator.equal | 1,024 elements, int64 | 832.4 | 643.9 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,400.0 | 1.29× faster |
| integer operator.less | 1,024 elements, int64 | 834.1 | 644.1 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,800.0 | 16,800.0 | 1.30× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,470.0 | 1,130.0 | 1.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 3,300.0 | 1.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,900.0 | 1.31× faster |
| clip | 1,024 elements | 2,754.1 | 2,103.8 | 1.31× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,480.0 | 1,130.0 | 1.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,500.0 | 1.31× faster |
| isinf | 1,024 elements | 928.5 | 706.0 | 1.32× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,590.0 | 3,490.0 | 1.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,400.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,150.0 | 6,900.0 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 17,100.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,600.0 | 7,200.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,200.0 | 6,900.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 3,000.0 | 1.33× faster |
| in-place floor divide | 1,024 elements | 2,000.0 | 1,500.0 | 1.33× faster |
| bincount | 1,024 elements | 1,530.0 | 1,147.5 | 1.33× faster |
| Output reuse: divide | 512 × 3, float64 | 1,430.0 | 1,070.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,700.0 | 7,250.0 | 1.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.0 | 3,400.0 | 1.34× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,580.0 | 1,180.0 | 1.34× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,300.0 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 178.0 | 132.5 | 1.34× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,100.0 | 7,500.0 | 1.35× faster |
| integer operator.greater equal | 1,024 elements, int64 | 863.1 | 640.5 | 1.35× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 15,200.0 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,050.0 | 3,000.0 | 1.35× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,850.0 | 1.35× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 8,800.0 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,200.0 | 1.36× faster |
| arctan2 | 1,024 elements | 13,982.0 | 10,287.0 | 1.36× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 6,600.0 | 1.36× faster |
| integer operator.greater | 1,024 elements, int64 | 880.3 | 643.1 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 7,300.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,950.0 | 3,600.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 370.0 | 1.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,735.0 | 20,750.0 | 1.38× faster |
| integer operator.less equal | 1,024 elements, int64 | 890.9 | 642.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 3,600.0 | 1.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,500.0 | 12,600.0 | 1.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 13,100.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,300.0 | 1.39× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,585.0 | 4,720.0 | 1.40× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 20,800.0 | 14,900.0 | 1.40× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,305.0 | 4,505.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: arctan | 8 × 3, float64 | 505.0 | 360.0 | 1.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,100.0 | 12,900.0 | 1.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,950.0 | 14,900.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 4,550.0 | 1.41× faster |
| float64 | scalar 3 | 128.0 | 91.0 | 1.41× faster |
| Output reuse: square | 512 × 3, float64 | 800.0 | 565.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,700.0 | 12,500.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,600.0 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 360.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,450.0 | 1.42× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 380.0 | 1.42× faster |
| count nonzero | 1,024 elements | 1,031.0 | 723.5 | 1.43× faster |
| Array method: reshape | 1,024 elements | 221.6 | 155.2 | 1.43× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,640.0 | 17,955.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| pow | 3 elements | 475.7 | 332.6 | 1.43× faster |
| power | 3 elements | 470.7 | 329.1 | 1.43× faster |
| float64 | scalar 1,024 | 129.5 | 90.5 | 1.43× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,050.0 | 9,095.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,750.0 | 3,300.0 | 1.44× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| iterable | 1,024 elements | 123.0 | 85.0 | 1.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,735.0 | 1,890.0 | 1.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 15,100.0 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,600.0 | 13,500.0 | 1.45× faster |
| right shift | 1,024 elements | 1,995.3 | 1,371.0 | 1.46× faster |
| iterable | 3 elements | 124.5 | 85.5 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,950.0 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,200.0 | 13,850.0 | 1.46× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 11,600.0 | 1.46× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| integer negative | 1,024 elements, int64 | 682.7 | 466.1 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 4,300.0 | 1.47× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,700.0 | 13,350.0 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,250.0 | 13,700.0 | 1.48× faster |
| Array method: transpose | 3 elements | 292.0 | 197.5 | 1.48× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 3,650.0 | 1.48× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 10,200.0 | 1.48× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 8,600.0 | 1.49× faster |
| integer operator.negative | 1,024 elements, int64 | 664.8 | 444.7 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,400.0 | 1.50× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 120.0 | 1.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,260.0 | 840.0 | 1.50× faster |
| sinh | 1,024 elements | 8,573.5 | 5,715.0 | 1.50× faster |
| fromiter | 1,024 elements | 18,103.0 | 12,050.0 | 1.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,220.0 | 810.0 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,183.3 | 5,409.5 | 1.51× faster |
| integer maximum | 1,024 elements, int64 | 765.3 | 505.5 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,500.0 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,900.0 | 1.52× faster |
| operator.right shift | 1,024 elements | 2,144.6 | 1,410.7 | 1.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 4,200.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 3,700.0 | 1.53× faster |
| Output reuse: exp | 8 × 3, float64 | 490.0 | 320.0 | 1.53× faster |
| Arguments: fromiter count | 512 Python integers | 8,760.0 | 5,715.0 | 1.53× faster |
| operator.floordiv | 1,024 elements | 8,282.4 | 5,401.6 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,500.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,550.0 | 2,300.0 | 1.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,700.0 | 1.56× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 900.0 | 1.56× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,210.0 | 1,420.0 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 405.0 | 260.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,400.0 | 1.56× faster |
| copysign | 1,024 elements | 2,689.0 | 1,721.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,750.0 | 2,400.0 | 1.56× faster |
| random.randint | 1,024 elements | 12,299.5 | 7,857.5 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,700.0 | 1.57× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,980.0 | 1,900.0 | 1.57× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,550.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 4,200.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 821.9 | 521.9 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,600.0 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 12,700.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,400.0 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,990.0 | 3,780.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,650.0 | 2,300.0 | 1.59× faster |
| Array method: reshape | 3 elements | 221.1 | 139.3 | 1.59× faster |
| log2 | 1,024 elements | 9,074.0 | 5,710.5 | 1.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 432.3 | 271.9 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 2,700.0 | 1.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,800.0 | 16,200.0 | 1.59× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,195.0 | 750.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 4,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 810.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,300.0 | 1.61× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,650.0 | 1,650.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| atleast 1d | 1,024 elements | 302.0 | 188.0 | 1.61× faster |
| random.seed | seed value | 1,531.5 | 951.0 | 1.61× faster |
| arange | 1,024 elements | 769.3 | 476.5 | 1.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,000.0 | 16,100.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,400.0 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,530.0 | 945.0 | 1.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,600.0 | 15,800.0 | 1.62× faster |
| atleast 1d | 3 elements | 301.5 | 186.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,450.0 | 13,200.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,300.0 | 13,700.0 | 1.63× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,580.0 | 970.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,350.0 | 13,700.0 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 10,100.0 | 1.63× faster |
| Array method: ravel | 1,024 elements | 153.5 | 93.9 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,200.0 | 15,400.0 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| var | 1,024 elements | 10,641.0 | 6,490.0 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 264.0 | 161.0 | 1.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,100.0 | 15,300.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,600.0 | 15,600.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,500.0 | 13,100.0 | 1.64× faster |
| Array method: ravel | 3 elements | 154.3 | 93.8 | 1.64× faster |
| multiply | 3 elements | 414.5 | 251.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 3,450.0 | 1.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,000.0 | 12,100.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,050.0 | 15,150.0 | 1.65× faster |
| bitwise xor | 1,024 elements | 1,133.6 | 685.5 | 1.65× faster |
| add | 3 elements | 434.0 | 262.3 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.0 | 235.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,400.0 | 15,300.0 | 1.66× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,208.7 | 2,534.1 | 1.66× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,450.0 | 11,100.0 | 1.66× faster |
| subtract | 1,024 elements | 769.5 | 462.5 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 3,600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| flip | 1,024 elements | 459.0 | 275.0 | 1.67× faster |
| frombuffer.writable | 3 elements | 272.5 | 163.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,900.0 | 11,300.0 | 1.67× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 920.0 | 550.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,700.0 | 4,600.0 | 1.67× faster |
| flip | 3 elements | 458.0 | 273.5 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,100.0 | 1.68× faster |
| bitwise and | 1,024 elements | 1,148.7 | 684.4 | 1.68× faster |
| Arguments: take clip | 8 × 3, float64 | 1,110.0 | 660.0 | 1.68× faster |
| Output reuse: sinh | 8 × 3, float64 | 555.0 | 330.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| diagonal | 32 × 32 | 686.0 | 406.5 | 1.69× faster |
| subtract | 3 elements | 419.2 | 248.3 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 8,400.0 | 1.69× faster |
| mod | 3 elements | 460.1 | 271.3 | 1.70× faster |
| Output reuse: cos | 8 × 3, float64 | 475.0 | 280.0 | 1.70× faster |
| Array method: prod | 1,024 elements | 1,889.5 | 1,113.5 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 3,300.0 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 1,012.7 | 596.6 | 1.70× faster |
| multiply | 1,024 elements | 785.1 | 462.5 | 1.70× faster |
| remainder | 3 elements | 461.3 | 271.5 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,175.0 | 14,775.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,500.0 | 4,400.0 | 1.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,700.0 | 8,600.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,250.0 | 1,900.0 | 1.71× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,175.0 | 15,300.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,850.0 | 2,250.0 | 1.71× faster |
| Output reuse: invert | 512 × 3, int64 | 1,165.0 | 680.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,600.0 | 12,600.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,700.0 | 10,900.0 | 1.72× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,440.0 | 14,805.0 | 1.72× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,600.0 | 13,100.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,150.0 | 11,100.0 | 1.73× faster |
| linalg.norm | 1,024 elements | 1,442.1 | 835.6 | 1.73× faster |
| frombuffer | 1,024 elements | 278.0 | 161.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.0 | 13,200.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,050.0 | 2,900.0 | 1.74× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,010.0 | 580.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,300.0 | 10,500.0 | 1.74× faster |
| add | 1,024 elements | 785.6 | 450.5 | 1.74× faster |
| sin | 1,024 elements | 4,375.0 | 2,508.8 | 1.74× faster |
| copysign | 3 elements | 429.0 | 246.0 | 1.74× faster |
| zeros | 1,024 elements | 336.8 | 192.9 | 1.75× faster |
| diagonal | 1 × 3 | 690.0 | 394.5 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sin out | 8 elements | 420.0 | 240.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: power | 8 × 3, float64 | 1,050.0 | 600.0 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,117.8 | 638.4 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,900.0 | 12,500.0 | 1.75× faster |
| frombuffer | 3 elements | 279.0 | 159.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 3,700.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| array equal | 1,024 elements | 2,007.5 | 1,140.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 740.0 | 420.0 | 1.76× faster |
| nvarray | 3 elements | 187.5 | 106.4 | 1.76× faster |
| Output reuse: add | 512 × 3, float64 | 1,040.0 | 590.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 3,755.2 | 2,127.7 | 1.76× faster |
| Output reuse: floor divide | 8 × 3, float64 | 990.0 | 560.0 | 1.77× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: square | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| concatenate | 3 elements | 797.0 | 448.5 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| negative | 1,024 elements | 715.1 | 401.9 | 1.78× faster |
| Output reuse: radians | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 3,000.0 | 1.78× faster |
| zeros | 3 elements | 192.1 | 107.7 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 3,300.0 | 1.79× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,800.0 | 13,850.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 430.0 | 1.79× faster |
| floor divide | 3 elements | 478.4 | 266.8 | 1.79× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,040.0 | 580.0 | 1.79× faster |
| signbit | 1,024 elements | 1,007.5 | 561.5 | 1.79× faster |
| Output reuse: abs | 512 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| unique | 1,024 elements | 13,972.5 | 7,776.3 | 1.80× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,225.0 | 7,350.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,000.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| fromiter | 3 elements | 618.5 | 343.5 | 1.80× faster |
| log1p | 3 elements | 411.0 | 228.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,904.9 | 3,829.2 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 3,100.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 390.0 | 215.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 5,400.0 | 1.81× faster |
| empty | 3 elements | 185.3 | 102.0 | 1.82× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,745.0 | 7,010.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,707.1 | 1,482.8 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 2,700.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 3,600.0 | 1.83× faster |
| in-place power | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,120.0 | 12,610.0 | 1.83× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,120.0 | 610.0 | 1.84× faster |
| trunc | 3 elements | 417.0 | 227.0 | 1.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,710.0 | 930.0 | 1.84× faster |
| Arguments: empty like shape | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,550.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 1,000.0 | 1.85× faster |
| absolute | 1,024 elements | 739.8 | 399.7 | 1.85× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 410.0 | 1.85× faster |
| abs | 1,024 elements | 748.0 | 403.4 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,150.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,900.0 | 1.86× faster |
| fabs | 3 elements | 393.5 | 211.0 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,613.7 | 1,401.2 | 1.87× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 750.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,900.0 | 5,300.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 1,900.0 | 1.87× faster |
| ndim | 1,024 elements | 204.0 | 109.0 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,093.4 | 583.5 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| normalize | 1,024 elements | 3,038.8 | 1,620.4 | 1.88× faster |
| interp.periodic | 1,024 elements | 49,954.0 | 26,610.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,300.0 | 1.88× faster |
| ndim | 3 elements | 204.0 | 108.5 | 1.88× faster |
| sinh | 3 elements | 405.5 | 215.5 | 1.88× faster |
| Arguments: fromiter count | 8 Python integers | 800.0 | 425.0 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,210.9 | 642.8 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,200.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 370.0 | 1.89× faster |
| divide | 3 elements | 430.5 | 227.5 | 1.89× faster |
| fmin | 3 elements | 467.5 | 247.0 | 1.89× faster |
| fmax | 3 elements | 455.0 | 240.0 | 1.90× faster |
| squeeze | 1 × 3 | 386.0 | 203.5 | 1.90× faster |
| isscalar | 3 elements | 634.0 | 334.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,000.0 | 1.90× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 1,000.0 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 2,760.8 | 1,452.5 | 1.90× faster |
| size | 3 elements | 249.0 | 131.0 | 1.90× faster |
| true divide | 3 elements | 414.0 | 217.7 | 1.90× faster |
| var | 3 elements | 9,218.0 | 4,843.5 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,100.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,091.5 | 1,097.7 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,200.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,150.0 | 1.91× faster |
| operator.xor | 1,024 elements | 1,286.5 | 674.4 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,250.0 | 2,750.0 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.0 | 390.0 | 1.92× faster |
| empty like | 3 elements | 341.0 | 177.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,079.4 | 1,076.5 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| rint | 3 elements | 401.0 | 207.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,200.0 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,300.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| cos | 1,024 elements | 4,378.5 | 2,254.8 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,400.0 | 14,100.0 | 1.94× faster |
| expm1 | 3 elements | 402.5 | 207.0 | 1.94× faster |
| size | 1,024 elements | 249.0 | 127.5 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,970.0 | 1,520.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,200.0 | 1.95× faster |
| square | 3 elements | 414.5 | 212.0 | 1.96× faster |
| 3D vector addition | pre-existing rows | 476.0 | 243.3 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,500.0 | 2,800.0 | 1.96× faster |
| log | 3 elements | 400.0 | 203.5 | 1.97× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,850.0 | 940.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 3,200.0 | 1.97× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,910.0 | 14,170.0 | 1.97× faster |
| integer multiply | 1,024 elements, int64 | 1,095.2 | 555.8 | 1.97× faster |
| 2D vector addition | pre-existing rows | 473.2 | 240.1 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,550.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,550.0 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 478.4 | 242.6 | 1.97× faster |
| isscalar | 1,024 elements | 636.5 | 321.5 | 1.98× faster |
| log10 | 3 elements | 401.0 | 202.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,150.0 | 3,600.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 3,600.0 | 1.99× faster |
| mod | 1,024 elements | 14,490.0 | 7,275.7 | 1.99× faster |
| remainder | 1,024 elements | 14,524.5 | 7,274.5 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| nvarray | 1,024 elements | 333.0 | 166.4 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 477.9 | 238.4 | 2.00× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 7,100.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,500.0 | 5,200.0 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 5,628.3 | 2,785.7 | 2.02× faster |
| atleast 2d | 3 elements | 555.5 | 274.5 | 2.02× faster |
| atleast 2d | 1,024 elements | 556.5 | 274.5 | 2.03× faster |
| integer operator.power | 1,024 elements, int64 | 2,207.8 | 1,086.9 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,100.0 | 2.03× faster |
| array | 3 elements | 370.7 | 182.3 | 2.03× faster |
| arctan | 3 elements | 398.0 | 195.5 | 2.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 7,600.0 | 2.04× faster |
| matmul | 1,024 elements | 1,017.9 | 499.0 | 2.04× faster |
| exp | 3 elements | 404.0 | 197.5 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 3,600.0 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 900.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| rad2deg | 3 elements | 393.7 | 191.1 | 2.06× faster |
| concatenate | 1,024 elements | 1,298.0 | 630.0 | 2.06× faster |
| fmin.different | 3 elements | 417.5 | 202.5 | 2.06× faster |
| Output reuse: expm1 | 8 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,880.0 | 1,880.0 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 479.3 | 232.1 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,050.0 | 2.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,550.0 | 750.0 | 2.07× faster |
| log2 | 3 elements | 414.0 | 200.0 | 2.07× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| empty | 1,024 elements | 233.2 | 112.5 | 2.07× faster |
| degrees | 3 elements | 394.5 | 189.8 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,100.0 | 8,700.0 | 2.08× faster |
| arcsin | 3 elements | 417.5 | 200.5 | 2.08× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| array equiv | 1,024 elements | 2,538.0 | 1,218.0 | 2.08× faster |
| bitwise or | 1,024 elements | 1,165.2 | 558.9 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,610.0 | 1,250.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,600.0 | 12,200.0 | 2.10× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,690.0 | 2,710.0 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 2,000.0 | 2.10× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,500.0 | 8,300.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,350.0 | 8,700.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| 3D vector subtraction | pre-existing rows | 480.5 | 227.5 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,550.0 | 8,300.0 | 2.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 7,850.0 | 2.11× faster |
| deg2rad | 3 elements | 393.0 | 185.8 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,605.0 | 750.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| radians | 3 elements | 396.3 | 184.3 | 2.15× faster |
| Array method: flatten | 3 elements | 286.5 | 133.0 | 2.15× faster |
| prod | 1,024 elements | 2,572.0 | 1,193.0 | 2.16× faster |
| bitwise invert | 1,024 elements | 1,050.9 | 487.3 | 2.16× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 185.0 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,930.0 | 2,280.0 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,750.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,650.0 | 11,800.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 446.9 | 205.5 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 740.0 | 340.0 | 2.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 740.0 | 340.0 | 2.18× faster |
| bitwise not | 1,024 elements | 1,057.4 | 485.5 | 2.18× faster |
| square | 1,024 elements | 751.5 | 345.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,100.0 | 2,800.0 | 2.18× faster |
| Array method: copy | 3 elements | 286.9 | 131.4 | 2.18× faster |
| Output reuse: negative | 8 × 3, float64 | 415.0 | 190.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 448.8 | 205.4 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.0 | 11,800.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,100.5 | 502.1 | 2.19× faster |
| Arguments: bincount weights | 8 elements | 570.0 | 260.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 2,550.0 | 2.20× faster |
| invert | 1,024 elements | 1,068.2 | 486.1 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,800.0 | 11,700.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,800.0 | 2.21× faster |
| logical or | 3 elements | 422.8 | 190.9 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,550.0 | 1,600.0 | 2.22× faster |
| bincount | 3 elements | 453.0 | 204.0 | 2.22× faster |
| sqrt out | 8 elements | 400.0 | 180.0 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 453.3 | 203.9 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,100.0 | 2.23× faster |
| logical xor | 3 elements | 441.5 | 198.0 | 2.23× faster |
| arcsinh | 3 elements | 425.0 | 190.5 | 2.23× faster |
| integer not equal | 3 elements, int64 | 415.0 | 185.9 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,900.0 | 850.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,650.0 | 7,000.0 | 2.24× faster |
| nanmax | 1,024 elements, finite/NaN | 3,158.0 | 1,412.5 | 2.24× faster |
| integer less | 3 elements, int64 | 414.7 | 184.7 | 2.25× faster |
| where(condition): 2d | 512 × 2 | 6,410.0 | 2,850.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| integer less equal | 3 elements, int64 | 412.1 | 182.9 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 414.0 | 183.7 | 2.25× faster |
| nanmin | 1,024 elements, finite/NaN | 3,197.5 | 1,414.0 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,900.0 | 840.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,204.4 | 529.9 | 2.27× faster |
| integer greater | 3 elements, int64 | 414.6 | 182.4 | 2.27× faster |
| array split | 1,024 elements | 6,505.5 | 2,860.0 | 2.27× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,550.0 | 1,120.0 | 2.28× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,480.0 | 650.0 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,100.0 | 11,000.0 | 2.28× faster |
| integer power | 3 elements, int64 | 404.6 | 177.3 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,250.0 | 11,050.0 | 2.29× faster |
| integer equal | 3 elements, int64 | 413.9 | 181.1 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| cumprod | 1,024 elements | 5,104.4 | 2,232.2 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,200.0 | 11,000.0 | 2.29× faster |
| empty like | 1,024 elements | 381.5 | 166.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,300.0 | 11,000.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 650.0 | 2.31× faster |
| integer pow | 3 elements, int64 | 413.0 | 178.7 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: hypot | 8 × 3, float64 | 740.0 | 320.0 | 2.31× faster |
| round.decimals | 3 elements | 2,632.0 | 1,135.0 | 2.32× faster |
| left shift | 3 elements | 427.0 | 184.1 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,500.0 | 2.32× faster |
| greater | 3 elements | 442.2 | 190.4 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,550.0 | 2.32× faster |
| Output reuse: concatenate | 8 × 3, float64 | 930.0 | 400.0 | 2.33× faster |
| Output reuse: stack | 512 × 3, float64 | 8,510.0 | 3,660.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,150.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| less | 3 elements | 447.1 | 191.6 | 2.33× faster |
| greater equal | 3 elements | 447.6 | 191.7 | 2.33× faster |
| sin | 3 elements | 400.1 | 171.3 | 2.34× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 540.0 | 230.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,700.0 | 2,000.0 | 2.35× faster |
| tan | 3 elements | 398.0 | 169.1 | 2.35× faster |
| less equal | 3 elements | 443.0 | 188.2 | 2.35× faster |
| arctan2 | 3 elements | 476.6 | 202.3 | 2.36× faster |
| integer add | 3 elements, int64 | 427.0 | 180.6 | 2.36× faster |
| right shift | 3 elements | 420.3 | 177.5 | 2.37× faster |
| bitwise and | 3 elements | 429.6 | 181.3 | 2.37× faster |
| around.decimals | 3 elements | 2,581.5 | 1,088.0 | 2.37× faster |
| isinf | 3 elements | 393.0 | 165.5 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,700.0 | 2,400.0 | 2.38× faster |
| isnan | 3 elements | 399.0 | 168.0 | 2.38× faster |
| bitwise xor | 3 elements | 426.4 | 179.2 | 2.38× faster |
| not equal | 3 elements | 439.5 | 184.7 | 2.38× faster |
| integer operator.invert | 1,024 elements, int64 | 1,065.1 | 447.6 | 2.38× faster |
| isfinite | 3 elements | 401.0 | 168.5 | 2.38× faster |
| dot | 1,024 elements | 850.4 | 357.1 | 2.38× faster |
| Output reuse: remainder | 8 × 3, float64 | 990.0 | 415.0 | 2.39× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,670.0 | 700.0 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| signbit | 3 elements | 410.0 | 171.5 | 2.39× faster |
| column stack | 1,024 elements | 3,429.5 | 1,434.5 | 2.39× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| integer subtract | 3 elements, int64 | 428.3 | 178.8 | 2.40× faster |
| split | 1,024 elements | 7,164.5 | 2,985.5 | 2.40× faster |
| integer multiply | 3 elements, int64 | 433.9 | 180.8 | 2.40× faster |
| Array method: astype | 3 elements | 383.9 | 159.9 | 2.40× faster |
| Array method: astype | 1,024 elements | 1,096.4 | 456.3 | 2.40× faster |
| bitwise or | 3 elements | 439.5 | 182.8 | 2.40× faster |
| equal | 3 elements | 460.4 | 190.9 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 473.2 | 196.1 | 2.41× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,425.0 | 13,425.0 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,450.0 | 600.0 | 2.42× faster |
| cos | 3 elements | 403.4 | 166.2 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,410.0 | 2,630.0 | 2.44× faster |
| copy | 3 elements | 497.0 | 203.0 | 2.45× faster |
| ceil | 3 elements | 403.4 | 164.7 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| transpose | 16 × 64 | 383.0 | 155.5 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| inner | 1,024 elements | 1,032.0 | 418.0 | 2.47× faster |
| maximum | 3 elements | 448.0 | 181.4 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| floor | 3 elements | 405.5 | 164.1 | 2.47× faster |
| hypot | 3 elements | 435.7 | 176.1 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,100.0 | 2.48× faster |
| tan | 1,024 elements | 6,317.9 | 2,543.3 | 2.48× faster |
| arccos | 3 elements | 412.3 | 165.9 | 2.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,420.0 | 12,240.0 | 2.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 7,000.0 | 2.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,050.0 | 2.49× faster |
| squared length | 1,024 elements | 862.3 | 346.2 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,000.0 | 2,400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| logical and | 3 elements | 445.0 | 177.9 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 473.7 | 189.1 | 2.51× faster |
| Output reuse: round | 8 × 3, float64 | 1,080.0 | 430.0 | 2.51× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,900.0 | 2.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,740.0 | 1,480.0 | 2.53× faster |
| minimum | 3 elements | 434.9 | 171.9 | 2.53× faster |
| squeeze | 1 × 16 × 64 | 377.5 | 149.0 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,000.0 | 2.55× faster |
| arange | 3 elements | 444.2 | 174.0 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 453.1 | 176.7 | 2.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 350.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| integer divmod | 3 elements, int64 | 1,065.2 | 411.9 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,500.0 | 2,900.0 | 2.59× faster |
| operator.divmod | 3 elements | 1,187.4 | 458.5 | 2.59× faster |
| array split | 3 elements | 5,737.5 | 2,214.0 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| transpose | 1 × 3 | 382.5 | 147.0 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 7,870.0 | 3,020.0 | 2.61× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 434.0 | 166.5 | 2.61× faster |
| integer operator.remainder | 3 elements, int64 | 482.8 | 184.8 | 2.61× faster |
| operator.matmul | 1,024 elements | 1,052.0 | 402.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| operator.floordiv | 3 elements | 504.8 | 192.1 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.0 | 5,050.0 | 2.63× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,640.0 | 1,760.0 | 2.64× faster |
| squared distance | 1,024 elements | 1,885.6 | 715.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,700.0 | 6,700.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| shape | 3 elements | 229.0 | 86.0 | 2.66× faster |
| count nonzero | 3 elements | 306.5 | 115.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| Output reuse: subtract | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| Output reuse: amin | 512 × 3, float64 | 15,310.0 | 5,740.0 | 2.67× faster |
| nonzero | 3 elements | 574.0 | 214.5 | 2.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,050.0 | 4,500.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| Array method: flatten | 1,024 elements | 545.8 | 203.2 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| result type | 3 elements | 211.8 | 78.6 | 2.69× faster |
| shape | 1,024 elements | 228.0 | 84.5 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 2,700.0 | 2.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: add | 8 × 3, float64 | 650.0 | 240.0 | 2.71× faster |
| bitwise not | 3 elements | 394.2 | 145.4 | 2.71× faster |
| Output reuse: amax | 512 × 3, float64 | 15,320.0 | 5,650.0 | 2.71× faster |
| integer positive | 3 elements, int64 | 387.0 | 142.7 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,040.0 | 1,120.0 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 6,550.0 | 2.72× faster |
| split | 3 elements | 6,355.5 | 2,338.5 | 2.72× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,060.0 | 390.0 | 2.72× faster |
| result type | 1,024 elements | 211.8 | 77.7 | 2.73× faster |
| integer operator.less equal | 3 elements, int64 | 459.2 | 168.2 | 2.73× faster |
| Array method: copy | 1,024 elements | 548.7 | 200.7 | 2.73× faster |
| interp.unordered | 1,024 elements | 37,461.0 | 13,694.5 | 2.74× faster |
| Arguments: searchsorted right | 512 elements | 1,095.0 | 400.0 | 2.74× faster |
| Output reuse: divide | 8 × 3, float64 | 630.0 | 230.0 | 2.74× faster |
| bitwise invert | 3 elements | 398.0 | 145.3 | 2.74× faster |
| linspace: dtype=float64 | 512 samples | 6,140.0 | 2,240.0 | 2.74× faster |
| invert | 3 elements | 396.4 | 144.6 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,400.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,900.0 | 690.0 | 2.75× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,048.0 | 12,354.0 | 2.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,130.0 | 410.0 | 2.76× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,366.6 | 495.8 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,100.0 | 2.76× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,570.0 | 930.0 | 2.76× faster |
| integer absolute | 3 elements, int64 | 377.7 | 136.3 | 2.77× faster |
| nonzero | 1,024 elements | 4,355.0 | 1,571.5 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| unravel index | 3 elements | 897.5 | 323.0 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,600.0 | 2.78× faster |
| Array protocol: contains | 1,024 int64 elements | 2,172.9 | 781.0 | 2.78× faster |
| operator.right shift | 3 elements | 481.3 | 172.6 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| integer negative | 3 elements, int64 | 388.9 | 139.4 | 2.79× faster |
| positive | 3 elements | 399.8 | 143.3 | 2.79× faster |
| isneginf | 1,024 elements | 2,519.0 | 900.0 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| integer operator.equal | 3 elements, int64 | 471.1 | 167.9 | 2.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| operator.left shift | 3 elements | 485.3 | 172.5 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 465.9 | 165.6 | 2.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 465.1 | 164.9 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,000.0 | 4,250.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| integer minimum | 3 elements, int64 | 417.5 | 147.6 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 469.6 | 165.6 | 2.84× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 6,700.0 | 2.84× faster |
| operator.xor | 3 elements | 486.2 | 171.3 | 2.84× faster |
| integer abs | 3 elements, int64 | 392.6 | 138.3 | 2.84× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,590.0 | 560.0 | 2.84× faster |
| sign | 3 elements | 408.7 | 143.9 | 2.84× faster |
| integer maximum | 3 elements, int64 | 420.9 | 147.3 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: fmax | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| integer subtract | 1,024 elements, int64 | 1,123.1 | 390.7 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 469.0 | 163.1 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 466.5 | 161.9 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,750.0 | 1,300.0 | 2.88× faster |
| Array protocol: iter | 1,024 int64 elements | 33,930.5 | 11,734.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 2,000.0 | 2.90× faster |
| logical not | 3 elements | 403.8 | 139.2 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 468.7 | 161.5 | 2.90× faster |
| Arguments: interp period | 512 elements | 20,555.0 | 7,080.0 | 2.90× faster |
| reshape | 1,024 elements | 719.0 | 247.5 | 2.91× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| Arguments: diff order axis | 512 × 3, float64 | 8,785.0 | 3,015.0 | 2.91× faster |
| array equal | 3 elements | 1,410.5 | 484.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,050.0 | 360.0 | 2.92× faster |
| integer operator.add | 3 elements, int64 | 473.3 | 162.1 | 2.92× faster |
| integer operator.subtract | 3 elements, int64 | 456.4 | 155.6 | 2.93× faster |
| integer operator.multiply | 3 elements, int64 | 457.4 | 155.0 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,100.0 | 4,100.0 | 2.95× faster |
| Output reuse: copysign | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 2,040.0 | 690.0 | 2.96× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,525.0 | 850.0 | 2.97× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 740.0 | 2.97× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,400.0 | 8,200.0 | 2.98× faster |
| indices | 32 × 32 | 3,744.5 | 1,254.5 | 2.98× faster |
| where | 1,024 elements | 2,204.4 | 738.4 | 2.99× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,950.0 | 4,000.0 | 2.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,300.0 | 8,400.0 | 3.01× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,820.0 | 1,260.0 | 3.03× faster |
| array equiv | 3 elements | 1,840.0 | 606.5 | 3.03× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,100.0 | 5,300.0 | 3.04× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 964.6 | 317.2 | 3.04× faster |
| Arguments: index range | 512 × 3, float64 | 28,910.0 | 9,505.0 | 3.04× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| negative | 3 elements | 414.6 | 136.1 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D vector absolute value | pre-existing rows | 410.1 | 134.5 | 3.05× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,390.0 | 780.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 3D vector absolute value | pre-existing rows | 413.5 | 134.8 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| flatnonzero | 1,024 elements | 4,901.0 | 1,595.5 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,300.0 | 5,300.0 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,000.0 | 3,900.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,000.0 | 3,900.0 | 3.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 962.5 | 312.5 | 3.08× faster |
| absolute | 3 elements | 413.3 | 133.9 | 3.09× faster |
| abs | 3 elements | 413.1 | 133.7 | 3.09× faster |
| integer add | 1,024 elements, int64 | 1,163.3 | 376.4 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D vector addition | indexed row, tuple as right operand | 973.1 | 313.3 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 946.7 | 304.6 | 3.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 450.0 | 3.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,000.0 | 2,250.0 | 3.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 847.9 | 272.2 | 3.11× faster |
| unique: return counts | 512 elements | 13,300.0 | 4,250.0 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,300.0 | 3,600.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,250.0 | 3,900.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: not equal | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| copy | 1,024 elements | 847.5 | 269.5 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 4,100.0 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 2,000.0 | 3.15× faster |
| diag | 3 elements | 1,109.5 | 352.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 4,250.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,000.0 | 3,800.0 | 3.16× faster |
| Output reuse: argmax | 8 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| arcsinh | 1,024 elements | 18,093.5 | 5,721.0 | 3.16× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,310.0 | 730.0 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 760.0 | 240.0 | 3.17× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,345.0 | 2,000.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,880.0 | 2,160.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| moveaxis | 16 × 64 | 2,315.5 | 726.0 | 3.19× faster |
| Output reuse: equal | 8 × 3, float64 | 670.0 | 210.0 | 3.19× faster |
| sqrt | 3 elements | 403.9 | 126.5 | 3.19× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 942.0 | 294.6 | 3.20× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 962.8 | 301.0 | 3.20× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| fliplr | 1,024 elements | 394.0 | 123.0 | 3.20× faster |
| 2D vector addition | indexed row, tuple as left operand | 956.6 | 298.5 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 7,095.0 | 2,210.0 | 3.21× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,002.4 | 311.9 | 3.21× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,150.0 | 4,700.0 | 3.22× faster |
| bool | scalar 1,024 | 272.5 | 84.5 | 3.22× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,002.5 | 310.6 | 3.23× faster |
| distance | 1,024 elements | 2,760.4 | 854.1 | 3.23× faster |
| Output reuse: argmin | 8 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,700.0 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,250.0 | 695.0 | 3.24× faster |
| Array method: all | 1,024 elements | 2,533.9 | 781.5 | 3.24× faster |
| Array method: prod | 3 elements | 749.0 | 231.0 | 3.24× faster |
| arccos | 1,024 elements | 6,782.1 | 2,091.3 | 3.24× faster |
| 3D vector addition | indexed row, tuple as left operand | 994.5 | 306.6 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 4,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 4,100.0 | 3.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| take | 1,024 elements | 4,408.5 | 1,355.0 | 3.25× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,310.0 | 710.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,400.0 | 3,500.0 | 3.26× faster |
| Output reuse: positive | 512 × 3, float64 | 945.0 | 290.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| reshape | 3 elements | 749.0 | 229.5 | 3.26× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 951.5 | 291.4 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| sort | 3 elements, non-monotonic | 964.0 | 295.0 | 3.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,016.6 | 310.9 | 3.27× faster |
| linspace: retstep=True | 512 samples | 5,710.0 | 1,740.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,900.0 | 3.28× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 986.5 | 300.5 | 3.28× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 225.0 | 3.29× faster |
| bool | scalar 3 | 277.0 | 84.0 | 3.30× faster |
| integer operator.positive | 3 elements, int64 | 409.4 | 124.1 | 3.30× faster |
| 2D vector unary plus | pre-existing rows | 429.0 | 130.0 | 3.30× faster |
| isclose | 1,024 elements | 18,599.5 | 5,631.0 | 3.30× faster |
| vstack | 1,024 elements | 3,132.0 | 946.5 | 3.31× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,865.0 | 865.0 | 3.31× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,305.0 | 4,620.0 | 3.31× faster |
| integer operator.invert | 3 elements, int64 | 409.7 | 123.5 | 3.32× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,158.4 | 348.9 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,800.0 | 3,850.0 | 3.32× faster |
| moveaxis | 1 × 3 | 2,366.0 | 711.5 | 3.33× faster |
| frombuffer.offset | 3 elements | 579.0 | 174.0 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 997.1 | 299.6 | 3.33× faster |
| 3D vector unary plus | pre-existing rows | 432.6 | 129.8 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 750.0 | 3.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,395.0 | 8,205.0 | 3.34× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 7,500.0 | 3.35× faster |
| fliplr | 3 elements | 395.0 | 118.0 | 3.35× faster |
| Output reuse: less | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Output reuse: greater | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| integer operator.negative | 3 elements, int64 | 419.5 | 125.1 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,031.4 | 307.2 | 3.36× faster |
| Array method: min | 3 elements | 680.2 | 202.3 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,800.0 | 3,800.0 | 3.37× faster |
| column stack | 3 elements | 2,216.0 | 657.5 | 3.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 800.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,043.9 | 309.3 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,500.0 | 3,400.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,400.0 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,900.0 | 3,800.0 | 3.39× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,300.0 | 4,200.0 | 3.40× faster |
| linspace: dtype=bool | 512 samples | 7,525.0 | 2,210.0 | 3.40× faster |
| broadcast arrays | 1,024 elements | 1,252.0 | 367.5 | 3.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,350.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,600.0 | 3,400.0 | 3.41× faster |
| integer operator.absolute | 3 elements, int64 | 406.8 | 119.2 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,350.0 | 4,200.0 | 3.42× faster |
| diff | 3 elements | 1,897.5 | 555.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| random.rand | 3 elements | 669.0 | 195.0 | 3.43× faster |
| eye | 32 × 32 | 1,660.5 | 484.0 | 3.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,500.0 | 3.43× faster |
| linspace: endpoint=False | 512 samples | 5,015.0 | 1,460.0 | 3.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,480.0 | 720.0 | 3.44× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 690.0 | 200.0 | 3.45× faster |
| diff | 1,024 elements | 2,498.0 | 723.0 | 3.46× faster |
| diag | 32 elements | 1,536.5 | 444.5 | 3.46× faster |
| isposinf | 1,024 elements | 3,078.5 | 888.5 | 3.46× faster |
| Array method: max | 3 elements | 700.0 | 202.0 | 3.47× faster |
| broadcast arrays | 3 elements | 1,292.5 | 372.5 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,700.0 | 3.47× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 361.0 | 104.0 | 3.47× faster |
| integer operator.add | 1,024 elements, int64 | 1,263.2 | 362.9 | 3.48× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,400.0 | 4,100.0 | 3.51× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,920.0 | 1,970.0 | 3.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 7,500.0 | 3.52× faster |
| Array method: sum | 1,024 elements | 984.6 | 278.9 | 3.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 4,100.0 | 3.54× faster |
| vstack | 3 elements | 2,347.0 | 660.5 | 3.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,250.0 | 630.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,000.0 | 3,350.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,370.0 | 935.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,700.0 | 3,800.0 | 3.61× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,805.0 | 500.0 | 3.61× faster |
| cumsum | 1,024 elements | 3,892.5 | 1,075.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,650.0 | 3,750.0 | 3.64× faster |
| trace | 32 × 32 | 1,198.0 | 329.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,550.0 | 700.0 | 3.64× faster |
| intp | scalar 3 | 312.5 | 85.5 | 3.65× faster |
| intp | scalar 1,024 | 313.0 | 85.5 | 3.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,950.0 | 3,800.0 | 3.67× faster |
| outer | 1,024 elements | 16,519.5 | 4,499.5 | 3.67× faster |
| Output reuse: stack | 8 × 3, float64 | 2,575.0 | 700.0 | 3.68× faster |
| int64 | scalar 3 | 307.5 | 83.5 | 3.68× faster |
| Output reuse: prod | 512 × 3, float64 | 6,290.0 | 1,705.0 | 3.69× faster |
| 2D vector negation | pre-existing rows | 444.7 | 120.4 | 3.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,400.0 | 920.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,200.0 | 3,300.0 | 3.70× faster |
| stack | 1,024 elements | 3,027.9 | 818.2 | 3.70× faster |
| divmod | 3 elements | 1,171.0 | 316.4 | 3.70× faster |
| allclose | 1,024 elements | 20,751.0 | 5,606.5 | 3.70× faster |
| 3D vector negation | pre-existing rows | 443.8 | 119.8 | 3.70× faster |
| int64 | scalar 1,024 | 307.5 | 83.0 | 3.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| flatnonzero | 3 elements | 1,095.0 | 294.5 | 3.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 624.8 | 166.5 | 3.75× faster |
| Output reuse: take | 512 × 3, float64 | 5,870.0 | 1,560.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,300.0 | 3,000.0 | 3.77× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,350.0 | 3,540.0 | 3.77× faster |
| frombuffer.offset | 1,024 elements | 667.5 | 177.0 | 3.77× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| trace | 1 × 3 | 1,200.5 | 317.0 | 3.79× faster |
| unique: return index | 512 elements | 15,770.0 | 4,145.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,785.0 | 730.0 | 3.82× faster |
| Arguments: take clip | 512 × 3, float64 | 5,810.0 | 1,520.0 | 3.82× faster |
| Arguments: index range | 8 × 3, float64 | 2,490.0 | 650.0 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| rollaxis | 1 × 3 | 717.0 | 186.5 | 3.84× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 650.0 | 3.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D vector subtraction | existing row, tuple as right operand | 760.0 | 196.7 | 3.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| eye | 2 × 2 | 1,442.5 | 371.5 | 3.88× faster |
| rollaxis | 16 × 64 | 722.5 | 184.5 | 3.92× faster |
| cross | 1,024 × 3 | 25,987.5 | 6,632.2 | 3.92× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,430.0 | 1,130.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,550.0 | 650.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| Array method: any | 3 elements | 1,459.0 | 371.0 | 3.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,550.0 | 3.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,290.0 | 1,090.0 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,360.0 | 345.0 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 1,065.0 | 270.0 | 3.94× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,500.0 | 2,900.0 | 3.97× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,560.0 | 1,140.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,640.0 | 410.0 | 4.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,250.0 | 560.0 | 4.02× faster |
| ravel multi index | 3 elements | 1,035.0 | 256.5 | 4.04× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,265.0 | 1,800.0 | 4.04× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,850.0 | 700.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| take | 3 elements | 1,039.0 | 252.5 | 4.11× faster |
| positive | 1,024 elements | 879.0 | 213.5 | 4.12× faster |
| meshgrid | two 32-element vectors | 12,929.0 | 3,134.5 | 4.12× faster |
| broadcast to | 1,024 elements | 2,383.5 | 577.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: radians | 512 × 3, float64 | 2,570.0 | 620.0 | 4.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,690.0 | 890.0 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,050.0 | 1,700.0 | 4.15× faster |
| broadcast to | 3 elements | 2,277.0 | 549.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,000.0 | 1,440.0 | 4.17× faster |
| 2D vector addition | existing row, tuple as right operand | 749.1 | 179.3 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,850.0 | 1,400.0 | 4.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,570.0 | 1,090.0 | 4.19× faster |
| ix  | 1,024 elements | 2,136.0 | 508.8 | 4.20× faster |
| identity | 2 × 2 | 1,694.0 | 403.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,500.0 | 4.20× faster |
| identity | 32 × 32 | 2,269.0 | 540.0 | 4.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,050.0 | 1,200.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 755.0 | 179.0 | 4.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,200.0 | 3,600.0 | 4.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 755.1 | 178.7 | 4.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,745.0 | 410.0 | 4.26× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 749.7 | 176.1 | 4.26× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,940.0 | 1,630.0 | 4.26× faster |
| expand dims | 1,024 elements | 1,431.5 | 335.0 | 4.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,710.0 | 400.0 | 4.28× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,800.0 | 5,800.0 | 4.28× faster |
| 2D vector addition | existing row, tuple as left operand | 755.8 | 176.6 | 4.28× faster |
| matmul | 3 elements | 882.6 | 206.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| rad2deg | 1,024 elements | 2,074.3 | 483.7 | 4.29× faster |
| 3D vector addition | existing row, tuple as right operand | 790.3 | 183.8 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,000.0 | 465.0 | 4.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as right operand | 796.4 | 184.3 | 4.32× faster |
| degrees | 1,024 elements | 2,090.9 | 483.2 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,040.0 | 470.0 | 4.34× faster |
| ix  | 3 elements | 2,147.9 | 494.7 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 800.7 | 184.1 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 797.1 | 183.2 | 4.35× faster |
| stack | 3 elements | 2,298.3 | 527.6 | 4.36× faster |
| integer positive | 1,024 elements, int64 | 878.8 | 201.5 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 784.7 | 179.7 | 4.37× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,360.0 | 2,140.0 | 4.37× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 793.9 | 181.4 | 4.38× faster |
| expand dims | 3 elements | 1,438.0 | 328.5 | 4.38× faster |
| 3D vector addition | existing row, tuple as left operand | 794.7 | 180.8 | 4.40× faster |
| 3D vector subtraction | existing row, tuple as left operand | 805.1 | 183.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 751.8 | 170.8 | 4.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,550.0 | 350.0 | 4.43× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,800.0 | 5,600.0 | 4.43× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,980.0 | 670.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 788.3 | 175.6 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| in-place left shift | 3 elements | 900.0 | 200.0 | 4.50× faster |
| full like | 3 elements | 1,143.5 | 253.0 | 4.52× faster |
| vecdot | 3 elements | 776.5 | 171.5 | 4.53× faster |
| full | 3 elements | 869.0 | 191.5 | 4.54× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,550.0 | 340.0 | 4.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,870.0 | 410.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| broadcast shapes | 3 elements | 1,315.0 | 287.5 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,780.0 | 1,700.0 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,290.0 | 1,590.0 | 4.58× faster |
| integer divide | 3 elements, int64 | 1,015.9 | 220.6 | 4.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,180.0 | 690.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| broadcast shapes | 1,024 elements | 1,321.0 | 284.5 | 4.64× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,445.0 | 310.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,900.0 | 5,100.0 | 4.69× faster |
| determinant | 32 × 32 | 10,914.0 | 2,327.4 | 4.69× faster |
| integer true divide | 3 elements, int64 | 1,020.7 | 217.2 | 4.70× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,600.0 | 2,040.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,390.0 | 1,565.0 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,520.0 | 320.0 | 4.75× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,600.0 | 4,750.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| std | 1,024 elements | 11,402.0 | 2,385.0 | 4.78× faster |
| all | 1,024 elements | 3,289.8 | 686.3 | 4.79× faster |
| where | 3 elements | 964.0 | 201.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,360.0 | 700.0 | 4.80× faster |
| Output reuse: mean | 512 × 3, float64 | 10,055.0 | 2,090.0 | 4.81× faster |
| interp.unordered | 3 elements | 943.5 | 196.0 | 4.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| interp | 3 elements | 1,013.5 | 208.0 | 4.87× faster |
| linalg.det | 32 × 32 | 11,264.0 | 2,309.4 | 4.88× faster |
| integer operator.positive | 1,024 elements, int64 | 927.9 | 188.8 | 4.91× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| full like | 1,024 elements | 1,485.0 | 302.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,430.0 | 1,915.0 | 4.92× faster |
| full | 1,024 elements | 1,167.0 | 236.0 | 4.94× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,535.0 | 310.0 | 4.95× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,965.0 | 5,840.0 | 4.96× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,885.0 | 5,800.0 | 4.98× faster |
| Array method: mean | 1,024 elements | 2,689.0 | 539.5 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: std | 512 × 3, float64 | 28,845.0 | 5,745.0 | 5.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,270.0 | 650.0 | 5.03× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,920.0 | 580.0 | 5.03× faster |
| searchsorted | 3 elements | 977.5 | 194.0 | 5.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,225.0 | 640.0 | 5.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,430.0 | 680.0 | 5.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,050.0 | 1,000.0 | 5.05× faster |
| Arguments: std correction | 512 × 3, float64 | 28,680.0 | 5,660.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,500.0 | 2,460.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,550.0 | 500.0 | 5.10× faster |
| Arguments: var ddof | 512 × 3, float64 | 27,200.0 | 5,330.0 | 5.10× faster |
| Arguments: var correction | 512 × 3, float64 | 27,790.0 | 5,410.0 | 5.14× faster |
| Arguments: unique equal nan | 512 elements | 13,665.0 | 2,660.0 | 5.14× faster |
| Array protocol: repr | 1,024 int64 elements | 32,212.0 | 6,259.1 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| repeat | 3 elements | 1,007.5 | 194.0 | 5.19× faster |
| Output reuse: var | 512 × 3, float64 | 27,505.0 | 5,290.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 896.6 | 172.4 | 5.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| hstack | 1,024 elements | 2,340.2 | 441.3 | 5.30× faster |
| argmax | 3 elements | 1,031.0 | 193.5 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| integer operator.true divide | 3 elements, int64 | 1,019.7 | 190.4 | 5.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,180.0 | 780.0 | 5.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,390.0 | 5,290.0 | 5.37× faster |
| fabs | 1,024 elements | 2,468.5 | 458.0 | 5.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,080.0 | 200.0 | 5.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,160.0 | 770.0 | 5.40× faster |
| array | 1,024 elements | 35,271.0 | 6,524.7 | 5.41× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,820.0 | 13,960.0 | 5.43× faster |
| argmin | 3 elements | 1,032.0 | 190.0 | 5.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,300.0 | 13,210.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 950.0 | 5.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,585.0 | 1,015.0 | 5.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,895.0 | 1,060.0 | 5.56× faster |
| zeros like: dtype=bool | 512 elements | 1,280.0 | 230.0 | 5.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,180.0 | 390.0 | 5.59× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,860.0 | 3,360.0 | 5.61× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,450.0 | 11,615.0 | 5.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,170.0 | 740.0 | 5.64× faster |
| meshgrid | two 3-element vectors | 11,595.5 | 2,050.0 | 5.66× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,405.0 | 3,420.0 | 5.67× faster |
| Array method: sum | 3 elements | 651.3 | 114.2 | 5.70× faster |
| repeat | 1,024 elements | 6,775.0 | 1,171.0 | 5.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| nansum | 1,024 elements, finite/NaN | 9,396.0 | 1,620.0 | 5.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,100.0 | 5.82× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,745.0 | 11,800.0 | 5.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,200.0 | 5.83× faster |
| sum | 1,024 elements | 1,681.6 | 286.8 | 5.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,990.0 | 1,870.0 | 5.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,705.0 | 800.0 | 5.88× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,570.0 | 1,110.0 | 5.92× faster |
| argsort | 3 elements, non-monotonic | 1,257.5 | 210.5 | 5.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 200.0 | 6.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,345.0 | 555.0 | 6.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.0 | 710.0 | 6.04× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,850.0 | 470.0 | 6.06× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,575.0 | 750.0 | 6.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 650.0 | 6.15× faster |
| Array method: mean | 3 elements | 2,286.0 | 370.0 | 6.18× faster |
| 2D vector cross product | pre-existing rows | 505.0 | 81.3 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| ravel multi index | 1,024 elements | 6,038.5 | 960.0 | 6.29× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,800.0 | 760.0 | 6.32× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,100.0 | 6.36× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,655.0 | 260.0 | 6.37× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,200.0 | 1,600.0 | 6.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| deg2rad | 1,024 elements | 2,139.4 | 333.9 | 6.41× faster |
| around | 3 elements | 1,157.0 | 180.5 | 6.41× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,450.0 | 3,800.0 | 6.43× faster |
| radians | 1,024 elements | 2,136.1 | 331.9 | 6.44× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,635.0 | 720.0 | 6.44× faster |
| ones | 1,024 elements | 1,208.3 | 187.6 | 6.44× faster |
| zeros like: dtype=int | 512 elements | 1,390.0 | 215.0 | 6.47× faster |
| operator.matmul | 3 elements | 912.5 | 140.5 | 6.49× faster |
| zeros like: dtype=int | 8 elements | 1,240.0 | 190.0 | 6.53× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 220.0 | 6.55× faster |
| inner | 3 elements | 903.5 | 138.0 | 6.55× faster |
| argwhere | 1,024 elements | 7,270.8 | 1,109.7 | 6.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,300.0 | 500.0 | 6.60× faster |
| Array method: all | 3 elements | 1,364.0 | 206.5 | 6.61× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,310.0 | 500.0 | 6.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 400.0 | 6.62× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,200.0 | 7,800.0 | 6.69× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,300.0 | 490.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,720.0 | 400.0 | 6.80× faster |
| Array method: any | 1,024 elements | 2,686.5 | 393.5 | 6.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,800.0 | 260.0 | 6.92× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,100.0 | 7,800.0 | 6.94× faster |
| Output reuse: amax | 8 × 3, float64 | 2,160.0 | 310.0 | 6.97× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,300.0 | 3,900.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,820.0 | 260.0 | 7.00× faster |
| Arguments: unique options | 512 elements | 33,055.0 | 4,715.0 | 7.01× faster |
| ones like | 3 elements | 1,305.0 | 186.0 | 7.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 2,100.0 | 7.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,250.0 | 600.0 | 7.08× faster |
| Output reuse: amin | 8 × 3, float64 | 2,200.0 | 310.0 | 7.10× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,590.0 | 1,060.0 | 7.16× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,020.0 | 280.0 | 7.21× faster |
| indices | 2 × 2 | 2,478.5 | 343.0 | 7.23× faster |
| ones like | 1,024 elements | 1,687.5 | 233.0 | 7.24× faster |
| prod | 3 elements | 1,442.5 | 199.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 2,000.0 | 7.25× faster |
| zeros like | 1,024 elements | 1,427.2 | 195.7 | 7.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,240.0 | 7,825.0 | 7.32× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,390.0 | 190.0 | 7.32× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,380.0 | 7,800.0 | 7.36× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,435.0 | 600.0 | 7.39× faster |
| Output reuse: prod | 8 × 3, float64 | 1,945.0 | 260.0 | 7.48× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,515.0 | 7,775.0 | 7.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,660.0 | 220.0 | 7.55× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,605.0 | 875.0 | 7.55× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,690.0 | 7,760.0 | 7.69× faster |
| mean | 1,024 elements | 3,101.0 | 402.0 | 7.71× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 307,980.0 | 39,925.0 | 7.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| mean function: out | 512 × 4 × 3, float64 | 58,850.0 | 7,590.0 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,635.0 | 7,900.0 | 7.80× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,235.0 | 285.0 | 7.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,055.0 | 7,500.0 | 7.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,655.0 | 7,420.0 | 7.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,930.0 | 7,450.0 | 7.91× faster |
| ones | 3 elements | 919.3 | 116.1 | 7.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,810.0 | 7,425.0 | 7.92× faster |
| Output reuse: sum | 8 × 3, float64 | 2,060.0 | 260.0 | 7.92× faster |
| round | 3 elements | 1,120.6 | 140.5 | 7.98× faster |
| hstack | 3 elements | 1,611.9 | 201.4 | 8.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,610.0 | 200.0 | 8.05× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,250.0 | 6,950.0 | 8.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,240.0 | 400.0 | 8.10× faster |
| cumsum | 3 elements | 1,494.0 | 183.0 | 8.16× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,760.0 | 215.0 | 8.19× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,320.0 | 645.0 | 8.25× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,725.0 | 690.0 | 8.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,150.0 | 500.0 | 8.30× faster |
| linspace | 1,024 elements | 5,979.5 | 720.3 | 8.30× faster |
| isneginf | 3 elements | 1,333.0 | 160.5 | 8.31× faster |
| random.uniform | 3 elements | 2,065.5 | 248.5 | 8.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,610.0 | 7,370.0 | 8.36× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,380.0 | 640.0 | 8.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,250.0 | 500.0 | 8.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,935.0 | 7,050.0 | 8.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,735.0 | 6,665.0 | 8.51× faster |
| tile | 1,024 elements | 3,120.5 | 366.0 | 8.53× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,210.0 | 610.0 | 8.54× faster |
| any | 3 elements | 2,211.5 | 256.0 | 8.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| unique: return index | 8 elements | 5,460.0 | 630.0 | 8.67× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 54,765.0 | 6,315.0 | 8.67× faster |
| linspace: dtype=int64 | 8 samples | 6,340.0 | 730.0 | 8.68× faster |
| diagflat | 32 elements | 4,608.5 | 528.0 | 8.73× faster |
| zeros like | 3 elements | 1,131.8 | 129.3 | 8.75× faster |
| Output reuse: all | 8 × 3, float64 | 2,120.0 | 240.0 | 8.83× faster |
| interp.periodic | 3 elements | 10,351.5 | 1,169.5 | 8.85× faster |
| Arguments: interp period | 8 elements | 11,795.0 | 1,330.0 | 8.87× faster |
| clip | 3 elements | 2,048.7 | 230.4 | 8.89× faster |
| dot | 3 elements | 738.8 | 82.6 | 8.94× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D vector dot product | pre-existing rows | 742.1 | 81.0 | 9.16× faster |
| outer | 3 elements | 2,201.0 | 239.5 | 9.19× faster |
| 3D vector dot product | pre-existing rows | 746.5 | 81.0 | 9.22× faster |
| Output reuse: all | 512 × 3, float64 | 9,970.0 | 1,080.0 | 9.23× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,885.0 | 6,270.0 | 9.23× faster |
| diagflat | 3 elements | 4,012.0 | 430.5 | 9.32× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,790.0 | 190.0 | 9.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,500.0 | 1,750.0 | 9.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,200.0 | 1,800.0 | 9.56× faster |
| linspace: dtype=float64 | 8 samples | 5,500.0 | 570.0 | 9.65× faster |
| Output reuse: any | 8 × 3, float64 | 2,220.0 | 230.0 | 9.65× faster |
| amin | 3 elements | 1,302.4 | 134.3 | 9.70× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,990.0 | 205.0 | 9.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,550.0 | 1,700.0 | 9.74× faster |
| amax | 3 elements | 1,313.4 | 132.6 | 9.90× faster |
| linspace: dtype=bool | 8 samples | 5,870.0 | 580.0 | 10.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,890.0 | 2,050.0 | 10.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,990.0 | 1,960.0 | 10.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,700.0 | 10.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,180.0 | 210.0 | 10.38× faster |
| cumprod | 3 elements | 1,526.5 | 146.8 | 10.40× faster |
| unique: axis=0, return counts | 512 × 2 | 225,185.0 | 21,355.0 | 10.54× faster |
| sum | 3 elements | 1,357.4 | 128.4 | 10.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,490.0 | 1,930.0 | 10.62× faster |
| isposinf | 3 elements | 1,836.0 | 170.5 | 10.77× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,150.0 | 380.0 | 10.92× faster |
| ptp | 3 elements | 2,397.5 | 219.5 | 10.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,860.0 | 170.0 | 10.94× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,295.0 | 390.0 | 11.01× faster |
| nansum | 3 elements, finite/NaN | 3,673.5 | 328.0 | 11.20× faster |
| mean | 3 elements | 2,590.5 | 230.0 | 11.26× faster |
| squared length | 3 elements | 780.2 | 68.6 | 11.37× faster |
| unique: axis=0, return index | 512 × 2 | 244,360.0 | 21,350.0 | 11.45× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,520.0 | 220.0 | 11.45× faster |
| linspace: endpoint=False | 8 samples | 4,510.0 | 390.0 | 11.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,170.0 | 1,480.0 | 11.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 300.0 | 11.67× faster |
| 2D vector squared length | pre-existing rows | 810.2 | 68.7 | 11.79× faster |
| 3D vector squared length | pre-existing rows | 820.4 | 68.7 | 11.94× faster |
| linspace: retstep=True | 8 samples | 5,080.0 | 425.0 | 11.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 1,100.0 | 12.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,350.0 | 1,100.0 | 12.14× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,435.0 | 280.0 | 12.27× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 267,895.0 | 21,835.0 | 12.27× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,490.0 | 280.0 | 12.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,950.0 | 1,000.0 | 12.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,250.0 | 1,000.0 | 13.25× faster |
| tile | 3 elements | 2,642.5 | 198.0 | 13.35× faster |
| distance | 3 elements | 1,987.4 | 141.7 | 14.03× faster |
| linalg.norm | 3 elements | 1,310.8 | 93.0 | 14.09× faster |
| unravel index | 1,024 elements | 14,985.0 | 1,063.0 | 14.10× faster |
| all | 3 elements | 1,965.9 | 139.4 | 14.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,200.0 | 1,000.0 | 14.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.0 | 1,000.0 | 14.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,450.0 | 1,000.0 | 14.45× faster |
| any | 1,024 elements | 3,840.5 | 255.5 | 15.03× faster |
| roll | 1,024 elements | 7,316.0 | 485.5 | 15.07× faster |
| 3D vector distance | pre-existing rows | 2,074.8 | 136.8 | 15.17× faster |
| 3D vector length (norm) | pre-existing rows | 1,419.8 | 93.5 | 15.19× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,445.0 | 1,015.0 | 15.22× faster |
| squared distance | 3 elements | 1,300.5 | 85.3 | 15.25× faster |
| 2D vector distance | pre-existing rows | 2,048.5 | 134.3 | 15.25× faster |
| 2D vector length (norm) | pre-existing rows | 1,426.6 | 92.3 | 15.46× faster |
| argwhere | 3 elements | 2,311.9 | 149.0 | 15.52× faster |
| 3D vector squared distance | pre-existing rows | 1,344.6 | 86.2 | 15.60× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,900.0 | 250.0 | 15.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,500.0 | 800.0 | 15.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 800.0 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 800.0 | 16.00× faster |
| Output reuse: mean | 8 × 3, float64 | 4,320.0 | 270.0 | 16.00× faster |
| linalg.det | 3 × 3 | 2,911.2 | 181.7 | 16.02× faster |
| random.randint | 3 elements | 4,875.0 | 304.0 | 16.04× faster |
| 2D vector squared distance | pre-existing rows | 1,351.6 | 83.7 | 16.15× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,910.0 | 180.0 | 16.17× faster |
| determinant | 3 × 3 | 2,945.0 | 180.4 | 16.32× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,445.0 | 210.0 | 16.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,300.0 | 800.0 | 16.62× faster |
| Output reuse: var | 8 × 3, float64 | 10,520.0 | 630.0 | 16.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,700.0 | 750.0 | 16.93× faster |
| nanmax | 3 elements, finite/NaN | 2,802.0 | 163.0 | 17.19× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,490.0 | 260.0 | 17.27× faster |
| Output reuse: any | 512 × 3, float64 | 9,605.0 | 550.0 | 17.46× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| nanmin | 3 elements, finite/NaN | 2,829.0 | 161.5 | 17.52× faster |
| normalize | 3 elements | 2,192.8 | 123.9 | 17.70× faster |
| roll | 3 elements | 6,517.5 | 365.5 | 17.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,650.0 | 750.0 | 18.20× faster |
| unique: return counts | 8 elements | 9,890.0 | 540.0 | 18.31× faster |
| Output reuse: std | 8 × 3, float64 | 11,015.0 | 590.0 | 18.67× faster |
| 3D vector normalization | pre-existing rows | 2,340.4 | 121.7 | 19.23× faster |
| 2D vector normalization | pre-existing rows | 2,359.9 | 121.0 | 19.50× faster |
| linspace | 3 elements | 4,755.0 | 239.7 | 19.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,950.0 | 700.0 | 19.93× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,400.0 | 270.0 | 20.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,750.0 | 600.0 | 21.25× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,555.0 | 870.0 | 21.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,800.0 | 600.0 | 21.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,200.0 | 500.0 | 22.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,300.0 | 500.0 | 22.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,950.0 | 600.0 | 23.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,710.0 | 460.0 | 23.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,900.0 | 500.0 | 23.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,350.0 | 600.0 | 23.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 500.0 | 24.00× faster |
| Array protocol: contains | 3 int64 elements | 1,636.4 | 67.5 | 24.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,135.0 | 450.0 | 24.74× faster |
| Arguments: unique equal nan | 8 elements | 10,820.0 | 430.0 | 25.16× faster |
| unique | 3 elements | 7,300.0 | 278.9 | 26.17× faster |
| Arguments: unique options | 8 elements | 20,295.0 | 750.0 | 27.06× faster |
| Arguments: var correction | 8 × 3, float64 | 11,465.0 | 410.0 | 27.96× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,570.0 | 400.0 | 28.92× faster |
| Arguments: std correction | 8 × 3, float64 | 12,065.0 | 410.0 | 29.43× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,170.0 | 400.0 | 30.42× faster |
| std | 3 elements | 9,704.0 | 302.0 | 32.13× faster |
| isclose | 3 elements | 14,565.0 | 418.0 | 34.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 46,775.0 | 950.0 | 49.24× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,895.0 | 880.0 | 56.70× faster |
| unique: axis=0, return index | 8 × 2 | 56,205.0 | 940.0 | 59.79× faster |
| unique: axis=0, return counts | 8 × 2 | 38,545.0 | 640.0 | 60.23× faster |
| allclose | 3 elements | 16,904.0 | 255.5 | 66.16× faster |
| cross | 3 elements | 16,694.0 | 131.4 | 127.05× faster |
| 3D vector cross product | pre-existing rows | 17,970.5 | 131.4 | 136.76× faster |
| coplanar | 4 points | 22,592.5 | 112.0 | 201.72× faster |
| Array protocol: repr | 3 int64 elements | 21,364.5 | 104.0 | 205.43× faster |
| coplanar | 1,024 points | 1,411,793.0 | 2,193.0 | 643.77× faster |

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
