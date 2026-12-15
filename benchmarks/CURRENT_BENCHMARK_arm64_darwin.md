# nvarray full benchmark (arm64, darwin)

**2026-12-15 16:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1921/1997**
Median nvarray vs NumPy: **2.76× faster** · Average nvarray vs NumPy: **4.40× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,208.0 | 19,792.0 | 2.41× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,417.0 | 20,000.0 | 2.38× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 9,095.9 | 2.29× slower |
| exp **NumPy wins** | 1,024 elements | 2,755.4 | 6,102.9 | 2.21× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,584.0 | 5,229.5 | 2.02× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,427.5 | 14,931.0 | 1.77× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 834.0 | 1.67× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,774.0 | 5,870.8 | 1.56× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,396.0 | 11,250.0 | 1.52× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,479.5 | 5,250.0 | 1.51× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,500.0 | 5,250.0 | 1.50× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,666.0 | 11,292.0 | 1.47× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,542.0 | 11,020.5 | 1.46× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,750.0 | 11,000.0 | 1.42× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 302.1 | 412.5 | 1.37× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,766.7 | 5,108.3 | 1.36× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, contiguous | 11,333.0 | 15,333.5 | 1.35× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, reversed | 11,542.0 | 15,520.5 | 1.34× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,770.8 | 4,987.5 | 1.32× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,708.3 | 6,058.4 | 1.29× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,375.0 | 11,917.0 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,584.0 | 12,104.5 | 1.26× slower |
| log **NumPy wins** | 1,024 elements | 3,248.5 | 4,072.3 | 1.25× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,125.0 | 11,292.0 | 1.24× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,416.5 | 11,395.5 | 1.21× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,375.0 | 11,270.5 | 1.20× slower |
| sin **NumPy wins** | 1,024 elements | 2,772.6 | 3,325.5 | 1.20× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,750.0 | 5,687.5 | 1.20× slower |
| cos **NumPy wins** | 1,024 elements | 2,851.2 | 3,407.2 | 1.20× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,625.0 | 11,417.0 | 1.19× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,125.0 | 11,875.0 | 1.17× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,195.9 | 6,060.4 | 1.17× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 583.0 | 1.17× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 583.0 | 1.17× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,106.0 | 5,900.8 | 1.16× slower |
| log2 **NumPy wins** | 1,024 elements | 3,303.7 | 3,813.1 | 1.15× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,334.0 | 11,917.0 | 1.15× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,333.0 | 11,875.0 | 1.15× slower |
| log10 **NumPy wins** | 1,024 elements | 3,574.8 | 4,071.3 | 1.14× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,525.0 | 5,112.5 | 1.13× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 520.5 | 583.0 | 1.12× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 750.0 | 833.0 | 1.11× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 312.5 | 345.9 | 1.11× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 410.4 | 454.1 | 1.11× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,700.0 | 5,200.0 | 1.11× slower |
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 500.0 | 1.09× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 459.0 | 500.0 | 1.09× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 542.0 | 1.08× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,234.6 | 3,494.6 | 1.08× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 320.8 | 345.9 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.0 | 1.08× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,625.0 | 2,770.5 | 1.06× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,083.0 | 23,250.0 | 1.05× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,625.0 | 2,750.0 | 1.05× slower |
| sinh **NumPy wins** | 1,024 elements | 3,496.9 | 3,659.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,100.0 | 8,472.9 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 917.0 | 958.0 | 1.04× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 312.5 | 325.0 | 1.04× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 316.6 | 329.2 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,333.0 | 23,208.5 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,291.0 | 12,771.0 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,833.0 | 12,292.0 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,668.8 | 11,062.5 | 1.04× slower |
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 320.9 | 329.1 | 1.03× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,104.5 | 12,375.0 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,269.8 | 7,404.4 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 58.3 | 59.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.5 | 59.2 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,674.3 | 7,751.9 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,676.0 | 7,752.6 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,708.5 | 12,792.0 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,770.8 | 1,779.2 | 1.00× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 583.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 583.0 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,960.4 | 1.01× faster |
| Output reuse: arctan | 8 × 3, float64 | 339.5 | 337.5 | 1.01× faster |
| ascontiguousarray | 3 elements | 59.2 | 58.8 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.3 | 5,439.6 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 341.7 | 1.01× faster |
| ascontiguousarray | 1,024 elements | 59.6 | 58.8 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.8 | 11,870.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 217.5 | 212.1 | 1.03× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 3,187.5 | 1.03× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 604.5 | 1.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,667.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,625.0 | 8,312.5 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 9,229.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,837.5 | 5,612.5 | 1.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,470.9 | 3,325.0 | 1.04× faster |
| tan | 1,024 elements | 3,561.7 | 3,407.9 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 12,750.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 8,250.0 | 1.06× faster |
| arctan | 1,024 elements | 3,984.8 | 3,774.4 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 209.1 | 197.4 | 1.06× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 5,866.7 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 12,750.0 | 1.06× faster |
| arccos | 1,024 elements | 4,173.8 | 3,913.9 | 1.07× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 325.0 | 1.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 966.7 | 895.8 | 1.08× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 895.8 | 1.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 2,208.5 | 1.09× faster |
| Array method: tolist | 3 elements | 110.6 | 101.1 | 1.09× faster |
| divmod | 1,024 elements | 5,225.5 | 4,762.4 | 1.10× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 941.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 279.1 | 1.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,583.0 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,845.9 | 7,095.9 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,076.7 | 10,864.6 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,479.0 | 1.12× faster |
| Output reuse: cos | 8 × 3, float64 | 310.4 | 277.1 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,784.6 | 47,049.2 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 2,209.0 | 1.12× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 5,845.8 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 2,083.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,273.3 | 51,898.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,503.1 | 59,016.9 | 1.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,145.5 | 1,875.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 11,541.5 | 1.15× faster |
| Output reuse: tan | 8 × 3, float64 | 320.8 | 279.2 | 1.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,479.5 | 8,250.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,145.5 | 7,916.5 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 2,125.0 | 1.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 291.7 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 7,875.0 | 1.16× faster |
| hypot | 1,024 elements | 2,276.1 | 1,959.3 | 1.16× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,437.5 | 11,542.0 | 1.16× faster |
| log1p | 1,024 elements | 4,584.8 | 3,932.5 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,817.7 | 38,433.7 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 1,295.9 | 1.17× faster |
| Array method: transpose | 1,024 elements | 154.2 | 131.0 | 1.18× faster |
| Array method: transpose | 3 elements | 153.3 | 130.2 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,285.4 | 5,316.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,246.9 | 1,054.3 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 2,854.2 | 1.18× faster |
| floor divide | 1,024 elements | 5,156.7 | 4,353.0 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,679.2 | 7,320.9 | 1.19× faster |
| arctan2 | 1,024 elements | 6,874.6 | 5,765.3 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.0 | 1,916.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,270.5 | 1,895.5 | 1.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,743.8 | 7,208.4 | 1.21× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,743.8 | 5,547.9 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,129.1 | 5,037.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 958.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 341.6 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| vecdot | 1,024 elements | 620.6 | 507.7 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,755.8 | 1,418.8 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Output reuse: square | 512 × 3, float64 | 433.4 | 350.0 | 1.24× faster |
| random.seed | seed value | 1,515.4 | 1,223.3 | 1.24× faster |
| Array method: ravel | 1,024 elements | 98.1 | 79.1 | 1.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,208.5 | 8,229.5 | 1.24× faster |
| Array method: ravel | 3 elements | 98.1 | 79.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 764.5 | 612.5 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.5 | 7,895.5 | 1.26× faster |
| fromiter | 1,024 elements | 11,805.4 | 9,312.1 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,358.4 | 1,068.8 | 1.27× faster |
| arcsin | 1,024 elements | 4,508.1 | 3,544.8 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 4,783.3 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,752.0 | 5,270.8 | 1.28× faster |
| mod | 1,024 elements | 5,191.7 | 4,050.7 | 1.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 583.0 | 1.29× faster |
| remainder | 1,024 elements | 5,224.7 | 4,032.1 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.7 | 101.5 | 1.30× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.2 | 131.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 142.9 | 108.4 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 275.0 | 208.3 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 254.1 | 191.6 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,145.5 | 1.33× faster |
| concatenate | 3 elements | 381.7 | 287.1 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 500.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 500.0 | 1.33× faster |
| squeeze | 1 × 3 | 193.5 | 144.8 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.8 | 295.8 | 1.34× faster |
| zeros | 1,024 elements | 239.1 | 178.0 | 1.34× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 808.4 | 600.0 | 1.35× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,667.0 | 7,916.5 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,647.9 | 11,583.3 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,706.2 | 11,564.6 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,177.1 | 862.5 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 825.0 | 602.1 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,922.9 | 11,620.8 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 1,792.0 | 1.37× faster |
| concatenate | 1,024 elements | 678.3 | 494.4 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,480.3 | 1,076.9 | 1.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 3,125.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,709.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,125.0 | 1.39× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 312.5 | 1.40× faster |
| right shift | 1,024 elements | 487.9 | 347.8 | 1.40× faster |
| float64 | scalar 1,024 | 86.5 | 61.5 | 1.41× faster |
| float64 | scalar 3 | 86.7 | 61.5 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 793.7 | 562.5 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| left shift | 1,024 elements | 462.1 | 327.3 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 505.5 | 356.7 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 500.0 | 1.42× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 308.4 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 2,083.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,333.5 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 507.9 | 357.4 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 3,333.0 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 439.5 | 308.3 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.0 | 2,041.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,042.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 583.0 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,292.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 2,125.0 | 1.43× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,250.0 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,979.0 | 6,250.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 179.2 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,292.0 | 1.44× faster |
| true divide | 1,024 elements | 479.0 | 331.4 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 808.3 | 554.2 | 1.46× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 854.5 | 584.0 | 1.46× faster |
| divide | 1,024 elements | 485.1 | 331.5 | 1.46× faster |
| operator.right shift | 1,024 elements | 504.8 | 343.7 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.9 | 558.3 | 1.47× faster |
| operator.left shift | 1,024 elements | 478.7 | 323.8 | 1.48× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 562.5 | 1.48× faster |
| atleast 1d | 3 elements | 159.2 | 106.9 | 1.49× faster |
| frombuffer.writable | 3 elements | 142.7 | 95.8 | 1.49× faster |
| Output reuse: abs | 512 × 3, float64 | 441.6 | 295.8 | 1.49× faster |
| nvarray | 1,024 elements | 240.8 | 161.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,062.4 | 1,377.6 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 583.0 | 1.50× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 293.7 | 1.50× faster |
| atleast 1d | 1,024 elements | 159.8 | 106.2 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,743.8 | 2,487.5 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.0 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 142.7 | 94.4 | 1.51× faster |
| logical xor | 1,024 elements | 974.0 | 643.3 | 1.51× faster |
| Array method: reshape | 3 elements | 142.9 | 94.3 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,595.9 | 1,052.6 | 1.52× faster |
| integer floor divide | 1,024 elements, int64 | 1,603.9 | 1,057.6 | 1.52× faster |
| sqrt | 1,024 elements | 595.4 | 392.0 | 1.52× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 520.5 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 520.5 | 1.52× faster |
| sqrt out | 512 elements | 425.0 | 279.2 | 1.52× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 279.2 | 1.52× faster |
| flip | 3 elements | 269.6 | 176.7 | 1.53× faster |
| flip | 1,024 elements | 269.6 | 176.7 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 331.2 | 216.6 | 1.53× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 283.3 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.8 | 241.6 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| repeat | 1,024 elements | 1,261.0 | 820.4 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.5 | 2,250.0 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,334.0 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,312.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,417.0 | 2,209.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,750.0 | 1.55× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,292.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,709.0 | 1,750.0 | 1.55× faster |
| maximum | 1,024 elements | 498.1 | 321.2 | 1.55× faster |
| iterable | 3 elements | 92.9 | 59.6 | 1.56× faster |
| prod | 1,024 elements | 2,160.6 | 1,383.1 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,333.0 | 1.56× faster |
| iterable | 1,024 elements | 92.7 | 59.2 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 212.5 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,270.5 | 2,083.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 175.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,145.5 | 2,000.0 | 1.57× faster |
| minimum | 1,024 elements | 498.4 | 316.1 | 1.58× faster |
| sign | 1,024 elements | 980.7 | 621.8 | 1.58× faster |
| integer divmod | 1,024 elements, int64 | 2,233.9 | 1,416.1 | 1.58× faster |
| operator.divmod | 1,024 elements | 2,252.8 | 1,426.8 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 279.2 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,209.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.0 | 1,750.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,062.5 | 1,292.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 417.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 417.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 417.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 416.0 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.1 | 158.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 541.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 558.4 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,104.5 | 1,917.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 500.0 | 1.62× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 270.5 | 166.0 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 579.1 | 354.2 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| isinf | 1,024 elements | 381.5 | 232.7 | 1.64× faster |
| var | 1,024 elements | 5,178.8 | 3,152.9 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 3,333.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 1,865.4 | 1,132.4 | 1.65× faster |
| subtract | 1,024 elements | 450.9 | 273.5 | 1.65× faster |
| empty | 1,024 elements | 146.4 | 88.8 | 1.65× faster |
| isnan | 1,024 elements | 381.0 | 231.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,792.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 1,791.5 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 6,354.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 675.0 | 408.4 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 6,333.0 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,104.1 | 1,268.7 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| multiply | 1,024 elements | 456.2 | 273.4 | 1.67× faster |
| add | 1,024 elements | 456.9 | 273.2 | 1.67× faster |
| pow | 3 elements | 271.5 | 162.2 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 383.3 | 1.67× faster |
| power | 3 elements | 271.6 | 162.2 | 1.67× faster |
| array | 3 elements | 223.9 | 133.7 | 1.67× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.3 | 1,287.5 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 520.5 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 520.5 | 1.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 645.8 | 383.3 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 1,792.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 341.6 | 202.4 | 1.69× faster |
| nvarray | 3 elements | 126.9 | 74.9 | 1.69× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 150.0 | 1.69× faster |
| square | 3 elements | 236.9 | 139.6 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| ndim | 3 elements | 120.6 | 71.0 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 647.9 | 381.2 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.5 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 416.5 | 1.70× faster |
| square | 1,024 elements | 407.9 | 239.6 | 1.70× faster |
| var | 3 elements | 4,422.7 | 2,594.6 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 1,792.0 | 1.71× faster |
| ndim | 1,024 elements | 120.4 | 70.4 | 1.71× faster |
| frombuffer | 1,024 elements | 160.8 | 94.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,375.0 | 5,479.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 2,625.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| empty | 3 elements | 119.5 | 69.7 | 1.71× faster |
| zeros | 3 elements | 126.8 | 73.8 | 1.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 375.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,520.5 | 2,625.0 | 1.72× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.8 | 1,072.8 | 1.72× faster |
| frombuffer | 3 elements | 160.2 | 92.9 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,458.5 | 5,479.5 | 1.73× faster |
| sin out | 8 elements | 266.6 | 154.2 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,584.0 | 5,542.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,541.0 | 2,625.0 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 735.5 | 425.0 | 1.73× faster |
| Array method: copy | 1,024 elements | 339.6 | 195.2 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,791.5 | 5,625.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 167.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.0 | 2,625.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,625.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 166.5 | 1.75× faster |
| integer remainder | 1,024 elements, int64 | 1,801.6 | 1,026.2 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.5 | 166.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 292.0 | 166.0 | 1.76× faster |
| around.decimals | 1,024 elements | 1,959.4 | 1,112.7 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 245.8 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,562.5 | 2,583.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,417.0 | 2,500.0 | 1.77× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 145.9 | 1.77× faster |
| fromiter | 3 elements | 348.3 | 196.7 | 1.77× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 145.8 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,014.6 | 5,650.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 2,583.0 | 1.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| trunc | 1,024 elements | 407.3 | 228.7 | 1.78× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,291.7 | 725.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,104.1 | 1,741.4 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| array split | 1,024 elements | 3,481.0 | 1,949.6 | 1.79× faster |
| integer mod | 1,024 elements, int64 | 1,836.3 | 1,027.5 | 1.79× faster |
| interp | 1,024 elements | 4,864.8 | 2,721.3 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 245.9 | 137.5 | 1.79× faster |
| round.decimals | 1,024 elements | 1,989.6 | 1,108.3 | 1.80× faster |
| diagonal | 1 × 3 | 411.0 | 228.7 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 145.9 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| trunc | 3 elements | 239.8 | 132.9 | 1.80× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 362.5 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.6 | 300.0 | 1.81× faster |
| isfinite | 1,024 elements | 367.7 | 203.5 | 1.81× faster |
| sqrt out | 8 elements | 241.6 | 133.4 | 1.81× faster |
| linalg.norm | 1,024 elements | 818.4 | 451.8 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 137.5 | 1.82× faster |
| logical not | 1,024 elements | 637.4 | 349.9 | 1.82× faster |
| diagonal | 32 × 32 | 415.2 | 227.9 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 287.5 | 1.83× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 31,600.0 | 17,300.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,208.0 | 1.83× faster |
| Array method: copy | 3 elements | 169.2 | 92.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| arange | 1,024 elements | 426.8 | 232.5 | 1.84× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.3 | 358.3 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 183.4 | 1.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.1 | 137.5 | 1.85× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| Output reuse: isfinite | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| Array method: flatten | 3 elements | 175.3 | 94.8 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 5,458.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,916.5 | 5,333.5 | 1.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,233.3 | 16,775.0 | 1.86× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 818.7 | 439.5 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,333.0 | 5,541.5 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 185.5 | 1.86× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| fmax | 1,024 elements | 509.8 | 272.3 | 1.87× faster |
| fmin | 1,024 elements | 509.2 | 271.7 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,187.5 | 1,166.0 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,547.9 | 825.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 5,583.5 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| Arguments: take clip | 8 × 3, float64 | 745.8 | 395.9 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 316.7 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| mod | 3 elements | 267.6 | 141.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 417.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 416.5 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 164.5 | 1.90× faster |
| remainder | 3 elements | 268.1 | 141.0 | 1.90× faster |
| Output reuse: floor | 8 × 3, float64 | 254.1 | 133.4 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,167.0 | 1.91× faster |
| split | 1,024 elements | 3,842.5 | 2,007.1 | 1.91× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 245.8 | 1.92× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,479.5 | 2,334.0 | 1.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 472.9 | 245.8 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,167.0 | 1.93× faster |
| ceil | 1,024 elements | 407.0 | 211.0 | 1.93× faster |
| interp.periodic | 1,024 elements | 21,722.3 | 11,226.2 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 533.4 | 275.0 | 1.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 477.0 | 245.9 | 1.94× faster |
| integer add | 1,024 elements, int64 | 449.5 | 231.2 | 1.94× faster |
| atleast 2d | 1,024 elements | 305.6 | 157.1 | 1.95× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 375.0 | 1.95× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| fmin.different | 1,024 elements | 483.5 | 248.5 | 1.95× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 308.3 | 1.95× faster |
| rint | 1,024 elements | 402.1 | 206.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,666.5 | 1.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.8 | 520.9 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| Arguments: empty like shape | 512 × 3, float64 | 306.3 | 156.3 | 1.96× faster |
| bitwise xor | 1,024 elements | 450.1 | 229.6 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,187.5 | 1,625.0 | 1.96× faster |
| atleast 2d | 3 elements | 306.0 | 155.8 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,679.2 | 17,139.6 | 1.96× faster |
| floor | 1,024 elements | 414.5 | 210.9 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 848.9 | 431.5 | 1.97× faster |
| normalize | 1,024 elements | 1,464.7 | 744.0 | 1.97× faster |
| bitwise or | 1,024 elements | 449.2 | 228.1 | 1.97× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.8 | 137.5 | 1.97× faster |
| integer subtract | 1,024 elements, int64 | 448.6 | 227.5 | 1.97× faster |
| bitwise invert | 1,024 elements | 396.5 | 200.9 | 1.97× faster |
| bitwise and | 1,024 elements | 450.2 | 228.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.9 | 162.5 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 1,792.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 1,750.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| subtract | 3 elements | 255.8 | 129.1 | 1.98× faster |
| array split | 3 elements | 3,022.9 | 1,525.6 | 1.98× faster |
| size | 3 elements | 146.9 | 74.0 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,562.5 | 1,792.0 | 1.99× faster |
| size | 1,024 elements | 146.7 | 73.7 | 1.99× faster |
| empty like | 3 elements | 178.7 | 89.6 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,104.5 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,916.5 | 1,958.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 458.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| add | 3 elements | 258.4 | 129.0 | 2.00× faster |
| multiply | 3 elements | 258.2 | 128.8 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| bitwise not | 1,024 elements | 398.4 | 198.5 | 2.01× faster |
| arcsinh | 3 elements | 252.7 | 125.8 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,854.5 | 1,917.0 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,433.4 | 2,204.2 | 2.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,195.8 | 1,091.7 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,437.5 | 1,709.0 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.8 | 283.3 | 2.01× faster |
| copysign | 3 elements | 260.2 | 129.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 2,291.5 | 2.02× faster |
| bincount | 3 elements | 237.7 | 117.7 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 1,937.5 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 572.9 | 283.3 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,500.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 1,459.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 1,458.0 | 2.03× faster |
| fabs | 3 elements | 236.5 | 116.5 | 2.03× faster |
| nanmax | 1,024 elements, finite/NaN | 1,612.3 | 794.0 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| arange | 3 elements | 257.6 | 126.4 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,146.0 | 5,458.0 | 2.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.3 | 370.8 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,167.0 | 5,458.0 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 403.5 | 197.2 | 2.05× faster |
| integer less | 1,024 elements, int64 | 432.4 | 211.3 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 723.6 | 353.5 | 2.05× faster |
| signbit | 1,024 elements | 352.1 | 171.9 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,437.5 | 5,583.0 | 2.05× faster |
| integer equal | 1,024 elements, int64 | 432.7 | 211.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 833.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 2,848.7 | 1,388.5 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,619.2 | 788.8 | 2.05× faster |
| copy | 1,024 elements | 443.7 | 216.0 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,459.0 | 2.06× faster |
| invert | 1,024 elements | 404.1 | 196.5 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 404.3 | 196.5 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 432.4 | 209.9 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,000.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,437.5 | 1,666.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,354.5 | 5,500.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,791.5 | 5,709.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,875.0 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 463.9 | 224.3 | 2.07× faster |
| abs | 1,024 elements | 408.5 | 197.5 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,895.5 | 5,750.0 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 436.8 | 211.1 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.3 | 223.9 | 2.07× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.1 | 223.3 | 2.07× faster |
| fmax | 3 elements | 271.3 | 131.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| integer operator.add | 1,024 elements, int64 | 466.6 | 225.2 | 2.07× faster |
| integer greater equal | 1,024 elements, int64 | 436.4 | 210.6 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 5,666.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,666.5 | 2,250.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,667.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,604.5 | 5,583.0 | 2.08× faster |
| integer absolute | 1,024 elements, int64 | 408.6 | 196.4 | 2.08× faster |
| Arguments: index range | 512 × 3, float64 | 16,833.3 | 8,066.7 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,438.0 | 4,042.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| operator.xor | 1,024 elements | 468.2 | 224.1 | 2.09× faster |
| integer not equal | 1,024 elements, int64 | 441.5 | 211.3 | 2.09× faster |
| fmin | 3 elements | 272.5 | 130.4 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 458.0 | 2.09× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,645.5 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 226.5 | 107.7 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 437.5 | 208.0 | 2.10× faster |
| logical xor | 3 elements | 255.9 | 121.5 | 2.11× faster |
| arcsin | 3 elements | 241.2 | 114.4 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| absolute | 1,024 elements | 410.5 | 194.4 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| rad2deg | 3 elements | 230.0 | 108.8 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,584.0 | 2,166.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,750.0 | 2.12× faster |
| degrees | 3 elements | 230.0 | 108.5 | 2.12× faster |
| integer abs | 1,024 elements, int64 | 419.3 | 197.8 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,195.9 | 1,975.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,646.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| floor divide | 3 elements | 266.2 | 125.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,375.0 | 1,584.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| radians | 3 elements | 230.1 | 107.9 | 2.13× faster |
| split | 3 elements | 3,394.2 | 1,590.6 | 2.13× faster |
| deg2rad | 3 elements | 230.0 | 107.7 | 2.14× faster |
| logical or | 3 elements | 260.1 | 121.7 | 2.14× faster |
| negative | 1,024 elements | 413.8 | 193.6 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 447.8 | 209.0 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,438.0 | 1,604.5 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 746.4 | 348.2 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.9 | 208.9 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,417.0 | 5,312.5 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.4 | 166.7 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,208.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,458.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,396.0 | 5,292.0 | 2.15× faster |
| 3D vector subtraction | pre-existing rows | 270.3 | 125.5 | 2.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 216.6 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.2 | 350.0 | 2.15× faster |
| Array method: astype | 3 elements | 214.0 | 99.3 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,604.5 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 450.3 | 208.7 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,583.0 | 5,354.5 | 2.16× faster |
| Output reuse: right shift | 8 × 3, int64 | 468.8 | 216.6 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.5 | 1,000.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 5,416.0 | 2.17× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 606.3 | 279.2 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,896.0 | 1,333.5 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,417.0 | 5,250.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.7 | 208.6 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 454.0 | 208.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.8 | 209.4 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,818.8 | 833.3 | 2.18× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,993.7 | 5,952.1 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,583.0 | 2.18× faster |
| 2D vector subtraction | pre-existing rows | 268.3 | 122.7 | 2.19× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.8 | 125.2 | 2.19× faster |
| Output reuse: vecdot | 8 × 3, float64 | 583.3 | 266.7 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,584.0 | 5,292.0 | 2.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.5 | 333.0 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 412.1 | 188.1 | 2.19× faster |
| 3D vector addition | pre-existing rows | 273.4 | 124.7 | 2.19× faster |
| sinh | 3 elements | 239.8 | 109.2 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,437.5 | 5,208.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,333.0 | 2.20× faster |
| log1p | 3 elements | 244.2 | 110.8 | 2.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,208.5 | 2.21× faster |
| 2D vector addition | pre-existing rows | 272.3 | 123.2 | 2.21× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.6 | 122.7 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,041.0 | 4,083.0 | 2.21× faster |
| rint | 3 elements | 235.2 | 106.2 | 2.21× faster |
| arctan | 3 elements | 241.0 | 108.7 | 2.22× faster |
| integer operator.absolute | 1,024 elements, int64 | 425.0 | 191.6 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 417.1 | 187.7 | 2.22× faster |
| integer operator.invert | 1,024 elements, int64 | 418.3 | 188.2 | 2.22× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 187.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,041.0 | 4,062.5 | 2.23× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 917.0 | 2.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,125.0 | 5,889.5 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,229.5 | 1,000.0 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 202.1 | 90.6 | 2.23× faster |
| exp | 3 elements | 239.6 | 107.3 | 2.23× faster |
| Array method: min | 1,024 elements | 471.2 | 210.9 | 2.23× faster |
| Array method: max | 1,024 elements | 469.6 | 209.9 | 2.24× faster |
| fmin.different | 3 elements | 244.8 | 109.4 | 2.24× faster |
| log10 | 3 elements | 242.1 | 108.1 | 2.24× faster |
| expm1 | 3 elements | 239.6 | 106.9 | 2.24× faster |
| logical and | 1,024 elements | 1,062.9 | 474.0 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| unique | 1,024 elements | 13,679.2 | 6,089.1 | 2.25× faster |
| log | 3 elements | 241.2 | 107.3 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,625.0 | 3,833.5 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 750.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 195.8 | 2.26× faster |
| empty like | 1,024 elements | 204.4 | 90.6 | 2.26× faster |
| log2 | 3 elements | 242.1 | 107.1 | 2.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,089.6 | 920.8 | 2.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 441.7 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 458.0 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 13,016.7 | 5,714.6 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 750.0 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 290.0 | 127.1 | 2.28× faster |
| divide | 3 elements | 249.7 | 109.3 | 2.28× faster |
| true divide | 3 elements | 250.2 | 109.3 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,270.8 | 8,854.2 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,291.5 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,000.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| in-place power | 1,024 elements | 667.0 | 291.0 | 2.29× faster |
| Arguments: std correction | 512 × 3, float64 | 13,493.7 | 5,860.4 | 2.30× faster |
| shape | 3 elements | 136.9 | 59.4 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 1,292.0 | 2.31× faster |
| shape | 1,024 elements | 136.3 | 59.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 333.5 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 625.0 | 270.5 | 2.31× faster |
| Output reuse: std | 512 × 3, float64 | 13,477.1 | 5,814.6 | 2.32× faster |
| Array method: all | 1,024 elements | 1,075.8 | 464.1 | 2.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,042.0 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 168.8 | 2.32× faster |
| vstack | 1,024 elements | 1,478.1 | 636.5 | 2.32× faster |
| squared distance | 1,024 elements | 982.7 | 422.5 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,791.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,582.8 | 678.7 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,084.0 | 1,750.0 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,586.5 | 679.2 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,022.9 | 5,575.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,208.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,083.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 959.0 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 979.5 | 417.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,187.5 | 2.35× faster |
| arctan2 | 3 elements | 265.4 | 112.7 | 2.35× faster |
| operator.divmod | 3 elements | 619.9 | 262.9 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,208.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,979.5 | 3,792.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,145.5 | 1,750.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,146.0 | 1,750.0 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 168.7 | 2.37× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,000.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,591.0 | 669.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| logical and | 3 elements | 260.8 | 109.5 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,687.5 | 3,645.5 | 2.38× faster |
| copy | 3 elements | 281.0 | 117.9 | 2.38× faster |
| signbit | 3 elements | 228.5 | 95.8 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,854.5 | 3,708.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,667.0 | 3,625.0 | 2.39× faster |
| integer divmod | 3 elements, int64 | 595.6 | 249.1 | 2.39× faster |
| maximum | 3 elements | 260.2 | 108.8 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 209.0 | 2.39× faster |
| minimum | 3 elements | 260.2 | 108.6 | 2.40× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 166.6 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 416.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,254.2 | 520.8 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 1,167.0 | 2.41× faster |
| isfinite | 3 elements | 237.3 | 98.1 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,383.4 | 570.8 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,250.0 | 2.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,729.5 | 1,125.0 | 2.43× faster |
| isinf | 3 elements | 235.6 | 97.1 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,566.6 | 5,583.3 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,039.6 | 427.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,042.0 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.0 | 2.44× faster |
| isnan | 3 elements | 240.4 | 98.5 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.0 | 375.0 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.5 | 375.0 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,472.9 | 5,500.0 | 2.45× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 166.6 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| integer power | 3 elements, int64 | 253.0 | 103.2 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,833.0 | 2.45× faster |
| integer pow | 3 elements, int64 | 253.1 | 103.0 | 2.46× faster |
| count nonzero | 3 elements | 169.0 | 68.7 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,520.5 | 1,834.0 | 2.46× faster |
| arccos | 3 elements | 234.4 | 95.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| transpose | 1 × 3 | 238.7 | 96.3 | 2.48× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| Arguments: interp period | 512 elements | 9,450.0 | 3,808.3 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.5 | 2.48× faster |
| Output reuse: round | 8 × 3, float64 | 620.8 | 250.0 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 239.5 | 2.49× faster |
| transpose | 16 × 64 | 239.4 | 96.2 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 333.0 | 2.50× faster |
| unravel index | 3 elements | 467.3 | 186.7 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| tan | 3 elements | 235.2 | 93.6 | 2.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 812.5 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,979.5 | 2,375.0 | 2.52× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 95.9 | 2.52× faster |
| column stack | 1,024 elements | 1,874.0 | 743.5 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 875.0 | 2.52× faster |
| cos | 3 elements | 235.2 | 92.9 | 2.53× faster |
| ceil | 3 elements | 233.3 | 92.1 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,167.0 | 2.53× faster |
| Output reuse: clip | 512 × 3, float64 | 2,231.3 | 879.2 | 2.54× faster |
| integer positive | 3 elements, int64 | 228.0 | 89.7 | 2.54× faster |
| unique: return counts | 512 elements | 7,418.8 | 2,914.5 | 2.55× faster |
| sin | 3 elements | 234.2 | 92.0 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.1 | 158.3 | 2.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,941.7 | 2,716.6 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,041.0 | 2.56× faster |
| floor | 3 elements | 233.4 | 91.1 | 2.56× faster |
| integer negative | 3 elements, int64 | 227.8 | 88.9 | 2.56× faster |
| hypot | 3 elements | 258.9 | 101.0 | 2.56× faster |
| integer mod | 3 elements, int64 | 254.0 | 98.9 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,959.0 | 5,042.0 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,483.4 | 577.1 | 2.57× faster |
| Arguments: reshape copy | 512 × 3, float64 | 933.3 | 362.5 | 2.57× faster |
| bitwise xor | 3 elements | 253.5 | 98.4 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| integer floor divide | 3 elements, int64 | 254.0 | 98.4 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 209.0 | 2.59× faster |
| integer remainder | 3 elements, int64 | 254.2 | 98.2 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.5 | 209.0 | 2.59× faster |
| 3D vector component-wise division | pre-existing rows | 261.5 | 100.9 | 2.59× faster |
| isscalar | 1,024 elements | 470.6 | 181.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| integer add | 3 elements, int64 | 252.0 | 97.1 | 2.60× faster |
| isscalar | 3 elements | 470.6 | 181.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,333.0 | 5,125.0 | 2.60× faster |
| bincount | 1,024 elements | 1,552.7 | 596.5 | 2.60× faster |
| positive | 3 elements | 230.5 | 88.4 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,458.5 | 1,708.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,542.0 | 5,187.5 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,020.5 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,020.5 | 2.61× faster |
| integer equal | 3 elements, int64 | 256.8 | 98.2 | 2.62× faster |
| integer less | 3 elements, int64 | 256.9 | 98.2 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 875.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,209.0 | 5,041.5 | 2.62× faster |
| integer maximum | 3 elements, int64 | 251.2 | 95.8 | 2.62× faster |
| nonzero | 3 elements | 343.1 | 130.8 | 2.62× faster |
| integer not equal | 3 elements, int64 | 256.7 | 97.8 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,000.0 | 2.62× faster |
| integer greater | 3 elements, int64 | 257.2 | 97.9 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| result type | 3 elements | 134.3 | 51.1 | 2.63× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| right shift | 3 elements | 252.7 | 96.1 | 2.63× faster |
| integer multiply | 3 elements, int64 | 253.3 | 96.2 | 2.63× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.3 | 154.2 | 2.63× faster |
| integer greater equal | 3 elements, int64 | 257.4 | 97.6 | 2.64× faster |
| invert | 3 elements | 230.6 | 87.4 | 2.64× faster |
| sign | 3 elements | 235.7 | 89.3 | 2.64× faster |
| bitwise not | 3 elements | 231.5 | 87.7 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,625.0 | 1,750.0 | 2.64× faster |
| integer less equal | 3 elements, int64 | 256.7 | 97.0 | 2.65× faster |
| bitwise or | 3 elements | 254.6 | 96.0 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,239.5 | 1,975.0 | 2.65× faster |
| logical not | 3 elements | 234.1 | 88.2 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,291.5 | 2.65× faster |
| unravel index | 1,024 elements | 1,880.8 | 708.3 | 2.66× faster |
| less | 3 elements | 261.5 | 98.4 | 2.66× faster |
| equal | 3 elements | 260.7 | 98.0 | 2.66× faster |
| bitwise invert | 3 elements | 232.3 | 87.3 | 2.66× faster |
| left shift | 3 elements | 254.5 | 95.5 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 1,000.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| integer absolute | 3 elements, int64 | 238.7 | 89.5 | 2.67× faster |
| integer subtract | 3 elements, int64 | 252.6 | 94.7 | 2.67× faster |
| bitwise and | 3 elements | 254.8 | 95.5 | 2.67× faster |
| 2D vector component-wise division | pre-existing rows | 261.8 | 98.1 | 2.67× faster |
| count nonzero | 1,024 elements | 517.5 | 193.8 | 2.67× faster |
| integer abs | 3 elements, int64 | 236.2 | 88.3 | 2.67× faster |
| not equal | 3 elements | 262.8 | 98.2 | 2.68× faster |
| searchsorted | 1,024 elements | 8,115.2 | 3,032.1 | 2.68× faster |
| integer minimum | 3 elements, int64 | 254.7 | 95.1 | 2.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,825.0 | 681.3 | 2.68× faster |
| greater | 3 elements | 262.3 | 97.7 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,000.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,000.0 | 2.69× faster |
| greater equal | 3 elements | 262.9 | 97.8 | 2.69× faster |
| less equal | 3 elements | 262.4 | 97.4 | 2.69× faster |
| copysign | 1,024 elements | 702.7 | 260.8 | 2.69× faster |
| reshape | 1,024 elements | 409.0 | 151.5 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 2,250.0 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 265.8 | 97.8 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,520.5 | 4,959.0 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.0 | 137.5 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 797.9 | 291.7 | 2.74× faster |
| Array method: sum | 1,024 elements | 572.2 | 208.9 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,479.5 | 4,917.0 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,125.0 | 4,771.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 333.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.0 | 1,209.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,875.0 | 4,667.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.0 | 316.6 | 2.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.6 | 620.9 | 2.76× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 791.0 | 2.77× faster |
| abs | 3 elements | 233.3 | 84.2 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.8 | 620.9 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| diag | 32 elements | 912.3 | 328.3 | 2.78× faster |
| 3D vector absolute value | pre-existing rows | 232.7 | 83.7 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,229.0 | 4,750.0 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,208.0 | 792.0 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| absolute | 3 elements | 234.8 | 84.0 | 2.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,200.0 | 429.2 | 2.80× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.9 | 141.6 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,937.5 | 4,625.0 | 2.80× faster |
| sqrt | 3 elements | 226.5 | 80.9 | 2.80× faster |
| vstack | 3 elements | 1,156.0 | 412.7 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 208.0 | 2.80× faster |
| column stack | 3 elements | 1,079.6 | 385.0 | 2.80× faster |
| operator.floordiv | 3 elements | 266.3 | 94.9 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,750.0 | 4,541.5 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 233.3 | 83.1 | 2.81× faster |
| diff | 1,024 elements | 1,317.5 | 469.0 | 2.81× faster |
| Output reuse: copysign | 8 × 3, float64 | 398.0 | 141.6 | 2.81× faster |
| integer operator.greater equal | 3 elements, int64 | 270.4 | 96.2 | 2.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 337.5 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 271.0 | 96.2 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,229.5 | 791.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.0 | 812.5 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 270.9 | 95.9 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,333.0 | 4,708.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 271.6 | 95.9 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 375.0 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 272.3 | 95.9 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 271.7 | 95.6 | 2.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 1,084.0 | 2.84× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.1 | 642.4 | 2.84× faster |
| integer operator.remainder | 3 elements, int64 | 263.4 | 92.6 | 2.84× faster |
| integer power | 1,024 elements, int64 | 1,816.4 | 637.4 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,209.0 | 1,125.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 233.3 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,020.5 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,042.0 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.5 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 570.8 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| negative | 3 elements | 238.2 | 83.2 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 291.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 958.0 | 333.5 | 2.87× faster |
| Output reuse: less | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.3 | 141.6 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 408.4 | 141.6 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 959.0 | 2.89× faster |
| matmul | 1,024 elements | 655.7 | 226.9 | 2.89× faster |
| bool | scalar 3 | 163.3 | 56.5 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,896.0 | 4,458.0 | 2.89× faster |
| integer pow | 1,024 elements, int64 | 1,816.9 | 626.7 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 239.8 | 82.7 | 2.90× faster |
| bool | scalar 1,024 | 163.7 | 56.3 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 959.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 240.5 | 82.6 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,458.5 | 1,187.5 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,031.3 | 354.1 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 958.0 | 2.91× faster |
| stack | 1,024 elements | 1,581.8 | 542.6 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,021.0 | 4,459.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 770.5 | 2.92× faster |
| variable-count repeat | 8 elements, int64, reversed | 854.5 | 292.0 | 2.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,012.5 | 345.9 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| operator.right shift | 3 elements | 269.5 | 92.0 | 2.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.7 | 483.4 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 237.7 | 81.1 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,833.5 | 4,375.0 | 2.93× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 312.5 | 2.93× faster |
| round.decimals | 3 elements | 1,433.8 | 488.5 | 2.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.4 | 429.2 | 2.94× faster |
| Array method: astype | 1,024 elements | 658.9 | 223.6 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 242.1 | 82.1 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 244.8 | 83.0 | 2.95× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.1 | 91.5 | 2.95× faster |
| operator.left shift | 3 elements | 270.7 | 91.7 | 2.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.7 | 91.6 | 2.96× faster |
| integer operator.invert | 3 elements, int64 | 241.7 | 81.5 | 2.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.7 | 250.0 | 2.97× faster |
| Output reuse: stack | 8 × 3, float64 | 1,533.3 | 516.7 | 2.97× faster |
| integer operator.multiply | 3 elements, int64 | 271.0 | 91.2 | 2.97× faster |
| operator.xor | 3 elements | 272.5 | 91.7 | 2.97× faster |
| distance | 1,024 elements | 1,304.9 | 439.1 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 750.0 | 2.97× faster |
| dot | 1,024 elements | 504.3 | 169.6 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,958.0 | 4,354.5 | 2.98× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,867.1 | 6,673.1 | 2.98× faster |
| take | 1,024 elements | 2,894.6 | 966.9 | 2.99× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 334.0 | 2.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| integer operator.subtract | 3 elements, int64 | 268.9 | 89.7 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| broadcast arrays | 1,024 elements | 771.3 | 256.5 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| integer operator.add | 3 elements, int64 | 272.9 | 90.6 | 3.01× faster |
| array | 1,024 elements | 20,047.5 | 6,654.8 | 3.01× faster |
| broadcast arrays | 3 elements | 773.5 | 256.5 | 3.02× faster |
| random.rand | 3 elements | 348.7 | 115.6 | 3.02× faster |
| fliplr | 1,024 elements | 232.3 | 76.9 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,520.5 | 833.0 | 3.03× faster |
| Arguments: reshape copy | 8 × 3, float64 | 681.3 | 225.0 | 3.03× faster |
| fliplr | 3 elements | 232.9 | 76.9 | 3.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,516.6 | 500.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,417.0 | 3,104.5 | 3.03× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,795.8 | 591.7 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,750.0 | 3,208.0 | 3.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,395.5 | 458.0 | 3.05× faster |
| Array method: max | 3 elements | 374.6 | 122.9 | 3.05× faster |
| Array protocol: iter | 1,024 int64 elements | 20,125.4 | 6,599.4 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,050.0 | 3,947.9 | 3.05× faster |
| around.decimals | 3 elements | 1,463.5 | 479.2 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,754.1 | 1,556.3 | 3.05× faster |
| Array method: min | 3 elements | 375.9 | 122.9 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,187.5 | 1,042.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,458.0 | 3,084.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,729.5 | 3,167.0 | 3.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.5 | 1,042.0 | 3.08× faster |
| reshape | 3 elements | 420.4 | 136.5 | 3.08× faster |
| integer operator.absolute | 3 elements, int64 | 247.9 | 80.3 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| determinant | 32 × 32 | 4,841.5 | 1,564.8 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,062.5 | 3.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,964.6 | 16,770.8 | 3.10× faster |
| linalg.det | 32 × 32 | 4,854.7 | 1,564.9 | 3.10× faster |
| in-place bitwise or | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,658.3 | 533.4 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,662.5 | 533.4 | 3.12× faster |
| diag | 3 elements | 664.2 | 212.3 | 3.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,166.5 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 833.0 | 3.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,237.5 | 1,979.2 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,168.7 | 687.5 | 3.15× faster |
| Array method: prod | 3 elements | 443.5 | 140.4 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| Arguments: unique equal nan | 512 elements | 7,481.3 | 2,366.7 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| Arguments: ones like shape | 512 × 3, float64 | 962.5 | 304.2 | 3.16× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| array equiv | 3 elements | 950.8 | 300.2 | 3.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.3 | 310.4 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| eye | 32 × 32 | 976.7 | 307.1 | 3.18× faster |
| less | 1,024 elements | 671.2 | 211.0 | 3.18× faster |
| not equal | 1,024 elements | 672.5 | 211.2 | 3.18× faster |
| inner | 1,024 elements | 610.6 | 191.7 | 3.19× faster |
| sort | 3 elements, non-monotonic | 518.3 | 162.7 | 3.19× faster |
| flatnonzero | 3 elements | 584.0 | 183.1 | 3.19× faster |
| equal | 1,024 elements | 673.5 | 210.9 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 958.0 | 3.20× faster |
| less equal | 1,024 elements | 672.3 | 210.3 | 3.20× faster |
| greater | 1,024 elements | 674.9 | 211.1 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| positive | 1,024 elements | 635.0 | 198.3 | 3.20× faster |
| greater equal | 1,024 elements | 673.7 | 210.2 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| in-place power | 3 elements | 270.5 | 84.0 | 3.22× faster |
| 3D vector negation | pre-existing rows | 243.8 | 75.5 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,262.5 | 700.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,167.0 | 979.5 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,189.6 | 677.1 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,104.0 | 959.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 319.2 | 98.5 | 3.24× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,000.0 | 308.3 | 3.24× faster |
| 2D vector negation | pre-existing rows | 243.2 | 74.8 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,656.3 | 816.7 | 3.25× faster |
| Output reuse: clip | 8 × 3, float64 | 1,208.4 | 370.9 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,124.5 | 959.0 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 959.0 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 562.5 | 3.26× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,114.6 | 341.7 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 958.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| hstack | 1,024 elements | 1,160.9 | 355.4 | 3.27× faster |
| squared length | 1,024 elements | 523.1 | 160.1 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,270.5 | 1,000.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 458.0 | 3.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 458.0 | 3.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,145.5 | 959.0 | 3.28× faster |
| frombuffer.offset | 3 elements | 324.2 | 98.8 | 3.28× faster |
| cumprod | 1,024 elements | 4,397.6 | 1,339.8 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,566.7 | 3.30× faster |
| moveaxis | 16 × 64 | 1,561.7 | 473.5 | 3.30× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,129.1 | 341.7 | 3.30× faster |
| moveaxis | 1 × 3 | 1,568.1 | 473.5 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,042.0 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,041.0 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,187.0 | 959.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| nonzero | 1,024 elements | 2,381.9 | 714.0 | 3.34× faster |
| Array protocol: repr | 1,024 int64 elements | 14,258.5 | 4,266.2 | 3.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,959.0 | 584.0 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.0 | 3.37× faster |
| intp | scalar 3 | 186.9 | 55.2 | 3.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,020.5 | 3.39× faster |
| int64 | scalar 1,024 | 187.1 | 55.2 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 541.0 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,187.5 | 350.0 | 3.39× faster |
| Array protocol: iter | 3 int64 elements | 427.3 | 125.9 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,667.0 | 1,666.5 | 3.40× faster |
| intp | scalar 1,024 | 187.1 | 55.0 | 3.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,741.7 | 1,393.7 | 3.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,212.5 | 650.0 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.9 | 1,533.3 | 3.41× faster |
| int64 | scalar 3 | 187.3 | 55.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 562.5 | 3.41× faster |
| array equal | 3 elements | 784.4 | 230.0 | 3.41× faster |
| full | 1,024 elements | 625.2 | 183.3 | 3.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.0 | 1,000.0 | 3.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| array equiv | 1,024 elements | 1,408.3 | 412.1 | 3.42× faster |
| rollaxis | 1 × 3 | 391.0 | 114.4 | 3.42× faster |
| operator.matmul | 1,024 elements | 672.1 | 196.5 | 3.42× faster |
| all | 1,024 elements | 1,461.8 | 427.3 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 541.0 | 3.43× faster |
| rollaxis | 16 × 64 | 391.5 | 114.2 | 3.43× faster |
| flatnonzero | 1,024 elements | 2,635.2 | 768.3 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,000.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,042.0 | 3.44× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.8 | 275.0 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,791.5 | 520.5 | 3.44× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 279.1 | 3.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| ix  | 1,024 elements | 1,313.5 | 379.8 | 3.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 458.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.0 | 959.0 | 3.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 562.5 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| logical or | 1,024 elements | 1,062.9 | 304.5 | 3.49× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 167.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 542.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,042.0 | 583.0 | 3.50× faster |
| eye | 2 × 2 | 678.3 | 192.7 | 3.52× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.5 | 1,750.0 | 3.54× faster |
| Array method: any | 3 elements | 730.0 | 206.2 | 3.54× faster |
| trace | 32 × 32 | 699.2 | 197.5 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,687.5 | 1,604.5 | 3.54× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.8 | 266.7 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,062.5 | 1,708.0 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 279.2 | 3.55× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 270.8 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,083.0 | 1,708.0 | 3.56× faster |
| ix  | 3 elements | 1,301.0 | 364.7 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,354.5 | 1,500.0 | 3.57× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.0 | 175.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,083.5 | 583.0 | 3.57× faster |
| meshgrid | two 32-element vectors | 6,502.1 | 1,818.1 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,708.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,625.0 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.1 | 175.0 | 3.59× faster |
| diff | 3 elements | 1,141.2 | 317.3 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| divmod | 3 elements | 607.3 | 168.8 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,416.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 750.0 | 208.0 | 3.61× faster |
| where | 1,024 elements | 1,045.8 | 289.4 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,417.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 437.5 | 3.62× faster |
| full like | 1,024 elements | 732.9 | 202.5 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,845.9 | 6,572.9 | 3.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,754.1 | 1,308.4 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,941.7 | 6,587.5 | 3.63× faster |
| array equal | 1,024 elements | 1,245.8 | 342.3 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,193.7 | 1,970.9 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,781.3 | 487.5 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,204.2 | 1,970.9 | 3.66× faster |
| Output reuse: equal | 512 × 3, float64 | 960.4 | 262.5 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 750.0 | 3.67× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| Output reuse: greater equal | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,146.0 | 584.0 | 3.67× faster |
| Output reuse: greater | 512 × 3, float64 | 964.6 | 262.5 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,660.4 | 1,808.3 | 3.68× faster |
| take | 3 elements | 578.1 | 156.9 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 416.7 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,770.5 | 1,562.5 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,709.0 | 1,542.0 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.0 | 500.0 | 3.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,691.7 | 456.2 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,187.5 | 3.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,429.2 | 6,558.3 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 145.5 | 3.73× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,177.1 | 6,758.4 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,454.2 | 6,562.5 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,542.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,375.0 | 1,708.0 | 3.73× faster |
| identity | 32 × 32 | 1,207.9 | 322.9 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,459.0 | 1,458.0 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 1,000.0 | 3.75× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 237.5 | 3.75× faster |
| trace | 1 × 3 | 694.2 | 184.2 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,459.0 | 1,708.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,541.5 | 1,729.5 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,114.6 | 1,879.2 | 3.79× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,792.0 | 1,000.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,417.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.5 | 1,542.0 | 3.80× faster |
| stack | 3 elements | 1,227.2 | 322.9 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,708.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,792.0 | 1,521.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.5 | 3.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,312.5 | 6,625.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| ones | 1,024 elements | 701.8 | 182.7 | 3.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,853.5 | 1,000.0 | 3.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,372.9 | 6,579.2 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 991.7 | 3.86× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 166.7 | 3.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,875.0 | 1,000.0 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,506.2 | 1,420.8 | 3.88× faster |
| isneginf | 1,024 elements | 1,137.9 | 293.5 | 3.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,042.0 | 3.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,729.5 | 959.0 | 3.89× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,243.7 | 833.3 | 3.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,504.1 | 1,412.5 | 3.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 1,042.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,577.1 | 6,558.3 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.1 | 404.1 | 3.91× faster |
| around | 1,024 elements | 791.5 | 202.5 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,084.0 | 1,541.0 | 3.95× faster |
| ravel multi index | 3 elements | 600.2 | 151.9 | 3.95× faster |
| expand dims | 1,024 elements | 919.2 | 231.7 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,542.0 | 3.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,145.5 | 1,041.5 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.8 | 130.3 | 3.98× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,268.8 | 820.9 | 3.98× faster |
| expand dims | 3 elements | 929.8 | 232.9 | 3.99× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,116.7 | 279.2 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,833.5 | 1,458.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.5 | 1,541.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.0 | 4.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,850.0 | 710.4 | 4.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,673.0 | 416.7 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.8 | 129.8 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.3 | 125.4 | 4.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,708.0 | 1,416.5 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.5 | 112.4 | 4.03× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.8 | 129.6 | 4.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 1,020.5 | 4.04× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 191.7 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,500.0 | 4.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 1,000.0 | 4.08× faster |
| broadcast shapes | 1,024 elements | 772.3 | 188.8 | 4.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,664.6 | 406.3 | 4.10× faster |
| round | 1,024 elements | 778.0 | 189.6 | 4.10× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.5 | 126.1 | 4.12× faster |
| broadcast shapes | 3 elements | 781.0 | 189.4 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.2 | 131.2 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.0 | 126.4 | 4.14× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.0 | 126.6 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.8 | 131.2 | 4.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 545.6 | 131.3 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 527.3 | 126.1 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 458.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,469.2 | 1,067.5 | 4.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,118.8 | 502.1 | 4.22× faster |
| ptp | 1,024 elements | 1,481.7 | 351.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,459.0 | 1,292.0 | 4.23× faster |
| argmax | 1,024 elements | 1,301.0 | 307.9 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,459.0 | 4.23× faster |
| Output reuse: take | 512 × 3, float64 | 3,895.9 | 920.8 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.9 | 120.7 | 4.24× faster |
| Arguments: take clip | 512 × 3, float64 | 4,454.1 | 1,050.0 | 4.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,068.7 | 487.5 | 4.24× faster |
| integer true divide | 3 elements, int64 | 532.7 | 125.2 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 1,292.0 | 4.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,402.1 | 329.1 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.2 | 127.3 | 4.27× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 166.0 | 4.27× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 791.7 | 185.4 | 4.27× faster |
| integer divide | 3 elements, int64 | 536.1 | 125.3 | 4.28× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| Arguments: ones like shape | 8 × 3, float64 | 806.2 | 187.5 | 4.30× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.7 | 126.9 | 4.30× faster |
| Array method: sum | 3 elements | 379.8 | 88.3 | 4.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 546.3 | 126.9 | 4.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,389.2 | 321.7 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 812.5 | 187.5 | 4.33× faster |
| identity | 2 × 2 | 897.9 | 207.1 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| broadcast to | 3 elements | 1,391.0 | 320.6 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 584.0 | 4.35× faster |
| interp.unordered | 3 elements | 500.8 | 115.0 | 4.35× faster |
| broadcast to | 1,024 elements | 1,395.4 | 320.2 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.8 | 122.6 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,068.7 | 470.9 | 4.39× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,172.9 | 266.6 | 4.40× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,175.0 | 266.7 | 4.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 917.0 | 4.41× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 625.0 | 141.6 | 4.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,209.0 | 500.0 | 4.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,181.3 | 945.9 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,584.0 | 583.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 291.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| interp | 3 elements | 502.7 | 112.7 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 583.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,954.2 | 1,095.8 | 4.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 312.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| ones like | 1,024 elements | 856.0 | 185.8 | 4.61× faster |
| meshgrid | two 3-element vectors | 5,973.8 | 1,295.6 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 770.5 | 167.0 | 4.61× faster |
| integer operator.true divide | 3 elements, int64 | 540.6 | 117.1 | 4.62× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,366.7 | 295.8 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 770.5 | 166.0 | 4.64× faster |
| indices | 32 × 32 | 2,079.0 | 445.4 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.0 | 95.7 | 4.70× faster |
| matmul | 3 elements | 514.9 | 109.4 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.2 | 95.4 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,354.5 | 500.0 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.3 | 94.9 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 451.3 | 95.7 | 4.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,577.1 | 545.8 | 4.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,542.0 | 750.0 | 4.72× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,831.3 | 1,445.9 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| full | 3 elements | 471.5 | 99.6 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,250.0 | 475.0 | 4.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,202.1 | 464.6 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 416.0 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.0 | 91.5 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,637.5 | 6,845.8 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 270.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.3 | 94.2 | 4.78× faster |
| 2D vector addition | existing row, tuple as right operand | 449.6 | 93.8 | 4.79× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| zeros like | 1,024 elements | 793.0 | 164.9 | 4.81× faster |
| where | 3 elements | 532.9 | 110.7 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 541.0 | 4.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,154.2 | 445.9 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 320.8 | 4.83× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,483.3 | 1,133.4 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| full like | 3 elements | 575.8 | 118.5 | 4.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,833.0 | 583.0 | 4.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 473.9 | 97.4 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 709.0 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.5 | 584.0 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.3 | 96.7 | 4.90× faster |
| 3D vector addition | existing row, tuple as left operand | 474.6 | 96.7 | 4.91× faster |
| zeros like: dtype=float | 512 elements | 808.4 | 164.6 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 354.5 | 4.94× faster |
| sum | 1,024 elements | 1,042.3 | 211.1 | 4.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 583.3 | 4.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 460.3 | 93.1 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,887.5 | 583.4 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 479.5 | 4.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.9 | 89.0 | 4.95× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,862.5 | 979.1 | 4.97× faster |
| zeros like: dtype=int | 512 elements | 808.4 | 162.5 | 4.97× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,354.2 | 673.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,708.0 | 542.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| vecdot | 3 elements | 470.2 | 94.0 | 5.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.3 | 94.2 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,292.0 | 458.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.3 | 94.0 | 5.02× faster |
| 3D vector addition | existing row, tuple as right operand | 470.0 | 93.4 | 5.03× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 350.0 | 5.04× faster |
| std | 1,024 elements | 5,479.0 | 1,086.0 | 5.05× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,641.6 | 5,860.4 | 5.06× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,959.0 | 584.0 | 5.07× faster |
| repeat | 3 elements | 567.3 | 111.7 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 270.5 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,841.7 | 558.4 | 5.09× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,542.0 | 1,875.0 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 334.0 | 5.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.0 | 90.4 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,273.0 | 441.7 | 5.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,146.0 | 417.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| Output reuse: logical xor | 8 × 3, float64 | 931.2 | 179.2 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,750.0 | 1,875.0 | 5.20× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,229.1 | 5,806.3 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 584.0 | 5.21× faster |
| amin | 1,024 elements | 915.4 | 175.7 | 5.21× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,662.5 | 318.7 | 5.22× faster |
| amax | 1,024 elements | 912.0 | 174.8 | 5.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,042.0 | 583.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| integer operator.matmul | 3 elements, int64 | 502.5 | 95.8 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 500.0 | 5.25× faster |
| degrees | 1,024 elements | 1,273.1 | 241.9 | 5.26× faster |
| 2D vector cross product | pre-existing rows | 301.7 | 57.2 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 458.0 | 5.28× faster |
| rad2deg | 1,024 elements | 1,274.8 | 241.6 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.8 | 179.2 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| clip | 1,024 elements | 1,881.0 | 356.3 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 291.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,646.0 | 500.0 | 5.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,104.0 | 584.0 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.5 | 250.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 437.5 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,854.2 | 533.3 | 5.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,459.0 | 458.0 | 5.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,937.5 | 917.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 270.5 | 5.39× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,166.0 | 583.0 | 5.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.5 | 583.0 | 5.43× faster |
| interp.unordered | 1,024 elements | 52,039.4 | 9,552.5 | 5.45× faster |
| Array method: any | 1,024 elements | 1,125.0 | 206.2 | 5.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 2,958.5 | 541.0 | 5.47× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.9 | 1,020.9 | 5.48× faster |
| zeros like: dtype=bool | 8 elements | 708.4 | 129.2 | 5.48× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| Array method: all | 3 elements | 660.5 | 120.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,514.5 | 275.0 | 5.51× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,516.6 | 275.0 | 5.51× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 129.1 | 5.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 458.0 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 716.6 | 129.1 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,609.2 | 650.0 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,529.2 | 275.0 | 5.56× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 316.7 | 5.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,437.5 | 437.5 | 5.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 458.0 | 5.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 625.0 | 5.60× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 166.6 | 5.63× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,708.5 | 833.0 | 5.65× faster |
| zeros like: dtype=bool | 512 elements | 754.2 | 133.4 | 5.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,208.0 | 917.0 | 5.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,229.5 | 917.0 | 5.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,854.5 | 500.0 | 5.71× faster |
| Output reuse: amin | 512 × 3, float64 | 6,641.7 | 1,158.3 | 5.73× faster |
| deg2rad | 1,024 elements | 1,273.2 | 221.8 | 5.74× faster |
| linspace: dtype=float64 | 512 samples | 3,041.7 | 529.2 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 708.5 | 5.76× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,422.9 | 766.7 | 5.77× faster |
| tile | 1,024 elements | 1,873.7 | 324.0 | 5.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.5 | 395.5 | 5.79× faster |
| radians | 1,024 elements | 1,274.2 | 219.0 | 5.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,437.5 | 417.0 | 5.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.5 | 583.0 | 5.86× faster |
| Output reuse: sum | 8 × 3, float64 | 1,172.9 | 200.0 | 5.86× faster |
| fabs | 1,024 elements | 1,286.7 | 219.4 | 5.86× faster |
| argwhere | 1,024 elements | 3,774.8 | 640.0 | 5.90× faster |
| argmax | 3 elements | 614.0 | 104.0 | 5.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,200.0 | 370.8 | 5.93× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,979.5 | 500.0 | 5.96× faster |
| operator.matmul | 3 elements | 517.3 | 86.3 | 5.99× faster |
| argmin | 3 elements | 629.6 | 105.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 250.0 | 6.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,393.7 | 395.9 | 6.05× faster |
| Array method: mean | 3 elements | 1,215.0 | 200.6 | 6.06× faster |
| unique: return index | 512 elements | 13,422.9 | 2,212.5 | 6.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 814.6 | 133.3 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| inner | 3 elements | 470.4 | 76.9 | 6.12× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,564.6 | 418.8 | 6.12× faster |
| searchsorted | 3 elements | 591.5 | 96.5 | 6.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 154.2 | 6.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 250.0 | 6.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 250.0 | 6.16× faster |
| hstack | 3 elements | 834.9 | 135.4 | 6.17× faster |
| linspace: dtype=int64 | 512 samples | 3,779.2 | 608.3 | 6.21× faster |
| around | 3 elements | 621.5 | 100.0 | 6.21× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,764.6 | 283.4 | 6.23× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,331.3 | 373.0 | 6.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,354.1 | 535.4 | 6.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| Output reuse: prod | 8 × 3, float64 | 1,156.2 | 183.4 | 6.30× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,110.4 | 175.0 | 6.35× faster |
| argsort | 3 elements, non-monotonic | 728.8 | 114.8 | 6.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,643.7 | 258.3 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.5 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.5 | 6.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,334.0 | 208.0 | 6.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,375.0 | 833.0 | 6.45× faster |
| mean | 1,024 elements | 1,581.9 | 243.8 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,729.5 | 416.0 | 6.56× faster |
| unique: return index | 8 elements | 2,543.8 | 387.5 | 6.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| Output reuse: amax | 8 × 3, float64 | 1,262.5 | 191.7 | 6.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 416.5 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| 3D vector dot product | pre-existing rows | 364.4 | 54.9 | 6.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 458.0 | 6.64× faster |
| dot | 3 elements | 364.8 | 54.9 | 6.64× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 175.0 | 6.69× faster |
| 2D vector dot product | pre-existing rows | 363.4 | 54.2 | 6.70× faster |
| Output reuse: all | 8 × 3, float64 | 1,175.0 | 175.0 | 6.71× faster |
| diagflat | 32 elements | 2,519.8 | 374.4 | 6.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.5 | 291.0 | 6.73× faster |
| ones | 3 elements | 541.4 | 79.9 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,252.1 | 183.3 | 6.83× faster |
| Output reuse: all | 512 × 3, float64 | 4,502.1 | 658.3 | 6.84× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,166.5 | 458.0 | 6.91× faster |
| Arguments: unique options | 512 elements | 20,289.5 | 2,918.8 | 6.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,479.5 | 500.0 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.0 | 292.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 292.0 | 6.99× faster |
| ones like | 3 elements | 695.8 | 99.4 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 416.0 | 7.01× faster |
| round | 3 elements | 594.1 | 84.5 | 7.03× faster |
| isclose | 1,024 elements | 9,655.8 | 1,359.0 | 7.11× faster |
| squared length | 3 elements | 381.7 | 53.6 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 383.5 | 53.6 | 7.15× faster |
| linspace: dtype=int64 | 8 samples | 3,012.5 | 420.8 | 7.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,292.0 | 458.5 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 458.0 | 7.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 458.0 | 7.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.5 | 7.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 417.0 | 7.19× faster |
| 2D vector squared length | pre-existing rows | 382.0 | 53.0 | 7.21× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,416.7 | 333.3 | 7.25× faster |
| argmin | 1,024 elements | 1,301.7 | 179.2 | 7.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,839.5 | 1,762.5 | 7.28× faster |
| linspace: dtype=bool | 512 samples | 3,441.6 | 470.8 | 7.31× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,454.1 | 333.3 | 7.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,620.8 | 1,702.1 | 7.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,591.6 | 1,695.9 | 7.42× faster |
| allclose | 1,024 elements | 10,626.0 | 1,427.5 | 7.44× faster |
| cumsum | 3 elements | 842.3 | 112.7 | 7.47× faster |
| outer | 3 elements | 1,080.0 | 144.4 | 7.48× faster |
| ptp | 3 elements | 1,281.5 | 170.0 | 7.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 51,170.8 | 6,770.8 | 7.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.9 | 125.0 | 7.57× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,043.7 | 137.5 | 7.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.0 | 416.0 | 7.61× faster |
| Arguments: interp period | 8 elements | 5,433.3 | 712.5 | 7.63× faster |
| isposinf | 1,024 elements | 1,470.6 | 192.7 | 7.63× faster |
| linspace: dtype=float64 | 8 samples | 2,633.3 | 341.7 | 7.71× faster |
| random.uniform | 3 elements | 1,063.1 | 137.5 | 7.73× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,008.3 | 2,714.6 | 7.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,516.6 | 195.8 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,163.9 | 149.1 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,155.2 | 531.7 | 7.81× faster |
| zeros like | 3 elements | 621.2 | 78.8 | 7.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,979.5 | 375.0 | 7.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,666.5 | 208.0 | 8.01× faster |
| outer | 1,024 elements | 8,589.6 | 1,067.9 | 8.04× faster |
| squared distance | 3 elements | 623.8 | 76.7 | 8.13× faster |
| 3D vector squared distance | pre-existing rows | 625.5 | 76.9 | 8.13× faster |
| linspace: retstep=True | 512 samples | 2,835.4 | 343.7 | 8.25× faster |
| isneginf | 3 elements | 786.9 | 95.0 | 8.28× faster |
| cross | 1,024 × 3 | 14,913.5 | 1,791.5 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,652.1 | 197.9 | 8.35× faster |
| Output reuse: any | 512 × 3, float64 | 4,175.0 | 500.0 | 8.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,656.3 | 197.9 | 8.37× faster |
| prod | 3 elements | 856.2 | 102.3 | 8.37× faster |
| linspace: endpoint=False | 512 samples | 2,658.4 | 316.6 | 8.40× faster |
| 2D vector squared distance | pre-existing rows | 624.8 | 74.1 | 8.43× faster |
| diagflat | 3 elements | 2,226.0 | 263.3 | 8.45× faster |
| indices | 2 × 2 | 1,504.8 | 177.3 | 8.49× faster |
| cumprod | 3 elements | 806.4 | 94.6 | 8.52× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,245.8 | 145.9 | 8.54× faster |
| linspace: dtype=bool | 8 samples | 2,793.7 | 325.0 | 8.60× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,112.5 | 129.2 | 8.61× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,150.0 | 133.3 | 8.63× faster |
| any | 3 elements | 1,117.9 | 126.7 | 8.82× faster |
| linspace: retstep=True | 8 samples | 2,437.5 | 275.0 | 8.86× faster |
| linspace: endpoint=False | 8 samples | 2,229.1 | 250.0 | 8.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 966.6 | 108.4 | 8.92× faster |
| interp.periodic | 3 elements | 5,299.0 | 586.0 | 9.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,193.8 | 129.1 | 9.25× faster |
| distance | 3 elements | 950.3 | 102.5 | 9.27× faster |
| 3D vector distance | pre-existing rows | 953.8 | 102.5 | 9.31× faster |
| amin | 3 elements | 821.4 | 88.0 | 9.33× faster |
| amax | 3 elements | 823.6 | 88.0 | 9.36× faster |
| sum | 3 elements | 848.6 | 90.5 | 9.38× faster |
| 2D vector distance | pre-existing rows | 951.2 | 99.6 | 9.55× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,150.0 | 225.0 | 9.56× faster |
| linspace | 1,024 elements | 2,988.5 | 311.8 | 9.58× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,162.5 | 225.0 | 9.61× faster |
| clip | 3 elements | 1,161.6 | 117.2 | 9.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,675.0 | 166.6 | 10.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,104.0 | 604.5 | 10.10× faster |
| roll | 1,024 elements | 3,545.0 | 347.1 | 10.21× faster |
| Output reuse: mean | 8 × 3, float64 | 2,108.3 | 204.1 | 10.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,820.8 | 175.0 | 10.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,084.0 | 583.0 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,187.5 | 583.0 | 10.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,208.5 | 583.0 | 10.65× faster |
| random.randint | 3 elements | 2,171.0 | 203.3 | 10.68× faster |
| isposinf | 3 elements | 1,017.5 | 95.2 | 10.69× faster |
| linalg.norm | 3 elements | 673.1 | 62.3 | 10.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,339.6 | 679.2 | 10.81× faster |
| 3D vector length (norm) | pre-existing rows | 675.7 | 62.3 | 10.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,354.5 | 583.0 | 10.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,375.0 | 583.0 | 10.93× faster |
| 2D vector length (norm) | pre-existing rows | 675.1 | 61.3 | 11.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,459.0 | 583.0 | 11.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,541.0 | 583.5 | 11.21× faster |
| mean | 3 elements | 1,395.2 | 122.9 | 11.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,135.6 | 182.7 | 11.69× faster |
| any | 1,024 elements | 1,494.6 | 126.9 | 11.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,966.7 | 1,245.8 | 12.01× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 122.9 | 12.10× faster |
| all | 3 elements | 1,062.0 | 86.1 | 12.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,812.5 | 458.0 | 12.69× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,591.7 | 204.1 | 12.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.5 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| unique: return counts | 8 elements | 4,339.5 | 337.5 | 12.86× faster |
| Output reuse: var | 8 × 3, float64 | 5,077.1 | 391.7 | 12.96× faster |
| determinant | 3 × 3 | 1,433.7 | 110.6 | 12.96× faster |
| linalg.det | 3 × 3 | 1,438.0 | 110.4 | 13.03× faster |
| roll | 3 elements | 3,329.2 | 250.2 | 13.31× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,329.1 | 175.0 | 13.31× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,575.0 | 562.5 | 13.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.5 | 458.0 | 13.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,208.5 | 458.0 | 13.56× faster |
| argwhere | 3 elements | 1,262.0 | 91.4 | 13.81× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,845.9 | 133.3 | 13.85× faster |
| Output reuse: std | 8 × 3, float64 | 5,393.7 | 387.5 | 13.92× faster |
| tile | 3 elements | 1,616.9 | 114.8 | 14.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 437.5 | 14.10× faster |
| normalize | 3 elements | 1,073.5 | 76.1 | 14.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,187.5 | 437.5 | 14.14× faster |
| linspace | 3 elements | 2,290.5 | 160.2 | 14.30× faster |
| Arguments: unique equal nan | 8 elements | 4,370.8 | 304.2 | 14.37× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,791.5 | 333.0 | 14.39× faster |
| 3D vector normalization | pre-existing rows | 1,105.0 | 76.6 | 14.43× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,268.8 | 1,877.0 | 14.53× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,495.8 | 1,875.0 | 14.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,917.0 | 333.0 | 14.77× faster |
| 2D vector normalization | pre-existing rows | 1,108.4 | 74.8 | 14.82× faster |
| Arguments: unique options | 8 elements | 7,550.0 | 508.3 | 14.85× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,472.9 | 1,843.7 | 14.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,537.5 | 1,845.8 | 14.92× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,200.0 | 333.3 | 15.60× faster |
| nanmax | 3 elements, finite/NaN | 1,509.6 | 96.7 | 15.61× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,775.0 | 816.7 | 15.64× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,856.2 | 433.4 | 15.82× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,334.0 | 333.0 | 16.02× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,925.1 | 1,604.1 | 16.16× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,075.0 | 1,604.2 | 16.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,417.0 | 333.0 | 16.27× faster |
| Arguments: var correction | 8 × 3, float64 | 5,160.5 | 316.7 | 16.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,479.5 | 334.0 | 16.41× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,236.0 | 1,656.9 | 16.44× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,479.0 | 333.0 | 16.45× faster |
| nanmin | 3 elements, finite/NaN | 1,514.2 | 91.0 | 16.64× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,114.6 | 304.2 | 16.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,539.5 | 1,575.0 | 16.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,667.0 | 333.0 | 17.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,770.5 | 333.0 | 17.33× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,518.8 | 316.7 | 17.43× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,391.7 | 1,570.9 | 17.44× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,493.7 | 302.1 | 18.19× faster |
| Arguments: std correction | 8 × 3, float64 | 5,466.6 | 300.0 | 18.22× faster |
| Array protocol: contains | 3 int64 elements | 960.8 | 50.5 | 19.03× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,791.6 | 704.2 | 19.58× faster |
| unique | 3 elements | 3,875.0 | 183.4 | 21.13× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,095.8 | 604.1 | 26.64× faster |
| std | 3 elements | 4,695.2 | 171.0 | 27.46× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,293.1 | 1,290.8 | 28.89× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,220.8 | 604.2 | 30.16× faster |
| unique: axis=0, return index | 8 × 2 | 13,162.5 | 433.4 | 30.37× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,179.2 | 5,429.1 | 31.53× faster |
| unique: axis=0, return counts | 512 × 2 | 126,510.4 | 3,927.0 | 32.22× faster |
| unique: axis=0, return counts | 8 × 2 | 14,918.8 | 441.6 | 33.78× faster |
| isclose | 3 elements | 7,385.0 | 213.7 | 34.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,110.4 | 4,004.2 | 35.24× faster |
| unique: axis=0, return index | 512 × 2 | 133,766.7 | 3,400.0 | 39.34× faster |
| allclose | 3 elements | 8,317.5 | 124.4 | 66.86× faster |
| 3D vector cross product | pre-existing rows | 9,547.0 | 80.9 | 118.01× faster |
| cross | 3 elements | 9,517.1 | 80.6 | 118.08× faster |
| Array protocol: repr | 3 int64 elements | 10,071.5 | 81.5 | 123.58× faster |
| coplanar | 4 points | 11,683.5 | 49.2 | 237.47× faster |
| coplanar | 1,024 points | 696,141.5 | 1,082.1 | 643.32× faster |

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
