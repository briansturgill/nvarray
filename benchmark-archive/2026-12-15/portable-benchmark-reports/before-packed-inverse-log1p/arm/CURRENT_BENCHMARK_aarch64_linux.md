# nvarray full benchmark (aarch64, linux)

**2026-12-15 13:02 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.32× faster** · Average nvarray vs NumPy: **3.95× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,802.5 | 86,238.0 | 1.02× faster |
| Array method: tolist | 3 elements | 128.8 | 126.1 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 55.1 | 53.4 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 213.2 | 204.1 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,321.0 | 15,381.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,898.5 | 68,682.5 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,219.7 | 1,110.8 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,698.0 | 63,637.5 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 225.0 | 202.5 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 183.5 | 163.5 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tobytes | 3 elements | 101.7 | 89.5 | 1.14× faster |
| Array method: transpose | 3 elements | 185.0 | 162.5 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,411.3 | 1,222.4 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 269.1 | 231.4 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,012.5 | 51,051.0 | 1.18× faster |
| interp | 1,024 elements | 3,313.5 | 2,814.5 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,400.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.5 | 127.5 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,900.0 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 850.0 | 700.0 | 1.21× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 785.0 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,661.5 | 1,354.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 3,900.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,700.0 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,550.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,730.0 | 10,880.0 | 1.26× faster |
| fromiter | 1,024 elements | 14,146.5 | 11,115.5 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,000.0 | 10,990.0 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,800.0 | 10,820.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,750.0 | 1.28× faster |
| sign | 1,024 elements | 691.5 | 539.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 1,000.0 | 1.29× faster |
| zeros | 1,024 elements | 202.2 | 156.5 | 1.29× faster |
| arctan | 1,024 elements | 3,488.5 | 2,687.0 | 1.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,672.7 | 1,282.8 | 1.30× faster |
| concatenate | 3 elements | 387.5 | 296.5 | 1.31× faster |
| squeeze | 1 × 3 | 233.5 | 178.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| hypot | 1,024 elements | 4,270.6 | 3,235.0 | 1.32× faster |
| integer remainder | 1,024 elements, int64 | 1,622.0 | 1,221.1 | 1.33× faster |
| integer mod | 1,024 elements, int64 | 1,708.5 | 1,285.3 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,341.9 | 1,008.7 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: reshape | 1,024 elements | 169.8 | 127.3 | 1.33× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| Array method: ravel | 1,024 elements | 114.2 | 84.8 | 1.35× faster |
| Array method: ravel | 3 elements | 114.2 | 84.5 | 1.35× faster |
| unique | 1,024 elements | 8,153.2 | 5,986.4 | 1.36× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 350.0 | 1.37× faster |
| true divide | 1,024 elements | 464.7 | 338.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,610.0 | 2,625.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 650.0 | 1.38× faster |
| arcsin | 1,024 elements | 4,066.0 | 2,935.5 | 1.39× faster |
| atleast 1d | 3 elements | 204.5 | 147.5 | 1.39× faster |
| flip | 3 elements | 347.5 | 250.5 | 1.39× faster |
| count nonzero | 1,024 elements | 505.0 | 362.5 | 1.39× faster |
| minimum | 1,024 elements | 457.9 | 327.2 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| arange | 1,024 elements | 667.5 | 475.4 | 1.40× faster |
| random.seed | seed value | 1,454.5 | 1,034.5 | 1.41× faster |
| log2 | 1,024 elements | 3,621.5 | 2,559.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,400.0 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| atleast 1d | 1,024 elements | 205.5 | 145.0 | 1.42× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 4,610.0 | 1.42× faster |
| arctan2 | 1,024 elements | 8,391.3 | 5,911.9 | 1.42× faster |
| maximum | 1,024 elements | 467.9 | 329.5 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,045.0 | 735.0 | 1.42× faster |
| flip | 1,024 elements | 352.0 | 247.5 | 1.42× faster |
| subtract | 1,024 elements | 433.1 | 304.5 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 2,000.0 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,055.0 | 740.0 | 1.43× faster |
| log | 1,024 elements | 3,669.5 | 2,570.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 3 elements | 500.0 | 350.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 4,860.0 | 1.43× faster |
| sqrt | 1,024 elements | 605.4 | 423.3 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 6,700.0 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,210.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,450.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 6,800.0 | 1.44× faster |
| add | 1,024 elements | 439.1 | 303.5 | 1.45× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| sqrt out | 512 elements | 480.0 | 330.0 | 1.45× faster |
| var | 3 elements | 4,825.0 | 3,291.5 | 1.47× faster |
| multiply | 1,024 elements | 441.0 | 300.7 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,194.4 | 813.5 | 1.47× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| divide | 1,024 elements | 470.7 | 319.8 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,950.0 | 2,000.0 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,200.0 | 810.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,213.5 | 818.1 | 1.48× faster |
| isinf | 1,024 elements | 366.0 | 246.5 | 1.48× faster |
| operator.divmod | 1,024 elements | 1,929.1 | 1,297.7 | 1.49× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,735.0 | 1.49× faster |
| empty | 1,024 elements | 150.0 | 100.1 | 1.50× faster |
| logical xor | 1,024 elements | 901.8 | 601.7 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 560.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 320.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,330.0 | 1.50× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 6,740.0 | 1.50× faster |
| divmod | 1,024 elements | 5,253.0 | 3,487.8 | 1.51× faster |
| integer greater equal | 1,024 elements, int64 | 396.5 | 262.4 | 1.51× faster |
| isnan | 1,024 elements | 367.0 | 242.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| random.rand | 1,024 elements | 3,772.5 | 2,483.5 | 1.52× faster |
| nvarray | 1,024 elements | 206.3 | 135.5 | 1.52× faster |
| nvarray | 3 elements | 130.2 | 85.5 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,200.0 | 4,070.0 | 1.52× faster |
| var | 1,024 elements | 5,706.5 | 3,745.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| empty | 3 elements | 123.9 | 81.2 | 1.53× faster |
| float64 | scalar 3 | 124.0 | 81.0 | 1.53× faster |
| Array method: reshape | 3 elements | 167.8 | 109.5 | 1.53× faster |
| pow | 1,024 elements | 7,193.0 | 4,693.3 | 1.53× faster |
| zeros | 3 elements | 134.9 | 88.0 | 1.53× faster |
| power | 1,024 elements | 6,826.4 | 4,452.9 | 1.53× faster |
| indices | 32 × 32 | 2,366.0 | 1,543.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.0 | 4,660.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,746.0 | 1,788.6 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,210.0 | 4,040.0 | 1.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,050.0 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 355.0 | 230.0 | 1.54× faster |
| float64 | scalar 1,024 | 124.5 | 80.5 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 1,906.4 | 1,232.2 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| bincount | 3 elements | 240.0 | 155.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 120.0 | 1.55× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 3,590.0 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 4,360.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 425.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 7,080.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 2,500.0 | 1.56× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,295.0 | 830.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,600.0 | 1.56× faster |
| exp | 1,024 elements | 3,201.5 | 2,048.5 | 1.56× faster |
| frombuffer.writable | 3 elements | 186.0 | 119.0 | 1.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,950.0 | 1,885.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,710.0 | 1.57× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 465.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 420.0 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 425.0 | 270.0 | 1.57× faster |
| log1p | 1,024 elements | 4,983.5 | 3,158.5 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| concatenate | 1,024 elements | 822.0 | 520.5 | 1.58× faster |
| iterable | 1,024 elements | 116.5 | 73.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,650.0 | 2,300.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 945.0 | 595.0 | 1.59× faster |
| round.decimals | 1,024 elements | 2,153.5 | 1,354.5 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| sin out | 512 elements | 2,250.0 | 1,410.0 | 1.60× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,120.0 | 4,460.0 | 1.60× faster |
| around.decimals | 1,024 elements | 2,136.5 | 1,337.5 | 1.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 750.0 | 1.60× faster |
| greater equal | 1,024 elements | 422.5 | 263.6 | 1.60× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 580.0 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 1,910.0 | 1,190.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,050.0 | 1.61× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 590.0 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 422.9 | 262.5 | 1.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,290.0 | 1,420.0 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,700.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| equal | 1,024 elements | 405.0 | 250.6 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 422.4 | 260.9 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,100.0 | 1.62× faster |
| remainder | 1,024 elements | 4,918.2 | 3,037.1 | 1.62× faster |
| integer less | 1,024 elements, int64 | 416.0 | 256.7 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Array method: astype | 1,024 elements | 460.2 | 283.0 | 1.63× faster |
| fmax | 1,024 elements | 450.5 | 276.5 | 1.63× faster |
| less | 1,024 elements | 428.1 | 262.7 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 481.0 | 294.9 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,700.0 | 1.63× faster |
| where(condition): 1d | 8 elements | 310.0 | 190.0 | 1.63× faster |
| bitwise or | 1,024 elements | 482.4 | 295.3 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Array method: copy | 1,024 elements | 316.2 | 192.7 | 1.64× faster |
| less equal | 1,024 elements | 436.4 | 265.6 | 1.64× faster |
| vecdot | 1,024 elements | 843.5 | 513.0 | 1.64× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 740.0 | 450.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,850.0 | 7,200.0 | 1.65× faster |
| trunc | 1,024 elements | 397.5 | 241.5 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 6,800.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 510.0 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 840.0 | 510.0 | 1.65× faster |
| iterable | 3 elements | 122.0 | 74.0 | 1.65× faster |
| fmin | 1,024 elements | 453.5 | 275.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 6,600.0 | 1.65× faster |
| Array method: flatten | 1,024 elements | 323.8 | 196.0 | 1.65× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,900.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 860.0 | 520.0 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 439.8 | 265.5 | 1.66× faster |
| integer less equal | 1,024 elements, int64 | 414.2 | 249.8 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 419.4 | 252.9 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,350.0 | 1.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.0 | 750.0 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 7,700.0 | 1.66× faster |
| fromiter | 3 elements | 458.5 | 275.5 | 1.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 444.6 | 267.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 6,600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 850.0 | 510.0 | 1.67× faster |
| array split | 1,024 elements | 4,464.5 | 2,676.0 | 1.67× faster |
| take | 1,024 elements | 1,362.0 | 816.0 | 1.67× faster |
| Array method: all | 1,024 elements | 841.2 | 502.8 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,890.0 | 4,110.0 | 1.68× faster |
| floor divide | 1,024 elements | 5,094.5 | 3,036.5 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 560.0 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 420.6 | 250.4 | 1.68× faster |
| degrees | 3 elements | 216.6 | 128.8 | 1.68× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| deg2rad | 3 elements | 225.6 | 134.1 | 1.68× faster |
| pow | 3 elements | 262.8 | 156.2 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,506.6 | 1,489.5 | 1.68× faster |
| greater | 1,024 elements | 423.2 | 251.1 | 1.69× faster |
| rad2deg | 3 elements | 217.7 | 129.0 | 1.69× faster |
| operator.xor | 1,024 elements | 491.5 | 290.6 | 1.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 360.0 | 1.69× faster |
| Output reuse: square | 8 × 3, float64 | 305.0 | 180.0 | 1.69× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,950.0 | 1.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| prod | 1,024 elements | 2,207.0 | 1,298.5 | 1.70× faster |
| mod | 1,024 elements | 5,003.0 | 2,943.4 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| array | 3 elements | 227.1 | 133.4 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| subtract | 3 elements | 244.6 | 143.2 | 1.71× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 240.0 | 1.71× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| fabs | 3 elements | 249.0 | 145.5 | 1.71× faster |
| copysign | 3 elements | 258.5 | 151.0 | 1.71× faster |
| radians | 3 elements | 228.9 | 133.6 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| fmin.different | 1,024 elements | 414.5 | 241.5 | 1.72× faster |
| Array method: copy | 3 elements | 170.8 | 99.4 | 1.72× faster |
| multiply | 3 elements | 245.0 | 142.4 | 1.72× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,670.0 | 970.0 | 1.72× faster |
| bitwise and | 1,024 elements | 478.8 | 277.9 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,505.0 | 8,950.0 | 1.73× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 520.0 | 300.0 | 1.73× faster |
| trunc | 3 elements | 244.5 | 141.0 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 436.6 | 251.7 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 6,800.0 | 1.74× faster |
| integer operator.less | 1,024 elements, int64 | 433.7 | 249.9 | 1.74× faster |
| integer multiply | 1,024 elements, int64 | 606.5 | 349.4 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 420.0 | 1.74× faster |
| square | 3 elements | 240.5 | 138.0 | 1.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 510.0 | 1.75× faster |
| signbit | 1,024 elements | 334.5 | 191.5 | 1.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 4,425.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 6,400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| isfinite | 1,024 elements | 359.0 | 204.5 | 1.76× faster |
| left shift | 1,024 elements | 513.2 | 292.2 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 545.0 | 310.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,350.0 | 5,300.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,950.0 | 6,200.0 | 1.77× faster |
| fmax | 3 elements | 272.0 | 154.0 | 1.77× faster |
| logical and | 1,024 elements | 754.5 | 426.8 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 513.3 | 290.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,550.0 | 2,000.0 | 1.77× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| Array method: flatten | 3 elements | 177.2 | 99.6 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 263.1 | 147.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 6,600.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 524.3 | 292.9 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 6,200.0 | 1.79× faster |
| square | 1,024 elements | 394.0 | 220.0 | 1.79× faster |
| ceil | 1,024 elements | 371.6 | 207.2 | 1.79× faster |
| ndim | 3 elements | 170.5 | 95.0 | 1.79× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 1,090.0 | 1.80× faster |
| atleast 2d | 3 elements | 379.5 | 211.0 | 1.80× faster |
| atleast 2d | 1,024 elements | 381.5 | 212.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| split | 1,024 elements | 4,912.5 | 2,727.5 | 1.80× faster |
| mod | 3 elements | 254.2 | 141.0 | 1.80× faster |
| rint | 1,024 elements | 382.5 | 212.0 | 1.80× faster |
| remainder | 3 elements | 255.8 | 141.7 | 1.81× faster |
| add | 3 elements | 258.9 | 143.3 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| fmin | 3 elements | 267.0 | 147.5 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| power | 3 elements | 273.7 | 150.3 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 170.0 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 475.0 | 260.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,900.0 | 1.83× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 290.0 | 1.83× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 290.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,251.5 | 2,321.6 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 605.0 | 330.0 | 1.83× faster |
| ndim | 1,024 elements | 168.0 | 91.5 | 1.84× faster |
| arctan | 3 elements | 236.0 | 128.5 | 1.84× faster |
| array split | 3 elements | 3,850.0 | 2,095.5 | 1.84× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.6 | 271.3 | 1.84× faster |
| empty like | 3 elements | 205.0 | 111.5 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: positive | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 513.1 | 278.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 464.0 | 251.3 | 1.85× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| integer maximum | 1,024 elements, int64 | 436.5 | 236.1 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| floor | 1,024 elements | 367.6 | 198.5 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| operator.right shift | 1,024 elements | 568.1 | 306.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| operator.left shift | 1,024 elements | 539.5 | 290.4 | 1.86× faster |
| unique: return counts | 512 elements | 7,535.0 | 4,055.0 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,260.0 | 15,190.0 | 1.86× faster |
| random.uniform | 1,024 elements | 4,725.0 | 2,539.0 | 1.86× faster |
| not equal | 1,024 elements | 466.6 | 250.6 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 615.0 | 330.0 | 1.86× faster |
| exp | 3 elements | 240.5 | 129.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,500.0 | 1.87× faster |
| bincount | 1,024 elements | 1,247.0 | 667.5 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,860.0 | 4,200.0 | 1.87× faster |
| frombuffer | 3 elements | 221.0 | 118.0 | 1.87× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.8 | 140.7 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 2,000.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| frombuffer | 1,024 elements | 220.5 | 117.5 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 442.8 | 235.7 | 1.88× faster |
| log2 | 3 elements | 240.5 | 128.0 | 1.88× faster |
| expm1 | 3 elements | 246.5 | 131.0 | 1.88× faster |
| rint | 3 elements | 234.5 | 124.5 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 905.0 | 480.0 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.3 | 141.2 | 1.89× faster |
| logical xor | 3 elements | 249.8 | 132.4 | 1.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,650.0 | 1.89× faster |
| diagonal | 32 × 32 | 535.0 | 283.0 | 1.89× faster |
| expm1 | 1,024 elements | 3,871.5 | 2,044.0 | 1.89× faster |
| log1p | 3 elements | 244.5 | 129.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 635.0 | 335.0 | 1.90× faster |
| diagonal | 1 × 3 | 538.0 | 283.5 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 281.6 | 148.3 | 1.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.2 | 117.0 | 1.90× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| right shift | 1,024 elements | 585.0 | 307.7 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 1,790.0 | 940.0 | 1.90× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,170.0 | 3,240.0 | 1.90× faster |
| Output reuse: floor | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| log10 | 3 elements | 247.0 | 129.5 | 1.91× faster |
| log10 | 1,024 elements | 5,293.5 | 2,773.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| integer true divide | 1,024 elements, int64 | 1,207.4 | 629.2 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| arcsin | 3 elements | 248.0 | 129.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,200.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,830.0 | 15,990.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| floor divide | 3 elements | 252.0 | 130.6 | 1.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,245.0 | 15,140.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: take | 8 × 3, float64 | 1,160.0 | 600.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 5,500.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| log | 3 elements | 250.0 | 129.0 | 1.94× faster |
| logical or | 1,024 elements | 798.3 | 411.9 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,218.5 | 627.8 | 1.94× faster |
| integer operator.multiply | 1,024 elements, int64 | 675.0 | 347.6 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| interp.periodic | 1,024 elements | 24,582.0 | 12,652.5 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 5,600.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 5,700.0 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,000.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,550.0 | 1.96× faster |
| logical or | 3 elements | 250.9 | 127.9 | 1.96× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,950.0 | 6,600.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,700.0 | 1.96× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 335.0 | 1.97× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,105.0 | 1.97× faster |
| integer negative | 1,024 elements, int64 | 362.1 | 183.4 | 1.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 410.0 | 1.98× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 415.0 | 210.0 | 1.98× faster |
| 2D vector addition | pre-existing rows | 276.9 | 140.0 | 1.98× faster |
| Output reuse: cos | 512 × 3, float64 | 5,820.0 | 2,940.0 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,563.8 | 789.8 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 391.5 | 197.5 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 580.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 118.5 | 1.98× faster |
| Output reuse: sin | 512 × 3, float64 | 6,190.0 | 3,120.0 | 1.98× faster |
| copy | 1,024 elements | 467.5 | 235.5 | 1.99× faster |
| 3D vector addition | pre-existing rows | 280.0 | 141.0 | 1.99× faster |
| true divide | 3 elements | 241.3 | 121.5 | 1.99× faster |
| arcsinh | 3 elements | 256.5 | 129.0 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 920.0 | 1.99× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,300.9 | 653.6 | 1.99× faster |
| sinh | 3 elements | 258.0 | 129.5 | 1.99× faster |
| divide | 3 elements | 243.1 | 121.7 | 2.00× faster |
| column stack | 1,024 elements | 1,680.5 | 841.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,350.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 290.0 | 2.00× faster |
| logical not | 1,024 elements | 674.6 | 337.1 | 2.00× faster |
| fmin.different | 3 elements | 235.5 | 117.5 | 2.00× faster |
| abs | 1,024 elements | 369.5 | 184.3 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,220.3 | 608.0 | 2.01× faster |
| operator.divmod | 3 elements | 571.0 | 283.3 | 2.02× faster |
| absolute | 1,024 elements | 385.6 | 191.3 | 2.02× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 625.0 | 310.0 | 2.02× faster |
| isinf | 3 elements | 241.0 | 119.0 | 2.03× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,800.0 | 6,300.0 | 2.03× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| arange | 3 elements | 286.3 | 140.8 | 2.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,450.0 | 2.04× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 260.0 | 2.04× faster |
| Array method: astype | 3 elements | 225.9 | 110.7 | 2.04× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,380.0 | 2.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,925.0 | 15,130.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,100.0 | 2.05× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| bitwise and | 3 elements | 242.4 | 118.5 | 2.05× faster |
| integer power | 1,024 elements, int64 | 1,557.9 | 760.6 | 2.05× faster |
| integer less equal | 3 elements, int64 | 241.7 | 117.9 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| size | 3 elements | 210.0 | 102.0 | 2.06× faster |
| integer divmod | 3 elements, int64 | 541.8 | 263.1 | 2.06× faster |
| isnan | 3 elements | 242.0 | 117.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,550.0 | 2.06× faster |
| not equal | 3 elements | 247.3 | 119.7 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,800.0 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 290.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| negative | 1,024 elements | 375.2 | 181.0 | 2.07× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 265.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 257.6 | 123.7 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| less | 3 elements | 253.1 | 121.4 | 2.08× faster |
| isfinite | 3 elements | 245.0 | 117.5 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 3,912.9 | 1,875.2 | 2.09× faster |
| Array method: max | 1,024 elements | 472.1 | 226.2 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,255.0 | 1,080.0 | 2.09× faster |
| normalize | 1,024 elements | 1,896.4 | 907.8 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 5,600.0 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,600.0 | 2.09× faster |
| signbit | 3 elements | 242.5 | 116.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,600.0 | 2.09× faster |
| Array method: min | 1,024 elements | 465.7 | 222.4 | 2.09× faster |
| split | 3 elements | 4,404.5 | 2,101.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 240.7 | 114.4 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| less equal | 3 elements | 250.7 | 118.9 | 2.11× faster |
| integer less | 3 elements, int64 | 245.7 | 116.5 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| arctan2 | 3 elements | 269.1 | 127.2 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 5,700.0 | 2.12× faster |
| left shift | 3 elements | 247.3 | 116.4 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,500.0 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,500.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,550.0 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 507.4 | 238.2 | 2.13× faster |
| floor | 3 elements | 217.6 | 102.0 | 2.13× faster |
| empty like | 1,024 elements | 238.0 | 111.5 | 2.13× faster |
| tan | 1,024 elements | 4,579.1 | 2,145.0 | 2.13× faster |
| ceil | 3 elements | 218.3 | 102.1 | 2.14× faster |
| integer greater | 3 elements, int64 | 242.0 | 113.1 | 2.14× faster |
| logical and | 3 elements | 250.8 | 117.2 | 2.14× faster |
| isscalar | 1,024 elements | 532.0 | 248.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,600.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| integer power | 3 elements, int64 | 240.0 | 112.0 | 2.14× faster |
| integer operator.power | 1,024 elements, int64 | 1,628.7 | 759.8 | 2.14× faster |
| bitwise or | 3 elements | 242.8 | 113.2 | 2.14× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 3,720.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,050.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,050.0 | 2.15× faster |
| integer mod | 3 elements, int64 | 242.2 | 112.7 | 2.15× faster |
| bitwise xor | 3 elements | 243.3 | 113.2 | 2.15× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 200.0 | 2.15× faster |
| tan | 3 elements | 219.0 | 101.8 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| greater | 3 elements | 256.4 | 118.9 | 2.16× faster |
| integer not equal | 3 elements, int64 | 241.8 | 112.1 | 2.16× faster |
| copy | 3 elements | 336.5 | 156.0 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 242.4 | 112.3 | 2.16× faster |
| integer pow | 3 elements, int64 | 240.3 | 111.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| isscalar | 3 elements | 535.5 | 247.0 | 2.17× faster |
| maximum | 3 elements | 252.4 | 116.1 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| minimum | 3 elements | 247.5 | 113.5 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 259.7 | 119.0 | 2.18× faster |
| integer operator.less | 3 elements, int64 | 261.5 | 119.7 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,350.0 | 2.19× faster |
| size | 1,024 elements | 212.0 | 97.0 | 2.19× faster |
| arccos | 3 elements | 219.9 | 100.6 | 2.19× faster |
| integer operator.not equal | 3 elements, int64 | 264.1 | 120.5 | 2.19× faster |
| integer add | 1,024 elements, int64 | 504.5 | 230.1 | 2.19× faster |
| right shift | 3 elements | 258.1 | 117.6 | 2.19× faster |
| positive | 3 elements | 217.6 | 99.0 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 439.5 | 199.9 | 2.20× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| integer remainder | 3 elements, int64 | 242.1 | 110.0 | 2.20× faster |
| Output reuse: left shift | 512 × 3, int64 | 860.0 | 390.0 | 2.21× faster |
| hypot | 3 elements | 256.6 | 115.7 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,350.0 | 2.22× faster |
| sin | 3 elements | 220.6 | 99.2 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.0 | 670.0 | 2.22× faster |
| equal | 3 elements | 252.3 | 113.3 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.equal | 3 elements, int64 | 265.4 | 118.8 | 2.23× faster |
| integer equal | 3 elements, int64 | 253.6 | 113.3 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,250.0 | 2.24× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 375.0 | 2.24× faster |
| greater equal | 3 elements | 251.2 | 112.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| integer subtract | 3 elements, int64 | 239.6 | 106.3 | 2.25× faster |
| operator.floordiv | 3 elements | 265.4 | 117.7 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 407.4 | 179.4 | 2.27× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,400.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,300.0 | 2.28× faster |
| copysign | 1,024 elements | 711.5 | 311.5 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,600.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 350.0 | 2.29× faster |
| in-place right shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer negative | 3 elements, int64 | 215.7 | 94.3 | 2.29× faster |
| cos | 3 elements | 228.4 | 99.8 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,500.0 | 2.29× faster |
| sqrt | 3 elements | 213.4 | 93.1 | 2.29× faster |
| Output reuse: take | 512 × 3, float64 | 2,110.0 | 920.0 | 2.29× faster |
| bitwise not | 3 elements | 216.5 | 94.3 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| vstack | 1,024 elements | 1,619.0 | 703.5 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,300.0 | 2.30× faster |
| integer positive | 3 elements, int64 | 214.4 | 93.1 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| invert | 3 elements | 217.8 | 94.5 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| integer abs | 3 elements, int64 | 212.0 | 91.7 | 2.31× faster |
| sin | 1,024 elements | 3,927.8 | 1,698.7 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,100.0 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,050.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,100.0 | 2.32× faster |
| bitwise invert | 3 elements | 218.6 | 94.3 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 264.7 | 113.7 | 2.33× faster |
| column stack | 3 elements | 1,148.0 | 493.0 | 2.33× faster |
| bitwise not | 1,024 elements | 448.7 | 192.6 | 2.33× faster |
| integer multiply | 3 elements, int64 | 245.7 | 105.4 | 2.33× faster |
| integer maximum | 3 elements, int64 | 251.4 | 107.8 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 216.6 | 92.7 | 2.34× faster |
| Output reuse: add | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| logical not | 3 elements | 220.4 | 94.1 | 2.34× faster |
| integer absolute | 3 elements, int64 | 214.4 | 91.5 | 2.34× faster |
| integer operator.greater | 3 elements, int64 | 263.9 | 112.5 | 2.35× faster |
| integer operator.less equal | 3 elements, int64 | 264.0 | 112.4 | 2.35× faster |
| integer operator.power | 3 elements, int64 | 272.1 | 115.8 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| unravel index | 3 elements | 511.5 | 215.0 | 2.38× faster |
| integer add | 3 elements, int64 | 255.6 | 107.4 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 4,200.0 | 2.38× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.0 | 111.1 | 2.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.0 | 111.0 | 2.41× faster |
| integer abs | 1,024 elements, int64 | 459.5 | 190.9 | 2.41× faster |
| result type | 3 elements | 165.4 | 68.5 | 2.41× faster |
| integer operator.multiply | 3 elements, int64 | 269.1 | 111.3 | 2.42× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,810.0 | 1,160.0 | 2.42× faster |
| operator.right shift | 3 elements | 267.3 | 110.3 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| sign | 3 elements | 229.7 | 94.6 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 4,200.0 | 2.43× faster |
| abs | 3 elements | 219.6 | 90.4 | 2.43× faster |
| integer minimum | 3 elements, int64 | 251.6 | 103.5 | 2.43× faster |
| result type | 1,024 elements | 166.1 | 68.3 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 830.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 990.0 | 2.43× faster |
| arcsinh | 1,024 elements | 6,862.0 | 2,817.0 | 2.44× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,500.0 | 2.44× faster |
| Output reuse: stack | 512 × 3, float64 | 5,015.0 | 2,055.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,150.0 | 1,700.0 | 2.44× faster |
| Array method: prod | 3 elements | 430.0 | 176.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 217.9 | 89.1 | 2.45× faster |
| operator.xor | 3 elements | 269.7 | 110.2 | 2.45× faster |
| Output reuse: subtract | 8 × 3, float64 | 465.0 | 190.0 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,640.0 | 670.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,050.0 | 4,100.0 | 2.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 420.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 5,500.0 | 2.45× faster |
| bitwise invert | 1,024 elements | 450.1 | 183.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.invert | 3 elements, int64 | 238.3 | 96.6 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| invert | 1,024 elements | 474.6 | 192.1 | 2.47× faster |
| absolute | 3 elements | 221.7 | 89.7 | 2.47× faster |
| repeat | 1,024 elements | 1,876.0 | 759.0 | 2.47× faster |
| round.decimals | 3 elements | 1,564.5 | 632.0 | 2.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| searchsorted | 1,024 elements | 9,226.0 | 3,725.0 | 2.48× faster |
| Output reuse: hypot | 8 × 3, float64 | 545.0 | 220.0 | 2.48× faster |
| integer absolute | 1,024 elements, int64 | 467.7 | 188.4 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 185.0 | 2.49× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 185.0 | 2.49× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 510.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 239.8 | 95.8 | 2.50× faster |
| integer operator.absolute | 3 elements, int64 | 233.6 | 93.1 | 2.51× faster |
| negative | 3 elements | 224.4 | 89.4 | 2.51× faster |
| around.decimals | 3 elements | 1,583.0 | 630.5 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| nonzero | 3 elements | 412.5 | 164.0 | 2.52× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 310.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| integer operator.positive | 1,024 elements, int64 | 457.9 | 181.8 | 2.52× faster |
| array equiv | 1,024 elements | 1,284.0 | 509.0 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 243.7 | 96.6 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,150.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,800.0 | 2.54× faster |
| vstack | 3 elements | 1,270.5 | 501.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.invert | 1,024 elements, int64 | 455.7 | 179.5 | 2.54× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 185.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| integer operator.negative | 3 elements, int64 | 234.1 | 91.9 | 2.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,045.0 | 410.0 | 2.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| cos | 1,024 elements | 4,218.6 | 1,651.7 | 2.55× faster |
| diag | 32 elements | 981.0 | 384.0 | 2.55× faster |
| integer operator.remainder | 3 elements, int64 | 273.1 | 106.9 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| operator.left shift | 3 elements | 285.7 | 111.7 | 2.56× faster |
| integer operator.positive | 3 elements, int64 | 231.9 | 90.5 | 2.56× faster |
| Array method: min | 3 elements | 377.0 | 147.1 | 2.56× faster |
| unravel index | 1,024 elements | 1,814.5 | 707.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.8 | 177.4 | 2.57× faster |
| diag | 3 elements | 749.5 | 291.0 | 2.58× faster |
| array equal | 1,024 elements | 1,075.5 | 417.5 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 5,000.0 | 2.58× faster |
| full | 1,024 elements | 718.5 | 278.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| bool | scalar 1,024 | 185.5 | 71.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,700.0 | 2.59× faster |
| bool | scalar 3 | 184.5 | 71.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,600.0 | 2.61× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,700.0 | 2.62× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 290.0 | 2.62× faster |
| Array method: max | 3 elements | 367.5 | 140.1 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 175.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,950.0 | 2,250.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,535.0 | 3,970.0 | 2.65× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,545.0 | 580.0 | 2.66× faster |
| integer operator.add | 3 elements, int64 | 280.1 | 105.1 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,500.0 | 2.67× faster |
| in-place bitwise xor | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place left shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: unique equal nan | 512 elements | 6,970.0 | 2,610.0 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 4,170.0 | 1,560.0 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 280.1 | 104.5 | 2.68× faster |
| sinh | 1,024 elements | 6,446.0 | 2,402.0 | 2.68× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,200.0 | 2.69× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,740.0 | 1,390.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,090.0 | 6,320.0 | 2.70× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,050.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,020.0 | 2,945.0 | 2.72× faster |
| eye | 2 × 2 | 740.0 | 271.5 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,965.0 | 720.0 | 2.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.0 | 104.5 | 2.76× faster |
| 3D vector negation | pre-existing rows | 236.5 | 85.8 | 2.76× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,760.0 | 1,360.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 1,600.0 | 2.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 830.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D vector negation | pre-existing rows | 236.6 | 84.7 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,410.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 690.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| transpose | 1 × 3 | 314.0 | 112.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,965.0 | 700.0 | 2.81× faster |
| transpose | 16 × 64 | 315.0 | 112.0 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 810.0 | 2.81× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 5,500.0 | 2.82× faster |
| shape | 3 elements | 197.5 | 70.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| Output reuse: positive | 512 × 3, float64 | 890.0 | 315.0 | 2.83× faster |
| ones | 1,024 elements | 771.7 | 273.1 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| eye | 32 × 32 | 1,035.5 | 365.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 4,600.0 | 2.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 810.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 280.0 | 2.86× faster |
| array equiv | 3 elements | 1,044.5 | 365.0 | 2.86× faster |
| fliplr | 3 elements | 287.0 | 100.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,950.0 | 4,500.0 | 2.88× faster |
| full like | 1,024 elements | 863.5 | 299.5 | 2.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,766.0 | 612.0 | 2.89× faster |
| shape | 1,024 elements | 211.0 | 73.0 | 2.89× faster |
| reshape | 1,024 elements | 587.0 | 203.0 | 2.89× faster |
| outer | 1,024 elements | 6,625.5 | 2,287.5 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,685.0 | 580.0 | 2.91× faster |
| Array method: sum | 1,024 elements | 521.5 | 179.5 | 2.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 5,500.0 | 2.91× faster |
| sort | 3 elements, non-monotonic | 595.5 | 204.5 | 2.91× faster |
| Output reuse: sum | 512 × 3, float64 | 4,955.0 | 1,700.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,150.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| diff | 1,024 elements | 1,634.0 | 560.0 | 2.92× faster |
| trace | 32 × 32 | 748.5 | 256.5 | 2.92× faster |
| count nonzero | 3 elements | 225.0 | 77.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| Arguments: interp period | 512 elements | 9,580.0 | 3,255.0 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 900.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,250.0 | 4,150.0 | 2.95× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,300.0 | 2.95× faster |
| Array method: any | 3 elements | 791.5 | 267.5 | 2.96× faster |
| all | 1,024 elements | 1,379.9 | 466.1 | 2.96× faster |
| nonzero | 1,024 elements | 2,342.5 | 787.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,950.0 | 5,000.0 | 2.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,290.0 | 430.0 | 3.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 4,250.0 | 3.01× faster |
| nanmin | 1,024 elements, finite/NaN | 1,840.0 | 610.5 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,300.0 | 5,400.0 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,950.0 | 4,950.0 | 3.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 4,300.0 | 3.05× faster |
| int64 | scalar 1,024 | 214.0 | 70.0 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 14,815.0 | 4,845.0 | 3.06× faster |
| stack | 1,024 elements | 1,787.1 | 583.6 | 3.06× faster |
| int64 | scalar 3 | 214.5 | 70.0 | 3.06× faster |
| Output reuse: stack | 8 × 3, float64 | 1,750.0 | 570.0 | 3.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,395.0 | 780.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 510.0 | 3.08× faster |
| array equal | 3 elements | 848.5 | 275.5 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,855.0 | 7,084.5 | 3.08× faster |
| intp | scalar 1,024 | 216.0 | 70.0 | 3.09× faster |
| reshape | 3 elements | 566.5 | 183.5 | 3.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 378.9 | 121.8 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| isneginf | 1,024 elements | 1,099.0 | 353.0 | 3.11× faster |
| Array protocol: repr | 1,024 int64 elements | 17,502.0 | 5,604.8 | 3.12× faster |
| intp | scalar 3 | 219.0 | 70.0 | 3.13× faster |
| flatnonzero | 1,024 elements | 2,681.5 | 852.5 | 3.15× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,150.0 | 1,000.0 | 3.15× faster |
| squared distance | 1,024 elements | 1,269.1 | 402.6 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,915.0 | 4,720.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| random.randint | 1,024 elements | 9,260.5 | 2,909.5 | 3.18× faster |
| Arguments: std correction | 512 × 3, float64 | 14,900.0 | 4,680.0 | 3.18× faster |
| divmod | 3 elements | 570.9 | 179.1 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 417.0 | 130.0 | 3.21× faster |
| Array protocol: iter | 1,024 int64 elements | 22,380.0 | 6,973.6 | 3.21× faster |
| frombuffer.offset | 3 elements | 412.5 | 128.5 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,100.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,835.0 | 570.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,000.0 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 465.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 649.5 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,700.0 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,135.0 | 660.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| cumprod | 1,024 elements | 4,436.5 | 1,367.1 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| Array method: any | 1,024 elements | 868.5 | 266.5 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,100.0 | 3.26× faster |
| argmax | 1,024 elements | 1,049.0 | 321.0 | 3.27× faster |
| flatnonzero | 3 elements | 747.0 | 228.0 | 3.28× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 650.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 479.3 | 145.6 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| trace | 1 × 3 | 808.0 | 244.5 | 3.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 190.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,950.0 | 4,500.0 | 3.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 400.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 923.0 | 277.5 | 3.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,655.0 | 4,700.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 4,500.0 | 3.34× faster |
| matmul | 3 elements | 449.6 | 134.4 | 3.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,050.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Array method: sum | 3 elements | 360.9 | 106.2 | 3.40× faster |
| positive | 1,024 elements | 631.2 | 185.7 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| random.rand | 3 elements | 432.0 | 127.0 | 3.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,750.0 | 800.0 | 3.44× faster |
| linspace: dtype=float64 | 512 samples | 3,340.0 | 970.0 | 3.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| fliplr | 1,024 elements | 301.5 | 86.5 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,750.0 | 3.49× faster |
| moveaxis | 16 × 64 | 2,060.5 | 589.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 620.0 | 3.50× faster |
| Output reuse: mean | 512 × 3, float64 | 5,955.0 | 1,700.0 | 3.50× faster |
| arccos | 1,024 elements | 4,332.0 | 1,235.8 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| broadcast arrays | 3 elements | 973.0 | 276.0 | 3.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 550.0 | 3.53× faster |
| identity | 32 × 32 | 1,396.5 | 394.5 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 620.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| moveaxis | 1 × 3 | 2,107.5 | 591.0 | 3.57× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,070.0 | 580.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 518.8 | 145.0 | 3.58× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 220.0 | 3.59× faster |
| diff | 3 elements | 1,411.0 | 392.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 502.3 | 139.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,050.0 | 290.0 | 3.62× faster |
| ix  | 1,024 elements | 1,657.1 | 457.5 | 3.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,920.0 | 530.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| vecdot | 3 elements | 409.0 | 112.5 | 3.64× faster |
| stack | 3 elements | 1,334.1 | 366.9 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,930.0 | 530.0 | 3.64× faster |
| Arguments: index range | 8 × 3, float64 | 1,530.0 | 420.0 | 3.64× faster |
| ones like | 1,024 elements | 1,024.0 | 281.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 496.6 | 134.4 | 3.69× faster |
| meshgrid | two 32-element vectors | 8,216.5 | 2,222.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| ravel multi index | 3 elements | 625.0 | 168.0 | 3.72× faster |
| linspace: dtype=int64 | 512 samples | 4,025.0 | 1,080.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.1 | 135.2 | 3.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 590.0 | 3.73× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,990.0 | 800.0 | 3.74× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| broadcast shapes | 1,024 elements | 892.0 | 238.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 480.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.0 | 134.3 | 3.78× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 290.0 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,015.0 | 1,320.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.2 | 137.4 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,980.0 | 1,310.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.9 | 133.4 | 3.81× faster |
| rollaxis | 1 × 3 | 505.0 | 132.5 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 800.0 | 3.81× faster |
| identity | 2 × 2 | 1,124.0 | 294.5 | 3.82× faster |
| 3D vector addition | indexed row, tuple as left operand | 520.2 | 136.2 | 3.82× faster |
| ones like | 3 elements | 783.0 | 205.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 527.9 | 138.2 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,470.0 | 3.82× faster |
| where | 1,024 elements | 1,055.8 | 275.6 | 3.83× faster |
| where | 3 elements | 494.4 | 129.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,150.0 | 3.84× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 450.0 | 3.84× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,730.0 | 1,230.0 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 650.0 | 3.85× faster |
| broadcast shapes | 3 elements | 910.0 | 236.5 | 3.85× faster |
| isposinf | 1,024 elements | 1,359.0 | 353.0 | 3.85× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,245.0 | 580.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| rollaxis | 16 × 64 | 506.0 | 130.5 | 3.88× faster |
| integer operator.matmul | 3 elements, int64 | 455.8 | 117.5 | 3.88× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.1 | 131.2 | 3.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 855.0 | 220.0 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 519.4 | 133.6 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector addition | existing row, tuple as left operand | 427.1 | 109.8 | 3.89× faster |
| linspace: dtype=bool | 512 samples | 3,640.0 | 935.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| linspace: retstep=True | 512 samples | 3,120.0 | 800.0 | 3.90× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.2 | 130.8 | 3.90× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.0 | 1,220.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,100.0 | 3.91× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 230.0 | 3.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,300.0 | 3.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 431.4 | 110.1 | 3.92× faster |
| take | 3 elements | 684.5 | 174.5 | 3.92× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.4 | 134.9 | 3.93× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 424.0 | 106.8 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 551.8 | 138.8 | 3.98× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.1 | 132.5 | 3.98× faster |
| ix  | 3 elements | 1,663.9 | 417.9 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 3,000.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,560.0 | 390.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as left operand | 445.7 | 111.4 | 4.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,765.0 | 440.0 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 547.7 | 136.1 | 4.02× faster |
| matmul | 1,024 elements | 880.8 | 218.5 | 4.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,200.0 | 4.04× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,750.0 | 2,900.0 | 4.05× faster |
| hstack | 1,024 elements | 1,366.9 | 337.2 | 4.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.2 | 109.6 | 4.09× faster |
| expand dims | 3 elements | 1,188.0 | 290.5 | 4.09× faster |
| Output reuse: var | 512 × 3, float64 | 14,240.0 | 3,470.0 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,020.0 | 970.0 | 4.14× faster |
| Arguments: searchsorted right | 8 elements | 790.0 | 190.0 | 4.16× faster |
| distance | 1,024 elements | 1,779.0 | 427.8 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 300.0 | 4.20× faster |
| broadcast to | 1,024 elements | 1,619.5 | 385.5 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.0 | 102.3 | 4.20× faster |
| ptp | 1,024 elements | 1,587.5 | 377.5 | 4.21× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| Array method: all | 3 elements | 615.7 | 145.9 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.3 | 106.2 | 4.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| expand dims | 1,024 elements | 1,226.0 | 290.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,440.0 | 340.0 | 4.24× faster |
| deg2rad | 1,024 elements | 1,246.6 | 294.3 | 4.24× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 3,800.0 | 4.24× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,000.0 | 4.25× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.8 | 102.8 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| integer divide | 3 elements, int64 | 523.0 | 122.5 | 4.27× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 400.0 | 4.28× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 900.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,455.0 | 3,370.0 | 4.29× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,320.0 | 6,835.0 | 4.29× faster |
| radians | 1,024 elements | 1,248.3 | 290.7 | 4.29× faster |
| broadcast to | 3 elements | 1,670.5 | 389.0 | 4.29× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,724.9 | 6,920.0 | 4.30× faster |
| integer true divide | 3 elements, int64 | 524.5 | 122.0 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.9 | 104.2 | 4.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 4,700.0 | 4.32× faster |
| Arguments: var correction | 512 × 3, float64 | 14,460.0 | 3,345.0 | 4.32× faster |
| full | 3 elements | 484.5 | 112.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 451.5 | 104.1 | 4.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,395.0 | 3,315.0 | 4.34× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,960.0 | 1,600.0 | 4.35× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.3 | 106.5 | 4.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 4,600.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 453.1 | 103.4 | 4.38× faster |
| unique: return index | 512 elements | 9,000.0 | 2,050.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.5 | 102.3 | 4.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 469.0 | 106.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| full like | 3 elements | 621.0 | 139.5 | 4.45× faster |
| cumsum | 1,024 elements | 4,498.5 | 1,010.5 | 4.45× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.0 | 570.0 | 4.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,365.0 | 5,915.0 | 4.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 3,700.0 | 4.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| integer operator.true divide | 3 elements, int64 | 542.1 | 120.9 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,365.0 | 970.0 | 4.50× faster |
| around | 1,024 elements | 911.5 | 202.5 | 4.50× faster |
| 2D vector addition | existing row, tuple as right operand | 459.4 | 101.9 | 4.51× faster |
| operator.matmul | 3 elements | 441.5 | 97.5 | 4.53× faster |
| meshgrid | two 3-element vectors | 7,183.5 | 1,582.5 | 4.54× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 630.0 | 4.54× faster |
| 3D vector addition | existing row, tuple as right operand | 469.3 | 103.2 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 190.0 | 4.58× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 170.0 | 4.59× faster |
| 2D vector cross product | pre-existing rows | 334.1 | 72.7 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,080.0 | 5,890.0 | 4.60× faster |
| argwhere | 1,024 elements | 3,500.6 | 758.6 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,450.0 | 530.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 720.0 | 4.62× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,210.0 | 910.0 | 4.63× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 390.0 | 4.67× faster |
| array | 1,024 elements | 18,458.0 | 3,952.2 | 4.67× faster |
| linspace: endpoint=False | 512 samples | 2,900.0 | 620.0 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,500.0 | 4.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,685.0 | 360.0 | 4.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 360.0 | 4.69× faster |
| interp.unordered | 3 elements | 562.5 | 119.0 | 4.73× faster |
| repeat | 3 elements | 652.5 | 138.0 | 4.73× faster |
| round | 1,024 elements | 904.3 | 191.2 | 4.73× faster |
| Output reuse: prod | 512 × 3, float64 | 4,510.0 | 950.0 | 4.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| interp | 3 elements | 552.5 | 115.0 | 4.80× faster |
| rad2deg | 1,024 elements | 1,188.4 | 246.7 | 4.82× faster |
| clip | 1,024 elements | 1,768.5 | 366.9 | 4.82× faster |
| operator.matmul | 1,024 elements | 879.0 | 182.0 | 4.83× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 200.0 | 4.85× faster |
| dot | 1,024 elements | 803.8 | 165.3 | 4.86× faster |
| dot | 3 elements | 376.1 | 77.2 | 4.87× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 4,450.0 | 4.90× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,730.0 | 960.0 | 4.93× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 12,200.0 | 2,450.0 | 4.98× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,700.0 | 940.0 | 5.00× faster |
| 2D vector dot product | pre-existing rows | 370.5 | 73.5 | 5.04× faster |
| Array method: mean | 1,024 elements | 1,644.5 | 326.0 | 5.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,480.0 | 490.0 | 5.06× faster |
| inner | 1,024 elements | 899.5 | 177.5 | 5.07× faster |
| degrees | 1,024 elements | 1,185.0 | 233.7 | 5.07× faster |
| 3D vector dot product | pre-existing rows | 377.1 | 74.3 | 5.08× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 190.0 | 5.11× faster |
| inner | 3 elements | 467.0 | 91.0 | 5.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,250.0 | 4,300.0 | 5.17× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 170.0 | 5.24× faster |
| std | 1,024 elements | 6,063.0 | 1,157.0 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,710.0 | 5.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,700.0 | 700.0 | 5.29× faster |
| linalg.det | 32 × 32 | 6,263.6 | 1,184.0 | 5.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,905.0 | 360.0 | 5.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 440.0 | 5.30× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 450.0 | 5.31× faster |
| squared length | 1,024 elements | 822.1 | 154.3 | 5.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,120.0 | 210.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,075.0 | 200.0 | 5.38× faster |
| amax | 1,024 elements | 1,032.3 | 190.4 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 320.0 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 402.8 | 73.6 | 5.47× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,070.0 | 195.0 | 5.49× faster |
| amin | 1,024 elements | 1,094.8 | 198.4 | 5.52× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 590.0 | 5.53× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,935.0 | 1,255.0 | 5.53× faster |
| Array method: mean | 3 elements | 1,400.5 | 253.0 | 5.54× faster |
| determinant | 32 × 32 | 6,873.2 | 1,237.7 | 5.55× faster |
| 2D vector squared length | pre-existing rows | 403.3 | 71.9 | 5.61× faster |
| diagflat | 32 elements | 2,599.5 | 458.5 | 5.67× faster |
| argmin | 1,024 elements | 1,061.0 | 187.0 | 5.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| zeros like | 1,024 elements | 973.7 | 171.1 | 5.69× faster |
| isclose | 1,024 elements | 10,344.5 | 1,814.5 | 5.70× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,025.0 | 530.0 | 5.71× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 310.0 | 5.71× faster |
| ravel multi index | 1,024 elements | 3,853.5 | 671.0 | 5.74× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,360.0 | 1,270.0 | 5.80× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,250.1 | 214.5 | 5.83× faster |
| squared length | 3 elements | 408.3 | 69.3 | 5.89× faster |
| Arguments: unique options | 512 elements | 16,710.0 | 2,830.0 | 5.90× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| Output reuse: sum | 8 × 3, float64 | 1,370.0 | 230.0 | 5.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 430.0 | 5.98× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,770.0 | 2,970.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,905.0 | 1,810.0 | 6.02× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,670.0 | 1,770.0 | 6.03× faster |
| Output reuse: amin | 512 × 3, float64 | 8,515.0 | 1,410.0 | 6.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,655.0 | 1,760.0 | 6.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,860.0 | 470.0 | 6.09× faster |
| around | 3 elements | 729.0 | 119.0 | 6.13× faster |
| hstack | 3 elements | 914.9 | 147.7 | 6.19× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,890.0 | 300.0 | 6.30× faster |
| Output reuse: amin | 8 × 3, float64 | 1,450.0 | 230.0 | 6.30× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.0 | 210.0 | 6.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,370.0 | 2,110.0 | 6.34× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 450.0 | 6.36× faster |
| argmax | 3 elements | 782.0 | 123.0 | 6.36× faster |
| ones | 3 elements | 545.4 | 85.6 | 6.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 210.0 | 6.48× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,230.0 | 800.0 | 6.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 420.0 | 6.55× faster |
| outer | 3 elements | 1,094.5 | 167.0 | 6.55× faster |
| unique: return index | 8 elements | 2,890.0 | 440.0 | 6.57× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 260.0 | 6.58× faster |
| random.uniform | 3 elements | 1,135.0 | 172.0 | 6.60× faster |
| argsort | 3 elements, non-monotonic | 928.5 | 139.5 | 6.66× faster |
| argmin | 3 elements | 817.0 | 122.5 | 6.67× faster |
| searchsorted | 3 elements | 649.5 | 97.0 | 6.70× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,685.0 | 995.0 | 6.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,695.0 | 400.0 | 6.74× faster |
| ptp | 3 elements | 1,386.5 | 203.5 | 6.81× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,310.0 | 190.0 | 6.89× faster |
| tile | 1,024 elements | 2,243.0 | 325.0 | 6.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,315.0 | 190.0 | 6.92× faster |
| sum | 1,024 elements | 1,182.9 | 170.7 | 6.93× faster |
| diagflat | 3 elements | 2,403.0 | 345.0 | 6.97× faster |
| Output reuse: any | 8 × 3, float64 | 1,395.0 | 200.0 | 6.98× faster |
| allclose | 1,024 elements | 11,510.0 | 1,645.5 | 6.99× faster |
| linspace | 1,024 elements | 3,312.8 | 470.4 | 7.04× faster |
| linspace: dtype=int64 | 8 samples | 3,325.0 | 470.0 | 7.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,250.0 | 1,000.0 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 950.0 | 7.26× faster |
| linspace: dtype=float64 | 8 samples | 2,910.0 | 400.0 | 7.27× faster |
| any | 3 elements | 1,198.5 | 164.5 | 7.29× faster |
| isneginf | 3 elements | 849.0 | 115.5 | 7.35× faster |
| round | 3 elements | 678.3 | 91.8 | 7.39× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,015.0 | 1,760.0 | 7.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,680.0 | 3,450.0 | 7.44× faster |
| zeros like | 3 elements | 682.6 | 91.3 | 7.48× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,715.0 | 3,420.0 | 7.52× faster |
| cumsum | 3 elements | 1,022.0 | 135.0 | 7.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 950.0 | 7.58× faster |
| linspace: dtype=bool | 8 samples | 3,110.0 | 410.0 | 7.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 350.0 | 7.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,650.0 | 1,000.0 | 7.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 950.0 | 7.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 240.0 | 7.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,475.0 | 3,420.0 | 7.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,515.0 | 3,660.0 | 7.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,530.0 | 3,390.0 | 7.83× faster |
| 2D vector squared distance | pre-existing rows | 609.6 | 77.8 | 7.84× faster |
| prod | 3 elements | 968.5 | 123.5 | 7.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 140.0 | 7.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,150.0 | 900.0 | 7.94× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,705.0 | 3,610.0 | 7.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,480.0 | 3,445.0 | 7.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| linspace: endpoint=False | 8 samples | 2,480.0 | 310.0 | 8.00× faster |
| nansum | 1,024 elements, finite/NaN | 4,495.5 | 558.0 | 8.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,585.0 | 3,410.0 | 8.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,865.0 | 230.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 3D vector squared distance | pre-existing rows | 615.2 | 75.2 | 8.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| any | 1,024 elements | 1,351.5 | 165.0 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,650.0 | 800.0 | 8.31× faster |
| indices | 2 × 2 | 1,703.5 | 204.5 | 8.33× faster |
| squared distance | 3 elements | 622.5 | 73.5 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| Arguments: interp period | 8 elements | 6,120.0 | 720.0 | 8.50× faster |
| interp.unordered | 1,024 elements | 45,102.5 | 5,304.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| amax | 3 elements | 914.1 | 105.8 | 8.64× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 210.0 | 8.67× faster |
| amin | 3 elements | 905.4 | 104.4 | 8.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,490.0 | 170.0 | 8.76× faster |
| interp.periodic | 3 elements | 5,598.0 | 638.5 | 8.77× faster |
| isposinf | 3 elements | 1,021.5 | 115.5 | 8.84× faster |
| sum | 3 elements | 950.7 | 106.6 | 8.92× faster |
| mean | 1,024 elements | 1,941.5 | 217.5 | 8.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| cross | 1,024 × 3 | 16,403.0 | 1,797.1 | 9.13× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,480.0 | 270.0 | 9.19× faster |
| cumprod | 3 elements | 1,001.2 | 108.0 | 9.27× faster |
| fabs | 1,024 elements | 2,126.0 | 228.0 | 9.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 750.0 | 9.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,920.0 | 205.0 | 9.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,500.0 | 265.0 | 9.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,990.0 | 210.0 | 9.48× faster |
| roll | 1,024 elements | 4,538.5 | 475.5 | 9.54× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 510.0 | 9.61× faster |
| 3D vector length (norm) | pre-existing rows | 769.5 | 79.8 | 9.64× faster |
| 2D vector distance | pre-existing rows | 1,054.5 | 108.8 | 9.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D vector length (norm) | pre-existing rows | 772.8 | 79.5 | 9.72× faster |
| 3D vector distance | pre-existing rows | 1,053.1 | 107.9 | 9.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 170.0 | 9.82× faster |
| linalg.norm | 3 elements | 798.7 | 79.2 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| clip | 3 elements | 1,521.6 | 148.1 | 10.27× faster |
| distance | 3 elements | 1,064.3 | 102.9 | 10.34× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,249.5 | 600.0 | 10.42× faster |
| nansum | 3 elements, finite/NaN | 2,372.5 | 225.0 | 10.54× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 290.0 | 10.62× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 470.0 | 10.68× faster |
| all | 3 elements | 1,173.7 | 109.4 | 10.73× faster |
| Output reuse: mean | 8 × 3, float64 | 2,475.0 | 230.0 | 10.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,389.5 | 1,889.0 | 10.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,435.0 | 760.0 | 11.10× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| mean | 3 elements | 1,718.0 | 153.5 | 11.19× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 180.0 | 11.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,775.5 | 1,726.5 | 11.45× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,400.0 | 600.0 | 12.33× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,450.0 | 600.0 | 12.42× faster |
| random.randint | 3 elements | 2,759.5 | 220.5 | 12.51× faster |
| normalize | 3 elements | 1,179.3 | 91.7 | 12.86× faster |
| determinant | 3 × 3 | 1,511.2 | 116.5 | 12.97× faster |
| linalg.det | 3 × 3 | 1,517.5 | 116.8 | 12.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,490.0 | 2,080.0 | 13.22× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,920.0 | 220.0 | 13.27× faster |
| linspace | 3 elements | 2,434.0 | 183.3 | 13.28× faster |
| roll | 3 elements | 4,232.0 | 317.0 | 13.35× faster |
| 2D vector normalization | pre-existing rows | 1,187.1 | 88.6 | 13.40× faster |
| 3D vector normalization | pre-existing rows | 1,187.3 | 87.4 | 13.58× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,820.0 | 2,040.0 | 13.64× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,885.0 | 2,040.0 | 13.67× faster |
| unique: return counts | 8 elements | 5,345.0 | 390.0 | 13.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,710.0 | 2,070.0 | 13.87× faster |
| Output reuse: std | 8 × 3, float64 | 5,845.0 | 420.0 | 13.92× faster |
| Arguments: unique equal nan | 8 elements | 4,970.0 | 350.0 | 14.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,560.0 | 390.0 | 14.26× faster |
| argwhere | 3 elements | 1,575.4 | 107.4 | 14.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,870.0 | 530.0 | 14.85× faster |
| tile | 3 elements | 2,083.5 | 140.0 | 14.88× faster |
| Array protocol: contains | 3 int64 elements | 1,057.5 | 68.1 | 15.53× faster |
| nanmax | 3 elements, finite/NaN | 1,693.0 | 108.5 | 15.60× faster |
| nanmin | 3 elements, finite/NaN | 1,681.0 | 107.0 | 15.71× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,230.0 | 580.0 | 15.91× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,690.0 | 1,570.0 | 16.36× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,830.0 | 1,575.0 | 16.40× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 340.0 | 16.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,735.0 | 345.0 | 16.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,450.0 | 1,550.0 | 17.06× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,640.0 | 1,550.0 | 17.19× faster |
| Arguments: var correction | 8 × 3, float64 | 5,690.0 | 330.0 | 17.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,100.0 | 350.0 | 17.43× faster |
| Arguments: unique options | 8 elements | 9,350.0 | 530.0 | 17.64× faster |
| Arguments: std correction | 8 × 3, float64 | 5,985.0 | 335.0 | 17.87× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,360.0 | 300.0 | 17.87× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,245.0 | 810.0 | 20.06× faster |
| unique | 3 elements | 4,800.0 | 206.7 | 23.22× faster |
| std | 3 elements | 5,228.5 | 221.0 | 23.66× faster |
| isclose | 3 elements | 8,305.5 | 264.5 | 31.40× faster |
| unique: axis=0, return counts | 512 × 2 | 135,625.0 | 4,250.0 | 31.91× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,625.0 | 610.0 | 33.81× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,225.0 | 4,535.0 | 34.45× faster |
| unique: axis=0, return index | 8 × 2 | 16,860.0 | 480.0 | 35.12× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,840.0 | 620.0 | 35.23× faster |
| unique: axis=0, return index | 512 × 2 | 141,865.0 | 3,820.0 | 37.14× faster |
| unique: axis=0, return counts | 8 × 2 | 18,075.0 | 470.0 | 38.46× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 203,925.0 | 4,990.0 | 40.87× faster |
| allclose | 3 elements | 9,538.5 | 148.0 | 64.45× faster |
| 3D vector cross product | pre-existing rows | 10,999.0 | 94.7 | 116.15× faster |
| Array protocol: repr | 3 int64 elements | 12,913.5 | 104.2 | 123.93× faster |
| cross | 3 elements | 11,824.5 | 95.1 | 124.34× faster |
| coplanar | 4 points | 14,308.5 | 54.0 | 264.97× faster |
| coplanar | 1,024 points | 706,700.5 | 1,051.0 | 672.41× faster |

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
