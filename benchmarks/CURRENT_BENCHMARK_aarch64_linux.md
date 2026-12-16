# nvarray full benchmark (aarch64, linux)

**2026-12-16 16:52 MST** · **4130 benchmark measurements** · **2065 NumPy comparisons**

nvarray faster than NumPy: **2056/2065**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.39× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,095.0 | 6,618.0 | 1.30× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,079.0 | 6,556.0 | 1.29× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 10,567.5 | 11,795.0 | 1.12× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 69.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,955.5 | 5,121.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 54.1 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.9 | 53.6 | 1.01× faster |
| Array method: tolist | 3 elements | 128.8 | 123.9 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,399.5 | 73,345.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 215.4 | 204.9 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,507.0 | 15,637.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,670.5 | 83,656.5 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,586.0 | 66,311.5 | 1.09× faster |
| Array method: transpose | 3 elements | 190.0 | 172.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.5 | 88.4 | 1.10× faster |
| Array method: transpose | 1,024 elements | 185.0 | 163.0 | 1.13× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,657.0 | 10,238.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.0 | 204.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 265.6 | 229.3 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,218.7 | 1,039.0 | 1.17× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,951.5 | 4,199.5 | 1.18× faster |
| Array method: reshape | 1,024 elements | 168.0 | 141.8 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,328.0 | 51,743.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 119.0 | 1.19× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,456.0 | 10,327.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,954.5 | 4,053.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 210.5 | 165.0 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 640.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,382.6 | 1,062.6 | 1.30× faster |
| Array method: ravel | 3 elements | 113.5 | 87.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 113.8 | 86.5 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,944.9 | 9,690.0 | 1.34× faster |
| Array method: reshape | 3 elements | 175.3 | 129.5 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 400.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,820.0 | 9,985.0 | 1.38× faster |
| nvarray | 1,024 elements | 199.6 | 142.9 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,210.0 | 9,455.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| empty | 1,024 elements | 147.8 | 104.4 | 1.42× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| sqrt | 1,024 elements | 575.4 | 399.2 | 1.44× faster |
| random.seed | seed value | 1,452.0 | 1,002.0 | 1.45× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 473.5 | 323.5 | 1.46× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,590.5 | 1,071.5 | 1.48× faster |
| multiply | 1,024 elements | 438.7 | 295.5 | 1.48× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,320.0 | 1.49× faster |
| nvarray | 3 elements | 129.0 | 86.1 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,939.9 | 1,961.9 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| float64 | scalar 3 | 123.5 | 81.5 | 1.52× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,965.5 | 3,274.0 | 1.52× faster |
| empty | 3 elements | 131.3 | 86.5 | 1.52× faster |
| float64 | scalar 1,024 | 123.5 | 81.0 | 1.52× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,600.0 | 1.53× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,471.5 | 1,596.0 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| equal | 1,024 elements | 403.3 | 258.8 | 1.56× faster |
| random.rand | 1,024 elements | 3,780.0 | 2,423.0 | 1.56× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,045.0 | 3,845.5 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 411.3 | 260.7 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,825.0 | 3,690.0 | 1.58× faster |
| zeros | 3 elements | 132.2 | 83.7 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,690.0 | 1.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| iterable | 1,024 elements | 112.5 | 71.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 397.6 | 250.8 | 1.59× faster |
| array | 3 elements | 217.3 | 136.9 | 1.59× faster |
| sqrt out | 512 elements | 510.0 | 320.0 | 1.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: isfinite | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| arctan | 1,024 elements | 3,487.5 | 2,179.0 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 401.2 | 248.8 | 1.61× faster |
| iterable | 3 elements | 113.0 | 70.0 | 1.61× faster |
| integer less equal | 1,024 elements, int64 | 403.1 | 249.3 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Output reuse: multiply | 512 × 3, float64 | 665.0 | 410.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,092.5 | 7,437.0 | 1.63× faster |
| integer greater equal | 1,024 elements, int64 | 403.1 | 247.4 | 1.63× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| greater equal | 1,024 elements | 406.8 | 248.8 | 1.64× faster |
| greater | 1,024 elements | 423.7 | 259.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| radians | 3 elements | 213.6 | 130.1 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 439.5 | 266.6 | 1.65× faster |
| deg2rad | 3 elements | 213.3 | 129.3 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| floor divide | 1,024 elements | 4,889.1 | 2,954.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| Array method: all | 1,024 elements | 789.9 | 475.8 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 484.3 | 291.1 | 1.66× faster |
| Array method: copy | 1,024 elements | 313.1 | 188.1 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| integer multiply | 1,024 elements, int64 | 636.8 | 381.6 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 417.4 | 249.6 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 413.3 | 247.1 | 1.67× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,733.5 | 7,006.0 | 1.67× faster |
| integer subtract | 1,024 elements, int64 | 482.8 | 288.1 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 6,265.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,756.0 | 6,987.0 | 1.68× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 475.0 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 800.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 418.8 | 247.8 | 1.69× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 355.0 | 210.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| less | 1,024 elements | 422.9 | 248.7 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,439.7 | 1,431.4 | 1.70× faster |
| fabs | 3 elements | 237.0 | 139.0 | 1.71× faster |
| less equal | 1,024 elements | 444.4 | 260.5 | 1.71× faster |
| arcsinh | 1,024 elements | 6,942.5 | 4,062.0 | 1.71× faster |
| operator.xor | 1,024 elements | 484.8 | 282.9 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 425.4 | 248.2 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 5,300.0 | 1.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 900.0 | 1.72× faster |
| trunc | 3 elements | 245.5 | 142.5 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 550.0 | 1.73× faster |
| logical or | 1,024 elements | 744.8 | 429.7 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| bitwise and | 1,024 elements | 486.3 | 280.3 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 435.8 | 251.1 | 1.74× faster |
| not equal | 1,024 elements | 449.8 | 259.0 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,650.0 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.9 | 290.4 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.1 | 320.0 | 1.75× faster |
| isnan | 1,024 elements | 402.0 | 229.0 | 1.76× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 205.0 | 1.76× faster |
| Array method: flatten | 1,024 elements | 331.8 | 188.9 | 1.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,400.0 | 1.76× faster |
| sin out | 8 elements | 335.0 | 190.0 | 1.76× faster |
| isinf | 1,024 elements | 404.0 | 228.5 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| bitwise or | 1,024 elements | 516.0 | 291.6 | 1.77× faster |
| mod | 3 elements | 261.9 | 148.0 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 585.0 | 330.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,400.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| random.uniform | 1,024 elements | 4,753.0 | 2,669.0 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 730.0 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,251.6 | 2,366.0 | 1.80× faster |
| subtract | 1,024 elements | 431.0 | 239.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| arcsinh | 3 elements | 251.5 | 139.5 | 1.80× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 460.0 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| fromiter | 3 elements | 436.0 | 240.5 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,130.0 | 1.81× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,280.1 | 705.0 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 550.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| sqrt out | 8 elements | 300.0 | 165.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Array method: copy | 3 elements | 174.0 | 95.7 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 365.5 | 201.0 | 1.82× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,116.0 | 4,462.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 549.5 | 1.82× faster |
| integer add | 3 elements, int64 | 250.2 | 137.3 | 1.82× faster |
| sinh | 3 elements | 251.5 | 138.0 | 1.82× faster |
| logical and | 1,024 elements | 750.7 | 411.7 | 1.82× faster |
| integer operator.multiply | 1,024 elements, int64 | 663.9 | 364.0 | 1.82× faster |
| Array method: flatten | 3 elements | 176.7 | 96.7 | 1.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,817.5 | 13,570.0 | 1.83× faster |
| concatenate | 3 elements | 379.5 | 207.5 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 454.7 | 248.3 | 1.83× faster |
| bitwise xor | 1,024 elements | 519.0 | 283.1 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| exp | 1,024 elements | 3,179.5 | 1,734.0 | 1.83× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 505.0 | 275.2 | 1.84× faster |
| ndim | 3 elements | 159.0 | 86.5 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 182.5 | 99.0 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,200.0 | 1.85× faster |
| true divide | 1,024 elements | 458.6 | 248.4 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| frombuffer.writable | 3 elements | 184.5 | 99.5 | 1.85× faster |
| Arguments: fromiter count | 8 Python integers | 575.0 | 310.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| remainder | 3 elements | 263.2 | 141.6 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 6,305.0 | 3,390.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,525.0 | 4,030.0 | 1.87× faster |
| empty like | 3 elements | 207.5 | 111.0 | 1.87× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| divide | 1,024 elements | 464.2 | 248.1 | 1.87× faster |
| ndim | 1,024 elements | 160.0 | 85.5 | 1.87× faster |
| true divide | 3 elements | 248.1 | 132.5 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| concatenate | 1,024 elements | 738.5 | 393.0 | 1.88× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 510.0 | 1.88× faster |
| rad2deg | 3 elements | 213.8 | 113.5 | 1.88× faster |
| add | 1,024 elements | 431.0 | 228.7 | 1.88× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,335.0 | 3,890.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 990.0 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 820.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| log1p | 3 elements | 244.5 | 129.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: sqrt | 8 × 3, float64 | 285.0 | 150.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| where(condition): 1d | 8 elements | 305.0 | 160.0 | 1.91× faster |
| integer minimum | 1,024 elements, int64 | 451.1 | 236.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| expm1 | 3 elements | 242.0 | 126.5 | 1.91× faster |
| log10 | 3 elements | 248.0 | 129.5 | 1.92× faster |
| integer maximum | 1,024 elements, int64 | 433.4 | 226.3 | 1.92× faster |
| Array method: astype | 3 elements | 221.1 | 115.2 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| degrees | 3 elements | 218.1 | 113.5 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| divide | 3 elements | 245.1 | 127.3 | 1.93× faster |
| arcsin | 3 elements | 246.5 | 128.0 | 1.93× faster |
| floor divide | 3 elements | 250.9 | 130.2 | 1.93× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: clip | 512 × 3, float64 | 1,770.0 | 915.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Arguments: bincount weights | 512 elements | 1,030.0 | 530.0 | 1.94× faster |
| trunc | 1,024 elements | 424.5 | 218.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,000.0 | 7,700.0 | 1.95× faster |
| integer multiply | 3 elements, int64 | 242.0 | 124.2 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 200.0 | 1.95× faster |
| log2 | 3 elements | 238.0 | 122.0 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| log | 3 elements | 238.5 | 122.0 | 1.95× faster |
| logical not | 1,024 elements | 672.2 | 343.1 | 1.96× faster |
| arctan | 3 elements | 244.0 | 124.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,700.0 | 1.97× faster |
| exp | 3 elements | 240.5 | 122.0 | 1.97× faster |
| Array protocol: pickle | 3 int64 elements | 3,991.1 | 2,013.9 | 1.98× faster |
| integer subtract | 3 elements, int64 | 243.5 | 122.8 | 1.98× faster |
| integer operator.negative | 1,024 elements, int64 | 378.0 | 189.9 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 237.5 | 119.0 | 2.00× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,920.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.1 | 180.0 | 2.00× faster |
| fmin | 1,024 elements | 481.0 | 240.0 | 2.00× faster |
| operator.divmod | 3 elements | 566.1 | 282.4 | 2.00× faster |
| integer divmod | 3 elements, int64 | 567.4 | 282.9 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 367.7 | 183.0 | 2.01× faster |
| right shift | 3 elements | 244.0 | 121.3 | 2.01× faster |
| column stack | 1,024 elements | 1,701.5 | 844.5 | 2.01× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,301.5 | 1,638.5 | 2.01× faster |
| expm1 | 1,024 elements | 3,879.0 | 1,924.0 | 2.02× faster |
| bitwise or | 3 elements | 241.0 | 119.4 | 2.02× faster |
| log1p | 1,024 elements | 5,050.5 | 2,496.0 | 2.02× faster |
| Arguments: transpose axes | 512 × 3, float64 | 425.0 | 210.0 | 2.02× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,285.0 | 1,129.0 | 2.02× faster |
| Array method: min | 1,024 elements | 463.4 | 228.7 | 2.03× faster |
| Array method: astype | 1,024 elements | 455.5 | 224.5 | 2.03× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 679.0 | 334.5 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,700.0 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| minimum | 1,024 elements | 436.9 | 214.1 | 2.04× faster |
| abs | 1,024 elements | 363.7 | 177.9 | 2.04× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 880.1 | 430.0 | 2.05× faster |
| copy | 3 elements | 300.5 | 146.5 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| copy | 1,024 elements | 480.0 | 233.5 | 2.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,250.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 468.0 | 226.5 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| arctan2 | 3 elements | 266.7 | 129.0 | 2.07× faster |
| maximum | 1,024 elements | 441.7 | 213.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,450.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Arguments: transpose axes | 8 × 3, float64 | 425.0 | 205.0 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 590.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| logical or | 3 elements | 249.2 | 119.9 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Array method: max | 1,024 elements | 491.4 | 235.8 | 2.08× faster |
| floor | 1,024 elements | 369.2 | 177.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,505.0 | 2,630.0 | 2.09× faster |
| signbit | 3 elements | 241.0 | 115.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 243.6 | 116.2 | 2.10× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 430.0 | 205.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer equal | 3 elements, int64 | 241.7 | 114.8 | 2.11× faster |
| logical xor | 3 elements | 261.6 | 124.2 | 2.11× faster |
| nanmax | 1,024 elements, finite/NaN | 1,840.5 | 873.5 | 2.11× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 450.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 260.1 | 123.2 | 2.11× faster |
| isfinite | 3 elements | 245.0 | 116.0 | 2.11× faster |
| integer power | 3 elements, int64 | 244.2 | 115.6 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| left shift | 3 elements | 245.2 | 115.9 | 2.12× faster |
| integer operator.add | 3 elements, int64 | 265.8 | 125.6 | 2.12× faster |
| rint | 3 elements | 240.5 | 113.5 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,700.0 | 2.12× faster |
| sign | 1,024 elements | 735.1 | 346.6 | 2.12× faster |
| square | 3 elements | 239.0 | 112.5 | 2.12× faster |
| hypot | 3 elements | 245.6 | 115.6 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| square | 1,024 elements | 429.5 | 202.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| fmin.different | 1,024 elements | 453.5 | 212.5 | 2.13× faster |
| invert | 3 elements | 212.6 | 99.6 | 2.13× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,243.5 | 9,951.5 | 2.13× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 220.0 | 2.14× faster |
| sin | 3 elements | 223.0 | 104.3 | 2.14× faster |
| negative | 1,024 elements | 382.6 | 178.9 | 2.14× faster |
| integer pow | 3 elements, int64 | 243.9 | 114.0 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| isinf | 3 elements | 250.0 | 116.5 | 2.15× faster |
| sign | 3 elements | 218.9 | 102.0 | 2.15× faster |
| empty like | 1,024 elements | 241.0 | 112.0 | 2.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 407.0 | 189.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 413.0 | 191.5 | 2.16× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 409.0 | 189.5 | 2.16× faster |
| bitwise invert | 3 elements | 213.1 | 98.6 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| isnan | 3 elements | 255.0 | 117.5 | 2.17× faster |
| isscalar | 1,024 elements | 533.0 | 245.5 | 2.17× faster |
| absolute | 1,024 elements | 374.1 | 172.3 | 2.17× faster |
| cos | 3 elements | 218.8 | 100.7 | 2.17× faster |
| less | 3 elements | 249.5 | 114.7 | 2.18× faster |
| fmax | 1,024 elements | 518.0 | 238.0 | 2.18× faster |
| size | 1,024 elements | 198.5 | 91.0 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| integer operator.multiply | 3 elements, int64 | 279.7 | 127.8 | 2.19× faster |
| bitwise xor | 3 elements | 255.8 | 116.8 | 2.19× faster |
| ceil | 1,024 elements | 375.9 | 171.6 | 2.19× faster |
| isfinite | 1,024 elements | 389.0 | 177.5 | 2.19× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 394.5 | 180.0 | 2.19× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 260.0 | 2.19× faster |
| minimum | 3 elements | 244.6 | 111.4 | 2.20× faster |
| operator.left shift | 1,024 elements | 528.6 | 240.6 | 2.20× faster |
| left shift | 1,024 elements | 504.9 | 229.6 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| right shift | 1,024 elements | 547.4 | 248.8 | 2.20× faster |
| integer greater equal | 3 elements, int64 | 249.8 | 113.5 | 2.20× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,410.0 | 1,095.0 | 2.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 990.0 | 2.20× faster |
| Output reuse: power | 512 × 3, float64 | 10,675.1 | 4,840.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 488.2 | 221.3 | 2.21× faster |
| arccos | 3 elements | 220.8 | 100.0 | 2.21× faster |
| integer minimum | 3 elements, int64 | 241.3 | 109.2 | 2.21× faster |
| bitwise and | 3 elements | 244.2 | 110.5 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 274.8 | 124.2 | 2.21× faster |
| tan | 3 elements | 221.5 | 100.1 | 2.21× faster |
| isscalar | 3 elements | 545.5 | 246.5 | 2.21× faster |
| signbit | 1,024 elements | 367.5 | 165.5 | 2.22× faster |
| integer not equal | 3 elements, int64 | 241.9 | 108.9 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,780.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,495.0 | 670.0 | 2.23× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 397.5 | 178.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,050.0 | 4,500.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 4,700.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| integer operator.subtract | 3 elements, int64 | 268.4 | 119.9 | 2.24× faster |
| size | 3 elements | 201.5 | 90.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| integer less | 3 elements, int64 | 257.4 | 114.9 | 2.24× faster |
| column stack | 3 elements | 1,117.0 | 497.0 | 2.25× faster |
| maximum | 3 elements | 246.2 | 109.5 | 2.25× faster |
| integer mod | 3 elements, int64 | 244.3 | 108.6 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 495.0 | 220.0 | 2.25× faster |
| arcsin | 1,024 elements | 4,099.0 | 1,820.0 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,420.0 | 2,850.0 | 2.25× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,110.5 | 936.0 | 2.25× faster |
| rint | 1,024 elements | 455.5 | 202.0 | 2.25× faster |
| integer negative | 3 elements, int64 | 215.2 | 95.1 | 2.26× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.0 | 4,865.0 | 2.26× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| less equal | 3 elements | 260.9 | 115.2 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,800.0 | 2.27× faster |
| logical and | 3 elements | 250.8 | 110.6 | 2.27× faster |
| operator.floordiv | 3 elements | 266.5 | 117.3 | 2.27× faster |
| interp.periodic | 1,024 elements | 25,124.5 | 11,054.5 | 2.27× faster |
| integer less equal | 3 elements, int64 | 257.4 | 113.1 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,700.0 | 2.28× faster |
| copysign | 3 elements | 258.5 | 113.5 | 2.28× faster |
| integer greater | 3 elements, int64 | 245.6 | 107.8 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise or | 3 elements | 800.0 | 350.0 | 2.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.1 | 95.3 | 2.29× faster |
| atleast 1d | 1,024 elements | 205.0 | 89.5 | 2.29× faster |
| atleast 2d | 1,024 elements | 374.5 | 163.5 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,750.0 | 1,200.0 | 2.29× faster |
| atleast 1d | 3 elements | 204.0 | 89.0 | 2.29× faster |
| greater equal | 3 elements | 248.7 | 108.4 | 2.29× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 534.5 | 232.5 | 2.30× faster |
| integer abs | 3 elements, int64 | 220.5 | 95.9 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| operator.right shift | 1,024 elements | 566.6 | 245.5 | 2.31× faster |
| fmax | 3 elements | 286.5 | 124.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer maximum | 3 elements, int64 | 251.0 | 108.4 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| copysign | 1,024 elements | 740.5 | 318.5 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 490.0 | 2.33× faster |
| arccos | 1,024 elements | 4,432.4 | 1,903.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.add | 1,024 elements, int64 | 480.0 | 205.5 | 2.34× faster |
| Array method: max | 3 elements | 359.9 | 153.8 | 2.34× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,570.0 | 670.0 | 2.34× faster |
| integer positive | 3 elements, int64 | 213.1 | 90.8 | 2.35× faster |
| integer remainder | 3 elements, int64 | 255.4 | 108.7 | 2.35× faster |
| bitwise not | 3 elements | 222.2 | 94.3 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 335.0 | 2.36× faster |
| atleast 2d | 3 elements | 384.5 | 163.0 | 2.36× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 215.6 | 91.3 | 2.36× faster |
| operator.right shift | 3 elements | 268.6 | 113.7 | 2.36× faster |
| not equal | 3 elements | 260.4 | 110.0 | 2.37× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| integer operator.power | 3 elements, int64 | 266.0 | 112.2 | 2.37× faster |
| pow | 1,024 elements | 6,897.3 | 2,907.8 | 2.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| fmin | 3 elements | 267.0 | 112.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| vstack | 1,024 elements | 1,666.5 | 697.5 | 2.39× faster |
| negative | 3 elements | 216.3 | 90.5 | 2.39× faster |
| equal | 3 elements | 259.4 | 108.1 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| operator.left shift | 3 elements | 272.9 | 113.7 | 2.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,010.0 | 1,250.0 | 2.41× faster |
| frombuffer | 3 elements | 218.0 | 90.5 | 2.41× faster |
| power | 1,024 elements | 7,194.0 | 2,982.6 | 2.41× faster |
| reshape | 1,024 elements | 518.0 | 214.5 | 2.41× faster |
| abs | 3 elements | 218.2 | 90.3 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 263.6 | 109.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,050.0 | 2.42× faster |
| absolute | 3 elements | 228.6 | 94.4 | 2.42× faster |
| result type | 1,024 elements | 166.4 | 68.7 | 2.42× faster |
| integer positive | 1,024 elements, int64 | 443.8 | 183.2 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 447.2 | 184.5 | 2.42× faster |
| greater | 3 elements | 260.9 | 107.6 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 218.5 | 90.1 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 264.8 | 108.9 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.3 | 109.0 | 2.44× faster |
| bincount | 3 elements | 270.0 | 110.5 | 2.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| logical not | 3 elements | 220.2 | 90.0 | 2.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,090.0 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 280.7 | 114.4 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,150.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 262.6 | 106.9 | 2.46× faster |
| frombuffer | 1,024 elements | 220.0 | 89.5 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 468.4 | 190.5 | 2.46× faster |
| floor | 3 elements | 215.9 | 87.7 | 2.46× faster |
| sqrt | 3 elements | 217.0 | 88.0 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,990.5 | 4,440.5 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,400.0 | 2.48× faster |
| Array method: prod | 3 elements | 437.5 | 176.5 | 2.48× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,130.1 | 2.48× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,130.0 | 2.48× faster |
| unravel index | 3 elements | 555.5 | 224.0 | 2.48× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,250.0 | 2.48× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 774.5 | 311.5 | 2.49× faster |
| divmod | 1,024 elements | 5,475.1 | 2,201.4 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| positive | 3 elements | 225.7 | 90.7 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.0 | 4,400.0 | 2.49× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,350.0 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 279.7 | 112.3 | 2.49× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.1 | 108.8 | 2.49× faster |
| integer operator.negative | 3 elements, int64 | 232.5 | 93.3 | 2.49× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,612.5 | 4,657.5 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 2,800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 170.0 | 2.50× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 160.0 | 2.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,181.2 | 470.3 | 2.51× faster |
| arange | 3 elements | 271.3 | 107.8 | 2.52× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 540.0 | 2.52× faster |
| operator.divmod | 1,024 elements | 1,920.0 | 762.2 | 2.52× faster |
| ceil | 3 elements | 227.3 | 90.1 | 2.52× faster |
| integer operator.positive | 1,024 elements, int64 | 446.6 | 177.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 241.7 | 95.7 | 2.53× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.2 | 180.6 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,400.0 | 2.53× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,440.0 | 2,940.0 | 2.53× faster |
| result type | 3 elements | 173.7 | 68.6 | 2.53× faster |
| unravel index | 1,024 elements | 1,915.5 | 755.5 | 2.54× faster |
| 2D vector absolute value | pre-existing rows | 227.9 | 89.8 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| power | 3 elements | 272.4 | 107.0 | 2.55× faster |
| Array method: min | 3 elements | 381.7 | 149.6 | 2.55× faster |
| pow | 3 elements | 270.0 | 105.6 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,898.5 | 742.0 | 2.56× faster |
| integer operator.equal | 3 elements, int64 | 277.7 | 108.5 | 2.56× faster |
| bitwise invert | 1,024 elements | 470.6 | 183.7 | 2.56× faster |
| operator.xor | 3 elements | 283.4 | 110.6 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,250.0 | 4,000.0 | 2.56× faster |
| round.decimals | 3 elements | 1,605.5 | 626.5 | 2.56× faster |
| nanmin | 1,024 elements, finite/NaN | 1,823.5 | 711.0 | 2.56× faster |
| around.decimals | 3 elements | 1,580.0 | 615.5 | 2.57× faster |
| reshape | 3 elements | 500.5 | 194.5 | 2.57× faster |
| bool | scalar 3 | 184.0 | 71.5 | 2.57× faster |
| operator.floordiv | 1,024 elements | 1,223.9 | 474.5 | 2.58× faster |
| integer operator.greater | 3 elements, int64 | 278.4 | 107.9 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| bool | scalar 1,024 | 196.5 | 76.0 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| invert | 1,024 elements | 444.7 | 171.6 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,200.0 | 2.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,750.0 | 2.60× faster |
| round.decimals | 1,024 elements | 2,241.5 | 861.0 | 2.60× faster |
| shape | 3 elements | 181.0 | 69.5 | 2.60× faster |
| shape | 1,024 elements | 181.0 | 69.5 | 2.60× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,346.0 | 16,249.0 | 2.61× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 610.0 | 2.61× faster |
| bitwise not | 1,024 elements | 449.9 | 172.6 | 2.61× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| diag | 32 elements | 1,054.5 | 403.5 | 2.61× faster |
| log | 1,024 elements | 3,684.5 | 1,409.0 | 2.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| diag | 3 elements | 758.0 | 288.5 | 2.63× faster |
| Output reuse: sum | 512 × 3, float64 | 4,730.0 | 1,800.0 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,300.0 | 2.63× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 175.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,600.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 3,900.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,200.0 | 2.64× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,700.0 | 2.65× faster |
| integer operator.absolute | 3 elements, int64 | 247.0 | 93.2 | 2.65× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 415.0 | 2.65× faster |
| vstack | 3 elements | 1,314.0 | 495.5 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,600.0 | 2.65× faster |
| log2 | 1,024 elements | 3,685.0 | 1,388.0 | 2.65× faster |
| Arguments: reshape copy | 8 × 3, float64 | 770.0 | 290.0 | 2.66× faster |
| around.decimals | 1,024 elements | 2,304.5 | 867.5 | 2.66× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,545.0 | 580.0 | 2.66× faster |
| full | 1,024 elements | 750.5 | 281.5 | 2.67× faster |
| add | 3 elements | 253.3 | 95.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| nonzero | 3 elements | 407.5 | 152.5 | 2.67× faster |
| sinh | 1,024 elements | 6,467.0 | 2,419.5 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,100.0 | 2.68× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 4,500.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,540.0 | 2.69× faster |
| arctan2 | 1,024 elements | 8,389.2 | 3,113.1 | 2.69× faster |
| transpose | 1 × 3 | 310.0 | 115.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 4,300.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| integer operator.positive | 3 elements, int64 | 233.1 | 86.3 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,060.1 | 6,310.0 | 2.70× faster |
| 3D vector unary plus | pre-existing rows | 235.5 | 87.1 | 2.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 780.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| eye | 32 × 32 | 1,005.5 | 371.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,500.0 | 2.71× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 283.5 | 104.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,200.0 | 2.71× faster |
| diagonal | 32 × 32 | 501.0 | 184.5 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 4,100.0 | 2.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| transpose | 16 × 64 | 313.0 | 115.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,990.0 | 730.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,650.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| searchsorted | 1,024 elements | 10,311.0 | 3,768.0 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 238.2 | 87.0 | 2.74× faster |
| array equal | 1,024 elements | 1,129.5 | 411.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Arguments: unique equal nan | 512 elements | 7,330.0 | 2,665.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 660.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,600.0 | 2.76× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,510.0 | 2,720.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,450.0 | 2.76× faster |
| integer operator.invert | 1,024 elements, int64 | 466.2 | 168.6 | 2.77× faster |
| count nonzero | 3 elements | 220.0 | 79.5 | 2.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 820.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| array equiv | 1,024 elements | 1,407.5 | 508.0 | 2.77× faster |
| multiply | 3 elements | 243.0 | 87.7 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| array equiv | 3 elements | 1,023.5 | 369.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,250.0 | 4,400.0 | 2.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| ones | 1,024 elements | 770.2 | 275.2 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,799.5 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Array method: any | 3 elements | 735.5 | 262.5 | 2.80× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 435.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 4,300.0 | 2.81× faster |
| diagonal | 1 × 3 | 519.5 | 184.5 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| outer | 1,024 elements | 6,433.5 | 2,278.5 | 2.82× faster |
| subtract | 3 elements | 248.9 | 88.1 | 2.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 980.0 | 2.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 760.0 | 2.83× faster |
| 3D vector negation | pre-existing rows | 249.2 | 88.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,600.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,600.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,550.0 | 900.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,515.0 | 885.0 | 2.84× faster |
| 2D vector negation | pre-existing rows | 250.4 | 87.9 | 2.85× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.0 | 3,700.0 | 2.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,600.0 | 4,400.0 | 2.86× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 440.0 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,700.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 830.0 | 2.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 270.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,749.5 | 950.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 950.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| eye | 2 × 2 | 774.5 | 267.5 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 599.5 | 205.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| full like | 1,024 elements | 881.0 | 301.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 3D vector addition | pre-existing rows | 278.5 | 94.8 | 2.94× faster |
| fmin.different | 3 elements | 239.5 | 81.5 | 2.94× faster |
| flip | 3 elements | 345.0 | 117.0 | 2.95× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.9 | 89.8 | 2.95× faster |
| trace | 32 × 32 | 751.0 | 254.5 | 2.95× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,289.5 | 436.0 | 2.96× faster |
| logical xor | 1,024 elements | 901.0 | 304.0 | 2.96× faster |
| divmod | 3 elements | 547.9 | 184.8 | 2.96× faster |
| flip | 1,024 elements | 349.0 | 117.0 | 2.98× faster |
| Output reuse: stack | 8 × 3, float64 | 1,675.0 | 560.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 5,000.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| arange | 1,024 elements | 623.7 | 207.3 | 3.01× faster |
| normalize | 1,024 elements | 1,970.2 | 653.5 | 3.01× faster |
| squeeze | 1 × 3 | 230.0 | 76.0 | 3.03× faster |
| 2D vector addition | pre-existing rows | 270.6 | 89.1 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| 3D vector subtraction | pre-existing rows | 276.7 | 90.6 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| intp | scalar 1,024 | 215.5 | 70.5 | 3.06× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 255.0 | 3.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,440.0 | 470.0 | 3.06× faster |
| fliplr | 3 elements | 273.5 | 89.0 | 3.07× faster |
| frombuffer.offset | 3 elements | 413.5 | 134.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.7 | 86.3 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| intp | scalar 3 | 219.0 | 71.0 | 3.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 730.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 165.0 | 3.09× faster |
| 2D vector subtraction | pre-existing rows | 263.9 | 85.3 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| trace | 1 × 3 | 737.5 | 238.0 | 3.10× faster |
| array equal | 3 elements | 841.5 | 271.5 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 133.0 | 3.10× faster |
| Array method: sum | 1,024 elements | 527.6 | 170.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,100.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 320.0 | 3.12× faster |
| fliplr | 1,024 elements | 275.0 | 88.0 | 3.12× faster |
| take | 1,024 elements | 1,463.0 | 468.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 390.2 | 124.3 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 5,000.0 | 3.14× faster |
| int64 | scalar 1,024 | 221.5 | 70.5 | 3.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 5,000.0 | 3.16× faster |
| integer pow | 1,024 elements, int64 | 1,491.7 | 471.3 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| all | 1,024 elements | 1,406.9 | 444.2 | 3.17× faster |
| count nonzero | 1,024 elements | 510.0 | 161.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,990.1 | 4,730.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,025.0 | 4,740.0 | 3.17× faster |
| int64 | scalar 3 | 222.5 | 70.0 | 3.18× faster |
| integer power | 1,024 elements, int64 | 1,484.3 | 465.6 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,950.0 | 5,000.0 | 3.19× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,370.0 | 3.19× faster |
| random.randint | 1,024 elements | 9,215.5 | 2,883.5 | 3.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 660.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 370.0 | 3.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 600.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| integer operator.power | 1,024 elements, int64 | 1,512.1 | 469.0 | 3.22× faster |
| Arguments: interp period | 512 elements | 10,000.0 | 3,100.0 | 3.23× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,010.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| Output reuse: std | 512 × 3, float64 | 15,725.1 | 4,865.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 18,523.0 | 5,717.8 | 3.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,400.0 | 740.0 | 3.24× faster |
| stack | 1,024 elements | 1,871.7 | 576.5 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,949.5 | 4,600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 4,800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,245.0 | 380.0 | 3.28× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 650.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Array method: sum | 3 elements | 366.3 | 110.8 | 3.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,650.0 | 800.0 | 3.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,403.1 | 423.3 | 3.31× faster |
| positive | 1,024 elements | 603.1 | 181.7 | 3.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 4,900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| Output reuse: mean | 512 × 3, float64 | 6,010.0 | 1,800.0 | 3.34× faster |
| Output reuse: argmin | 8 × 3, float64 | 770.0 | 230.0 | 3.35× faster |
| broadcast arrays | 3 elements | 923.0 | 275.5 | 3.35× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,765.1 | 4,705.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,690.5 | 503.0 | 3.36× faster |
| broadcast arrays | 1,024 elements | 918.5 | 273.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Output reuse: argmax | 8 × 3, float64 | 775.0 | 230.0 | 3.37× faster |
| isneginf | 1,024 elements | 1,194.0 | 353.5 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| diff | 3 elements | 1,337.5 | 394.5 | 3.39× faster |
| cumprod | 1,024 elements | 4,434.2 | 1,307.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| integer remainder | 1,024 elements, int64 | 1,621.3 | 475.7 | 3.41× faster |
| Output reuse: round | 512 × 3, float64 | 955.0 | 280.0 | 3.41× faster |
| moveaxis | 1 × 3 | 2,006.0 | 588.0 | 3.41× faster |
| diff | 1,024 elements | 1,627.0 | 476.5 | 3.41× faster |
| flatnonzero | 3 elements | 744.5 | 218.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| Array method: any | 1,024 elements | 891.0 | 259.5 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 630.0 | 3.44× faster |
| integer mod | 1,024 elements, int64 | 1,710.6 | 496.3 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,950.0 | 2,300.0 | 3.46× faster |
| Array protocol: iter | 3 int64 elements | 485.2 | 140.2 | 3.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| moveaxis | 16 × 64 | 2,042.0 | 589.5 | 3.46× faster |
| Arguments: index range | 8 × 3, float64 | 1,455.0 | 420.0 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 4,700.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 2,000.0 | 3.48× faster |
| argmax | 1,024 elements | 1,144.5 | 328.0 | 3.49× faster |
| random.rand | 3 elements | 452.0 | 129.5 | 3.49× faster |
| matmul | 3 elements | 467.9 | 133.7 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,100.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,030.0 | 580.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| identity | 32 × 32 | 1,377.5 | 392.5 | 3.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 640.0 | 3.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,641.9 | 466.1 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.5 | 144.7 | 3.53× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| ix  | 1,024 elements | 1,676.4 | 474.7 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.6 | 145.1 | 3.53× faster |
| stack | 3 elements | 1,351.6 | 381.6 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,450.0 | 2,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| log10 | 1,024 elements | 5,290.0 | 1,488.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| meshgrid | two 32-element vectors | 8,018.0 | 2,250.5 | 3.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| remainder | 1,024 elements | 4,866.0 | 1,357.9 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 290.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 1,390.0 | 3.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| mod | 1,024 elements | 4,873.2 | 1,353.6 | 3.60× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 285.0 | 3.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,770.0 | 485.0 | 3.65× faster |
| ix  | 3 elements | 1,648.4 | 451.6 | 3.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 270.0 | 3.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,090.0 | 570.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as left operand | 528.1 | 143.4 | 3.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 160.0 | 3.69× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| take | 3 elements | 660.0 | 178.5 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,850.0 | 500.0 | 3.70× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 833.0 | 225.0 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 501.7 | 135.0 | 3.72× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.1 | 1,510.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 220.0 | 3.73× faster |
| squared distance | 1,024 elements | 1,233.2 | 330.4 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| fromiter | 1,024 elements | 13,468.5 | 3,600.5 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,800.0 | 480.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 516.7 | 137.5 | 3.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,050.0 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 512.6 | 135.7 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| identity | 2 × 2 | 1,099.0 | 290.5 | 3.78× faster |
| vecdot | 3 elements | 416.5 | 110.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,550.0 | 1,200.0 | 3.79× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 888.5 | 234.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| ones like | 1,024 elements | 1,082.5 | 284.5 | 3.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.0 | 138.0 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 522.7 | 136.8 | 3.82× faster |
| integer operator.matmul | 3 elements, int64 | 454.9 | 118.8 | 3.83× faster |
| ravel multi index | 3 elements | 676.0 | 176.5 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 527.5 | 137.6 | 3.83× faster |
| linspace: retstep=True | 512 samples | 3,190.0 | 830.0 | 3.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.2 | 111.3 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| linspace: dtype=bool | 512 samples | 3,550.0 | 920.0 | 3.86× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,667.5 | 432.0 | 3.86× faster |
| rollaxis | 1 × 3 | 502.0 | 130.0 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,465.1 | 2,450.0 | 3.86× faster |
| Arguments: searchsorted right | 8 elements | 735.1 | 190.0 | 3.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 523.1 | 135.2 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 531.0 | 136.7 | 3.88× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 462.5 | 119.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.4 | 136.5 | 3.90× faster |
| linspace: dtype=int64 | 512 samples | 3,940.0 | 1,010.0 | 3.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,730.0 | 1,210.0 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 523.4 | 133.8 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| rollaxis | 16 × 64 | 508.0 | 129.5 | 3.92× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,060.0 | 270.0 | 3.93× faster |
| linalg.norm | 1,024 elements | 1,255.4 | 319.5 | 3.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,005.0 | 1,780.0 | 3.94× faster |
| broadcast shapes | 3 elements | 912.5 | 231.5 | 3.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 540.0 | 3.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,000.0 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.3 | 104.7 | 4.00× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 887.0 | 222.0 | 4.00× faster |
| radians | 1,024 elements | 1,177.3 | 294.6 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 3,000.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 800.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,067.0 | 3,015.0 | 4.00× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 533.0 | 132.8 | 4.01× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,940.0 | 4,218.0 | 4.02× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,110.0 | 4.02× faster |
| repeat | 1,024 elements | 1,849.0 | 458.5 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 541.3 | 134.1 | 4.04× faster |
| matmul | 1,024 elements | 922.1 | 228.4 | 4.04× faster |
| 3D vector addition | existing row, tuple as right operand | 450.7 | 111.5 | 4.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,100.0 | 4.05× faster |
| where | 1,024 elements | 1,115.4 | 275.7 | 4.05× faster |
| deg2rad | 1,024 elements | 1,249.4 | 308.8 | 4.05× faster |
| integer true divide | 3 elements, int64 | 519.4 | 128.2 | 4.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 370.0 | 4.05× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,825.0 | 450.0 | 4.06× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,980.5 | 1,224.5 | 4.07× faster |
| integer divide | 3 elements, int64 | 517.9 | 127.3 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 431.6 | 106.0 | 4.07× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,300.0 | 1,300.0 | 4.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,230.0 | 4.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 455.6 | 111.4 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 434.2 | 106.1 | 4.09× faster |
| broadcast shapes | 1,024 elements | 949.0 | 231.5 | 4.10× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,378.1 | 14,697.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| integer true divide | 1,024 elements, int64 | 1,210.3 | 293.3 | 4.13× faster |
| hstack | 1,024 elements | 1,415.5 | 342.9 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 555.3 | 134.4 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,000.0 | 4.13× faster |
| rad2deg | 1,024 elements | 1,181.5 | 285.5 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| degrees | 1,024 elements | 1,180.7 | 284.7 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.5 | 105.7 | 4.15× faster |
| where | 3 elements | 515.9 | 124.1 | 4.16× faster |
| expand dims | 1,024 elements | 1,185.5 | 285.0 | 4.16× faster |
| 3D vector addition | existing row, tuple as left operand | 459.8 | 110.4 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as left operand | 464.7 | 111.4 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| broadcast to | 3 elements | 1,607.5 | 384.0 | 4.19× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,645.0 | 870.0 | 4.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D vector addition | existing row, tuple as left operand | 451.6 | 107.0 | 4.22× faster |
| operator.matmul | 3 elements | 431.5 | 102.0 | 4.23× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 433.9 | 102.4 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 600.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 459.0 | 107.9 | 4.25× faster |
| isposinf | 1,024 elements | 1,504.0 | 353.5 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.5 | 105.8 | 4.26× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,820.0 | 6,995.0 | 4.26× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,529.9 | 6,914.9 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| integer divide | 1,024 elements, int64 | 1,203.7 | 281.7 | 4.27× faster |
| expand dims | 3 elements | 1,228.5 | 286.5 | 4.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,325.0 | 1,240.0 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,900.0 | 3,000.0 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,505.1 | 3,370.0 | 4.30× faster |
| broadcast to | 1,024 elements | 1,624.5 | 377.0 | 4.31× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 1,000.0 | 4.31× faster |
| Array method: all | 3 elements | 656.7 | 152.3 | 4.31× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,580.0 | 830.0 | 4.31× faster |
| Array protocol: iter | 1,024 int64 elements | 21,945.0 | 5,086.0 | 4.31× faster |
| array split | 1,024 elements | 4,442.5 | 1,027.5 | 4.32× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,775.0 | 410.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,770.0 | 5,023.5 | 4.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 461.9 | 106.5 | 4.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| cumsum | 1,024 elements | 4,422.5 | 1,016.0 | 4.35× faster |
| integer operator.true divide | 3 elements, int64 | 538.9 | 123.7 | 4.36× faster |
| Output reuse: var | 512 × 3, float64 | 15,185.0 | 3,480.0 | 4.36× faster |
| Arguments: var correction | 512 × 3, float64 | 14,665.0 | 3,360.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 450.0 | 102.9 | 4.37× faster |
| array split | 3 elements | 3,827.0 | 872.5 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 2,518.0 | 572.0 | 4.40× faster |
| ptp | 1,024 elements | 1,662.0 | 377.5 | 4.40× faster |
| split | 3 elements | 4,429.0 | 1,004.5 | 4.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| full like | 3 elements | 621.0 | 140.5 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 190.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| indices | 32 × 32 | 2,394.0 | 540.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,405.0 | 5,945.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| full | 3 elements | 512.5 | 115.0 | 4.46× faster |
| split | 1,024 elements | 4,887.5 | 1,094.0 | 4.47× faster |
| meshgrid | two 3-element vectors | 7,195.0 | 1,607.0 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.3 | 105.6 | 4.49× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,259.0 | 280.1 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,000.0 | 1,550.0 | 4.52× faster |
| clip | 1,024 elements | 1,597.0 | 353.3 | 4.52× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 630.0 | 4.52× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 280.0 | 4.54× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.0 | 880.0 | 4.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,410.0 | 530.0 | 4.55× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 620.0 | 4.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,550.0 | 1,000.0 | 4.55× faster |
| repeat | 3 elements | 639.5 | 140.5 | 4.55× faster |
| unique: return index | 512 elements | 8,840.0 | 1,940.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| argwhere | 1,024 elements | 3,486.6 | 762.3 | 4.57× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,180.0 | 3,315.0 | 4.58× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 170.0 | 4.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,500.0 | 980.0 | 4.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,630.0 | 6,220.0 | 4.60× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 180.0 | 4.61× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,800.0 | 390.0 | 4.62× faster |
| Output reuse: stack | 512 × 3, float64 | 4,715.0 | 1,020.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,541.5 | 333.0 | 4.63× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| operator.matmul | 1,024 elements | 875.0 | 187.5 | 4.67× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,590.0 | 980.0 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.0 | 2,300.0 | 4.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 2,000.0 | 4.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| vecdot | 1,024 elements | 855.5 | 181.0 | 4.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,035.0 | 430.0 | 4.73× faster |
| 3D vector dot product | pre-existing rows | 361.1 | 76.2 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,300.0 | 4.74× faster |
| interp.unordered | 3 elements | 588.5 | 124.0 | 4.75× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,900.0 | 400.0 | 4.75× faster |
| hypot | 1,024 elements | 4,286.9 | 899.2 | 4.77× faster |
| around | 1,024 elements | 937.0 | 196.0 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 366.5 | 76.6 | 4.78× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,265.0 | 890.0 | 4.79× faster |
| interp | 3 elements | 594.5 | 124.0 | 4.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 310.0 | 4.81× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.0 | 420.0 | 4.81× faster |
| dot | 3 elements | 358.4 | 74.5 | 4.81× faster |
| 2D vector cross product | pre-existing rows | 354.6 | 73.7 | 4.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 800.0 | 4.81× faster |
| interp | 1,024 elements | 3,528.5 | 730.0 | 4.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| round | 1,024 elements | 842.2 | 172.7 | 4.88× faster |
| prod | 1,024 elements | 2,221.0 | 452.5 | 4.91× faster |
| dot | 1,024 elements | 787.9 | 160.5 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 160.0 | 4.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,745.0 | 960.0 | 4.94× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 2,000.0 | 5.05× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,904.1 | 6,506.0 | 5.06× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,265.0 | 250.0 | 5.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,710.0 | 930.0 | 5.06× faster |
| zeros like: dtype=float | 512 elements | 1,015.0 | 200.0 | 5.08× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,895.0 | 960.0 | 5.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,020.0 | 200.0 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 190.0 | 5.11× faster |
| Output reuse: logical and | 8 × 3, float64 | 970.0 | 190.0 | 5.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,555.0 | 500.0 | 5.11× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,405.0 | 470.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| Array method: mean | 1,024 elements | 1,626.5 | 317.0 | 5.13× faster |
| distance | 1,024 elements | 1,821.3 | 354.7 | 5.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| array | 1,024 elements | 18,543.0 | 3,594.0 | 5.16× faster |
| linalg.det | 32 × 32 | 6,229.0 | 1,202.9 | 5.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,495.0 | 480.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,150.0 | 5.22× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 320.0 | 5.22× faster |
| determinant | 32 × 32 | 6,249.1 | 1,188.9 | 5.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| flatnonzero | 1,024 elements | 2,661.0 | 505.5 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,480.0 | 1,800.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| bincount | 1,024 elements | 1,341.5 | 253.5 | 5.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 330.0 | 5.30× faster |
| amax | 1,024 elements | 998.2 | 187.9 | 5.31× faster |
| squared length | 1,024 elements | 818.1 | 153.9 | 5.32× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,400.0 | 2,890.0 | 5.33× faster |
| inner | 1,024 elements | 981.0 | 184.0 | 5.33× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,300.0 | 5.35× faster |
| nonzero | 1,024 elements | 2,311.0 | 429.5 | 5.38× faster |
| inner | 3 elements | 510.0 | 94.5 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 160.0 | 5.44× faster |
| Output reuse: sum | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 470.0 | 5.45× faster |
| amin | 1,024 elements | 1,012.8 | 185.9 | 5.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 320.0 | 5.47× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,015.0 | 185.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 280.0 | 5.50× faster |
| squared length | 3 elements | 383.2 | 69.5 | 5.51× faster |
| Array method: mean | 3 elements | 1,398.0 | 253.5 | 5.51× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| 3D vector squared length | pre-existing rows | 383.8 | 69.5 | 5.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 1,700.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,010.0 | 540.0 | 5.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,215.1 | 6,292.5 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D vector squared length | pre-existing rows | 384.8 | 68.7 | 5.60× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 580.0 | 5.60× faster |
| diagflat | 32 elements | 2,588.0 | 461.0 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 245.0 | 5.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,710.0 | 480.0 | 5.65× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| argmin | 1,024 elements | 1,131.5 | 199.5 | 5.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.1 | 190.0 | 5.68× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.1 | 1,490.0 | 5.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 240.0 | 5.71× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,790.5 | 1,184.0 | 5.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,172.9 | 204.2 | 5.74× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,045.0 | 180.0 | 5.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,159.9 | 1,750.0 | 5.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,735.0 | 2,860.0 | 5.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 225.0 | 5.87× faster |
| ravel multi index | 1,024 elements | 3,967.5 | 675.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 320.0 | 5.91× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,395.0 | 235.0 | 5.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,300.0 | 1,700.0 | 6.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,050.0 | 1,645.0 | 6.11× faster |
| around | 3 elements | 726.5 | 118.5 | 6.13× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,419.5 | 4,792.0 | 6.14× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 440.0 | 6.20× faster |
| Arguments: unique options | 512 elements | 17,470.1 | 2,810.0 | 6.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 200.0 | 6.25× faster |
| ones | 3 elements | 539.1 | 86.2 | 6.25× faster |
| hstack | 3 elements | 924.8 | 147.8 | 6.26× faster |
| argmax | 3 elements | 834.5 | 132.5 | 6.30× faster |
| random.uniform | 3 elements | 1,110.0 | 176.0 | 6.31× faster |
| isclose | 1,024 elements | 11,110.0 | 1,761.5 | 6.31× faster |
| outer | 3 elements | 1,076.5 | 170.5 | 6.31× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,229.5 | 192.5 | 6.39× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,845.0 | 440.0 | 6.47× faster |
| zeros like | 1,024 elements | 925.2 | 142.9 | 6.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 840.0 | 6.55× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,245.0 | 190.0 | 6.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 409.9 | 6.56× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,150.0 | 175.0 | 6.57× faster |
| diagflat | 3 elements | 2,338.0 | 355.5 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 260.0 | 6.58× faster |
| sum | 1,024 elements | 1,178.7 | 179.1 | 6.58× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,030.0 | 460.0 | 6.59× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,055.0 | 160.0 | 6.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,330.0 | 1,110.0 | 6.60× faster |
| ones like | 3 elements | 778.0 | 117.5 | 6.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| allclose | 1,024 elements | 11,920.0 | 1,786.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 1,700.0 | 6.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 260.0 | 6.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 1,800.0 | 6.75× faster |
| unique: return index | 8 elements | 2,770.0 | 410.0 | 6.76× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,662.0 | 244.5 | 6.80× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,675.0 | 1,120.0 | 6.85× faster |
| searchsorted | 3 elements | 697.5 | 101.5 | 6.87× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 1,700.0 | 6.88× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,809.9 | 3,745.0 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 550.0 | 6.91× faster |
| argsort | 3 elements, non-monotonic | 951.0 | 137.5 | 6.92× faster |
| linspace | 1,024 elements | 3,280.4 | 473.8 | 6.92× faster |
| argmin | 3 elements | 924.5 | 133.5 | 6.93× faster |
| tile | 1,024 elements | 2,219.5 | 320.0 | 6.94× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,696.0 | 244.0 | 6.95× faster |
| ptp | 3 elements | 1,377.5 | 198.0 | 6.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.1 | 250.0 | 7.08× faster |
| round | 3 elements | 662.3 | 93.5 | 7.08× faster |
| cumsum | 3 elements | 1,009.5 | 142.5 | 7.08× faster |
| interp.periodic | 3 elements | 5,514.5 | 770.5 | 7.16× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| any | 3 elements | 1,188.0 | 163.0 | 7.29× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 395.0 | 7.29× faster |
| isneginf | 3 elements | 837.0 | 114.5 | 7.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,337.0 | 179.5 | 7.45× faster |
| linspace: dtype=bool | 8 samples | 3,060.0 | 410.0 | 7.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,340.0 | 1,110.0 | 7.51× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,725.0 | 3,420.0 | 7.52× faster |
| linspace: dtype=int64 | 8 samples | 3,390.0 | 450.0 | 7.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,760.0 | 360.0 | 7.67× faster |
| prod | 3 elements | 959.0 | 125.0 | 7.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,000.0 | 7.70× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,446.0 | 187.0 | 7.73× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,270.0 | 420.0 | 7.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,900.0 | 3,560.0 | 7.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,530.0 | 3,640.0 | 7.84× faster |
| linspace: endpoint=False | 8 samples | 2,430.0 | 310.0 | 7.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,720.0 | 3,620.0 | 7.93× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,470.0 | 3,440.0 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,370.0 | 170.0 | 8.06× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,761.0 | 218.5 | 8.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,570.0 | 3,410.0 | 8.09× faster |
| Arguments: interp period | 8 elements | 5,780.0 | 710.0 | 8.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,915.0 | 3,410.0 | 8.19× faster |
| indices | 2 × 2 | 1,712.0 | 209.0 | 8.19× faster |
| zeros like | 3 elements | 715.5 | 86.1 | 8.31× faster |
| sum | 3 elements | 936.8 | 112.5 | 8.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 225.0 | 8.40× faster |
| interp.unordered | 1,024 elements | 46,034.0 | 5,474.5 | 8.41× faster |
| amax | 3 elements | 902.0 | 106.4 | 8.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,335.0 | 1,570.0 | 8.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| any | 1,024 elements | 1,391.0 | 162.5 | 8.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 210.0 | 8.67× faster |
| amin | 3 elements | 902.2 | 104.0 | 8.68× faster |
| 2D vector squared distance | pre-existing rows | 637.1 | 72.9 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 3D vector squared distance | pre-existing rows | 639.0 | 72.9 | 8.77× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,800.0 | 205.0 | 8.78× faster |
| roll | 1,024 elements | 4,547.0 | 517.5 | 8.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| squared distance | 3 elements | 639.2 | 71.9 | 8.89× faster |
| cumprod | 3 elements | 998.1 | 112.0 | 8.91× faster |
| isposinf | 3 elements | 1,023.5 | 114.5 | 8.94× faster |
| linalg.norm | 3 elements | 746.5 | 83.4 | 8.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 260.0 | 9.00× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,210.0 | 134.0 | 9.03× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,508.5 | 167.0 | 9.03× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,471.0 | 162.5 | 9.05× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 540.0 | 9.09× faster |
| std | 1,024 elements | 6,073.0 | 667.5 | 9.10× faster |
| clip | 3 elements | 1,301.0 | 142.6 | 9.12× faster |
| var | 1,024 elements | 5,691.5 | 623.5 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 210.0 | 9.29× faster |
| Output reuse: mean | 8 × 3, float64 | 2,325.0 | 250.0 | 9.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| cross | 1,024 × 3 | 17,008.0 | 1,807.9 | 9.41× faster |
| 2D vector length (norm) | pre-existing rows | 774.9 | 81.4 | 9.52× faster |
| distance | 3 elements | 1,043.9 | 106.6 | 9.79× faster |
| fabs | 1,024 elements | 2,174.5 | 221.0 | 9.84× faster |
| 3D vector length (norm) | pre-existing rows | 787.3 | 80.0 | 9.84× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,845.5 | 593.0 | 9.86× faster |
| 2D vector distance | pre-existing rows | 1,019.0 | 102.0 | 9.99× faster |
| 3D vector distance | pre-existing rows | 1,069.8 | 106.5 | 10.05× faster |
| sin | 1,024 elements | 4,050.8 | 401.4 | 10.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,445.0 | 239.5 | 10.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| cos | 1,024 elements | 4,288.5 | 414.2 | 10.35× faster |
| tan | 1,024 elements | 4,587.2 | 441.1 | 10.40× faster |
| all | 3 elements | 1,149.3 | 110.0 | 10.45× faster |
| mean | 1,024 elements | 2,316.5 | 218.5 | 10.60× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,697.0 | 1,952.0 | 10.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| mean | 3 elements | 1,644.5 | 154.0 | 10.68× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,756.5 | 159.5 | 11.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,505.0 | 770.0 | 11.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.0 | 11.06× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,837.5 | 1,734.0 | 11.44× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,669.5 | 145.0 | 11.51× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 450.0 | 11.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,860.0 | 500.0 | 11.72× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,290.0 | 1,040.0 | 11.82× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 270.0 | 11.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,755.0 | 230.0 | 11.98× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,025.7 | 7,697.5 | 12.09× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 450.0 | 12.24× faster |
| random.randint | 3 elements | 2,902.5 | 232.5 | 12.48× faster |
| nansum | 1,024 elements, finite/NaN | 4,441.0 | 353.0 | 12.58× faster |
| normalize | 3 elements | 1,232.3 | 96.1 | 12.82× faster |
| linalg.det | 3 × 3 | 1,487.3 | 115.2 | 12.91× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,953.5 | 151.0 | 12.94× faster |
| linspace | 3 elements | 2,461.1 | 190.1 | 12.95× faster |
| roll | 3 elements | 4,184.0 | 321.0 | 13.03× faster |
| determinant | 3 × 3 | 1,501.1 | 114.9 | 13.06× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,050.0 | 2,120.0 | 13.23× faster |
| unique: return counts | 8 elements | 5,060.0 | 380.0 | 13.32× faster |
| 3D vector normalization | pre-existing rows | 1,185.0 | 88.1 | 13.45× faster |
| 2D vector normalization | pre-existing rows | 1,189.9 | 87.3 | 13.63× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,560.0 | 2,190.0 | 13.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,855.0 | 560.0 | 14.03× faster |
| Arguments: unique equal nan | 8 elements | 4,950.0 | 350.0 | 14.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,990.0 | 2,040.0 | 14.21× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,855.0 | 2,030.0 | 14.21× faster |
| tile | 3 elements | 1,963.5 | 138.0 | 14.23× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,650.0 | 2,230.0 | 14.64× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,430.0 | 370.0 | 14.68× faster |
| argwhere | 3 elements | 1,609.5 | 109.2 | 14.74× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,005.0 | 1,900.0 | 14.74× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,600.6 | 3,809.5 | 14.86× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,000.0 | 1,880.0 | 14.89× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,635.0 | 500.0 | 15.27× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,325.0 | 2,080.0 | 15.54× faster |
| nanmax | 3 elements, finite/NaN | 1,687.0 | 108.5 | 15.55× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,700.0 | 550.0 | 15.82× faster |
| Arguments: var correction | 8 × 3, float64 | 5,380.0 | 340.1 | 15.82× faster |
| nanmin | 3 elements, finite/NaN | 1,690.0 | 105.5 | 16.02× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 355.0 | 16.06× faster |
| Array protocol: contains | 3 int64 elements | 1,055.9 | 65.2 | 16.19× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,605.0 | 340.0 | 16.49× faster |
| Arguments: std correction | 8 × 3, float64 | 5,625.0 | 340.0 | 16.54× faster |
| Arguments: unique options | 8 elements | 8,785.0 | 530.0 | 16.58× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,340.1 | 320.0 | 16.69× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,878.0 | 164.0 | 17.55× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,860.0 | 1,410.0 | 18.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,065.0 | 920.0 | 18.55× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,750.0 | 1,420.0 | 18.84× faster |
| unique | 1,024 elements | 8,161.0 | 426.3 | 19.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,204.9 | 1,470.0 | 19.19× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,275.0 | 1,470.0 | 19.23× faster |
| nansum | 3 elements, finite/NaN | 2,278.5 | 107.5 | 21.20× faster |
| unique | 3 elements | 4,900.0 | 202.8 | 24.16× faster |
| unique: axis=0, return counts | 512 × 2 | 134,779.9 | 4,460.0 | 30.22× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,285.0 | 610.0 | 31.61× faster |
| unique: axis=0, return index | 8 × 2 | 15,945.0 | 500.0 | 31.89× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,439.9 | 4,570.0 | 32.26× faster |
| isclose | 3 elements | 8,491.5 | 261.5 | 32.47× faster |
| std | 3 elements | 5,152.0 | 156.5 | 32.92× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,975.0 | 630.0 | 34.88× faster |
| unique: axis=0, return index | 512 × 2 | 138,949.9 | 3,845.0 | 36.14× faster |
| unique: axis=0, return counts | 8 × 2 | 18,470.0 | 500.0 | 36.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,655.4 | 4,990.0 | 39.41× faster |
| var | 3 elements | 4,784.0 | 113.5 | 42.15× faster |
| allclose | 3 elements | 9,690.0 | 146.5 | 66.14× faster |
| 3D vector cross product | pre-existing rows | 11,033.0 | 92.5 | 119.28× faster |
| Array protocol: repr | 3 int64 elements | 13,058.5 | 108.9 | 119.91× faster |
| cross | 3 elements | 11,034.0 | 91.9 | 120.07× faster |
| coplanar | 4 points | 14,212.0 | 54.0 | 263.19× faster |
| coplanar | 1,024 points | 728,273.7 | 979.0 | 743.90× faster |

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
