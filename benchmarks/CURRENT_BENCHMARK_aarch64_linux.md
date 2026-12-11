# nvarray full benchmark (aarch64, linux)

**2026-12-11 03:01 MST** · **4018 benchmark measurements** · **2009 NumPy comparisons**

nvarray faster than NumPy: **2004/2009**
Median nvarray vs NumPy: **2.14× faster** · Average nvarray vs NumPy: **3.74× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 61.4 | 64.6 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 49.0 | 51.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 61.4 | 63.7 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 61.4 | 62.3 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 61.4 | 62.3 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 49.6 | 49.4 | 1.00× faster |
| Array method: tolist | 1,024 elements | 14,654.7 | 14,523.7 | 1.01× faster |
| Array method: tolist | 3 elements | 117.5 | 114.7 | 1.02× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,110.1 | 1,083.0 | 1.03× faster |
| empty | 1,024 elements | 132.2 | 128.8 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,126.9 | 80,532.3 | 1.03× faster |
| zeros | 1,024 elements | 185.3 | 178.8 | 1.04× faster |
| Arguments: array copy | 8 × 3, float64 | 128.4 | 123.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 195.9 | 188.7 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 137.5 | 128.3 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 128.4 | 119.2 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,258.5 | 1,137.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 88.5 | 79.7 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,216.6 | 47,817.9 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,979.1 | 61,936.8 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,560.4 | 63,196.3 | 1.12× faster |
| Array method: transpose | 3 elements | 190.7 | 170.5 | 1.12× faster |
| Output reuse: sqrt | 512 × 3, float64 | 733.3 | 641.6 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.5 | 119.2 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 246.7 | 211.8 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.4 | 187.9 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.2 | 118.3 | 1.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,912.1 | 9,918.4 | 1.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,984.0 | 7,470.5 | 1.20× faster |
| divide | 1,024 elements | 421.4 | 349.8 | 1.20× faster |
| fromiter | 1,024 elements | 12,373.6 | 10,266.7 | 1.21× faster |
| Array method: transpose | 1,024 elements | 190.2 | 157.7 | 1.21× faster |
| nvarray | 1,024 elements | 195.7 | 161.7 | 1.21× faster |
| concatenate | 3 elements | 365.8 | 299.7 | 1.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,806.6 | 9,629.6 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,475.0 | 2,016.5 | 1.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,475.0 | 2,016.5 | 1.23× faster |
| unique: return counts | 512 elements | 6,902.5 | 5,610.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.7 | 119.2 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 146.7 | 119.1 | 1.23× faster |
| subtract | 1,024 elements | 393.6 | 318.3 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 916.5 | 734.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,708.0 | 6,966.5 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 459.0 | 367.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 459.0 | 367.0 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 917.0 | 733.0 | 1.25× faster |
| true divide | 1,024 elements | 420.0 | 335.4 | 1.25× faster |
| empty | 3 elements | 114.1 | 91.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 459.0 | 366.0 | 1.25× faster |
| sqrt | 1,024 elements | 555.3 | 441.6 | 1.26× faster |
| Array method: reshape | 1,024 elements | 153.6 | 121.9 | 1.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,240.6 | 981.9 | 1.26× faster |
| interp | 1,024 elements | 3,235.4 | 2,555.2 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,109.2 | 9,560.8 | 1.27× faster |
| Output reuse: sign | 512 × 3, float64 | 925.8 | 724.2 | 1.28× faster |
| Array method: prod | 1,024 elements | 1,699.0 | 1,328.7 | 1.28× faster |
| arange | 1,024 elements | 570.5 | 444.5 | 1.28× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 825.0 | 642.0 | 1.29× faster |
| in-place power | 1,024 elements | 825.0 | 642.0 | 1.29× faster |
| sign | 1,024 elements | 643.3 | 500.3 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 825.0 | 641.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 825.0 | 641.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 825.0 | 641.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 825.0 | 641.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 825.0 | 641.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 825.0 | 641.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 825.0 | 641.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,017.0 | 1,558.0 | 1.29× faster |
| integer power | 1,024 elements, int64 | 1,368.7 | 1,054.2 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 595.5 | 458.0 | 1.30× faster |
| add | 1,024 elements | 404.1 | 310.5 | 1.30× faster |
| nvarray | 3 elements | 118.0 | 90.6 | 1.30× faster |
| unique | 1,024 elements | 7,503.1 | 5,759.7 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,750.0 | 2,108.0 | 1.30× faster |
| minimum | 1,024 elements | 395.3 | 302.1 | 1.31× faster |
| squeeze | 1 × 3 | 211.3 | 161.3 | 1.31× faster |
| multiply | 1,024 elements | 412.8 | 314.1 | 1.31× faster |
| Array method: ravel | 1,024 elements | 102.3 | 77.8 | 1.31× faster |
| zeros | 3 elements | 124.0 | 94.2 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,658.0 | 2,016.0 | 1.32× faster |
| random.rand | 1,024 elements | 3,609.4 | 2,727.1 | 1.32× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 912.0 | 687.5 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 733.0 | 550.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 825.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 825.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 247.5 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 734.0 | 550.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 734.0 | 550.0 | 1.33× faster |
| unique: return index | 512 elements | 8,323.4 | 6,224.1 | 1.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.9 | 320.9 | 1.34× faster |
| integer multiply | 1,024 elements, int64 | 553.4 | 411.3 | 1.35× faster |
| Arguments: empty like shape | 8 × 3, float64 | 320.8 | 238.4 | 1.35× faster |
| fmin.different | 1,024 elements | 426.7 | 315.8 | 1.35× faster |
| concatenate | 1,024 elements | 674.2 | 498.2 | 1.35× faster |
| Array method: copy | 1,024 elements | 285.5 | 210.8 | 1.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 870.5 | 642.0 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 870.5 | 642.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 870.5 | 642.0 | 1.36× faster |
| Array method: flatten | 1,024 elements | 286.0 | 210.9 | 1.36× faster |
| integer operator.power | 1,024 elements, int64 | 1,494.6 | 1,102.1 | 1.36× faster |
| integer minimum | 1,024 elements, int64 | 406.8 | 299.9 | 1.36× faster |
| Output reuse: isinf | 512 × 3, float64 | 435.5 | 320.9 | 1.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 870.5 | 641.0 | 1.36× faster |
| integer pow | 1,024 elements, int64 | 1,428.0 | 1,050.4 | 1.36× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 962.5 | 705.8 | 1.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,856.7 | 5,027.9 | 1.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,318.3 | 2,429.2 | 1.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,177.9 | 861.7 | 1.37× faster |
| integer maximum | 1,024 elements, int64 | 398.4 | 290.8 | 1.37× faster |
| Arguments: empty like shape | 512 × 3, float64 | 339.1 | 247.5 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,008.0 | 734.0 | 1.37× faster |
| integer floor divide | 1,024 elements, int64 | 1,087.2 | 790.8 | 1.37× faster |
| integer operator.multiply | 1,024 elements, int64 | 580.4 | 422.1 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,008.0 | 733.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,008.0 | 733.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,008.0 | 733.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,008.0 | 733.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,008.0 | 733.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,008.0 | 733.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,009.0 | 733.5 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,009.0 | 733.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,009.0 | 733.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,009.0 | 733.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,009.0 | 733.0 | 1.38× faster |
| Array method: ravel | 3 elements | 108.1 | 78.4 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,617.0 | 6,233.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 825.0 | 595.5 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,795.5 | 2,017.0 | 1.39× faster |
| fmin | 1,024 elements | 495.0 | 357.0 | 1.39× faster |
| count nonzero | 1,024 elements | 462.0 | 331.8 | 1.39× faster |
| maximum | 1,024 elements | 399.3 | 285.6 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 642.0 | 459.0 | 1.40× faster |
| hypot | 1,024 elements | 4,085.9 | 2,919.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 962.5 | 687.5 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 962.5 | 687.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,567.0 | 1,833.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,567.0 | 1,833.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 641.5 | 458.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 641.5 | 458.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 642.0 | 458.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 642.0 | 458.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 642.0 | 458.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 642.0 | 458.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 642.0 | 458.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 642.0 | 458.0 | 1.40× faster |
| vecdot | 1,024 elements | 838.8 | 597.7 | 1.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 669.2 | 476.7 | 1.40× faster |
| where(condition): 1d | 8 elements | 284.1 | 201.7 | 1.41× faster |
| fmin | 3 elements | 245.7 | 174.2 | 1.41× faster |
| imag | 1,024 elements | 292.9 | 207.6 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 779.5 | 1.41× faster |
| sqrt out | 512 elements | 440.0 | 311.7 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,558.0 | 1.41× faster |
| Arguments: bincount weights | 8 elements | 375.8 | 265.8 | 1.41× faster |
| fmax | 1,024 elements | 439.1 | 310.3 | 1.42× faster |
| flip | 3 elements | 319.9 | 226.0 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 779.5 | 550.0 | 1.42× faster |
| atleast 1d | 3 elements | 190.7 | 134.3 | 1.42× faster |
| logical xor | 1,024 elements | 788.7 | 553.8 | 1.42× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,131.2 | 1,494.2 | 1.43× faster |
| isinf | 1,024 elements | 353.8 | 248.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 916.0 | 642.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 916.0 | 642.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 916.0 | 642.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 916.0 | 642.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 916.5 | 642.0 | 1.43× faster |
| arctan | 1,024 elements | 3,129.0 | 2,191.3 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 642.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 917.0 | 642.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 917.0 | 642.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 917.0 | 642.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 917.0 | 642.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 917.0 | 642.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 917.0 | 642.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 733.4 | 513.4 | 1.43× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,583.0 | 3,208.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 916.0 | 641.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 916.0 | 641.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 917.0 | 641.5 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 917.0 | 641.5 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 917.0 | 641.5 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 917.0 | 641.5 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 917.0 | 641.5 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 917.0 | 641.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,102.4 | 770.1 | 1.43× faster |
| Output reuse: round | 512 × 3, float64 | 866.3 | 605.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 302.5 | 210.8 | 1.44× faster |
| greater | 1,024 elements | 372.4 | 259.4 | 1.44× faster |
| atleast 1d | 1,024 elements | 188.8 | 131.5 | 1.44× faster |
| isnan | 1,024 elements | 354.8 | 247.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,291.5 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,291.0 | 1.44× faster |
| bincount | 3 elements | 233.3 | 161.8 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,191.0 | 825.0 | 1.44× faster |
| operator.divmod | 1,024 elements | 1,790.7 | 1,240.1 | 1.44× faster |
| fabs | 3 elements | 214.5 | 148.5 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,472.5 | 1,708.8 | 1.45× faster |
| flip | 1,024 elements | 327.7 | 226.4 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,155.0 | 797.5 | 1.45× faster |
| random.seed | seed value | 1,265.9 | 872.7 | 1.45× faster |
| var | 1,024 elements | 5,521.1 | 3,803.7 | 1.45× faster |
| Array method: astype | 1,024 elements | 435.4 | 299.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,933.0 | 2,017.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 293.4 | 201.7 | 1.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,075.0 | 6,233.0 | 1.46× faster |
| integer greater | 1,024 elements, int64 | 364.2 | 249.4 | 1.46× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 334.6 | 229.1 | 1.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 870.5 | 595.5 | 1.46× faster |
| trunc | 3 elements | 217.2 | 148.5 | 1.46× faster |
| equal | 1,024 elements | 379.6 | 259.1 | 1.47× faster |
| bitwise and | 1,024 elements | 455.1 | 310.6 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 687.5 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,583.0 | 3,117.0 | 1.47× faster |
| integer subtract | 1,024 elements, int64 | 432.0 | 293.6 | 1.47× faster |
| trunc | 1,024 elements | 381.8 | 259.0 | 1.47× faster |
| integer less equal | 1,024 elements, int64 | 383.7 | 260.2 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 540.9 | 366.7 | 1.48× faster |
| copysign | 3 elements | 263.1 | 178.3 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 311.7 | 210.8 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,447.5 | 1,654.5 | 1.48× faster |
| Arguments: fromiter count | 8 Python integers | 550.0 | 371.3 | 1.48× faster |
| integer divmod | 1,024 elements, int64 | 1,816.7 | 1,226.4 | 1.48× faster |
| fromiter | 3 elements | 405.6 | 273.6 | 1.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,550.0 | 7,791.0 | 1.48× faster |
| integer equal | 1,024 elements, int64 | 366.8 | 247.4 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 394.2 | 265.8 | 1.48× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,434.0 | 5,683.0 | 1.48× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,434.0 | 5,683.0 | 1.48× faster |
| Arguments: take clip | 512 × 3, float64 | 1,705.0 | 1,145.9 | 1.49× faster |
| rint | 1,024 elements | 407.5 | 273.6 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 751.7 | 504.2 | 1.49× faster |
| Output reuse: trunc | 512 × 3, float64 | 430.8 | 288.7 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,587.9 | 3,070.8 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 734.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 367.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 367.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 367.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 962.5 | 642.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 962.5 | 642.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 962.5 | 642.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 962.5 | 642.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,933.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 825.0 | 550.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 825.0 | 550.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 825.0 | 550.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 825.0 | 550.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 825.0 | 550.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 825.0 | 550.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 825.0 | 550.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 825.0 | 550.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 825.0 | 550.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 825.0 | 550.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 825.0 | 550.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 825.0 | 550.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 825.0 | 550.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 825.0 | 550.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 825.0 | 550.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 825.0 | 550.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 825.0 | 550.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 825.0 | 550.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 825.0 | 550.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,925.0 | 1,283.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,437.5 | 2,291.0 | 1.50× faster |
| integer less | 1,024 elements, int64 | 371.1 | 247.3 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 733.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 733.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 733.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 733.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 733.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,375.0 | 916.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 687.5 | 458.0 | 1.50× faster |
| in-place power | 3 elements | 550.0 | 366.0 | 1.50× faster |
| integer operator.less | 1,024 elements, int64 | 400.4 | 266.4 | 1.50× faster |
| greater equal | 1,024 elements | 371.1 | 246.9 | 1.50× faster |
| less equal | 1,024 elements | 372.7 | 247.8 | 1.50× faster |
| Array method: copy | 3 elements | 155.3 | 103.2 | 1.50× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,090.8 | 724.2 | 1.51× faster |
| less | 1,024 elements | 391.1 | 259.5 | 1.51× faster |
| array | 3 elements | 198.2 | 131.5 | 1.51× faster |
| power | 1,024 elements | 6,225.7 | 4,129.0 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,307.5 | 3,520.0 | 1.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 870.8 | 577.5 | 1.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 760.8 | 504.2 | 1.51× faster |
| divmod | 1,024 elements | 4,890.0 | 3,240.6 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,321.3 | 3,524.6 | 1.51× faster |
| integer not equal | 1,024 elements, int64 | 406.9 | 269.4 | 1.51× faster |
| Arguments: fromiter count | 512 Python integers | 6,737.5 | 4,459.5 | 1.51× faster |
| square | 1,024 elements | 380.9 | 252.1 | 1.51× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,916.5 | 7,883.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,995.5 | 3,300.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,308.0 | 2,841.5 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,309.0 | 2,842.0 | 1.52× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,617.0 | 5,683.0 | 1.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,617.0 | 5,683.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,017.0 | 1,329.5 | 1.52× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,798.8 | 3,158.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,483.0 | 2,291.0 | 1.52× faster |
| Array method: flatten | 3 elements | 159.2 | 104.7 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 669.1 | 440.0 | 1.52× faster |
| conjugate | 3 elements | 216.8 | 142.5 | 1.52× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,467.0 | 962.5 | 1.52× faster |
| Arguments: bincount weights | 512 elements | 852.5 | 559.2 | 1.52× faster |
| radians | 3 elements | 206.3 | 135.3 | 1.52× faster |
| deg2rad | 3 elements | 197.8 | 129.6 | 1.53× faster |
| indices | 32 × 32 | 2,320.5 | 1,519.8 | 1.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 770.0 | 504.2 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 378.1 | 247.5 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,767.0 | 3,117.0 | 1.53× faster |
| square | 3 elements | 219.5 | 143.5 | 1.53× faster |
| rad2deg | 3 elements | 197.7 | 129.2 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,154.5 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,154.5 | 1.53× faster |
| integer remainder | 1,024 elements, int64 | 1,527.0 | 996.6 | 1.53× faster |
| integer operator.greater | 1,024 elements, int64 | 383.7 | 250.3 | 1.53× faster |
| integer operator.greater equal | 1,024 elements, int64 | 386.4 | 251.8 | 1.53× faster |
| var | 3 elements | 5,416.1 | 3,523.7 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 917.0 | 595.5 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 917.0 | 595.5 | 1.54× faster |
| floor | 1,024 elements | 337.5 | 219.1 | 1.54× faster |
| degrees | 3 elements | 199.5 | 129.3 | 1.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,823.3 | 1,828.7 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 779.5 | 504.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,117.0 | 2,017.0 | 1.55× faster |
| Array method: reshape | 3 elements | 157.1 | 101.6 | 1.55× faster |
| bitwise or | 1,024 elements | 461.6 | 298.2 | 1.55× faster |
| frombuffer.writable | 3 elements | 178.8 | 115.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,842.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,842.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,842.0 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 440.0 | 284.2 | 1.55× faster |
| round.decimals | 1,024 elements | 2,229.8 | 1,440.1 | 1.55× faster |
| add | 3 elements | 222.8 | 143.8 | 1.55× faster |
| float64 | scalar 1,024 | 120.5 | 77.5 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,283.0 | 825.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,283.0 | 825.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,283.0 | 825.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,283.5 | 825.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,567.0 | 1,650.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,567.0 | 1,650.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,567.0 | 1,650.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,567.0 | 1,650.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 642.0 | 412.5 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 614.2 | 394.2 | 1.56× faster |
| fmax | 3 elements | 257.1 | 165.0 | 1.56× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,575.0 | 2,291.5 | 1.56× faster |
| multiply | 3 elements | 223.9 | 143.4 | 1.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,145.8 | 733.4 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 2,108.0 | 1.57× faster |
| power | 3 elements | 236.4 | 151.0 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 430.8 | 275.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 430.8 | 275.0 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.8 | 275.0 | 1.57× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,633.0 | 6,784.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,008.0 | 642.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,008.0 | 642.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 642.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,008.0 | 642.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 642.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,008.0 | 642.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,008.0 | 642.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,008.0 | 642.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,008.0 | 642.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,008.5 | 642.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,008.0 | 641.5 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,008.0 | 641.5 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,008.0 | 641.5 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,008.0 | 641.5 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,025.0 | 1,925.0 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 180.1 | 114.6 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,009.0 | 642.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,009.0 | 642.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,009.0 | 642.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,009.0 | 642.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,008.5 | 641.5 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 641.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,008.0 | 641.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,008.0 | 641.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 641.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 641.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,008.0 | 641.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,008.0 | 641.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,008.5 | 641.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,008.5 | 641.0 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,705.0 | 1,082.7 | 1.57× faster |
| Output reuse: power | 512 × 3, float64 | 9,615.8 | 6,104.9 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 375.8 | 238.3 | 1.58× faster |
| integer mod | 1,024 elements, int64 | 1,567.6 | 991.1 | 1.58× faster |
| integer operator.less equal | 1,024 elements, int64 | 416.3 | 263.2 | 1.58× faster |
| operator.xor | 1,024 elements | 443.2 | 280.2 | 1.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 870.5 | 550.0 | 1.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 870.5 | 550.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 870.5 | 550.0 | 1.58× faster |
| pow | 1,024 elements | 6,231.9 | 3,928.2 | 1.59× faster |
| Arguments: take wrap | 8 × 3, float64 | 742.5 | 467.5 | 1.59× faster |
| rint | 3 elements | 226.4 | 142.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,208.0 | 2,017.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,208.0 | 2,017.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,208.0 | 2,017.0 | 1.59× faster |
| isfinite | 1,024 elements | 340.5 | 214.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 11,092.0 | 6,966.5 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,182.5 | 742.5 | 1.59× faster |
| Output reuse: signbit | 512 × 3, float64 | 394.2 | 247.5 | 1.59× faster |
| pow | 3 elements | 240.1 | 150.6 | 1.59× faster |
| around.decimals | 1,024 elements | 2,212.8 | 1,387.8 | 1.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,421.2 | 4,024.2 | 1.60× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 473.7 | 296.5 | 1.60× faster |
| empty like | 3 elements | 192.0 | 120.1 | 1.60× faster |
| Array method: all | 1,024 elements | 748.9 | 468.4 | 1.60× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 275.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 733.0 | 458.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 733.0 | 458.0 | 1.60× faster |
| in-place floor divide | 3 elements | 733.0 | 458.0 | 1.60× faster |
| in-place mod | 3 elements | 733.0 | 458.0 | 1.60× faster |
| subtract | 3 elements | 241.9 | 151.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,254.5 | 8,892.0 | 1.60× faster |
| Output reuse: minimum | 512 × 3, float64 | 779.1 | 485.9 | 1.60× faster |
| iterable | 3 elements | 102.2 | 63.7 | 1.60× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,897.9 | 4,299.2 | 1.60× faster |
| absolute | 1,024 elements | 340.4 | 212.0 | 1.61× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 473.1 | 294.5 | 1.61× faster |
| floor divide | 1,024 elements | 4,435.7 | 2,761.0 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 449.2 | 279.5 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,392.0 | 2,108.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,392.0 | 2,108.0 | 1.61× faster |
| sinh | 3 elements | 228.7 | 142.1 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,658.0 | 1,650.0 | 1.61× faster |
| empty like | 1,024 elements | 233.3 | 144.8 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,658.5 | 1,650.0 | 1.61× faster |
| Output reuse: square | 512 × 3, float64 | 458.3 | 284.2 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,167.0 | 5,683.5 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 783.8 | 485.9 | 1.61× faster |
| mod | 3 elements | 229.5 | 142.2 | 1.61× faster |
| Output reuse: clip | 512 × 3, float64 | 1,659.2 | 1,026.7 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 962.5 | 595.5 | 1.62× faster |
| float64 | scalar 3 | 126.0 | 77.9 | 1.62× faster |
| iterable | 1,024 elements | 103.1 | 63.7 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 623.3 | 385.0 | 1.62× faster |
| Output reuse: multiply | 512 × 3, float64 | 623.3 | 385.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,117.0 | 1,925.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,712.5 | 2,292.0 | 1.62× faster |
| arctan | 3 elements | 216.3 | 133.4 | 1.62× faster |
| integer operator.equal | 1,024 elements, int64 | 418.1 | 257.7 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 734.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,191.5 | 734.0 | 1.62× faster |
| Arguments: astype dtype | 8 × 3, float64 | 238.3 | 146.7 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 357.5 | 220.0 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 357.5 | 220.0 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 357.5 | 220.0 | 1.62× faster |
| arcsinh | 3 elements | 231.0 | 142.1 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 1,970.5 | 1.63× faster |
| where(condition): 1d | 512 elements | 1,045.0 | 641.6 | 1.63× faster |
| random.uniform | 1,024 elements | 4,493.0 | 2,756.4 | 1.63× faster |
| Output reuse: square | 8 × 3, float64 | 284.2 | 174.2 | 1.63× faster |
| Output reuse: trunc | 8 × 3, float64 | 284.2 | 174.1 | 1.63× faster |
| log10 | 3 elements | 223.7 | 137.0 | 1.63× faster |
| left shift | 1,024 elements | 480.8 | 294.3 | 1.63× faster |
| remainder | 3 elements | 242.3 | 148.3 | 1.63× faster |
| mod | 1,024 elements | 4,467.4 | 2,734.1 | 1.63× faster |
| Output reuse: maximum | 512 × 3, float64 | 779.2 | 476.7 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 825.0 | 504.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 2,017.0 | 1.64× faster |
| log1p | 1,024 elements | 4,599.8 | 2,811.4 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 412.5 | 252.1 | 1.64× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 605.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,016.0 | 1.64× faster |
| right shift | 1,024 elements | 535.6 | 327.2 | 1.64× faster |
| expm1 | 3 elements | 219.1 | 133.8 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,054.0 | 642.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,219.5 | 1,351.3 | 1.64× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,283.0 | 779.5 | 1.65× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,983.0 | 5,454.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,025.0 | 1,833.0 | 1.65× faster |
| ceil | 1,024 elements | 343.3 | 207.9 | 1.65× faster |
| remainder | 1,024 elements | 4,534.9 | 2,744.0 | 1.65× faster |
| logical or | 1,024 elements | 683.2 | 413.1 | 1.65× faster |
| exp | 1,024 elements | 2,912.3 | 1,758.2 | 1.66× faster |
| imag | 3 elements | 219.5 | 132.5 | 1.66× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,175.0 | 6,141.0 | 1.66× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,634.0 | 6,417.0 | 1.66× faster |
| sin out | 8 elements | 288.8 | 174.2 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,117.0 | 1,879.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,345.5 | 2,017.0 | 1.66× faster |
| copy | 1,024 elements | 446.9 | 269.0 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,816.0 | 6,508.0 | 1.66× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,810.8 | 4,097.5 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,402.5 | 843.3 | 1.66× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 916.0 | 550.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 916.0 | 550.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 916.5 | 550.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 366.6 | 220.0 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 458.3 | 275.0 | 1.67× faster |
| Output reuse: positive | 8 × 3, float64 | 275.0 | 165.0 | 1.67× faster |
| Output reuse: less | 512 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,667.0 | 2,200.0 | 1.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,090.4 | 4,253.4 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 917.0 | 550.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 917.0 | 550.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 917.0 | 550.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 917.0 | 550.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 917.0 | 550.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,834.0 | 1,100.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,175.0 | 6,095.5 | 1.67× faster |
| integer add | 1,024 elements, int64 | 432.1 | 258.7 | 1.67× faster |
| arcsinh | 1,024 elements | 6,315.4 | 3,780.3 | 1.67× faster |
| log1p | 3 elements | 226.0 | 135.2 | 1.67× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 444.6 | 265.8 | 1.67× faster |
| bitwise xor | 1,024 elements | 470.0 | 280.3 | 1.68× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,765.1 | 4,033.4 | 1.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,154.5 | 1,283.0 | 1.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,154.5 | 1,283.0 | 1.68× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 554.5 | 330.0 | 1.68× faster |
| fmin.different | 3 elements | 228.7 | 136.1 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,391.0 | 2,017.0 | 1.68× faster |
| log | 3 elements | 219.1 | 130.2 | 1.68× faster |
| array split | 1,024 elements | 4,251.5 | 2,525.0 | 1.68× faster |
| log | 1,024 elements | 3,325.7 | 1,973.6 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,342.0 | 4,950.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 517.9 | 307.1 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,475.0 | 1,467.0 | 1.69× faster |
| integer operator.not equal | 1,024 elements, int64 | 442.6 | 262.1 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,245.5 | 1,329.5 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 449.2 | 265.8 | 1.69× faster |
| integer negative | 1,024 elements, int64 | 330.6 | 195.5 | 1.69× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,923.4 | 8,822.9 | 1.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,101.3 | 3,015.9 | 1.69× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 213.9 | 126.4 | 1.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 595.5 | 1.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 595.5 | 1.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,008.0 | 595.5 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 595.5 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 595.5 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,008.0 | 595.5 | 1.69× faster |
| Output reuse: greater | 512 × 3, float64 | 559.2 | 330.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,575.0 | 2,108.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,675.0 | 2,750.0 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 467.5 | 275.0 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 467.5 | 275.0 | 1.70× faster |
| exp | 3 elements | 221.8 | 130.2 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,434.0 | 4,950.0 | 1.70× faster |
| log2 | 1,024 elements | 3,372.9 | 1,973.6 | 1.71× faster |
| integer operator.negative | 1,024 elements, int64 | 345.9 | 202.3 | 1.71× faster |
| log2 | 3 elements | 222.7 | 130.2 | 1.71× faster |
| 3D vector subtraction | pre-existing rows | 244.3 | 142.7 | 1.71× faster |
| operator.left shift | 1,024 elements | 499.0 | 291.3 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,579.5 | 5,592.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 642.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 642.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 642.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 642.0 | 1.71× faster |
| Output reuse: less equal | 512 × 3, float64 | 550.0 | 320.9 | 1.71× faster |
| operator.right shift | 1,024 elements | 522.3 | 304.7 | 1.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 1,925.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,283.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,283.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,283.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,283.0 | 1.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 641.5 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,283.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 641.0 | 1.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 641.0 | 1.72× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 641.0 | 1.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 641.0 | 1.72× faster |
| 3D vector component-wise multiplication | pre-existing rows | 244.6 | 142.5 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,533.5 | 5,545.5 | 1.72× faster |
| logical and | 1,024 elements | 689.7 | 400.2 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,167.0 | 5,317.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,162.5 | 1,833.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,841.4 | 2,225.8 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 522.5 | 302.5 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 348.4 | 201.7 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,483.0 | 2,016.0 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,275.0 | 6,508.0 | 1.73× faster |
| arcsin | 3 elements | 235.1 | 135.7 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,191.5 | 687.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,575.0 | 2,062.5 | 1.73× faster |
| Output reuse: log | 512 × 3, float64 | 5,238.8 | 3,015.8 | 1.74× faster |
| signbit | 3 elements | 220.5 | 126.5 | 1.74× faster |
| Output reuse: equal | 512 × 3, float64 | 559.2 | 320.8 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 687.5 | 394.2 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 486.9 | 278.8 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,283.0 | 734.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,566.0 | 1,467.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 642.0 | 367.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,567.0 | 1,467.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,567.0 | 1,467.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,567.0 | 1,467.0 | 1.75× faster |
| Output reuse: logical not | 512 × 3, float64 | 898.4 | 513.4 | 1.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,887.5 | 1,650.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 962.5 | 550.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,925.0 | 1,100.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 962.5 | 550.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,925.0 | 1,100.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,208.0 | 1,833.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,567.0 | 1,466.5 | 1.75× faster |
| signbit | 1,024 elements | 354.8 | 202.6 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,350.0 | 5,317.0 | 1.76× faster |
| isfinite | 3 elements | 220.0 | 125.1 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,188.8 | 5,793.3 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,675.0 | 2,658.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,767.0 | 2,704.5 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 275.0 | 155.9 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,750.0 | 1,558.0 | 1.77× faster |
| Output reuse: sqrt | 8 × 3, float64 | 275.0 | 155.8 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,858.0 | 2,750.0 | 1.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,429.5 | 1,375.0 | 1.77× faster |
| 3D vector addition | pre-existing rows | 256.8 | 145.3 | 1.77× faster |
| diagonal | 1 × 3 | 488.6 | 276.4 | 1.77× faster |
| Output reuse: cos | 8 × 3, float64 | 348.3 | 197.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,108.5 | 1,192.0 | 1.77× faster |
| diagonal | 32 × 32 | 487.7 | 275.5 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 568.3 | 320.8 | 1.77× faster |
| Output reuse: exp | 8 × 3, float64 | 357.5 | 201.7 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,787.5 | 1,008.3 | 1.77× faster |
| isinf | 3 elements | 222.7 | 125.6 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 861.7 | 485.8 | 1.77× faster |
| isnan | 3 elements | 226.0 | 127.4 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,083.0 | 5,683.5 | 1.77× faster |
| integer divmod | 3 elements, int64 | 498.8 | 281.0 | 1.78× faster |
| negative | 1,024 elements | 363.1 | 204.3 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,933.0 | 1,650.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,933.0 | 1,650.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,237.5 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,267.0 | 5,774.5 | 1.78× faster |
| Output reuse: sign | 8 × 3, float64 | 293.4 | 165.0 | 1.78× faster |
| take | 1,024 elements | 1,492.3 | 838.8 | 1.78× faster |
| floor divide | 3 elements | 231.5 | 130.1 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,358.0 | 5,820.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,450.0 | 5,867.0 | 1.78× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 375.8 | 210.9 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 375.8 | 210.9 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,758.0 | 2,108.0 | 1.78× faster |
| 2D vector component-wise multiplication | pre-existing rows | 255.0 | 143.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,291.0 | 1,284.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,291.5 | 1,284.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,292.0 | 1,283.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,283.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,992.0 | 5,591.0 | 1.79× faster |
| abs | 1,024 elements | 359.4 | 201.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,116.0 | 1,742.0 | 1.79× faster |
| arctan2 | 3 elements | 236.5 | 132.2 | 1.79× faster |
| not equal | 1,024 elements | 439.5 | 245.4 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,970.5 | 1,100.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,708.5 | 4,859.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,767.0 | 2,658.0 | 1.79× faster |
| Output reuse: abs | 8 × 3, float64 | 279.6 | 155.9 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 279.6 | 155.9 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 256.0 | 142.6 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 362.1 | 201.7 | 1.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 26,697.9 | 14,863.7 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 825.0 | 459.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,650.0 | 917.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,650.0 | 917.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,475.0 | 1,375.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,475.0 | 1,375.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,475.0 | 1,375.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,833.0 | 1.80× faster |
| arcsin | 1,024 elements | 3,778.0 | 2,098.2 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 825.0 | 458.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 825.0 | 458.0 | 1.80× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 545.4 | 302.5 | 1.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 513.3 | 284.1 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,567.0 | 1,420.5 | 1.81× faster |
| Output reuse: sin | 8 × 3, float64 | 348.3 | 192.5 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,800.0 | 4,858.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 265.8 | 146.7 | 1.81× faster |
| sqrt out | 8 elements | 265.9 | 146.7 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,312.5 | 5,683.5 | 1.81× faster |
| hypot | 3 elements | 224.0 | 123.4 | 1.82× faster |
| in-place bitwise and | 1,024 elements | 917.0 | 504.5 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,175.0 | 5,592.0 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 284.2 | 155.9 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 284.2 | 155.9 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,841.0 | 1,558.0 | 1.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,471.6 | 15,610.8 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,542.0 | 5,775.0 | 1.83× faster |
| Output reuse: conjugate | 8 × 3, float64 | 293.3 | 160.5 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 586.7 | 320.8 | 1.83× faster |
| ndim | 3 elements | 146.7 | 80.2 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,891.0 | 4,858.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,891.5 | 4,858.0 | 1.83× faster |
| divide | 3 elements | 228.6 | 124.8 | 1.83× faster |
| true divide | 3 elements | 227.7 | 124.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,008.0 | 550.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,008.0 | 550.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,008.0 | 550.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,008.0 | 550.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,008.0 | 550.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,008.0 | 550.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,008.0 | 550.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,008.0 | 550.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,008.0 | 550.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,008.0 | 550.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,008.0 | 550.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,008.0 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,008.0 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,008.0 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,008.0 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,008.0 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,008.0 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,008.0 | 550.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,008.0 | 550.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,008.0 | 550.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,008.0 | 550.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,008.0 | 550.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,016.0 | 1,100.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,008.0 | 550.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,008.0 | 550.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,008.0 | 550.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,008.0 | 550.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,008.0 | 550.0 | 1.83× faster |
| Output reuse: log10 | 8 × 3, float64 | 403.3 | 220.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,025.0 | 1,650.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,025.0 | 1,650.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,092.0 | 6,050.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,008.5 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,008.5 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,017.0 | 1,100.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,017.0 | 1,100.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,455.0 | 2,429.1 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,009.0 | 550.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,009.0 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,009.0 | 550.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,009.0 | 550.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,009.0 | 550.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,009.0 | 550.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,009.0 | 550.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,009.0 | 550.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,009.0 | 550.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,009.0 | 550.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,009.0 | 550.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,175.0 | 5,546.0 | 1.83× faster |
| atleast 2d | 1,024 elements | 353.4 | 192.5 | 1.84× faster |
| Array method: astype | 3 elements | 212.1 | 115.5 | 1.84× faster |
| integer true divide | 1,024 elements, int64 | 1,112.6 | 605.7 | 1.84× faster |
| interp.periodic | 1,024 elements | 24,443.8 | 13,305.4 | 1.84× faster |
| 2D vector addition | pre-existing rows | 266.7 | 145.1 | 1.84× faster |
| integer operator.add | 1,024 elements, int64 | 449.1 | 243.9 | 1.84× faster |
| operator.divmod | 3 elements | 518.9 | 281.8 | 1.84× faster |
| logical or | 3 elements | 225.4 | 122.2 | 1.84× faster |
| ndim | 1,024 elements | 148.0 | 80.2 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,192.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,192.0 | 1.85× faster |
| copy | 3 elements | 286.5 | 154.9 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,175.0 | 5,500.0 | 1.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 458.3 | 247.5 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 458.4 | 247.5 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,614.6 | 3,029.5 | 1.85× faster |
| arange | 3 elements | 248.3 | 133.8 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,191.5 | 642.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,192.0 | 642.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,383.5 | 1,283.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,191.0 | 641.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,384.0 | 1,283.0 | 1.86× faster |
| normalize | 1,024 elements | 1,705.0 | 916.9 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,192.0 | 641.0 | 1.86× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,995.0 | 3,217.5 | 1.86× faster |
| floor | 3 elements | 199.3 | 106.8 | 1.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,659.2 | 889.1 | 1.87× faster |
| integer pow | 3 elements, int64 | 221.7 | 118.8 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,450.0 | 5,592.0 | 1.87× faster |
| frombuffer | 3 elements | 212.2 | 113.2 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,062.5 | 1,100.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,466.5 | 1.88× faster |
| logical xor | 3 elements | 235.8 | 125.7 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,808.0 | 5,225.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,808.0 | 5,225.0 | 1.88× faster |
| bitwise or | 3 elements | 237.1 | 126.3 | 1.88× faster |
| Output reuse: sinh | 8 × 3, float64 | 421.7 | 224.6 | 1.88× faster |
| frombuffer | 1,024 elements | 212.7 | 113.2 | 1.88× faster |
| bincount | 1,024 elements | 1,206.8 | 641.7 | 1.88× faster |
| bitwise xor | 3 elements | 225.3 | 119.8 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,933.0 | 1,559.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,933.0 | 1,559.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 293.3 | 155.9 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 293.3 | 155.9 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 293.4 | 155.9 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,933.0 | 1,558.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 293.3 | 155.8 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 293.3 | 155.8 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 293.3 | 155.8 | 1.88× faster |
| logical not | 1,024 elements | 615.5 | 326.4 | 1.89× faster |
| Output reuse: not equal | 512 × 3, float64 | 605.0 | 320.8 | 1.89× faster |
| not equal | 3 elements | 226.5 | 120.1 | 1.89× faster |
| atleast 2d | 3 elements | 363.9 | 192.5 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,858.0 | 2,567.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,859.0 | 2,567.0 | 1.89× faster |
| ceil | 3 elements | 213.1 | 112.4 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,148.7 | 604.2 | 1.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,795.5 | 1,466.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 385.0 | 201.7 | 1.91× faster |
| integer floor divide | 3 elements, int64 | 221.5 | 115.7 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 11,412.5 | 5,958.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,108.0 | 1,100.0 | 1.92× faster |
| minimum | 3 elements | 224.1 | 116.9 | 1.92× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,054.5 | 550.0 | 1.92× faster |
| bitwise and | 3 elements | 223.3 | 116.3 | 1.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,462.0 | 760.8 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,127.5 | 586.7 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,291.0 | 1,192.0 | 1.92× faster |
| iscomplexobj | 3 elements | 208.1 | 108.2 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,292.0 | 1,191.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,475.0 | 1,284.0 | 1.93× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,237.5 | 642.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,475.0 | 1,283.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,475.0 | 1,283.0 | 1.93× faster |
| sin | 3 elements | 202.4 | 104.8 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,658.0 | 1,375.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,659.0 | 1,375.0 | 1.93× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,000.0 | 5,683.0 | 1.94× faster |
| split | 1,024 elements | 4,736.0 | 2,444.7 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,842.0 | 1,467.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,842.0 | 1,467.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,842.0 | 1,467.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,842.0 | 1,466.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,842.0 | 1,466.0 | 1.94× faster |
| cos | 3 elements | 202.6 | 104.5 | 1.94× faster |
| Array method: min | 1,024 elements | 431.0 | 222.2 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,163.1 | 599.1 | 1.94× faster |
| bitwise not | 1,024 elements | 414.9 | 213.5 | 1.94× faster |
| bitwise invert | 1,024 elements | 414.1 | 213.0 | 1.94× faster |
| integer negative | 3 elements, int64 | 207.9 | 106.9 | 1.94× faster |
| tan | 3 elements | 201.0 | 103.3 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,575.0 | 1,833.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,667.0 | 7,516.0 | 1.95× faster |
| Output reuse: invert | 512 × 3, int64 | 554.6 | 284.2 | 1.95× faster |
| maximum | 3 elements | 224.7 | 115.1 | 1.95× faster |
| unravel index | 3 elements | 506.0 | 259.0 | 1.95× faster |
| integer remainder | 3 elements, int64 | 224.7 | 115.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 788.3 | 403.3 | 1.95× faster |
| column stack | 1,024 elements | 1,595.0 | 815.8 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 349.7 | 178.8 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 2,108.0 | 1.96× faster |
| integer not equal | 3 elements, int64 | 223.7 | 114.3 | 1.96× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,578.8 | 13,575.9 | 1.96× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 26,528.4 | 13,548.3 | 1.96× faster |
| arccos | 3 elements | 202.7 | 103.4 | 1.96× faster |
| logical and | 3 elements | 226.1 | 115.3 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 214.0 | 109.1 | 1.96× faster |
| integer power | 3 elements, int64 | 222.5 | 113.4 | 1.96× faster |
| prod | 1,024 elements | 2,345.7 | 1,192.1 | 1.97× faster |
| less | 3 elements | 226.9 | 115.3 | 1.97× faster |
| greater equal | 3 elements | 227.7 | 115.6 | 1.97× faster |
| left shift | 3 elements | 223.6 | 113.5 | 1.97× faster |
| equal | 3 elements | 228.3 | 115.7 | 1.97× faster |
| Array method: max | 1,024 elements | 421.8 | 213.7 | 1.97× faster |
| expm1 | 1,024 elements | 3,570.9 | 1,806.7 | 1.98× faster |
| Output reuse: fmin | 512 × 3, float64 | 788.3 | 398.7 | 1.98× faster |
| bitwise invert | 3 elements | 201.2 | 101.6 | 1.98× faster |
| integer less equal | 3 elements, int64 | 225.8 | 114.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,175.0 | 5,134.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,908.5 | 5,500.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,091.0 | 5,591.0 | 1.98× faster |
| invert | 3 elements | 203.1 | 102.3 | 1.99× faster |
| 2D vector component-wise division | pre-existing rows | 237.9 | 119.8 | 1.99× faster |
| right shift | 3 elements | 226.7 | 114.1 | 1.99× faster |
| bitwise not | 3 elements | 212.0 | 106.5 | 1.99× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 733.0 | 367.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 733.0 | 367.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 733.0 | 367.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 733.0 | 367.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 733.0 | 367.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 733.0 | 367.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 733.0 | 367.0 | 2.00× faster |
| in-place right shift | 3 elements | 733.0 | 367.0 | 2.00× faster |
| integer equal | 3 elements, int64 | 228.1 | 114.2 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 917.0 | 459.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 917.0 | 459.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,008.0 | 504.5 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 733.5 | 367.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,383.0 | 1,192.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,383.0 | 1,192.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,383.0 | 1,192.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,567.0 | 1,284.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,567.0 | 1,284.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,308.0 | 2,154.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,759.0 | 1,879.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,933.0 | 1,466.5 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,725.0 | 5,362.5 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,000.0 | 5,500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,384.0 | 1,192.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,200.0 | 1,100.0 | 2.00× faster |
| integer greater equal | 3 elements, int64 | 238.8 | 119.4 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,650.0 | 825.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,566.5 | 1,283.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,566.5 | 1,283.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,217.0 | 2,108.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,033.0 | 2,016.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,933.0 | 1,466.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,567.0 | 1,283.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,191.5 | 595.5 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 916.5 | 458.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 916.5 | 458.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 917.0 | 458.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 917.0 | 458.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 917.0 | 458.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 917.0 | 458.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 917.0 | 458.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 917.0 | 458.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 733.0 | 366.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 733.0 | 366.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 733.0 | 366.0 | 2.00× faster |
| in-place left shift | 3 elements | 733.0 | 366.0 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,089.9 | 542.7 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,679.5 | 5,317.0 | 2.01× faster |
| integer greater | 3 elements, int64 | 227.9 | 113.3 | 2.01× faster |
| integer positive | 3 elements, int64 | 200.0 | 99.3 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,092.0 | 5,500.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,908.0 | 5,408.0 | 2.02× faster |
| integer less | 3 elements, int64 | 242.7 | 120.3 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,984.0 | 9,900.0 | 2.02× faster |
| negative | 3 elements | 200.0 | 99.0 | 2.02× faster |
| logical not | 3 elements | 199.7 | 98.8 | 2.02× faster |
| Output reuse: left shift | 512 × 3, int64 | 760.8 | 375.8 | 2.02× faster |
| positive | 3 elements | 199.7 | 98.6 | 2.03× faster |
| integer positive | 1,024 elements, int64 | 404.0 | 199.3 | 2.03× faster |
| iscomplexobj | 1,024 elements | 201.2 | 99.0 | 2.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 11,183.0 | 5,500.0 | 2.03× faster |
| integer abs | 3 elements, int64 | 206.3 | 101.4 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 504.2 | 247.5 | 2.04× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,245.5 | 1,100.0 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 403.3 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 403.3 | 2.05× faster |
| integer maximum | 3 elements, int64 | 230.8 | 112.8 | 2.05× faster |
| Output reuse: take | 512 × 3, float64 | 2,025.8 | 990.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.8 | 183.3 | 2.05× faster |
| isscalar | 1,024 elements | 543.1 | 264.9 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.9 | 183.3 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,999.5 | 5,362.5 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,358.0 | 5,041.5 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,392.0 | 1,650.0 | 2.06× faster |
| integer multiply | 3 elements, int64 | 220.8 | 107.4 | 2.06× faster |
| integer absolute | 3 elements, int64 | 209.7 | 101.7 | 2.06× faster |
| cos | 1,024 elements | 4,175.7 | 2,024.1 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,841.0 | 1,375.0 | 2.07× faster |
| tan | 1,024 elements | 4,047.6 | 1,956.3 | 2.07× faster |
| integer subtract | 3 elements, int64 | 222.7 | 107.6 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,568.3 | 1,723.7 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,659.0 | 1,284.0 | 2.07× faster |
| less equal | 3 elements | 239.6 | 115.7 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,658.5 | 1,283.0 | 2.07× faster |
| sqrt | 3 elements | 203.9 | 98.4 | 2.07× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 28,137.1 | 13,575.9 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,475.0 | 1,192.0 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 495.0 | 238.3 | 2.08× faster |
| integer mod | 3 elements, int64 | 227.0 | 109.0 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 400.7 | 191.7 | 2.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 421.7 | 201.6 | 2.09× faster |
| Output reuse: fmin | 8 × 3, float64 | 403.3 | 192.5 | 2.10× faster |
| Output reuse: right shift | 512 × 3, int64 | 770.0 | 366.7 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 962.5 | 458.0 | 2.10× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 962.5 | 458.0 | 2.10× faster |
| greater | 3 elements | 239.8 | 113.9 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,408.0 | 2,567.0 | 2.11× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 426.3 | 201.7 | 2.11× faster |
| integer operator.greater | 3 elements, int64 | 246.5 | 116.5 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,520.5 | 1,191.0 | 2.12× faster |
| 3D vector component-wise division | pre-existing rows | 253.9 | 119.9 | 2.12× faster |
| Output reuse: fmax | 8 × 3, float64 | 407.9 | 192.5 | 2.12× faster |
| integer operator.bitwise and | 3 elements, int64 | 255.6 | 120.6 | 2.12× faster |
| integer add | 3 elements, int64 | 232.5 | 109.6 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 779.5 | 367.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,117.0 | 1,467.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,350.0 | 4,400.0 | 2.12× faster |
| searchsorted | 1,024 elements | 8,636.8 | 4,064.0 | 2.13× faster |
| integer absolute | 1,024 elements, int64 | 422.8 | 198.9 | 2.13× faster |
| integer operator.invert | 1,024 elements, int64 | 426.2 | 200.4 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,167.0 | 4,309.0 | 2.13× faster |
| integer operator.positive | 1,024 elements, int64 | 417.2 | 195.9 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,983.0 | 4,217.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,358.5 | 4,858.0 | 2.13× faster |
| operator.right shift | 3 elements | 242.9 | 113.9 | 2.13× faster |
| sign | 3 elements | 211.5 | 99.1 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,308.0 | 2,017.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,646.6 | 2,640.0 | 2.14× faster |
| integer operator.bitwise or | 3 elements, int64 | 258.6 | 120.8 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,284.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,284.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,284.0 | 2.14× faster |
| vstack | 3 elements | 1,152.7 | 538.1 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,283.5 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,283.5 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,283.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,283.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,283.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,750.0 | 1,283.0 | 2.14× faster |
| absolute | 3 elements | 201.3 | 93.9 | 2.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,417.5 | 7,654.1 | 2.14× faster |
| split | 3 elements | 4,083.3 | 1,903.5 | 2.15× faster |
| integer operator.negative | 3 elements, int64 | 213.7 | 99.6 | 2.15× faster |
| 3D vector absolute value | pre-existing rows | 200.3 | 93.3 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,658.5 | 1,237.5 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,075.0 | 4,217.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,566.0 | 1,192.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,566.0 | 1,192.0 | 2.15× faster |
| operator.xor | 3 elements | 242.9 | 112.8 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,567.0 | 1,192.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,567.0 | 1,192.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,567.0 | 1,192.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,567.0 | 1,192.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,567.0 | 1,192.0 | 2.15× faster |
| round.decimals | 3 elements | 1,582.2 | 734.3 | 2.15× faster |
| operator.left shift | 3 elements | 258.8 | 120.1 | 2.15× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,222.9 | 1,031.2 | 2.16× faster |
| integer operator.less | 3 elements, int64 | 262.9 | 121.9 | 2.16× faster |
| iscomplex | 1,024 elements | 436.8 | 202.1 | 2.16× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,879.5 | 5,958.0 | 2.16× faster |
| abs | 3 elements | 201.9 | 93.3 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,191.0 | 550.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,383.0 | 1,100.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,191.5 | 550.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,383.5 | 1,100.0 | 2.17× faster |
| integer minimum | 3 elements, int64 | 233.8 | 107.9 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,192.0 | 550.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,192.0 | 550.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,352.1 | 623.4 | 2.17× faster |
| iscomplex | 3 elements | 397.4 | 182.9 | 2.17× faster |
| Arguments: unique options | 512 elements | 15,853.8 | 7,287.4 | 2.18× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.7 | 192.0 | 2.18× faster |
| integer operator.equal | 3 elements, int64 | 255.7 | 117.5 | 2.18× faster |
| Arguments: reshape copy | 512 × 3, float64 | 957.9 | 440.0 | 2.18× faster |
| size | 1,024 elements | 181.0 | 83.0 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,600.0 | 3,025.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,617.0 | 3,942.0 | 2.19× faster |
| size | 3 elements | 182.4 | 83.4 | 2.19× faster |
| copysign | 1,024 elements | 784.2 | 358.4 | 2.19× faster |
| integer operator.not equal | 3 elements, int64 | 254.7 | 116.4 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,125.0 | 1,879.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,008.0 | 459.0 | 2.20× faster |
| Arguments: index range | 512 × 3, float64 | 15,936.3 | 7,250.8 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,009.0 | 459.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,025.0 | 1,375.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,008.0 | 458.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,008.0 | 458.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,008.0 | 458.0 | 2.20× faster |
| column stack | 3 elements | 1,044.5 | 474.4 | 2.20× faster |
| vstack | 1,024 elements | 1,537.2 | 697.6 | 2.20× faster |
| integer operator.greater equal | 3 elements, int64 | 255.5 | 115.9 | 2.20× faster |
| Output reuse: round | 8 × 3, float64 | 687.5 | 311.7 | 2.21× faster |
| integer operator.less equal | 3 elements, int64 | 273.6 | 124.0 | 2.21× faster |
| integer operator.add | 3 elements, int64 | 245.4 | 111.2 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,429.5 | 1,100.0 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 253.8 | 114.9 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,925.0 | 870.5 | 2.21× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 916.0 | 412.5 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 916.5 | 412.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,166.5 | 4,125.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 825.0 | 2.22× faster |
| integer operator.power | 3 elements, int64 | 266.2 | 119.6 | 2.23× faster |
| operator.floordiv | 3 elements | 253.2 | 113.7 | 2.23× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,204.1 | 13,557.5 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,658.0 | 1,192.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,658.5 | 1,192.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,659.0 | 1,192.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,800.0 | 3,941.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,800.0 | 3,941.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,283.0 | 5,500.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,483.5 | 1,559.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,484.0 | 1,559.0 | 2.23× faster |
| invert | 1,024 elements | 436.4 | 195.2 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 994.6 | 444.6 | 2.24× faster |
| integer operator.multiply | 3 elements, int64 | 241.9 | 108.1 | 2.24× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,413.4 | 4,652.1 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,350.0 | 9,075.0 | 2.24× faster |
| Output reuse: add | 8 × 3, float64 | 421.6 | 187.9 | 2.24× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,530.0 | 1,127.5 | 2.24× faster |
| diag | 32 elements | 929.0 | 413.4 | 2.25× faster |
| 3D vector unary plus | pre-existing rows | 216.9 | 96.5 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,125.0 | 1,833.5 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,237.5 | 550.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,475.0 | 1,100.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,475.0 | 1,100.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,125.0 | 1,833.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,125.0 | 1,833.0 | 2.25× faster |
| 2D vector absolute value | pre-existing rows | 208.8 | 92.7 | 2.25× faster |
| integer operator.subtract | 3 elements, int64 | 245.1 | 108.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,170.5 | 1,833.0 | 2.28× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,275.0 | 4,950.0 | 2.28× faster |
| integer operator.absolute | 3 elements, int64 | 215.4 | 94.5 | 2.28× faster |
| isscalar | 3 elements | 541.3 | 237.0 | 2.28× faster |
| real | 3 elements | 154.0 | 67.4 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,934.0 | 1,283.5 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,933.5 | 1,283.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,933.5 | 1,283.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,325.8 | 2,328.3 | 2.29× faster |
| real | 1,024 elements | 153.1 | 66.9 | 2.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,017.5 | 444.6 | 2.29× faster |
| arccos | 1,024 elements | 3,957.7 | 1,726.2 | 2.29× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,145.9 | 499.6 | 2.29× faster |
| eye | 32 × 32 | 932.3 | 406.1 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,108.0 | 917.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,108.0 | 916.0 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 485.8 | 210.8 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,192.0 | 2.31× faster |
| 2D vector unary plus | pre-existing rows | 222.3 | 96.3 | 2.31× faster |
| unravel index | 1,024 elements | 1,847.5 | 799.8 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 18,654.5 | 8,066.5 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,392.0 | 1,466.0 | 2.31× faster |
| integer operator.positive | 3 elements, int64 | 223.9 | 96.7 | 2.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 403.3 | 174.1 | 2.32× faster |
| integer operator.invert | 3 elements, int64 | 229.2 | 98.9 | 2.32× faster |
| Output reuse: stack | 512 × 3, float64 | 4,629.2 | 1,993.7 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,979.5 | 1,283.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,979.5 | 1,283.0 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,420.5 | 2.32× faster |
| repeat | 1,024 elements | 1,729.7 | 743.9 | 2.33× faster |
| Arguments: tobytes order | 512 × 3, float64 | 747.1 | 320.8 | 2.33× faster |
| full | 1,024 elements | 676.0 | 290.1 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,283.0 | 550.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,566.0 | 1,100.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,925.0 | 825.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,925.0 | 825.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,925.0 | 825.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,925.0 | 825.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,925.0 | 825.0 | 2.33× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,049.6 | 449.2 | 2.34× faster |
| nonzero | 3 elements | 396.5 | 169.1 | 2.34× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,470.9 | 3,185.4 | 2.35× faster |
| Output reuse: power | 8 × 3, float64 | 559.1 | 238.3 | 2.35× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,054.2 | 449.2 | 2.35× faster |
| diag | 3 elements | 724.2 | 308.0 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,512.5 | 641.5 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,383.0 | 1,008.0 | 2.36× faster |
| full like | 1,024 elements | 814.0 | 344.2 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,384.0 | 1,008.0 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,224.2 | 2,630.8 | 2.37× faster |
| Output reuse: multiply | 8 × 3, float64 | 412.5 | 174.2 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 412.5 | 174.2 | 2.37× faster |
| 2D vector negation | pre-existing rows | 217.4 | 91.6 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,742.0 | 733.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,970.5 | 825.0 | 2.39× faster |
| array split | 3 elements | 4,609.5 | 1,926.4 | 2.39× faster |
| conjugate | 1,024 elements | 595.8 | 248.9 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,375.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,229.5 | 4,675.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,458.0 | 4,766.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,429.5 | 1,009.0 | 2.41× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,026.7 | 426.3 | 2.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,429.5 | 1,008.0 | 2.41× faster |
| around.decimals | 3 elements | 1,605.5 | 666.0 | 2.41× faster |
| result type | 1,024 elements | 151.7 | 62.9 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,758.0 | 1,558.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,759.0 | 1,558.0 | 2.41× faster |
| result type | 3 elements | 151.8 | 62.9 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,190.8 | 907.5 | 2.41× faster |
| array equiv | 1,024 elements | 1,218.7 | 504.6 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 421.7 | 174.2 | 2.42× faster |
| Output reuse: maximum | 8 × 3, float64 | 421.7 | 174.2 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 18,425.0 | 7,609.0 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,108.0 | 870.5 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,108.0 | 870.5 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,908.0 | 4,492.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,117.0 | 1,283.5 | 2.43× faster |
| Array method: prod | 3 elements | 425.3 | 175.1 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,117.0 | 1,283.0 | 2.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 957.9 | 394.1 | 2.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,558.5 | 641.0 | 2.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,492.0 | 6,370.5 | 2.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,559.0 | 641.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,559.0 | 641.0 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,692.0 | 2,750.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,851.6 | 760.8 | 2.43× faster |
| 3D vector negation | pre-existing rows | 228.5 | 93.8 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,025.0 | 1,237.5 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,017.0 | 825.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,017.0 | 825.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,999.5 | 4,492.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,000.0 | 4,492.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 4,492.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,458.0 | 4,675.0 | 2.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 944.2 | 385.0 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,439.2 | 586.7 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,275.0 | 4,584.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,933.0 | 1,192.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,392.0 | 1,375.0 | 2.47× faster |
| array equal | 1,024 elements | 1,011.1 | 409.7 | 2.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,063.3 | 430.8 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,925.0 | 779.5 | 2.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.8 | 174.2 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,329.5 | 2.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 916.5 | 367.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 916.5 | 367.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 916.5 | 367.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 916.5 | 367.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,520.5 | 1,009.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,208.0 | 1,284.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 917.0 | 367.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 917.0 | 367.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 642.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 642.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,100.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 165.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,208.0 | 1,283.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,896.0 | 1,558.0 | 2.50× faster |
| Array method: max | 3 elements | 344.7 | 137.8 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,292.0 | 916.0 | 2.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,593.3 | 1,430.0 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 715.0 | 284.1 | 2.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,787.5 | 705.8 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,025.0 | 1,192.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,025.0 | 1,192.0 | 2.54× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,433.0 | 1,352.1 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,566.5 | 1,009.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,620.5 | 1,420.5 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,154.5 | 2.55× faster |
| eye | 2 × 2 | 716.4 | 280.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,108.0 | 825.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,108.0 | 825.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,268.0 | 1,278.8 | 2.56× faster |
| log10 | 1,024 elements | 5,240.6 | 2,045.5 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 3,781.3 | 1,475.8 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,409.0 | 2,109.0 | 2.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,650.0 | 642.0 | 2.57× faster |
| Arguments: unique equal nan | 512 elements | 6,416.6 | 2,493.4 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,650.0 | 641.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 641.0 | 2.57× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,175.0 | 3,942.0 | 2.58× faster |
| Output reuse: not equal | 8 × 3, float64 | 403.3 | 155.8 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 403.3 | 155.8 | 2.59× faster |
| Array method: min | 3 elements | 340.7 | 131.6 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 403.4 | 155.8 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,034.0 | 1,558.0 | 2.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,567.5 | 605.0 | 2.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,220.5 | 3,942.0 | 2.59× faster |
| reshape | 1,024 elements | 464.7 | 179.2 | 2.59× faster |
| Output reuse: sin | 512 × 3, float64 | 5,371.7 | 2,062.5 | 2.60× faster |
| array equiv | 3 elements | 961.1 | 369.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,108.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,154.5 | 825.0 | 2.61× faster |
| sort | 3 elements, non-monotonic | 579.8 | 221.8 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,116.0 | 1,192.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,116.0 | 1,192.0 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,116.5 | 1,192.0 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,116.5 | 1,192.0 | 2.61× faster |
| random.rand | 3 elements | 417.5 | 159.0 | 2.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,925.0 | 733.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,900.0 | 3,759.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,900.0 | 3,758.0 | 2.63× faster |
| bool | scalar 1,024 | 172.8 | 65.5 | 2.64× faster |
| ones | 1,024 elements | 766.0 | 290.1 | 2.64× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,498.3 | 2,837.0 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 346.2 | 130.9 | 2.64× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 155.9 | 2.65× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 155.8 | 2.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,429.0 | 917.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,429.5 | 917.0 | 2.65× faster |
| Output reuse: positive | 512 × 3, float64 | 756.2 | 284.2 | 2.66× faster |
| shape | 1,024 elements | 168.2 | 63.2 | 2.66× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 733.3 | 275.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 825.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 825.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 825.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 825.0 | 2.67× faster |
| shape | 3 elements | 167.7 | 62.8 | 2.67× faster |
| bool | scalar 3 | 173.7 | 64.6 | 2.69× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,136.7 | 421.7 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,474.5 | 917.0 | 2.70× faster |
| sin out | 512 elements | 2,053.4 | 760.8 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,475.0 | 917.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,475.0 | 917.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,475.0 | 917.0 | 2.70× faster |
| diff | 1,024 elements | 1,622.5 | 600.0 | 2.70× faster |
| transpose | 16 × 64 | 283.3 | 104.5 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,741.0 | 642.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,741.0 | 642.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,742.0 | 642.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,742.0 | 642.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,742.0 | 642.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,742.0 | 642.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,742.0 | 642.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,742.0 | 642.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,741.0 | 641.5 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,741.0 | 641.5 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,741.5 | 641.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,742.0 | 641.5 | 2.72× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,742.0 | 641.5 | 2.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,742.0 | 641.5 | 2.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,742.0 | 641.5 | 2.72× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,742.0 | 641.5 | 2.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,741.5 | 641.0 | 2.72× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,742.0 | 641.0 | 2.72× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,742.0 | 641.0 | 2.72× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,742.0 | 641.0 | 2.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,742.0 | 641.0 | 2.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,742.0 | 641.0 | 2.72× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,742.0 | 641.0 | 2.72× faster |
| positive | 1,024 elements | 558.7 | 204.7 | 2.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,989.2 | 728.8 | 2.73× faster |
| transpose | 1 × 3 | 286.5 | 104.5 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,686.7 | 614.2 | 2.75× faster |
| sinh | 1,024 elements | 6,155.0 | 2,239.0 | 2.75× faster |
| Array method: any | 3 elements | 700.8 | 254.8 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,691.3 | 614.2 | 2.75× faster |
| nonzero | 1,024 elements | 2,111.1 | 766.3 | 2.75× faster |
| arctan2 | 1,024 elements | 7,697.9 | 2,791.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,658.0 | 4,950.0 | 2.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,980.0 | 715.0 | 2.77× faster |
| sin | 1,024 elements | 3,728.8 | 1,346.5 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 595.5 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,979.5 | 5,041.0 | 2.77× faster |
| outer | 1,024 elements | 5,958.3 | 2,146.8 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 268.6 | 96.7 | 2.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,090.0 | 751.6 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,787.5 | 642.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,787.5 | 642.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,787.5 | 642.0 | 2.78× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,787.5 | 642.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,787.5 | 641.5 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,787.5 | 641.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,567.0 | 4,858.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,842.0 | 4,950.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,162.5 | 5,041.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,659.0 | 4,858.0 | 2.81× faster |
| array equal | 3 elements | 780.5 | 277.3 | 2.81× faster |
| squared distance | 1,024 elements | 1,145.5 | 406.5 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,558.0 | 550.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,558.0 | 550.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,558.0 | 550.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,895.5 | 1,375.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,559.0 | 550.0 | 2.83× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,411.6 | 495.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,833.0 | 642.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,833.0 | 642.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,667.0 | 1,284.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,834.0 | 642.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,834.0 | 642.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,833.0 | 641.5 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,666.0 | 1,283.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,833.5 | 641.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,833.0 | 641.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,833.0 | 641.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,833.0 | 641.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,833.0 | 641.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,834.0 | 641.0 | 2.86× faster |
| Output reuse: sum | 512 × 3, float64 | 4,739.1 | 1,650.0 | 2.87× faster |
| divmod | 3 elements | 555.6 | 193.3 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,254.5 | 4,950.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,859.0 | 5,500.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,875.0 | 2,383.5 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,384.0 | 825.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,384.0 | 825.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,384.0 | 825.0 | 2.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,233.0 | 2,154.5 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,659.0 | 917.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,867.0 | 2,017.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,867.0 | 2,016.5 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,604.5 | 550.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,742.0 | 596.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,741.0 | 595.5 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,741.5 | 595.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,742.0 | 595.5 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,742.0 | 595.5 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,742.0 | 595.5 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,742.0 | 595.5 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,742.0 | 595.5 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,742.0 | 595.5 | 2.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,879.5 | 642.0 | 2.93× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,602.0 | 3,272.5 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,187.5 | 2,108.0 | 2.94× faster |
| ravel multi index | 3 elements | 606.8 | 206.7 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,429.5 | 825.0 | 2.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,567.5 | 531.7 | 2.95× faster |
| nanmin | 1,024 elements, finite/NaN | 1,796.2 | 609.1 | 2.95× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 540.8 | 183.3 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,620.5 | 4,950.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,958.0 | 2,016.5 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,234.0 | 2,108.0 | 2.96× faster |
| count nonzero | 3 elements | 209.0 | 70.6 | 2.96× faster |
| trace | 32 × 32 | 733.3 | 247.0 | 2.97× faster |
| flatnonzero | 1,024 elements | 2,442.0 | 821.3 | 2.97× faster |
| nanmax | 1,024 elements, finite/NaN | 1,789.8 | 598.1 | 2.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 734.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,925.0 | 642.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,925.0 | 642.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,925.0 | 642.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,750.0 | 917.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,325.0 | 2,109.0 | 3.00× faster |
| Output reuse: conjugate | 512 × 3, float64 | 797.5 | 265.9 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,017.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,650.0 | 550.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,650.0 | 550.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 550.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,475.0 | 825.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,475.0 | 825.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,475.0 | 825.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 550.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 550.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,650.0 | 550.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,650.0 | 550.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,475.0 | 825.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,925.0 | 641.5 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,025.0 | 1,008.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,025.0 | 1,008.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,787.5 | 595.5 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,925.0 | 641.0 | 3.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,067.1 | 687.5 | 3.01× faster |
| Arguments: interp period | 512 elements | 8,882.5 | 2,951.7 | 3.01× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,739.5 | 6,554.5 | 3.01× faster |
| reshape | 3 elements | 485.8 | 161.3 | 3.01× faster |
| Array method: sum | 1,024 elements | 476.0 | 157.5 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,393.3 | 458.3 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,692.0 | 2,200.0 | 3.04× faster |
| fliplr | 3 elements | 253.9 | 83.4 | 3.04× faster |
| stack | 3 elements | 1,189.5 | 390.5 | 3.05× faster |
| stack | 1,024 elements | 1,730.7 | 568.1 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,592.0 | 1,833.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 15,597.1 | 5,087.5 | 3.07× faster |
| trace | 1 × 3 | 725.1 | 236.5 | 3.07× faster |
| int64 | scalar 3 | 206.7 | 67.4 | 3.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,833.0 | 596.0 | 3.08× faster |
| random.randint | 1,024 elements | 8,589.2 | 2,792.6 | 3.08× faster |
| all | 1,024 elements | 1,277.6 | 415.3 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,833.0 | 595.5 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,833.0 | 595.5 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,833.5 | 595.5 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 595.5 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,695.5 | 550.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,695.5 | 550.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,783.0 | 2,200.0 | 3.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,392.0 | 1,100.0 | 3.08× faster |
| intp | scalar 3 | 208.1 | 67.4 | 3.09× faster |
| intp | scalar 1,024 | 208.1 | 67.4 | 3.09× faster |
| Array protocol: iter | 1,024 int64 elements | 19,915.5 | 6,441.3 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,842.0 | 917.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,684.0 | 1,833.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,957.1 | 627.9 | 3.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,686.7 | 540.8 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,004.5 | 1,925.0 | 3.12× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,773.8 | 568.4 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,291.0 | 734.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,867.0 | 1,879.5 | 3.12× faster |
| flatnonzero | 3 elements | 695.3 | 222.7 | 3.12× faster |
| isneginf | 1,024 elements | 1,090.4 | 349.2 | 3.12× faster |
| identity | 32 × 32 | 1,332.4 | 426.7 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 733.0 | 3.13× faster |
| int64 | scalar 1,024 | 212.2 | 67.8 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,108.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,325.0 | 2,016.5 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,325.0 | 2,016.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,016.5 | 641.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,758.0 | 1,192.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,758.0 | 1,192.0 | 3.15× faster |
| fliplr | 1,024 elements | 257.6 | 81.6 | 3.16× faster |
| linspace: dtype=float64 | 512 samples | 3,011.3 | 953.3 | 3.16× faster |
| full like | 3 elements | 569.7 | 180.1 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,741.0 | 550.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,741.0 | 550.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,741.0 | 550.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,741.0 | 550.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,741.0 | 550.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,741.5 | 550.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,741.5 | 550.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,741.5 | 550.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,741.5 | 550.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,741.5 | 550.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,741.5 | 550.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,612.5 | 825.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,742.0 | 550.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,742.0 | 550.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,742.0 | 550.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,742.0 | 550.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,742.0 | 550.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,742.0 | 550.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,742.0 | 550.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,742.0 | 550.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,742.0 | 550.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,742.0 | 550.0 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,607.1 | 4,597.1 | 3.18× faster |
| ones like | 1,024 elements | 954.7 | 300.2 | 3.18× faster |
| frombuffer.offset | 3 elements | 399.2 | 125.1 | 3.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,737.5 | 2,108.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,867.0 | 1,834.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,592.0 | 1,742.0 | 3.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,062.5 | 642.0 | 3.21× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 256.7 | 3.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,062.5 | 641.5 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,659.0 | 825.0 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 402.9 | 124.7 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,191.5 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,925.0 | 595.5 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,191.0 | 3.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,520.5 | 779.5 | 3.23× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 469.2 | 145.1 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 16,196.6 | 5,008.2 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,127.5 | 348.3 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,958.0 | 1,833.5 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,787.5 | 550.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,787.5 | 550.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,787.5 | 550.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,958.0 | 1,833.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,979.5 | 916.5 | 3.25× faster |
| Array protocol: iter | 3 int64 elements | 414.6 | 127.5 | 3.25× faster |
| ravel multi index | 1,024 elements | 3,667.1 | 1,125.2 | 3.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,842.0 | 870.5 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,009.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,650.0 | 504.5 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,325.0 | 1,925.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,325.0 | 1,925.0 | 3.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 843.3 | 256.6 | 3.29× faster |
| cumprod | 1,024 elements | 4,230.8 | 1,287.3 | 3.29× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,961.6 | 595.8 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,025.0 | 917.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,025.0 | 917.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,025.0 | 917.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,025.0 | 917.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,025.0 | 917.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,025.0 | 916.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,025.0 | 916.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,025.0 | 916.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,025.0 | 916.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,025.0 | 916.0 | 3.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,760.0 | 531.6 | 3.31× faster |
| matmul | 3 elements | 420.3 | 126.9 | 3.31× faster |
| diff | 3 elements | 1,294.8 | 390.0 | 3.32× faster |
| Arguments: index range | 8 × 3, float64 | 1,402.5 | 421.7 | 3.33× faster |
| vecdot | 3 elements | 390.5 | 117.3 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 550.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,833.0 | 550.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 550.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,833.0 | 550.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 550.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,833.0 | 550.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,750.0 | 825.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,417.0 | 1,925.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,834.0 | 550.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,834.0 | 550.0 | 3.33× faster |
| Arguments: std correction | 512 × 3, float64 | 14,469.6 | 4,335.8 | 3.34× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 463.0 | 138.7 | 3.34× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 380.7 | 113.8 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,070.5 | 917.0 | 3.35× faster |
| moveaxis | 16 × 64 | 1,810.9 | 539.5 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,462.5 | 1,925.0 | 3.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,145.5 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,866.0 | 1,741.0 | 3.37× faster |
| Arguments: searchsorted right | 512 elements | 710.5 | 210.8 | 3.37× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 834.2 | 247.5 | 3.37× faster |
| Arguments: index tuple | 512 × 3, float64 | 962.5 | 284.2 | 3.39× faster |
| linspace: dtype=int64 | 512 samples | 3,602.5 | 1,063.3 | 3.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,237.5 | 3,611.7 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,592.0 | 1,650.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 867.6 | 255.8 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,116.0 | 917.0 | 3.40× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,090.0 | 614.2 | 3.40× faster |
| Array method: any | 1,024 elements | 863.0 | 253.5 | 3.40× faster |
| identity | 2 × 2 | 1,027.1 | 301.6 | 3.41× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,437.0 | 1,008.0 | 3.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,957.1 | 572.9 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,879.5 | 550.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 472.3 | 138.2 | 3.42× faster |
| 2D vector addition | indexed row, tuple as right operand | 472.7 | 138.0 | 3.43× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,612.5 | 760.8 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 468.7 | 136.3 | 3.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,942.0 | 1,145.5 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,842.0 | 825.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,842.0 | 825.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,842.0 | 825.0 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 479.2 | 139.0 | 3.45× faster |
| argmax | 1,024 elements | 990.9 | 286.9 | 3.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,088.3 | 4,354.1 | 3.47× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,906.7 | 550.0 | 3.47× faster |
| 3D vector addition | indexed row, tuple as right operand | 484.4 | 139.4 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,025.0 | 870.5 | 3.48× faster |
| Array method: sum | 3 elements | 344.1 | 99.0 | 3.48× faster |
| meshgrid | two 32-element vectors | 7,738.0 | 2,223.4 | 3.48× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 512.5 | 147.2 | 3.48× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 477.9 | 136.8 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,209.0 | 917.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,668.3 | 476.7 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,925.0 | 550.0 | 3.50× faster |
| moveaxis | 1 × 3 | 1,877.3 | 536.2 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 480.6 | 137.1 | 3.51× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,629.2 | 1,320.0 | 3.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,640.8 | 467.5 | 3.51× faster |
| 3D vector addition | indexed row, tuple as left operand | 489.4 | 139.4 | 3.51× faster |
| Arguments: index tuple | 8 × 3, float64 | 999.2 | 284.2 | 3.52× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 403.0 | 114.6 | 3.52× faster |
| rad2deg | 1,024 elements | 1,088.8 | 309.6 | 3.52× faster |
| hstack | 1,024 elements | 1,259.0 | 357.3 | 3.52× faster |
| deg2rad | 1,024 elements | 1,089.2 | 308.6 | 3.53× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,661.2 | 1,320.0 | 3.53× faster |
| where | 1,024 elements | 967.8 | 273.8 | 3.53× faster |
| distance | 1,024 elements | 1,566.7 | 442.8 | 3.54× faster |
| degrees | 1,024 elements | 1,098.4 | 310.4 | 3.54× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 779.1 | 220.0 | 3.54× faster |
| Arguments: searchsorted right | 8 elements | 715.0 | 201.7 | 3.54× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 492.5 | 138.6 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 494.7 | 139.1 | 3.56× faster |
| broadcast arrays | 3 elements | 906.1 | 254.4 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 751.6 | 210.8 | 3.57× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,961.7 | 550.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.5 | 642.0 | 3.57× faster |
| 2D vector addition | existing row, tuple as right operand | 389.2 | 109.0 | 3.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,372.5 | 1,223.7 | 3.57× faster |
| 3D vector subtraction | existing row, tuple as left operand | 412.0 | 115.3 | 3.57× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,902.1 | 531.6 | 3.58× faster |
| full | 3 elements | 439.5 | 122.4 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 494.1 | 137.4 | 3.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,650.0 | 458.5 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 458.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,979.5 | 825.0 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 497.1 | 137.5 | 3.62× faster |
| linspace: retstep=True | 512 samples | 2,786.6 | 770.0 | 3.62× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,142.4 | 1,420.8 | 3.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,621.7 | 724.1 | 3.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 395.7 | 109.1 | 3.63× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 392.0 | 108.0 | 3.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,142.1 | 3,061.7 | 3.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 407.5 | 111.7 | 3.65× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,450.4 | 1,219.2 | 3.65× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 404.4 | 110.6 | 3.66× faster |
| where | 3 elements | 464.6 | 126.7 | 3.67× faster |
| take | 3 elements | 693.0 | 188.4 | 3.68× faster |
| linspace: dtype=bool | 512 samples | 3,272.5 | 889.2 | 3.68× faster |
| Output reuse: argmax | 8 × 3, float64 | 742.5 | 201.7 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,208.0 | 870.5 | 3.69× faster |
| 2D vector subtraction | existing row, tuple as right operand | 395.3 | 107.1 | 3.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,237.5 | 334.6 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,392.0 | 917.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,392.0 | 917.0 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 497.5 | 134.4 | 3.70× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 386.5 | 104.4 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,595.0 | 430.8 | 3.70× faster |
| around | 1,024 elements | 902.9 | 243.4 | 3.71× faster |
| Output reuse: mean | 512 × 3, float64 | 6,127.9 | 1,650.0 | 3.71× faster |
| 2D vector subtraction | existing row, tuple as left operand | 428.0 | 115.0 | 3.72× faster |
| rollaxis | 16 × 64 | 458.3 | 122.8 | 3.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,164.2 | 311.7 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,942.0 | 1,054.5 | 3.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,750.0 | 733.0 | 3.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,255.8 | 334.5 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,549.2 | 412.5 | 3.76× faster |
| 3D vector addition | existing row, tuple as right operand | 410.2 | 109.2 | 3.76× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 407.4 | 108.4 | 3.76× faster |
| integer divide | 3 elements, int64 | 480.0 | 127.6 | 3.76× faster |
| ix  | 1,024 elements | 1,519.6 | 403.8 | 3.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,622.5 | 430.8 | 3.77× faster |
| broadcast shapes | 3 elements | 811.3 | 215.4 | 3.77× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,934.1 | 513.3 | 3.77× faster |
| radians | 1,024 elements | 1,145.1 | 303.9 | 3.77× faster |
| integer true divide | 3 elements, int64 | 483.6 | 127.5 | 3.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,741.0 | 459.0 | 3.79× faster |
| 3D vector subtraction | existing row, tuple as right operand | 407.4 | 107.4 | 3.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,742.0 | 459.0 | 3.80× faster |
| rollaxis | 1 × 3 | 461.5 | 121.5 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,483.5 | 917.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,741.0 | 458.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,741.5 | 458.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,742.0 | 458.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,742.0 | 458.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,742.0 | 458.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,742.0 | 458.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,795.5 | 734.0 | 3.81× faster |
| zeros like: dtype=bool | 512 elements | 770.0 | 201.7 | 3.82× faster |
| clip | 1,024 elements | 1,490.3 | 389.7 | 3.82× faster |
| repeat | 3 elements | 582.1 | 151.7 | 3.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,842.0 | 734.0 | 3.87× faster |
| 2D vector addition | existing row, tuple as left operand | 423.1 | 109.1 | 3.88× faster |
| broadcast shapes | 1,024 elements | 839.7 | 215.9 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,392.0 | 870.5 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,725.0 | 2,750.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,725.0 | 2,750.0 | 3.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,787.5 | 458.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,575.0 | 916.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,787.5 | 458.0 | 3.90× faster |
| 3D vector addition | existing row, tuple as left operand | 430.8 | 110.3 | 3.91× faster |
| integer operator.matmul | 3 elements, int64 | 426.1 | 108.9 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,254.0 | 825.0 | 3.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,620.5 | 917.0 | 3.95× faster |
| integer operator.true divide | 3 elements, int64 | 512.9 | 129.9 | 3.95× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,416.6 | 1,622.5 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,908.0 | 2,750.0 | 3.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,833.0 | 458.5 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 825.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 825.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 825.0 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 733.3 | 183.3 | 4.00× faster |
| zeros like: dtype=bool | 8 elements | 733.3 | 183.3 | 4.00× faster |
| isposinf | 1,024 elements | 1,406.6 | 351.1 | 4.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,659.1 | 412.5 | 4.02× faster |
| meshgrid | two 3-element vectors | 7,083.1 | 1,760.0 | 4.02× faster |
| Output reuse: amax | 512 × 3, float64 | 7,787.1 | 1,934.2 | 4.03× faster |
| round | 1,024 elements | 776.6 | 192.8 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,092.0 | 2,750.0 | 4.03× faster |
| ix  | 3 elements | 1,563.0 | 387.4 | 4.03× faster |
| zeros like: dtype=int | 8 elements | 742.5 | 183.3 | 4.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,356.7 | 334.6 | 4.05× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,043.0 | 2,227.5 | 4.06× faster |
| expand dims | 3 elements | 1,082.1 | 266.3 | 4.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,236.7 | 550.0 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,575.0 | 870.5 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,391.5 | 825.0 | 4.11× faster |
| zeros like: dtype=int | 512 elements | 870.8 | 210.9 | 4.13× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,190.0 | 770.0 | 4.14× faster |
| linspace: endpoint=False | 512 samples | 2,594.2 | 623.4 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,291.0 | 550.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,291.5 | 550.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,292.0 | 550.0 | 4.17× faster |
| Array method: all | 3 elements | 557.5 | 133.6 | 4.17× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 210.8 | 4.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,365.8 | 325.4 | 4.20× faster |
| interp.unordered | 3 elements | 563.7 | 134.3 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,925.0 | 458.0 | 4.20× faster |
| matmul | 1,024 elements | 856.5 | 203.2 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,483.0 | 825.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,483.0 | 825.0 | 4.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,483.5 | 825.0 | 4.22× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,404.6 | 1,035.8 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,117.0 | 733.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,116.3 | 967.1 | 4.26× faster |
| ptp | 1,024 elements | 1,458.0 | 341.9 | 4.26× faster |
| broadcast to | 3 elements | 1,866.3 | 436.8 | 4.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,529.5 | 825.0 | 4.28× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,530.8 | 357.5 | 4.28× faster |
| interp | 3 elements | 569.3 | 132.9 | 4.28× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,659.2 | 385.0 | 4.31× faster |
| broadcast to | 1,024 elements | 1,545.0 | 356.6 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,575.0 | 825.0 | 4.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,675.8 | 843.4 | 4.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,309.2 | 3,281.7 | 4.36× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,240.4 | 742.5 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,209.0 | 734.0 | 4.37× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,850.0 | 880.0 | 4.38× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,567.5 | 357.5 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,017.0 | 458.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,841.5 | 642.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 305.0 | 68.8 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 24,676.6 | 5,564.2 | 4.43× faster |
| Output reuse: var | 512 × 3, float64 | 15,074.5 | 3,391.6 | 4.44× faster |
| argwhere | 1,024 elements | 3,173.8 | 711.9 | 4.46× faster |
| Output reuse: prod | 512 × 3, float64 | 4,138.7 | 925.9 | 4.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,042.5 | 898.4 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,712.5 | 825.0 | 4.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 24,878.3 | 5,472.4 | 4.55× faster |
| Arguments: var correction | 512 × 3, float64 | 14,153.4 | 3,103.0 | 4.56× faster |
| 3D vector dot product | pre-existing rows | 323.7 | 70.6 | 4.58× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,318.4 | 3,107.5 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,391.0 | 734.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,392.0 | 733.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,255.0 | 485.8 | 4.64× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,112.9 | 449.2 | 4.70× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,409.2 | 925.8 | 4.76× faster |
| dot | 3 elements | 323.1 | 67.5 | 4.79× faster |
| array | 1,024 elements | 17,035.8 | 3,533.2 | 4.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 774.6 | 160.5 | 4.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,575.0 | 733.0 | 4.88× faster |
| operator.matmul | 3 elements | 474.4 | 96.7 | 4.91× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,392.5 | 485.9 | 4.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 907.5 | 183.4 | 4.95× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,745.4 | 554.5 | 4.95× faster |
| dot | 1,024 elements | 722.0 | 145.5 | 4.96× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,737.0 | 348.4 | 4.99× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,622.5 | 325.4 | 4.99× faster |
| expand dims | 1,024 elements | 1,328.7 | 264.9 | 5.02× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,242.1 | 247.5 | 5.02× faster |
| determinant | 32 × 32 | 5,707.7 | 1,135.8 | 5.03× faster |
| 2D vector dot product | pre-existing rows | 337.3 | 66.9 | 5.04× faster |
| Output reuse: logical and | 8 × 3, float64 | 925.9 | 183.3 | 5.05× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,622.5 | 320.9 | 5.06× faster |
| Array method: mean | 1,024 elements | 1,572.1 | 310.8 | 5.06× faster |
| linalg.det | 32 × 32 | 5,761.1 | 1,131.5 | 5.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,300.0 | 642.0 | 5.14× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,154.2 | 412.5 | 5.22× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 957.9 | 183.4 | 5.22× faster |
| inner | 3 elements | 457.9 | 87.5 | 5.23× faster |
| std | 1,024 elements | 5,916.2 | 1,125.2 | 5.26× faster |
| diagflat | 32 elements | 2,481.0 | 470.7 | 5.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,717.5 | 1,650.0 | 5.28× faster |
| ones | 3 elements | 524.0 | 98.7 | 5.31× faster |
| Output reuse: logical or | 8 × 3, float64 | 925.8 | 174.1 | 5.32× faster |
| operator.matmul | 1,024 elements | 905.2 | 167.7 | 5.40× faster |
| 3D vector squared length | pre-existing rows | 346.0 | 64.0 | 5.41× faster |
| around | 3 elements | 717.7 | 132.5 | 5.42× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,484.2 | 458.3 | 5.42× faster |
| inner | 1,024 elements | 889.2 | 163.6 | 5.44× faster |
| squared length | 1,024 elements | 772.2 | 141.7 | 5.45× faster |
| zeros like | 1,024 elements | 833.1 | 152.8 | 5.45× faster |
| amin | 1,024 elements | 942.2 | 171.3 | 5.50× faster |
| amax | 1,024 elements | 939.9 | 170.7 | 5.51× faster |
| outer | 3 elements | 1,002.8 | 179.2 | 5.60× faster |
| searchsorted | 3 elements | 600.4 | 106.8 | 5.62× faster |
| squared length | 3 elements | 372.3 | 66.2 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,842.0 | 504.5 | 5.63× faster |
| random.uniform | 3 elements | 1,040.0 | 183.8 | 5.66× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,083.0 | 898.3 | 5.66× faster |
| argmin | 1,024 elements | 1,001.5 | 176.5 | 5.67× faster |
| hstack | 3 elements | 879.3 | 154.9 | 5.68× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,773.8 | 311.7 | 5.69× faster |
| ones like | 3 elements | 711.3 | 124.7 | 5.70× faster |
| unique: return index | 8 elements | 2,649.2 | 463.0 | 5.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,525.4 | 440.0 | 5.74× faster |
| Output reuse: amax | 8 × 3, float64 | 1,265.0 | 220.0 | 5.75× faster |
| Array method: mean | 3 elements | 1,410.8 | 244.3 | 5.77× faster |
| Output reuse: isposinf | 8 × 3, float64 | 953.3 | 165.0 | 5.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,088.9 | 187.9 | 5.80× faster |
| Output reuse: prod | 8 × 3, float64 | 1,168.7 | 201.6 | 5.80× faster |
| 2D vector squared length | pre-existing rows | 366.1 | 63.1 | 5.80× faster |
| isclose | 1,024 elements | 10,134.2 | 1,722.0 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 971.6 | 165.0 | 5.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,269.6 | 215.4 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,423.3 | 1,595.0 | 5.91× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,658.4 | 449.1 | 5.92× faster |
| Output reuse: amin | 512 × 3, float64 | 8,149.2 | 1,375.0 | 5.93× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,172.9 | 1,210.0 | 5.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,143.7 | 1,540.0 | 5.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,246.3 | 1,219.1 | 5.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,212.5 | 1,549.2 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 458.0 | 6.00× faster |
| diagflat | 3 elements | 2,201.8 | 363.0 | 6.07× faster |
| Output reuse: amin | 8 × 3, float64 | 1,283.3 | 210.8 | 6.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,685.9 | 440.0 | 6.10× faster |
| argmax | 3 elements | 716.8 | 116.9 | 6.13× faster |
| linspace: dtype=int64 | 8 samples | 2,983.7 | 485.9 | 6.14× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,017.5 | 165.0 | 6.17× faster |
| Output reuse: any | 8 × 3, float64 | 1,246.6 | 201.7 | 6.18× faster |
| Output reuse: all | 8 × 3, float64 | 1,191.7 | 192.5 | 6.19× faster |
| argmin | 3 elements | 720.0 | 116.0 | 6.21× faster |
| isneginf | 3 elements | 774.1 | 124.7 | 6.21× faster |
| round | 3 elements | 599.2 | 96.5 | 6.21× faster |
| argsort | 3 elements, non-monotonic | 919.9 | 147.1 | 6.25× faster |
| linspace | 1,024 elements | 3,012.1 | 474.7 | 6.35× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,686.7 | 265.8 | 6.35× faster |
| tile | 1,024 elements | 2,163.8 | 339.6 | 6.37× faster |
| indices | 2 × 2 | 1,697.7 | 264.0 | 6.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,064.6 | 779.1 | 6.50× faster |
| cumsum | 3 elements | 930.4 | 143.0 | 6.51× faster |
| linspace: dtype=float64 | 8 samples | 2,630.8 | 403.4 | 6.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,557.5 | 385.0 | 6.64× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,168.7 | 174.2 | 6.71× faster |
| sum | 1,024 elements | 1,077.5 | 160.6 | 6.71× faster |
| zeros like | 3 elements | 622.1 | 92.1 | 6.75× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,178.0 | 174.2 | 6.76× faster |
| ptp | 3 elements | 1,250.8 | 184.7 | 6.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,233.0 | 917.0 | 6.80× faster |
| linspace: dtype=bool | 8 samples | 2,809.6 | 412.5 | 6.81× faster |
| interp.periodic | 3 elements | 5,662.7 | 824.1 | 6.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,325.0 | 916.0 | 6.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,325.0 | 916.0 | 6.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,325.0 | 916.0 | 6.91× faster |
| Arguments: interp period | 8 elements | 5,701.6 | 815.9 | 6.99× faster |
| any | 3 elements | 1,132.1 | 160.9 | 7.04× faster |
| linspace: retstep=True | 8 samples | 2,410.8 | 339.1 | 7.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,640.9 | 229.2 | 7.16× faster |
| linspace: endpoint=False | 8 samples | 2,236.6 | 311.7 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 917.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,645.5 | 916.5 | 7.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.8 | 165.0 | 7.28× faster |
| nansum | 1,024 elements, finite/NaN | 4,053.5 | 554.6 | 7.31× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,343.0 | 183.3 | 7.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,737.5 | 917.0 | 7.35× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,622.5 | 220.0 | 7.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,783.0 | 917.0 | 7.40× faster |
| allclose | 1,024 elements | 11,325.4 | 1,513.9 | 7.48× faster |
| fabs | 1,024 elements | 1,974.0 | 260.8 | 7.57× faster |
| prod | 3 elements | 886.4 | 116.9 | 7.58× faster |
| isposinf | 3 elements | 956.1 | 126.0 | 7.59× faster |
| cumprod | 3 elements | 919.9 | 117.2 | 7.85× faster |
| any | 1,024 elements | 1,268.7 | 157.7 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,958.0 | 733.5 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,958.0 | 733.0 | 8.13× faster |
| interp.unordered | 1,024 elements | 42,696.5 | 5,235.5 | 8.16× faster |
| 2D vector squared distance | pre-existing rows | 553.8 | 67.6 | 8.19× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,659.2 | 201.7 | 8.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,050.0 | 734.0 | 8.24× faster |
| clip | 3 elements | 1,205.7 | 146.2 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,050.0 | 733.0 | 8.25× faster |
| sum | 3 elements | 879.5 | 106.3 | 8.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,141.5 | 733.0 | 8.38× faster |
| mean | 1,024 elements | 1,726.1 | 205.8 | 8.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,542.1 | 3,162.5 | 8.39× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,546.6 | 3,162.5 | 8.39× faster |
| squared distance | 3 elements | 555.8 | 66.1 | 8.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,427.5 | 3,135.0 | 8.43× faster |
| amax | 3 elements | 839.8 | 99.6 | 8.43× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,778.4 | 210.9 | 8.43× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,482.5 | 3,135.0 | 8.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,457.9 | 3,345.8 | 8.51× faster |
| amin | 3 elements | 832.6 | 97.8 | 8.51× faster |
| roll | 1,024 elements | 4,188.7 | 491.8 | 8.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,325.0 | 734.0 | 8.62× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,797.0 | 3,341.3 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,325.0 | 733.0 | 8.63× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,750.9 | 201.7 | 8.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,417.0 | 733.5 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,417.0 | 733.0 | 8.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,610.0 | 3,153.4 | 8.76× faster |
| 3D vector squared distance | pre-existing rows | 587.2 | 66.3 | 8.86× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,935.4 | 3,153.3 | 8.86× faster |
| cross | 1,024 × 3 | 14,919.2 | 1,673.3 | 8.92× faster |
| 2D vector length (norm) | pre-existing rows | 682.5 | 75.6 | 9.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,867.0 | 642.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,528.4 | 490.4 | 9.23× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,959.0 | 642.0 | 9.28× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,145.0 | 229.2 | 9.36× faster |
| 3D vector length (norm) | pre-existing rows | 678.6 | 72.4 | 9.37× faster |
| linalg.norm | 3 elements | 681.1 | 72.5 | 9.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,154.1 | 229.1 | 9.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,050.0 | 641.5 | 9.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,704.6 | 806.6 | 9.55× faster |
| nansum | 3 elements, finite/NaN | 2,187.2 | 224.6 | 9.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,521.7 | 155.8 | 9.77× faster |
| all | 3 elements | 1,044.4 | 105.4 | 9.91× faster |
| 2D vector distance | pre-existing rows | 958.1 | 94.9 | 10.10× faster |
| distance | 3 elements | 958.7 | 94.5 | 10.14× faster |
| Output reuse: all | 512 × 3, float64 | 4,652.1 | 458.4 | 10.15× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,979.2 | 293.4 | 10.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,591.5 | 550.0 | 10.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,554.0 | 642.0 | 10.21× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,600.0 | 641.5 | 10.29× faster |
| Output reuse: mean | 8 × 3, float64 | 2,186.3 | 210.9 | 10.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,319.7 | 1,839.3 | 10.50× faster |
| mean | 3 elements | 1,539.1 | 145.3 | 10.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,867.0 | 550.0 | 10.67× faster |
| 3D vector distance | pre-existing rows | 1,003.7 | 93.8 | 10.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,004.5 | 550.0 | 10.92× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,842.5 | 165.0 | 11.17× faster |
| normalize | 3 elements | 1,053.6 | 93.5 | 11.27× faster |
| random.randint | 3 elements | 2,514.0 | 222.7 | 11.29× faster |
| unique: return counts | 8 elements | 4,895.0 | 430.9 | 11.36× faster |
| 2D vector normalization | pre-existing rows | 1,076.7 | 93.5 | 11.52× faster |
| 3D vector normalization | pre-existing rows | 1,086.2 | 94.0 | 11.56× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,876.1 | 1,696.3 | 11.72× faster |
| Output reuse: var | 8 × 3, float64 | 4,835.4 | 412.5 | 11.72× faster |
| Output reuse: std | 8 × 3, float64 | 5,105.8 | 435.5 | 11.72× faster |
| tile | 3 elements | 1,843.4 | 154.9 | 11.90× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,539.2 | 210.8 | 12.05× faster |
| Arguments: unique equal nan | 8 elements | 4,904.1 | 403.4 | 12.16× faster |
| linspace | 3 elements | 2,218.5 | 181.1 | 12.25× faster |
| roll | 3 elements | 3,878.9 | 309.8 | 12.52× faster |
| linalg.det | 3 × 3 | 1,355.9 | 107.3 | 12.64× faster |
| determinant | 3 × 3 | 1,366.0 | 107.2 | 12.74× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,051.7 | 1,952.5 | 13.34× faster |
| Arguments: unique options | 8 elements | 8,635.0 | 646.3 | 13.36× faster |
| argwhere | 3 elements | 1,469.3 | 109.8 | 13.38× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,465.4 | 632.5 | 13.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,908.7 | 2,007.5 | 13.40× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,150.0 | 531.6 | 13.45× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,949.1 | 2,057.9 | 13.58× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,500.8 | 1,879.2 | 14.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,316.7 | 357.5 | 14.87× faster |
| nanmax | 3 elements, finite/NaN | 1,656.9 | 110.0 | 15.06× faster |
| Array protocol: contains | 3 int64 elements | 930.3 | 61.0 | 15.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,683.3 | 357.5 | 15.90× faster |
| nanmin | 3 elements, finite/NaN | 1,701.8 | 106.8 | 15.93× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,238.8 | 320.9 | 16.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,243.3 | 320.8 | 16.34× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,736.2 | 1,485.0 | 16.66× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,005.0 | 298.0 | 16.80× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,585.0 | 1,439.2 | 17.08× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,075.4 | 1,457.5 | 17.20× faster |
| Arguments: std correction | 8 × 3, float64 | 5,541.2 | 320.8 | 17.27× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,919.6 | 1,420.9 | 17.54× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,707.0 | 779.2 | 20.16× faster |
| unique | 3 elements | 4,400.0 | 204.4 | 21.53× faster |
| std | 3 elements | 5,004.5 | 230.5 | 21.71× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 136,555.7 | 5,298.3 | 25.77× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,737.4 | 7,475.4 | 25.92× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,712.9 | 715.0 | 27.57× faster |
| isclose | 3 elements | 7,841.6 | 275.0 | 28.51× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,061.2 | 682.9 | 29.38× faster |
| unique: axis=0, return index | 8 × 2 | 14,978.4 | 504.2 | 29.71× faster |
| unique: axis=0, return counts | 512 × 2 | 124,309.1 | 3,996.7 | 31.10× faster |
| unique: axis=0, return counts | 8 × 2 | 16,701.6 | 508.8 | 32.83× faster |
| unique: axis=0, return index | 512 × 2 | 129,781.6 | 3,639.2 | 35.66× faster |
| allclose | 3 elements | 9,222.1 | 151.3 | 60.95× faster |
| cross | 3 elements | 10,062.2 | 95.6 | 105.25× faster |
| 3D vector cross product | pre-existing rows | 10,002.2 | 95.0 | 105.29× faster |
| Array protocol: repr | 3 int64 elements | 11,806.7 | 96.1 | 122.86× faster |
| coplanar | 4 points | 12,384.2 | 45.8 | 270.40× faster |
| coplanar | 1,024 points | 676,857.1 | 893.8 | 757.28× faster |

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
