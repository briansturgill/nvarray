# nvarray full benchmark (aarch64, linux)

**2026-12-16 09:03 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1982/1997**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **4.01× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: divmod partial out **NumPy wins** | 8 × 3, float64 | 800.1 | 2,160.4 | 2.70× slower |
| 2D all reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,487.5 | 5,658.0 | 2.27× slower |
| Arguments: add output broadcast **NumPy wins** | 8 × 3, float64 | 670.2 | 1,470.2 | 2.19× slower |
| 2D mean reduction **NumPy wins** | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,121.0 | 6,389.5 | 2.05× slower |
| Arguments: add casting unsafe **NumPy wins** | 8 × 3, float64 | 710.1 | 1,140.3 | 1.61× slower |
| Array protocol: pickle **NumPy wins** | 1,024 int64 elements | 3,805.2 | 4,732.2 | 1.24× slower |
| arccos **NumPy wins** | 3 elements | 208.0 | 255.0 | 1.23× slower |
| nvarray **NumPy wins** | 3 elements | 118.5 | 128.3 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 60.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 60.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.5 | 60.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 59.5 | 60.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 49.9 | 50.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.3 | 50.4 | 1.00× slower |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 783.0 | 783.0 | same speed |
| Arguments: index memoryview | 8 × 3, float64 | 935.2 | 930.2 | 1.01× faster |
| Arguments: array copy | 8 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 194.1 | 187.1 | 1.04× faster |
| Array method: tolist | 3 elements | 119.5 | 114.6 | 1.04× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 68,031.2 | 63,405.2 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,982.0 | 13,945.2 | 1.07× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,174.0 | 1,076.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 89.2 | 81.3 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,149.7 | 1,044.1 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,420.3 | 59,507.3 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,011.0 | 888.1 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,418.9 | 47,734.6 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,810.1 | 76,084.7 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 782.5 | 685.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 783.0 | 685.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.1 | 140.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 189.2 | 162.6 | 1.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 685.0 | 587.0 | 1.17× faster |
| Array method: reshape | 1,024 elements | 152.5 | 129.7 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.6 | 104.1 | 1.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,174.5 | 979.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,174.0 | 978.5 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,174.0 | 978.5 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,174.5 | 978.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 179.2 | 147.6 | 1.21× faster |
| Array protocol: reversed | 3 int64 elements | 246.3 | 202.8 | 1.21× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,076.5 | 880.0 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,566.0 | 1,272.0 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,467.0 | 1,174.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 978.5 | 783.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,468.0 | 1,174.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 978.0 | 782.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 102.9 | 81.1 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 700.2 | 550.3 | 1.27× faster |
| Array method: ravel | 3 elements | 102.9 | 80.8 | 1.27× faster |
| 3D vector negation | pre-existing rows | 230.6 | 180.5 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 881.0 | 685.0 | 1.29× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 881.0 | 685.0 | 1.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 570.1 | 440.2 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 250.0 | 1.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 782.0 | 587.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,170.0 | 878.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,174.0 | 881.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,174.0 | 881.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,174.5 | 881.0 | 1.33× faster |
| in-place power | 3 elements | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 783.0 | 587.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 783.0 | 587.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,174.0 | 880.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,174.0 | 880.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,174.5 | 880.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,175.0 | 880.0 | 1.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,175.0 | 880.0 | 1.34× faster |
| Array method: reshape | 3 elements | 151.6 | 112.9 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 190.0 | 140.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 7,045.0 | 5,187.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,664.0 | 1,223.5 | 1.36× faster |
| zeros | 1,024 elements | 177.9 | 130.3 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,073.0 | 781.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 783.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,076.0 | 783.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,073.0 | 780.5 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,073.0 | 780.5 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,153.0 | 1,565.5 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,077.0 | 783.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,077.0 | 783.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,077.0 | 783.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,073.0 | 780.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,076.0 | 782.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,487.0 | 3,219.0 | 1.39× faster |
| Output reuse: floor | 512 × 3, float64 | 420.1 | 300.2 | 1.40× faster |
| Output reuse: rint | 512 × 3, float64 | 420.1 | 300.2 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 2,739.0 | 1,957.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,055.0 | 1,468.0 | 1.40× faster |
| random.seed | seed value | 1,137.0 | 811.7 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,370.0 | 978.0 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,366.0 | 975.0 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,281.8 | 1,618.8 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,174.0 | 831.5 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,174.0 | 831.5 | 1.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,174.0 | 831.5 | 1.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 832.0 | 587.5 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,658.0 | 1,170.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,658.5 | 1,170.0 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 620.1 | 435.2 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 978.0 | 685.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 978.0 | 685.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 978.0 | 685.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 978.0 | 685.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 975.5 | 683.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 975.5 | 683.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 978.5 | 685.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 976.0 | 683.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 976.0 | 683.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 976.0 | 683.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 979.0 | 685.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 979.0 | 685.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 979.0 | 685.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 2,251.0 | 1,566.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,121.5 | 780.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,272.0 | 881.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,272.0 | 881.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,272.0 | 881.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,272.0 | 881.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 878.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 878.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,268.0 | 878.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.5 | 878.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,268.5 | 878.0 | 1.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,478.0 | 7,916.2 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.5 | 975.0 | 1.45× faster |
| Array method: transpose | 3 elements | 197.2 | 135.1 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,153.0 | 1,468.0 | 1.47× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 731.5 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,073.0 | 731.5 | 1.47× faster |
| empty | 3 elements | 112.8 | 76.5 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.1 | 270.2 | 1.48× faster |
| sqrt | 1,024 elements | 491.6 | 331.0 | 1.49× faster |
| fabs | 3 elements | 201.1 | 135.1 | 1.49× faster |
| empty | 1,024 elements | 138.9 | 93.1 | 1.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,722.7 | 7,837.9 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,170.0 | 781.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,170.0 | 781.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,170.0 | 781.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,170.0 | 781.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 880.0 | 587.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,174.0 | 783.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,174.0 | 783.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,348.0 | 1,566.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,174.0 | 783.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,174.0 | 783.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,174.0 | 783.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| nvarray | 1,024 elements | 172.3 | 114.9 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.0 | 780.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 900.0 | 600.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 900.0 | 600.0 | 1.50× faster |
| in-place left shift | 3 elements | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,174.0 | 782.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,174.0 | 782.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,175.0 | 783.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,175.0 | 783.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 881.0 | 587.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 881.0 | 587.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 881.0 | 587.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 881.0 | 587.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 881.0 | 587.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,174.5 | 782.5 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,174.0 | 782.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,174.0 | 782.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,171.0 | 780.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.0 | 780.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,171.0 | 780.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,171.0 | 780.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,171.0 | 780.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,171.0 | 780.0 | 1.50× faster |
| in-place mod | 3 elements | 901.0 | 600.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 901.0 | 600.0 | 1.50× faster |
| in-place right shift | 3 elements | 901.0 | 600.0 | 1.50× faster |
| integer less | 1,024 elements, int64 | 363.9 | 242.3 | 1.50× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.1 | 310.2 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 410.1 | 270.1 | 1.52× faster |
| zeros | 3 elements | 119.1 | 78.4 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 380.1 | 250.1 | 1.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,898.7 | 7,823.2 | 1.52× faster |
| float64 | scalar 3 | 106.1 | 69.6 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 290.1 | 190.1 | 1.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 829.5 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,268.0 | 829.5 | 1.53× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,268.5 | 829.5 | 1.53× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,272.0 | 831.5 | 1.53× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 829.5 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,251.0 | 1,468.0 | 1.53× faster |
| sqrt out | 512 elements | 420.8 | 274.0 | 1.54× faster |
| Output reuse: equal | 512 × 3, float64 | 540.1 | 350.2 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,663.0 | 1,076.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,023.0 | 1,951.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,024.0 | 1,951.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 310.1 | 200.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,877.5 | 1,853.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,365.0 | 878.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,370.0 | 881.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,370.0 | 881.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,366.0 | 878.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,366.0 | 878.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,366.0 | 878.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,366.0 | 878.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,366.0 | 878.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,365.0 | 877.0 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,370.0 | 880.0 | 1.56× faster |
| sinh | 3 elements | 217.1 | 139.1 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,219.5 | 780.5 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,223.5 | 783.0 | 1.56× faster |
| iterable | 3 elements | 96.1 | 61.5 | 1.56× faster |
| floor divide | 1,024 elements | 4,096.7 | 2,621.3 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,223.0 | 782.5 | 1.56× faster |
| multiply | 1,024 elements | 403.7 | 258.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 685.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 685.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,076.0 | 685.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| in-place power | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.5 | 685.0 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,076.5 | 685.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,077.0 | 685.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,077.0 | 685.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,077.0 | 685.0 | 1.57× faster |
| in-place bitwise or | 1,024 elements | 1,101.0 | 700.0 | 1.57× faster |
| sin out | 8 elements | 293.5 | 185.9 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 585.1 | 370.2 | 1.58× faster |
| Output reuse: ceil | 512 × 3, float64 | 420.1 | 265.2 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,251.0 | 1,419.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,634.0 | 1,658.0 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 395.0 | 248.5 | 1.59× faster |
| ndim | 3 elements | 137.6 | 86.5 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 430.1 | 270.0 | 1.59× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,565.0 | 978.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,174.0 | 733.5 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,174.0 | 733.5 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,174.5 | 733.5 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,174.5 | 733.5 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 71,725.5 | 44,621.0 | 1.61× faster |
| Output reuse: degrees | 8 × 3, float64 | 290.1 | 180.0 | 1.61× faster |
| array | 3 elements | 200.0 | 124.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,055.0 | 1,272.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.1 | 210.1 | 1.62× faster |
| random.rand | 1,024 elements | 3,690.7 | 2,279.5 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,935.0 | 1,810.5 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,268.0 | 781.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,268.0 | 781.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 781.0 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 476.9 | 293.7 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,272.0 | 783.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,272.0 | 783.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,272.0 | 783.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,268.0 | 780.5 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,268.0 | 780.0 | 1.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 475.6 | 291.6 | 1.63× faster |
| exp | 3 elements | 204.1 | 125.1 | 1.63× faster |
| integer less equal | 1,024 elements, int64 | 365.9 | 224.0 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 552.4 | 338.0 | 1.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,244.0 | 1,370.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,998.0 | 4,877.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,121.5 | 683.0 | 1.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,121.5 | 683.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,487.0 | 2,731.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,251.0 | 1,370.0 | 1.64× faster |
| deg2rad | 3 elements | 199.0 | 121.1 | 1.64× faster |
| less equal | 1,024 elements | 379.2 | 230.7 | 1.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,244.0 | 1,365.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,462.0 | 5,755.0 | 1.64× faster |
| equal | 1,024 elements | 367.9 | 223.7 | 1.64× faster |
| isinf | 1,024 elements | 310.2 | 188.6 | 1.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 464.6 | 282.1 | 1.65× faster |
| radians | 3 elements | 201.6 | 122.4 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.5 | 829.0 | 1.65× faster |
| greater equal | 1,024 elements | 370.1 | 224.6 | 1.65× faster |
| integer greater equal | 1,024 elements, int64 | 370.4 | 223.9 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,348.0 | 1,418.5 | 1.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 700.1 | 420.3 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,463.0 | 878.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 750.2 | 450.2 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 979.0 | 587.5 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 979.0 | 587.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 979.0 | 587.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 979.0 | 587.0 | 1.67× faster |
| greater | 1,024 elements | 376.0 | 225.2 | 1.67× faster |
| less | 1,024 elements | 375.2 | 224.5 | 1.67× faster |
| arctan | 1,024 elements | 3,143.7 | 1,879.5 | 1.67× faster |
| integer greater | 1,024 elements, int64 | 370.7 | 221.6 | 1.67× faster |
| Output reuse: arctan | 8 × 3, float64 | 335.0 | 200.0 | 1.68× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,550.9 | 2,716.5 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,170.0 | 5,462.0 | 1.68× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 2,642.0 | 1,566.0 | 1.69× faster |
| sqrt out | 8 elements | 264.2 | 156.6 | 1.69× faster |
| bitwise and | 1,024 elements | 436.0 | 258.4 | 1.69× faster |
| Output reuse: ceil | 8 × 3, float64 | 270.1 | 160.0 | 1.69× faster |
| Output reuse: signbit | 8 × 3, float64 | 270.1 | 160.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 635.5 | 1.69× faster |
| Output reuse: square | 8 × 3, float64 | 280.1 | 165.0 | 1.70× faster |
| ndim | 1,024 elements | 144.6 | 85.1 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 510.1 | 300.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,066.0 | 1,213.6 | 1.70× faster |
| where(condition): 1d | 8 elements | 283.8 | 166.3 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 574.9 | 336.5 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 530.1 | 310.1 | 1.71× faster |
| log2 | 3 elements | 207.1 | 121.1 | 1.71× faster |
| isnan | 1,024 elements | 319.2 | 186.6 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 386.3 | 225.8 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,267.0 | 5,413.5 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 683.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,170.0 | 683.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 683.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,170.0 | 683.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 683.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 683.0 | 1.71× faster |
| integer less equal | 3 elements, int64 | 219.8 | 128.3 | 1.71× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.0 | 245.1 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.0 | 685.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,174.0 | 685.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,174.0 | 685.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.0 | 685.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,174.0 | 685.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,174.0 | 685.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,174.0 | 685.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,174.0 | 685.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,174.0 | 685.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,174.0 | 685.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,174.0 | 685.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,174.0 | 685.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,171.0 | 683.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,171.0 | 683.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,171.0 | 683.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,171.0 | 683.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.5 | 685.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,174.5 | 685.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,175.0 | 685.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,174.5 | 684.5 | 1.72× faster |
| trunc | 3 elements | 239.6 | 139.6 | 1.72× faster |
| mod | 3 elements | 228.9 | 133.2 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 440.1 | 255.1 | 1.73× faster |
| remainder | 3 elements | 230.7 | 133.7 | 1.73× faster |
| arcsin | 3 elements | 216.1 | 125.1 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 383.6 | 222.0 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 385.7 | 223.0 | 1.73× faster |
| Array method: copy | 3 elements | 157.4 | 91.0 | 1.73× faster |
| integer subtract | 3 elements, int64 | 217.3 | 125.4 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,536.0 | 1,463.0 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,536.0 | 1,463.0 | 1.73× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,272.0 | 733.5 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 442.2 | 254.1 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 389.6 | 223.7 | 1.74× faster |
| rint | 1,024 elements | 372.8 | 213.7 | 1.74× faster |
| arcsinh | 1,024 elements | 6,023.3 | 3,446.4 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.0 | 781.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,365.5 | 781.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,366.0 | 781.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,366.0 | 781.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,366.0 | 781.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 350.1 | 200.1 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,048.0 | 1,170.5 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,370.0 | 783.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,370.0 | 783.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,370.0 | 783.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,370.0 | 783.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,370.0 | 783.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,370.0 | 783.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,370.0 | 783.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,370.0 | 783.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,370.0 | 783.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,370.0 | 783.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,365.0 | 780.0 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: sign | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: invert | 8 × 3, int64 | 280.0 | 160.0 | 1.75× faster |
| Arguments: bincount weights | 512 elements | 840.2 | 480.1 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,366.0 | 780.5 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 630.1 | 360.0 | 1.75× faster |
| Output reuse: concatenate | 8 × 3, float64 | 525.1 | 300.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,027.5 | 587.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,027.5 | 587.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,365.5 | 780.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,370.0 | 782.5 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,370.0 | 782.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,048.5 | 1,170.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,366.0 | 780.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,049.0 | 1,170.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,366.0 | 780.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,370.0 | 782.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,370.0 | 782.0 | 1.75× faster |
| bitwise or | 1,024 elements | 458.9 | 261.5 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 445.5 | 253.7 | 1.76× faster |
| Output reuse: divmod | 8 × 3, float64 | 720.2 | 410.1 | 1.76× faster |
| divide | 1,024 elements | 432.4 | 245.7 | 1.76× faster |
| Array method: all | 1,024 elements | 718.3 | 407.4 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,001.7 | 5,102.8 | 1.76× faster |
| integer add | 3 elements, int64 | 216.6 | 122.7 | 1.77× faster |
| Array method: copy | 1,024 elements | 309.6 | 175.2 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,251.0 | 1,272.0 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,244.0 | 1,268.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,244.0 | 1,268.0 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,244.0 | 1,268.0 | 1.77× faster |
| fmax | 1,024 elements | 416.4 | 234.7 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,348.0 | 1,321.0 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,561.0 | 878.0 | 1.78× faster |
| Output reuse: greater equal | 512 × 3, float64 | 535.1 | 300.2 | 1.78× faster |
| operator.xor | 1,024 elements | 452.5 | 253.7 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,446.0 | 1,370.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,446.0 | 1,370.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.5 | 685.0 | 1.79× faster |
| float64 | scalar 1,024 | 124.6 | 69.6 | 1.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,296.0 | 5,186.0 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 520.1 | 290.1 | 1.79× faster |
| not equal | 1,024 elements | 401.8 | 223.4 | 1.80× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.1 | 150.1 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,512.0 | 1,951.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,634.0 | 1,463.0 | 1.80× faster |
| concatenate | 1,024 elements | 600.3 | 333.2 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,291.5 | 4,584.5 | 1.81× faster |
| Output reuse: logical not | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| degrees | 3 elements | 203.2 | 112.0 | 1.81× faster |
| Array method: flatten | 1,024 elements | 295.7 | 162.9 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,375.5 | 1,859.0 | 1.82× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.0 | 190.0 | 1.82× faster |
| copy | 1,024 elements | 414.2 | 228.1 | 1.82× faster |
| integer multiply | 3 elements, int64 | 205.1 | 112.8 | 1.82× faster |
| divide | 3 elements | 220.3 | 121.0 | 1.82× faster |
| true divide | 3 elements | 220.7 | 121.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,034.0 | 1,663.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,194.0 | 4,487.0 | 1.83× faster |
| Output reuse: fmax | 512 × 3, float64 | 750.1 | 410.2 | 1.83× faster |
| iterable | 1,024 elements | 112.6 | 61.5 | 1.83× faster |
| Output reuse: sqrt | 8 × 3, float64 | 275.0 | 150.1 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,076.5 | 587.5 | 1.83× faster |
| Output reuse: exp | 8 × 3, float64 | 330.1 | 180.1 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 587.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,076.0 | 587.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,076.0 | 587.0 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,076.0 | 587.0 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,076.0 | 587.0 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,076.0 | 587.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,077.0 | 587.5 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,077.0 | 587.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,077.0 | 587.0 | 1.83× faster |
| rad2deg | 3 elements | 203.8 | 111.0 | 1.84× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.1 | 370.2 | 1.84× faster |
| arcsinh | 3 elements | 256.6 | 139.6 | 1.84× faster |
| Arguments: take clip | 512 × 3, float64 | 1,620.4 | 880.2 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 350.1 | 190.0 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 350.1 | 190.0 | 1.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,174.0 | 636.5 | 1.84× faster |
| empty like | 3 elements | 179.1 | 97.1 | 1.84× faster |
| in-place right shift | 1,024 elements | 1,200.0 | 650.5 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,348.0 | 1,272.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,175.0 | 636.5 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,341.0 | 1,268.0 | 1.85× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 270.2 | 1.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 500.1 | 270.1 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,754.5 | 5,268.0 | 1.85× faster |
| rint | 3 elements | 231.7 | 125.1 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 412.3 | 222.5 | 1.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,268.0 | 683.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,268.0 | 683.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,268.0 | 683.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 683.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,272.0 | 685.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,544.0 | 1,370.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,272.0 | 685.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,272.0 | 685.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,272.0 | 685.0 | 1.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,544.0 | 1,370.0 | 1.86× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,753.7 | 3,092.1 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 540.1 | 290.2 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 540.1 | 290.2 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 540.1 | 290.2 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,266.5 | 4,974.0 | 1.86× faster |
| true divide | 1,024 elements | 390.0 | 209.3 | 1.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 280.0 | 150.1 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 280.1 | 150.1 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 280.1 | 150.1 | 1.87× faster |
| Output reuse: sign | 512 × 3, float64 | 840.2 | 450.2 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,365.5 | 731.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,731.0 | 1,463.0 | 1.87× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,773.2 | 3,092.2 | 1.87× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,740.0 | 1,467.5 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 280.1 | 150.0 | 1.87× faster |
| Output reuse: negative | 8 × 3, float64 | 280.1 | 150.0 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 280.1 | 150.0 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,732.0 | 1,463.0 | 1.87× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 17,907.0 | 9,589.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,389.0 | 4,487.5 | 1.87× faster |
| subtract | 1,024 elements | 417.6 | 223.3 | 1.87× faster |
| fmin | 1,024 elements | 429.9 | 229.7 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,467.0 | 783.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 750.1 | 400.3 | 1.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,194.5 | 1,171.0 | 1.87× faster |
| maximum | 1,024 elements | 379.0 | 202.2 | 1.87× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,468.0 | 783.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,927.0 | 1,560.0 | 1.88× faster |
| floor divide | 3 elements | 215.9 | 114.9 | 1.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 620.1 | 330.0 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 214.4 | 113.9 | 1.88× faster |
| fromiter | 3 elements | 383.8 | 203.7 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 409.4 | 217.2 | 1.88× faster |
| Output reuse: log | 8 × 3, float64 | 340.1 | 180.1 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 340.1 | 180.0 | 1.89× faster |
| copy | 3 elements | 266.1 | 140.6 | 1.89× faster |
| minimum | 1,024 elements | 397.1 | 209.6 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Output reuse: expm1 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,877.0 | 4,682.0 | 1.90× faster |
| Array method: astype | 3 elements | 201.9 | 106.4 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,853.0 | 975.5 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,267.0 | 4,878.0 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 760.2 | 400.1 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 570.2 | 300.1 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,560.5 | 2,926.0 | 1.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,776.0 | 934.5 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,853.0 | 975.0 | 1.90× faster |
| bitwise xor | 1,024 elements | 489.3 | 257.3 | 1.90× faster |
| integer operator.greater equal | 1,024 elements, int64 | 406.4 | 213.7 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,975.5 | 1,561.0 | 1.91× faster |
| integer minimum | 1,024 elements, int64 | 412.8 | 216.5 | 1.91× faster |
| log1p | 3 elements | 243.6 | 127.6 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,251.0 | 1,174.0 | 1.92× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.1 | 260.2 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,439.0 | 1,268.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,439.0 | 1,268.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,439.0 | 1,268.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,439.0 | 1,268.0 | 1.92× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,223.5 | 636.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,568.0 | 5,480.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,642.0 | 1,370.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,642.0 | 1,370.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,633.0 | 1,365.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,634.0 | 1,365.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,634.0 | 1,365.0 | 1.93× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,413.0 | 4,877.0 | 1.93× faster |
| arctan | 3 elements | 203.1 | 105.1 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.1 | 150.1 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,033.0 | 1,566.0 | 1.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,516.5 | 783.0 | 1.94× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,461.5 | 4,877.0 | 1.94× faster |
| atleast 1d | 1,024 elements | 175.6 | 90.5 | 1.94× faster |
| indices | 32 × 32 | 2,208.4 | 1,137.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,219.0 | 1,658.0 | 1.94× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 505.1 | 260.0 | 1.94× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 700.1 | 360.2 | 1.94× faster |
| exp | 1,024 elements | 3,103.2 | 1,594.9 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.1 | 200.1 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| arctan2 | 3 elements | 237.9 | 121.7 | 1.95× faster |
| logical xor | 3 elements | 226.4 | 115.8 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 315.3 | 161.1 | 1.96× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,487.5 | 1,268.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.5 | 1,272.0 | 1.96× faster |
| integer divmod | 3 elements, int64 | 492.9 | 250.9 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,082.5 | 1,565.0 | 1.97× faster |
| atleast 1d | 3 elements | 179.6 | 91.1 | 1.97× faster |
| integer operator.add | 3 elements, int64 | 245.9 | 124.7 | 1.97× faster |
| Output reuse: sinh | 8 × 3, float64 | 395.1 | 200.0 | 1.98× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.1 | 450.2 | 1.98× faster |
| random.uniform | 1,024 elements | 4,655.6 | 2,349.6 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 347.2 | 174.6 | 1.99× faster |
| in-place floor divide | 3 elements | 1,100.0 | 550.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,348.0 | 1,174.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,731.0 | 1,366.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 360.1 | 180.1 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,613.0 | 8,807.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,146.0 | 1,073.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 975.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,536.0 | 1,268.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,566.0 | 783.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,370.0 | 685.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,370.0 | 685.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,370.0 | 685.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,174.0 | 587.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,566.0 | 783.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,348.0 | 1,174.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,174.0 | 587.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 470.1 | 235.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 460.1 | 230.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.1 | 205.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,853.5 | 926.5 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,927.0 | 1,463.0 | 2.00× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,346.3 | 3,171.7 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,175.0 | 587.0 | 2.00× faster |
| expm1 | 1,024 elements | 3,469.4 | 1,731.0 | 2.00× faster |
| Output reuse: clip | 512 × 3, float64 | 1,685.3 | 840.5 | 2.01× faster |
| square | 1,024 elements | 336.2 | 167.6 | 2.01× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,245.2 | 620.2 | 2.01× faster |
| logical or | 1,024 elements | 693.2 | 345.2 | 2.01× faster |
| right shift | 3 elements | 224.7 | 111.7 | 2.01× faster |
| log | 3 elements | 206.6 | 102.6 | 2.01× faster |
| left shift | 3 elements | 223.1 | 110.7 | 2.02× faster |
| operator.divmod | 3 elements | 535.0 | 265.0 | 2.02× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,047.0 | 518.6 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,455.5 | 1,709.9 | 2.02× faster |
| Array method: min | 1,024 elements | 428.5 | 211.7 | 2.02× faster |
| isscalar | 3 elements | 490.9 | 242.2 | 2.03× faster |
| bitwise xor | 3 elements | 223.1 | 110.0 | 2.03× faster |
| logical or | 3 elements | 229.2 | 113.0 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,975.5 | 1,463.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,584.5 | 1,268.0 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,585.0 | 1,268.0 | 2.04× faster |
| logical and | 1,024 elements | 709.1 | 347.1 | 2.04× faster |
| add | 1,024 elements | 426.4 | 208.6 | 2.04× faster |
| 2D vector component-wise division | pre-existing rows | 244.8 | 119.7 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,779.0 | 4,292.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,779.0 | 4,292.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,804.5 | 1,854.0 | 2.05× faster |
| Output reuse: exp | 512 × 3, float64 | 4,630.9 | 2,256.3 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 22,115.0 | 10,764.0 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 380.1 | 185.0 | 2.05× faster |
| bitwise or | 3 elements | 222.8 | 108.4 | 2.06× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.1 | 180.0 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,503.5 | 6,556.5 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,828.5 | 2,341.0 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 246.9 | 119.7 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,024.0 | 1,463.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,024.0 | 1,463.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,024.0 | 1,463.0 | 2.07× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,316.1 | 636.1 | 2.07× faster |
| isfinite | 1,024 elements | 304.7 | 147.1 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,486.0 | 4,096.5 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,838.0 | 1,370.0 | 2.07× faster |
| operator.floordiv | 3 elements | 236.3 | 114.0 | 2.07× faster |
| fmax | 3 elements | 227.2 | 109.6 | 2.07× faster |
| floor | 1,024 elements | 353.7 | 170.5 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,642.0 | 1,273.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,633.0 | 1,268.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,633.0 | 1,268.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,633.5 | 1,268.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,642.0 | 1,272.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,642.0 | 1,272.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,634.0 | 1,268.0 | 2.08× faster |
| integer remainder | 3 elements, int64 | 208.7 | 100.4 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,536.0 | 1,219.5 | 2.08× faster |
| integer power | 3 elements, int64 | 222.8 | 107.1 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 225.1 | 108.2 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,730.5 | 4,195.0 | 2.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,223.5 | 587.5 | 2.08× faster |
| Output reuse: tan | 512 × 3, float64 | 5,776.1 | 2,771.6 | 2.08× faster |
| bitwise and | 3 elements | 224.4 | 107.6 | 2.09× faster |
| sign | 1,024 elements | 635.5 | 304.7 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,001.0 | 2,391.4 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,244.0 | 1,073.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,244.0 | 1,073.0 | 2.09× faster |
| expm1 | 3 elements | 224.1 | 107.1 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,268.0 | 1,560.0 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,049.0 | 976.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,096.5 | 1,951.0 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,995.4 | 950.2 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,049.0 | 975.5 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,975.5 | 1,414.5 | 2.10× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,482.5 | 704.6 | 2.10× faster |
| integer add | 1,024 elements, int64 | 443.8 | 210.9 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.1 | 190.0 | 2.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.1 | 190.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,657.0 | 4,584.5 | 2.11× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.1 | 185.0 | 2.11× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.0 | 180.1 | 2.11× faster |
| abs | 1,024 elements | 346.9 | 164.4 | 2.11× faster |
| ceil | 1,024 elements | 350.1 | 165.8 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,854.0 | 878.0 | 2.11× faster |
| absolute | 1,024 elements | 347.6 | 164.6 | 2.11× faster |
| log1p | 1,024 elements | 4,517.5 | 2,138.2 | 2.11× faster |
| isscalar | 1,024 elements | 513.9 | 243.2 | 2.11× faster |
| equal | 3 elements | 213.1 | 100.8 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.1 | 420.1 | 2.12× faster |
| sin | 3 elements | 207.3 | 97.8 | 2.12× faster |
| Array method: astype | 1,024 elements | 421.2 | 198.5 | 2.12× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,831.0 | 7,926.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,389.0 | 3,950.5 | 2.12× faster |
| minimum | 3 elements | 223.4 | 105.2 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,316.5 | 1,561.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,327.0 | 1,565.5 | 2.13× faster |
| integer pow | 3 elements, int64 | 242.6 | 113.9 | 2.13× faster |
| copysign | 3 elements | 235.7 | 110.6 | 2.13× faster |
| trunc | 1,024 elements | 401.2 | 188.1 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,121.0 | 1,463.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,121.0 | 1,463.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,121.0 | 1,463.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,121.0 | 1,463.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,121.0 | 1,463.0 | 2.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,280.3 | 600.1 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,122.0 | 1,463.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,122.0 | 1,463.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,122.0 | 1,463.0 | 2.13× faster |
| integer maximum | 3 elements, int64 | 224.8 | 105.3 | 2.13× faster |
| tan | 3 elements | 206.2 | 96.5 | 2.14× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,325.2 | 620.1 | 2.14× faster |
| integer operator.subtract | 3 elements, int64 | 241.1 | 112.8 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,024.0 | 1,414.5 | 2.14× faster |
| negative | 1,024 elements | 355.7 | 166.2 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,468.0 | 685.0 | 2.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,404.0 | 2,055.0 | 2.14× faster |
| mod | 1,024 elements | 4,144.6 | 1,932.8 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 362.1 | 168.7 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,097.5 | 976.0 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,097.5 | 975.0 | 2.15× faster |
| integer minimum | 3 elements, int64 | 226.2 | 105.1 | 2.15× faster |
| right shift | 1,024 elements | 512.7 | 238.2 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,731.0 | 1,268.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,731.0 | 1,268.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,731.0 | 1,268.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,740.0 | 1,272.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,740.0 | 1,272.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,732.0 | 1,268.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,732.0 | 1,268.0 | 2.15× faster |
| frombuffer.writable | 1,024 elements | 157.6 | 73.1 | 2.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,999.0 | 1,853.0 | 2.16× faster |
| integer not equal | 3 elements, int64 | 214.6 | 99.4 | 2.16× faster |
| copysign | 1,024 elements | 664.6 | 307.8 | 2.16× faster |
| column stack | 1,024 elements | 1,581.9 | 732.4 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,634.0 | 1,219.5 | 2.16× faster |
| frombuffer.writable | 3 elements | 158.1 | 73.1 | 2.16× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.1 | 300.1 | 2.17× faster |
| invert | 3 elements | 201.9 | 93.2 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,272.0 | 587.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,272.0 | 587.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,272.0 | 587.0 | 2.17× faster |
| cos | 3 elements | 208.3 | 96.1 | 2.17× faster |
| integer mod | 3 elements, int64 | 225.0 | 103.8 | 2.17× faster |
| left shift | 1,024 elements | 475.5 | 219.2 | 2.17× faster |
| Output reuse: right shift | 512 × 3, int64 | 695.2 | 320.2 | 2.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,511.5 | 2,536.0 | 2.17× faster |
| Output reuse: power | 512 × 3, float64 | 9,556.9 | 4,382.4 | 2.18× faster |
| bool | scalar 1,024 | 161.6 | 74.1 | 2.18× faster |
| logical not | 1,024 elements | 620.9 | 284.4 | 2.18× faster |
| square | 3 elements | 203.1 | 93.0 | 2.18× faster |
| Output reuse: invert | 512 × 3, int64 | 590.1 | 270.2 | 2.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 919.8 | 420.8 | 2.19× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,599.0 | 2,103.5 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,925.3 | 880.2 | 2.19× faster |
| logical and | 3 elements | 231.9 | 106.0 | 2.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.1 | 210.0 | 2.19× faster |
| greater | 3 elements | 227.0 | 103.6 | 2.19× faster |
| isnan | 3 elements | 204.1 | 93.1 | 2.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.0 | 180.1 | 2.19× faster |
| fmin | 3 elements | 237.2 | 108.1 | 2.19× faster |
| integer less | 3 elements, int64 | 218.4 | 99.5 | 2.19× faster |
| bitwise invert | 3 elements | 196.0 | 89.2 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,146.0 | 976.0 | 2.20× faster |
| size | 1,024 elements | 200.1 | 91.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,219.0 | 1,463.0 | 2.20× faster |
| Array method: max | 1,024 elements | 448.6 | 203.8 | 2.20× faster |
| integer equal | 3 elements, int64 | 226.1 | 102.4 | 2.21× faster |
| unravel index | 3 elements | 445.4 | 201.2 | 2.21× faster |
| not equal | 3 elements | 225.7 | 101.9 | 2.21× faster |
| integer greater | 3 elements, int64 | 225.2 | 101.6 | 2.22× faster |
| empty like | 1,024 elements | 208.6 | 94.1 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,877.0 | 3,999.5 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 227.3 | 102.4 | 2.22× faster |
| integer operator.add | 1,024 elements, int64 | 424.1 | 190.9 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.1 | 180.0 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.2 | 400.1 | 2.22× faster |
| operator.right shift | 3 elements | 243.3 | 109.2 | 2.23× faster |
| less equal | 3 elements | 230.5 | 103.4 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,658.0 | 2,537.0 | 2.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,828.0 | 1,268.0 | 2.23× faster |
| sum method: out | 8 × 4 × 3, float64 | 851.3 | 381.6 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,135.1 | 508.8 | 2.23× faster |
| interp.periodic | 1,024 elements | 21,055.8 | 9,434.7 | 2.23× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 815.1 | 365.2 | 2.23× faster |
| bitwise not | 3 elements | 201.7 | 90.3 | 2.23× faster |
| maximum | 3 elements | 206.7 | 92.5 | 2.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,854.0 | 829.0 | 2.24× faster |
| less | 3 elements | 230.9 | 103.2 | 2.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,584.5 | 2,048.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,731.0 | 1,219.5 | 2.24× faster |
| operator.right shift | 1,024 elements | 523.7 | 233.8 | 2.24× faster |
| integer negative | 3 elements, int64 | 203.7 | 90.9 | 2.24× faster |
| signbit | 1,024 elements | 291.7 | 130.1 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,852.0 | 4,389.5 | 2.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,756.0 | 781.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,072.5 | 1,366.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,762.0 | 783.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,321.0 | 587.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,642.0 | 1,174.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,146.0 | 2,731.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,756.0 | 780.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,756.0 | 780.0 | 2.25× faster |
| operator.left shift | 3 elements | 244.9 | 108.5 | 2.26× faster |
| isinf | 3 elements | 208.1 | 92.1 | 2.26× faster |
| sqrt | 3 elements | 198.4 | 87.8 | 2.26× faster |
| Output reuse: power | 8 × 3, float64 | 520.1 | 230.1 | 2.26× faster |
| concatenate | 3 elements | 377.2 | 166.6 | 2.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,316.0 | 1,463.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,317.0 | 1,463.0 | 2.27× faster |
| squeeze | 1 × 16 × 64 | 214.6 | 94.6 | 2.27× faster |
| signbit | 3 elements | 205.6 | 90.6 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,438.0 | 1,073.0 | 2.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 4,878.0 | 2,146.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,446.0 | 1,076.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,446.0 | 1,076.0 | 2.27× faster |
| log10 | 3 elements | 248.1 | 109.1 | 2.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,999.5 | 878.0 | 2.28× faster |
| Output reuse: add | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer abs | 3 elements, int64 | 201.5 | 88.3 | 2.28× faster |
| integer operator.bitwise or | 3 elements, int64 | 241.7 | 105.9 | 2.28× faster |
| isfinite | 3 elements | 210.1 | 92.0 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,121.0 | 1,366.0 | 2.28× faster |
| operator.xor | 3 elements | 241.1 | 105.5 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,131.0 | 1,370.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,047.0 | 4,389.0 | 2.29× faster |
| divmod | 1,024 elements | 4,752.5 | 2,075.0 | 2.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 919.8 | 401.2 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.1 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.1 | 170.1 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.1 | 170.1 | 2.29× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.1 | 170.1 | 2.29× faster |
| integer operator.bitwise and | 3 elements, int64 | 240.4 | 104.8 | 2.29× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,244.0 | 976.0 | 2.30× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 249.7 | 108.6 | 2.30× faster |
| Arguments: transpose axes | 512 × 3, float64 | 460.1 | 200.1 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,243.5 | 975.5 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,243.0 | 975.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,244.0 | 975.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,244.0 | 975.0 | 2.30× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.2 | 360.2 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.1 | 360.1 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,926.0 | 1,268.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,936.0 | 1,272.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,804.5 | 780.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,804.5 | 780.0 | 2.31× faster |
| integer absolute | 3 elements, int64 | 203.6 | 88.0 | 2.31× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,621.0 | 1,565.0 | 2.31× faster |
| operator.left shift | 1,024 elements | 497.5 | 215.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 4,292.0 | 1,854.0 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 242.4 | 104.4 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,876.5 | 4,682.0 | 2.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 4,535.5 | 1,951.0 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 243.2 | 104.6 | 2.33× faster |
| vstack | 1,024 elements | 1,387.8 | 596.8 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 400.3 | 172.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,657.0 | 4,145.0 | 2.33× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,085.0 | 5,186.5 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 243.6 | 104.5 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,048.0 | 878.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,055.0 | 881.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,828.0 | 2,927.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,425.0 | 1,468.0 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 400.4 | 171.6 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,731.0 | 1,170.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,055.0 | 880.0 | 2.34× faster |
| integer operator.negative | 3 elements, int64 | 203.4 | 87.0 | 2.34× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,311.1 | 2,271.3 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,476.9 | 4,052.2 | 2.34× faster |
| result type | 1,024 elements | 151.4 | 64.7 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,047.0 | 4,292.0 | 2.34× faster |
| result type | 3 elements | 151.2 | 64.5 | 2.34× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.1 | 260.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,975.5 | 1,268.0 | 2.35× faster |
| integer positive | 3 elements, int64 | 201.7 | 85.9 | 2.35× faster |
| fmin.different | 1,024 elements | 411.4 | 175.2 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,292.5 | 975.0 | 2.35× faster |
| integer operator.not equal | 3 elements, int64 | 245.6 | 104.3 | 2.35× faster |
| arccos | 1,024 elements | 3,628.6 | 1,540.6 | 2.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,170.0 | 2,194.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,219.0 | 1,366.0 | 2.36× faster |
| integer operator.greater equal | 3 elements, int64 | 223.4 | 94.8 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,242.5 | 4,341.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,536.0 | 1,073.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,536.0 | 1,073.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,536.0 | 1,073.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,536.0 | 1,073.0 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 241.8 | 102.3 | 2.36× faster |
| 2D vector absolute value | pre-existing rows | 204.0 | 86.2 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,463.0 | 1,463.0 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 397.8 | 168.0 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,121.0 | 1,317.0 | 2.37× faster |
| where(condition): 2d | 8 × 2 | 499.0 | 210.4 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,876.0 | 4,585.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,853.5 | 781.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,854.0 | 781.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,854.0 | 781.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,859.0 | 783.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,859.0 | 783.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,853.5 | 780.5 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,854.0 | 780.5 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,854.0 | 780.5 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,854.0 | 780.5 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,854.0 | 780.5 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,853.0 | 780.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,853.0 | 780.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,853.0 | 780.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,853.5 | 780.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,853.5 | 780.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,853.5 | 780.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,853.5 | 780.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,854.0 | 780.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,854.0 | 780.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,854.0 | 780.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,854.0 | 780.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,854.0 | 780.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,854.0 | 780.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,854.0 | 780.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,854.0 | 780.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,854.0 | 780.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,854.0 | 780.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,859.5 | 782.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,584.0 | 3,609.0 | 2.38× faster |
| negative | 3 elements | 204.1 | 85.7 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,023.5 | 1,268.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,024.0 | 1,268.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,024.0 | 1,268.0 | 2.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,173.0 | 7,192.5 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,730.0 | 4,487.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,267.5 | 1,366.0 | 2.39× faster |
| positive | 3 elements | 204.7 | 85.4 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,341.0 | 976.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,341.0 | 976.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,341.0 | 976.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,341.0 | 976.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,512.0 | 1,464.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,349.0 | 979.0 | 2.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,520.5 | 1,050.2 | 2.40× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,568.0 | 4,403.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,534.5 | 4,389.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,511.5 | 1,463.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,511.5 | 1,463.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,512.0 | 1,463.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,512.0 | 1,463.0 | 2.40× faster |
| abs | 3 elements | 203.4 | 84.5 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 415.8 | 172.7 | 2.41× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,170.0 | 2,146.0 | 2.41× faster |
| shape | 3 elements | 170.1 | 70.5 | 2.41× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,723.0 | 9,002.0 | 2.41× faster |
| logical not | 3 elements | 207.6 | 86.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 210.4 | 87.1 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,486.0 | 3,512.0 | 2.42× faster |
| atleast 2d | 3 elements | 348.2 | 144.1 | 2.42× faster |
| log | 1,024 elements | 3,298.3 | 1,364.8 | 2.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,658.0 | 2,341.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,243.0 | 926.5 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,072.5 | 1,268.0 | 2.42× faster |
| absolute | 3 elements | 205.8 | 84.8 | 2.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,326.5 | 1,370.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,327.0 | 1,370.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,327.0 | 1,370.0 | 2.43× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,131.1 | 2,111.2 | 2.43× faster |
| integer operator.multiply | 3 elements, int64 | 264.8 | 108.9 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,902.5 | 781.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,902.5 | 781.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,902.5 | 781.0 | 2.44× faster |
| integer operator.greater | 3 elements, int64 | 250.8 | 102.9 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,901.5 | 780.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,902.0 | 780.0 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,816.5 | 1,565.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,805.0 | 1,560.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,902.5 | 780.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,902.5 | 780.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,902.5 | 780.0 | 2.44× faster |
| power | 1,024 elements | 6,355.6 | 2,598.4 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,315.5 | 3,804.0 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,642.0 | 1,077.0 | 2.45× faster |
| pow | 1,024 elements | 6,360.2 | 2,592.1 | 2.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,633.0 | 1,073.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,642.0 | 1,076.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,634.0 | 1,073.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,634.0 | 1,073.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,778.5 | 4,390.0 | 2.46× faster |
| invert | 1,024 elements | 408.6 | 166.1 | 2.46× faster |
| integer operator.invert | 3 elements, int64 | 218.2 | 88.7 | 2.46× faster |
| operator.floordiv | 1,024 elements | 1,047.6 | 425.8 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,121.0 | 1,268.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,121.0 | 1,268.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,131.0 | 1,272.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,364.5 | 3,804.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,131.5 | 1,272.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,122.0 | 1,268.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,122.0 | 1,268.0 | 2.46× faster |
| arcsin | 1,024 elements | 3,822.1 | 1,551.9 | 2.46× faster |
| power | 3 elements | 238.3 | 96.7 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,620.0 | 1,468.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,609.0 | 1,463.0 | 2.47× faster |
| bitwise invert | 1,024 elements | 407.6 | 165.2 | 2.47× faster |
| atleast 2d | 1,024 elements | 329.7 | 133.6 | 2.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,370.5 | 960.5 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,354.0 | 1,761.0 | 2.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,074.0 | 433.8 | 2.48× faster |
| pow | 3 elements | 239.4 | 96.6 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 7,023.0 | 2,829.0 | 2.48× faster |
| bitwise not | 1,024 elements | 414.2 | 166.6 | 2.49× faster |
| arange | 3 elements | 244.0 | 98.1 | 2.49× faster |
| Output reuse: copysign | 512 × 3, float64 | 935.1 | 375.2 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 422.0 | 169.2 | 2.49× faster |
| sign | 3 elements | 218.4 | 87.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.5 | 781.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,951.0 | 781.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,951.0 | 781.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,690.5 | 1,077.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 780.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,957.0 | 783.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,658.0 | 1,463.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,951.0 | 780.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,951.0 | 780.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,951.0 | 780.5 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,951.0 | 780.5 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,951.0 | 780.5 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,779.0 | 3,512.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 780.0 | 2.50× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,779.0 | 3,511.5 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,690.5 | 1,076.0 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 400.1 | 160.0 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.1 | 160.0 | 2.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.1 | 160.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.5 | 780.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.5 | 780.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.5 | 780.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.5 | 780.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,936.0 | 1,174.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,957.0 | 782.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.9 | 780.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,951.0 | 780.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,951.0 | 780.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,951.0 | 780.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,951.0 | 780.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,951.0 | 780.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,951.0 | 780.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,951.0 | 780.0 | 2.50× faster |
| floor | 3 elements | 204.5 | 81.5 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,072.0 | 3,609.0 | 2.51× faster |
| Array method: min | 3 elements | 332.1 | 132.1 | 2.51× faster |
| array equal | 1,024 elements | 924.5 | 367.7 | 2.51× faster |
| fmin.different | 3 elements | 205.2 | 81.6 | 2.51× faster |
| count nonzero | 3 elements | 200.2 | 79.6 | 2.52× faster |
| greater equal | 3 elements | 248.5 | 98.7 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,590.7 | 1,425.8 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 262.8 | 104.1 | 2.52× faster |
| diag | 32 elements | 845.0 | 334.7 | 2.52× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,341.0 | 926.5 | 2.53× faster |
| ceil | 3 elements | 206.3 | 81.6 | 2.53× faster |
| Output reuse: log | 512 × 3, float64 | 5,101.0 | 2,016.1 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,364.0 | 4,487.0 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,718.0 | 1,467.5 | 2.53× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 929.6 | 366.9 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,707.0 | 1,463.0 | 2.53× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,859.0 | 733.5 | 2.53× faster |
| add | 3 elements | 223.4 | 88.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,219.0 | 1,268.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,219.0 | 1,268.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,219.0 | 1,268.0 | 2.54× faster |
| integer operator.absolute | 3 elements, int64 | 219.5 | 86.3 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,731.0 | 1,073.0 | 2.55× faster |
| Array method: max | 3 elements | 335.4 | 131.7 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,169.0 | 5,170.0 | 2.55× faster |
| array equiv | 1,024 elements | 1,100.1 | 431.7 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,243.0 | 878.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,243.0 | 878.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,243.5 | 878.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,244.0 | 878.0 | 2.56× faster |
| Output reuse: cos | 512 × 3, float64 | 5,526.0 | 2,161.2 | 2.56× faster |
| operator.divmod | 1,024 elements | 1,773.7 | 693.0 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.1 | 160.0 | 2.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,756.0 | 2,244.0 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 419.7 | 163.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,511.5 | 1,366.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,756.0 | 683.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,756.0 | 683.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,756.0 | 682.5 | 2.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,340.3 | 520.1 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,024.0 | 1,171.0 | 2.58× faster |
| size | 3 elements | 199.1 | 77.0 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.1 | 270.1 | 2.59× faster |
| integer divmod | 1,024 elements, int64 | 1,747.6 | 673.5 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 5,961.1 | 2,295.4 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,536.0 | 976.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,536.0 | 976.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,544.0 | 979.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,536.5 | 976.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,536.5 | 976.0 | 2.60× faster |
| around.decimals | 1,024 elements | 1,951.2 | 750.7 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,804.0 | 1,463.5 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,657.0 | 3,707.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,120.5 | 2,731.0 | 2.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,852.0 | 2,244.0 | 2.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,853.0 | 2,244.0 | 2.61× faster |
| transpose | 1 × 3 | 280.7 | 107.6 | 2.61× faster |
| log2 | 1,024 elements | 3,415.9 | 1,308.2 | 2.61× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,410.3 | 540.1 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,119.5 | 5,023.5 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,560.0 | 3,658.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,316.0 | 1,268.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,316.5 | 1,268.0 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 218.7 | 83.6 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,730.0 | 4,097.0 | 2.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,389.5 | 2,439.0 | 2.62× faster |
| searchsorted | 1,024 elements | 8,390.3 | 3,201.8 | 2.62× faster |
| arctan2 | 1,024 elements | 7,430.6 | 2,833.9 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,048.0 | 781.0 | 2.62× faster |
| random.rand | 3 elements | 343.8 | 131.1 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,048.0 | 780.0 | 2.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,048.0 | 780.0 | 2.63× faster |
| in-place mod | 1,024 elements | 2,100.9 | 800.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,049.0 | 780.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,878.0 | 1,854.0 | 2.63× faster |
| diag | 3 elements | 690.4 | 262.1 | 2.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,056.8 | 401.1 | 2.63× faster |
| diagonal | 1 × 3 | 441.7 | 167.6 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,838.0 | 1,076.5 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,658.0 | 2,146.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,838.0 | 1,076.0 | 2.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,048.0 | 2,292.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,679.0 | 9,315.5 | 2.65× faster |
| reshape | 1,024 elements | 463.3 | 174.6 | 2.65× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,186.2 | 2,331.3 | 2.65× faster |
| subtract | 3 elements | 225.1 | 84.8 | 2.65× faster |
| nonzero | 3 elements | 361.3 | 136.1 | 2.65× faster |
| sin out | 512 elements | 1,898.3 | 714.3 | 2.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,560.7 | 587.1 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,974.0 | 4,878.0 | 2.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,487.0 | 2,439.0 | 2.66× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,330.3 | 500.1 | 2.66× faster |
| Output reuse: positive | 512 × 3, float64 | 745.1 | 280.0 | 2.66× faster |
| around.decimals | 3 elements | 1,470.8 | 552.0 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,121.0 | 1,171.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,341.0 | 878.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,349.0 | 881.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,341.1 | 878.0 | 2.67× faster |
| Array method: prod | 3 elements | 384.3 | 144.1 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,951.0 | 731.5 | 2.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,150.2 | 430.1 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,437.0 | 3,902.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,045.1 | 763.2 | 2.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,145.5 | 2,292.5 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,046.5 | 4,487.0 | 2.68× faster |
| integer power | 1,024 elements, int64 | 1,269.7 | 472.3 | 2.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,511.5 | 2,049.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,414.0 | 1,268.0 | 2.69× faster |
| round.decimals | 1,024 elements | 1,901.2 | 706.1 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,634.0 | 976.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,634.0 | 975.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,634.0 | 975.5 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,633.0 | 975.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,778.0 | 4,731.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,633.5 | 975.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,633.5 | 975.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,634.0 | 975.0 | 2.70× faster |
| unravel index | 1,024 elements | 1,752.5 | 647.1 | 2.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,565.6 | 577.3 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,853.0 | 683.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,853.0 | 683.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,853.0 | 683.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,853.0 | 683.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,859.0 | 685.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,854.0 | 683.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,854.0 | 683.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,718.0 | 1,369.5 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,331.6 | 3,061.6 | 2.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,926.0 | 1,073.0 | 2.73× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,400.4 | 880.1 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,935.5 | 1,076.0 | 2.73× faster |
| full | 1,024 elements | 627.3 | 229.6 | 2.73× faster |
| frombuffer | 3 elements | 187.7 | 68.6 | 2.74× faster |
| frombuffer | 1,024 elements | 189.2 | 69.1 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,849.4 | 675.2 | 2.74× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,070.2 | 390.1 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,120.0 | 4,048.5 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,146.0 | 780.5 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,146.0 | 780.5 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,153.0 | 783.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,219.0 | 1,170.5 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,682.5 | 975.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,146.0 | 780.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,146.0 | 780.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,146.0 | 780.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,146.0 | 780.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,439.0 | 5,969.0 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,727.1 | 626.3 | 2.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,365.5 | 1,219.5 | 2.76× faster |
| Arguments: take clip | 8 × 3, float64 | 690.2 | 250.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,658.0 | 2,048.0 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 228.0 | 82.4 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,975.5 | 1,073.0 | 2.77× faster |
| round.decimals | 3 elements | 1,476.3 | 532.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,439.0 | 878.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,446.0 | 880.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,120.0 | 4,000.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,816.0 | 1,370.0 | 2.79× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,816.0 | 1,370.0 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,804.0 | 1,365.0 | 2.79× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,060.2 | 380.2 | 2.79× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,060.2 | 380.1 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,999.5 | 2,146.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,739.0 | 979.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,731.0 | 976.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,462.5 | 1,951.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,731.0 | 975.0 | 2.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.1 | 160.1 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,957.1 | 694.8 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,731.0 | 2,389.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,024.0 | 1,073.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,024.0 | 1,073.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,024.0 | 1,073.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,024.0 | 1,073.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,024.0 | 1,073.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,048.0 | 2,146.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,546.1 | 548.0 | 2.82× faster |
| 2D vector negation | pre-existing rows | 231.7 | 82.1 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,193.5 | 3,609.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,340.0 | 2,244.0 | 2.83× faster |
| nanmin | 1,024 elements, finite/NaN | 1,610.4 | 568.0 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,535.0 | 3,707.0 | 2.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,864.1 | 655.6 | 2.84× faster |
| Output reuse: right shift | 8 × 3, int64 | 455.1 | 160.0 | 2.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,609.0 | 1,268.0 | 2.85× faster |
| where(condition): 2d | 512 × 2 | 3,816.2 | 1,340.6 | 2.85× faster |
| full like | 1,024 elements | 728.4 | 255.6 | 2.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,584.0 | 3,707.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.5 | 683.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,951.0 | 683.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,951.0 | 683.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,951.0 | 683.0 | 2.86× faster |
| trace | 32 × 32 | 667.6 | 233.7 | 2.86× faster |
| sinh | 1,024 elements | 5,825.7 | 2,037.6 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,145.5 | 2,146.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,998.0 | 4,878.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,243.0 | 781.0 | 2.87× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,356.4 | 2,561.4 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,243.5 | 781.0 | 2.87× faster |
| 3D vector addition | pre-existing rows | 250.5 | 87.2 | 2.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 460.1 | 160.1 | 2.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.1 | 160.1 | 2.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,251.0 | 783.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,244.0 | 780.5 | 2.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.1 | 160.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,243.5 | 780.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,244.0 | 780.0 | 2.88× faster |
| take | 1,024 elements | 1,205.5 | 418.9 | 2.88× faster |
| sort | 3 elements, non-monotonic | 509.4 | 176.7 | 2.88× faster |
| eye | 32 × 32 | 864.0 | 299.7 | 2.88× faster |
| bincount | 3 elements | 242.7 | 84.1 | 2.89× faster |
| flip | 1,024 elements | 332.2 | 115.1 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,536.0 | 878.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,536.0 | 878.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,544.0 | 880.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,365.0 | 1,853.0 | 2.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.2 | 245.1 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,838.0 | 979.0 | 2.90× faster |
| divmod | 3 elements | 467.9 | 161.1 | 2.90× faster |
| normalize | 1,024 elements | 1,624.4 | 559.2 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,121.0 | 1,073.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,121.0 | 1,073.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,121.0 | 1,073.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,121.0 | 1,073.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,121.5 | 1,073.0 | 2.91× faster |
| column stack | 3 elements | 1,075.6 | 369.7 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,122.0 | 1,073.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,122.0 | 1,073.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,414.0 | 1,171.0 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,535.0 | 3,609.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,706.0 | 1,268.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,707.0 | 1,268.0 | 2.92× faster |
| frombuffer.offset | 1,024 elements | 354.3 | 121.1 | 2.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,705.5 | 3,317.0 | 2.93× faster |
| bool | scalar 3 | 186.2 | 63.6 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,999.0 | 1,365.0 | 2.93× faster |
| Array method: any | 3 elements | 676.6 | 230.7 | 2.93× faster |
| random.randint | 1,024 elements | 7,943.9 | 2,705.4 | 2.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,584.0 | 1,561.0 | 2.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 530.1 | 180.1 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,463.0 | 1,853.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,048.0 | 2,049.0 | 2.95× faster |
| 2D vector addition | pre-existing rows | 252.0 | 85.2 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,047.5 | 1,365.0 | 2.97× faster |
| diagonal | 32 × 32 | 502.3 | 168.6 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,120.0 | 2,389.5 | 2.98× faster |
| arange | 1,024 elements | 530.2 | 177.9 | 2.98× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,981.3 | 2,341.3 | 2.98× faster |
| frombuffer.offset | 3 elements | 352.8 | 118.1 | 2.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 251.0 | 83.9 | 2.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,229.0 | 1,077.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,633.0 | 878.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,927.0 | 976.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,512.0 | 1,171.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,048.5 | 683.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,048.5 | 683.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,697.0 | 1,566.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,926.0 | 975.5 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,926.0 | 975.5 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,120.5 | 3,707.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,413.0 | 3,804.5 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,219.0 | 1,073.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,219.0 | 1,073.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,804.0 | 1,268.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,049.0 | 683.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,219.0 | 1,073.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,438.0 | 2,146.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,055.0 | 685.0 | 3.00× faster |
| integer pow | 1,024 elements, int64 | 1,272.2 | 424.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,927.0 | 975.5 | 3.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,390.0 | 1,463.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,341.0 | 780.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,341.0 | 780.0 | 3.00× faster |
| transpose | 16 × 64 | 276.6 | 92.1 | 3.00× faster |
| shape | 1,024 elements | 182.1 | 60.5 | 3.01× faster |
| all | 1,024 elements | 1,126.4 | 374.0 | 3.01× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,730.8 | 1,235.6 | 3.02× faster |
| ones | 1,024 elements | 698.1 | 231.2 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,266.0 | 4,390.0 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,755.0 | 1,902.0 | 3.03× faster |
| Array method: sum | 1,024 elements | 481.4 | 158.7 | 3.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 250.1 | 82.4 | 3.04× faster |
| Output reuse: left shift | 512 × 3, int64 | 820.1 | 270.1 | 3.04× faster |
| eye | 2 × 2 | 642.9 | 211.6 | 3.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,267.5 | 1,073.0 | 3.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,886.1 | 1,931.1 | 3.05× faster |
| array equiv | 3 elements | 917.0 | 300.7 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,804.0 | 1,902.5 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,927.7 | 631.2 | 3.05× faster |
| fliplr | 3 elements | 256.6 | 84.0 | 3.05× faster |
| 3D vector subtraction | pre-existing rows | 251.6 | 82.3 | 3.06× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,088.5 | 1,663.0 | 3.06× faster |
| 2D vector unary plus | pre-existing rows | 226.6 | 74.0 | 3.06× faster |
| stack | 1,024 elements | 1,605.7 | 524.0 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,974.0 | 2,926.0 | 3.07× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,135.2 | 370.1 | 3.07× faster |
| vstack | 3 elements | 1,188.2 | 387.2 | 3.07× faster |
| 2D vector subtraction | pre-existing rows | 250.2 | 81.5 | 3.07× faster |
| reshape | 3 elements | 489.8 | 159.1 | 3.08× faster |
| int64 | scalar 1,024 | 200.7 | 65.1 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,609.0 | 1,170.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,610.0 | 1,170.0 | 3.09× faster |
| outer | 1,024 elements | 6,025.3 | 1,952.1 | 3.09× faster |
| Arguments: interp period | 512 elements | 8,231.5 | 2,665.5 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,317.0 | 1,073.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,778.0 | 4,780.0 | 3.09× faster |
| Array protocol: iter | 3 int64 elements | 375.8 | 121.4 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,270.2 | 410.1 | 3.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 16,632.0 | 5,365.0 | 3.10× faster |
| Output reuse: stack | 8 × 3, float64 | 1,460.3 | 470.1 | 3.11× faster |
| integer operator.power | 1,024 elements, int64 | 1,278.1 | 411.4 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.2 | 370.1 | 3.11× faster |
| Output reuse: round | 512 × 3, float64 | 840.2 | 270.1 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,462.5 | 1,756.0 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,740.0 | 880.5 | 3.11× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,066.6 | 342.5 | 3.11× faster |
| Arguments: index range | 512 × 3, float64 | 17,088.3 | 5,486.1 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,840.4 | 590.1 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,438.0 | 780.5 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,446.0 | 783.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,438.0 | 780.0 | 3.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,575.4 | 504.0 | 3.13× faster |
| nanmax | 1,024 elements, finite/NaN | 1,643.4 | 524.0 | 3.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,152.0 | 685.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,146.0 | 683.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,146.0 | 683.0 | 3.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,146.0 | 683.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,146.0 | 683.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,146.0 | 682.5 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,292.0 | 1,365.0 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,140.1 | 362.2 | 3.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 340.3 | 107.9 | 3.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,926.0 | 926.5 | 3.16× faster |
| multiply | 3 elements | 240.5 | 76.1 | 3.16× faster |
| count nonzero | 1,024 elements | 434.9 | 137.6 | 3.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,718.0 | 1,174.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,706.0 | 1,170.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,707.0 | 1,170.0 | 3.17× faster |
| array equal | 3 elements | 731.4 | 230.1 | 3.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,414.5 | 1,073.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,425.0 | 1,076.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,122.0 | 976.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,243.0 | 1,951.0 | 3.20× faster |
| flatnonzero | 3 elements | 693.6 | 216.7 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,132.0 | 978.5 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,121.0 | 975.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,755.5 | 1,170.0 | 3.21× faster |
| trace | 1 × 3 | 644.9 | 200.7 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,218.0 | 2,244.0 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,837.0 | 880.5 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,462.5 | 1,073.0 | 3.23× faster |
| integer operator.matmul | 3 elements, int64 | 384.7 | 119.2 | 3.23× faster |
| int64 | scalar 3 | 198.7 | 61.5 | 3.23× faster |
| isneginf | 1,024 elements | 945.5 | 292.2 | 3.24× faster |
| squeeze | 1 × 3 | 231.6 | 71.5 | 3.24× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,460.3 | 450.3 | 3.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,544.0 | 783.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,804.0 | 1,170.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,804.0 | 1,170.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,804.0 | 1,170.0 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,389.0 | 3,804.0 | 3.26× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.3 | 390.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,413.5 | 1,659.0 | 3.26× faster |
| matmul | 3 elements | 416.2 | 127.5 | 3.26× faster |
| positive | 1,024 elements | 555.1 | 170.0 | 3.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,512.0 | 1,073.0 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,267.0 | 2,829.0 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,144.0 | 3,707.0 | 3.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,852.5 | 1,171.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,229.0 | 979.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,229.0 | 979.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,219.0 | 975.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,219.0 | 975.0 | 3.30× faster |
| Arguments: std correction | 512 × 3, float64 | 17,008.3 | 5,146.0 | 3.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,634.1 | 494.2 | 3.31× faster |
| Array method: sum | 3 elements | 320.7 | 96.9 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,511.5 | 1,658.5 | 3.32× faster |
| linspace: dtype=float64 | 512 samples | 2,798.6 | 841.6 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,892.0 | 1,468.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,926.0 | 878.0 | 3.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.1 | 260.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,243.5 | 1,268.0 | 3.35× faster |
| cumprod | 1,024 elements | 3,703.6 | 1,104.2 | 3.35× faster |
| Array method: any | 1,024 elements | 774.2 | 230.2 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,609.0 | 1,073.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,609.0 | 1,073.0 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,609.0 | 1,073.0 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,746.6 | 518.6 | 3.37× faster |
| integer mod | 1,024 elements, int64 | 1,614.7 | 476.7 | 3.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,974.5 | 878.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 469.1 | 138.2 | 3.39× faster |
| stack | 3 elements | 1,107.8 | 326.1 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,327.0 | 979.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,316.0 | 975.5 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,633.5 | 1,951.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,317.0 | 975.5 | 3.40× faster |
| Arguments: ones like shape | 8 × 3, float64 | 750.2 | 220.1 | 3.41× faster |
| broadcast arrays | 1,024 elements | 853.5 | 250.1 | 3.41× faster |
| integer remainder | 1,024 elements, int64 | 1,438.2 | 421.4 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,999.0 | 1,171.0 | 3.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,048.0 | 4,697.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,468.8 | 429.4 | 3.42× faster |
| Arguments: full like shape | 8 × 3, float64 | 770.2 | 225.0 | 3.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,341.0 | 683.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,348.0 | 685.0 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,349.0 | 685.0 | 3.43× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 755.2 | 220.1 | 3.43× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,636.9 | 477.0 | 3.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,581.5 | 2,206.2 | 3.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,531.4 | 445.3 | 3.44× faster |
| flip | 3 elements | 335.7 | 97.6 | 3.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,416.0 | 2,446.0 | 3.44× faster |
| Output reuse: std | 512 × 3, float64 | 15,427.9 | 4,482.5 | 3.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,903.2 | 552.9 | 3.44× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.2 | 270.1 | 3.44× faster |
| Arguments: searchsorted right | 8 elements | 655.2 | 190.0 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 690.2 | 200.1 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 690.2 | 200.0 | 3.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,706.0 | 1,073.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,413.0 | 2,146.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,390.0 | 1,268.0 | 3.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,072.0 | 1,463.0 | 3.47× faster |
| intp | scalar 3 | 214.2 | 61.6 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 492.4 | 141.5 | 3.48× faster |
| integer not equal | 1,024 elements, int64 | 758.3 | 217.6 | 3.48× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,060.4 | 590.1 | 3.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,414.5 | 976.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,097.0 | 1,171.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 471.0 | 134.6 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,794.5 | 1,370.0 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,712.4 | 489.3 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,414.0 | 975.0 | 3.50× faster |
| log10 | 1,024 elements | 4,933.7 | 1,406.3 | 3.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,441.3 | 1,831.0 | 3.52× faster |
| fliplr | 1,024 elements | 252.1 | 71.5 | 3.53× faster |
| argmax | 1,024 elements | 959.8 | 271.7 | 3.53× faster |
| broadcast arrays | 3 elements | 820.5 | 232.1 | 3.54× faster |
| where | 3 elements | 439.7 | 124.3 | 3.54× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,243.0 | 634.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,804.0 | 1,073.0 | 3.55× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,560.3 | 440.1 | 3.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,217.0 | 4,292.0 | 3.55× faster |
| linalg.norm | 1,024 elements | 1,017.9 | 287.1 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 486.4 | 137.1 | 3.55× faster |
| matmul | 1,024 elements | 741.3 | 208.8 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 478.3 | 134.7 | 3.55× faster |
| 3D vector addition | indexed row, tuple as left operand | 496.7 | 139.8 | 3.55× faster |
| squared distance | 1,024 elements | 1,088.7 | 305.9 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 484.1 | 135.6 | 3.57× faster |
| intp | scalar 1,024 | 218.2 | 61.1 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 490.7 | 137.2 | 3.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,825.4 | 510.3 | 3.58× faster |
| Output reuse: sum | 512 × 3, float64 | 5,306.0 | 1,480.8 | 3.58× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,663.0 | 4,365.8 | 3.59× faster |
| remainder | 1,024 elements | 4,124.7 | 1,149.5 | 3.59× faster |
| ix  | 1,024 elements | 1,544.8 | 430.2 | 3.59× faster |
| moveaxis | 16 × 64 | 1,868.5 | 520.3 | 3.59× faster |
| 2D vector addition | indexed row, tuple as right operand | 489.5 | 136.3 | 3.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,511.5 | 976.0 | 3.60× faster |
| vecdot | 3 elements | 346.3 | 96.1 | 3.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 24,630.5 | 6,828.0 | 3.61× faster |
| Array protocol: repr | 1,024 int64 elements | 17,285.9 | 4,785.1 | 3.61× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,883.2 | 4,660.9 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 501.6 | 138.1 | 3.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,990.0 | 1,370.0 | 3.64× faster |
| fromiter | 1,024 elements | 12,850.2 | 3,515.6 | 3.66× faster |
| ones like | 1,024 elements | 881.5 | 240.1 | 3.67× faster |
| broadcast shapes | 3 elements | 834.0 | 227.1 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 509.5 | 138.6 | 3.68× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 501.2 | 136.2 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,477.6 | 401.2 | 3.68× faster |
| 3D vector addition | indexed row, tuple as right operand | 509.0 | 138.1 | 3.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,877.5 | 780.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,609.0 | 976.0 | 3.70× faster |
| where | 1,024 elements | 986.7 | 265.6 | 3.71× faster |
| Output reuse: radians | 512 × 3, float64 | 1,470.2 | 395.2 | 3.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,999.0 | 1,073.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,073.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,073.0 | 3.73× faster |
| deg2rad | 1,024 elements | 998.2 | 267.7 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 502.3 | 134.7 | 3.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,463.0 | 1,463.5 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 482.1 | 129.1 | 3.73× faster |
| ix  | 3 elements | 1,544.5 | 413.4 | 3.74× faster |
| diff | 1,024 elements | 1,542.9 | 412.2 | 3.74× faster |
| radians | 1,024 elements | 1,007.4 | 269.0 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,389.5 | 1,171.0 | 3.75× faster |
| linspace: retstep=True | 512 samples | 2,607.7 | 694.8 | 3.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,780.0 | 1,269.0 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,327.0 | 881.0 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,327.0 | 881.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,316.5 | 878.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,512.0 | 926.5 | 3.79× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,180.3 | 310.0 | 3.81× faster |
| meshgrid | two 32-element vectors | 7,172.2 | 1,882.6 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,047.0 | 2,633.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,097.0 | 1,073.0 | 3.82× faster |
| linspace: dtype=bool | 512 samples | 3,067.6 | 802.3 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 995.2 | 260.0 | 3.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,100.8 | 1,070.6 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,365.5 | 878.0 | 3.83× faster |
| Arguments: searchsorted right | 512 elements | 805.2 | 210.0 | 3.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,276.9 | 332.7 | 3.84× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,575.3 | 410.2 | 3.84× faster |
| rad2deg | 1,024 elements | 997.2 | 259.6 | 3.84× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,650.9 | 1,210.7 | 3.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 399.3 | 103.9 | 3.84× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,160.8 | 1,080.6 | 3.85× faster |
| moveaxis | 1 × 3 | 1,906.6 | 494.8 | 3.85× faster |
| unique: return counts | 512 elements | 34,448.7 | 8,938.8 | 3.85× faster |
| 2D vector addition | existing row, tuple as right operand | 385.6 | 100.0 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,711.4 | 1,991.1 | 3.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.1 | 469.7 | 3.88× faster |
| diff | 3 elements | 1,268.7 | 327.2 | 3.88× faster |
| ravel multi index | 3 elements | 590.0 | 152.1 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 398.0 | 102.6 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,414.0 | 878.0 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 402.6 | 103.1 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,585.0 | 1,171.0 | 3.92× faster |
| degrees | 1,024 elements | 999.4 | 255.1 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,340.0 | 2,634.0 | 3.93× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,077.9 | 3,835.7 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 406.6 | 103.2 | 3.94× faster |
| zeros like: dtype=bool | 8 elements | 694.7 | 176.2 | 3.94× faster |
| broadcast shapes | 1,024 elements | 811.0 | 205.6 | 3.94× faster |
| 2D vector addition | existing row, tuple as left operand | 407.2 | 102.7 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,516.7 | 381.6 | 3.97× faster |
| zeros like: dtype=int | 512 elements | 856.2 | 215.3 | 3.98× faster |
| linspace: dtype=int64 | 512 samples | 3,547.1 | 890.4 | 3.98× faster |
| integer true divide | 3 elements, int64 | 478.3 | 120.0 | 3.99× faster |
| 3D vector addition | existing row, tuple as right operand | 411.8 | 103.3 | 3.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 404.3 | 101.2 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as right operand | 404.1 | 101.1 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,511.0 | 878.0 | 4.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.2 | 270.1 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,534.5 | 2,634.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,479.5 | 1,370.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,512.0 | 878.0 | 4.00× faster |
| integer divide | 3 elements, int64 | 481.3 | 120.3 | 4.00× faster |
| Output reuse: var | 512 × 3, float64 | 15,413.0 | 3,847.1 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 418.3 | 104.0 | 4.02× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,210.3 | 300.1 | 4.03× faster |
| identity | 32 × 32 | 1,254.7 | 310.7 | 4.04× faster |
| hstack | 1,024 elements | 1,271.5 | 314.7 | 4.04× faster |
| 3D vector addition | existing row, tuple as left operand | 420.1 | 103.6 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,681.5 | 2,634.0 | 4.06× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,727.1 | 4,857.0 | 4.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 423.0 | 104.0 | 4.07× faster |
| identity | 2 × 2 | 957.0 | 235.1 | 4.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,080.4 | 510.2 | 4.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,683.0 | 411.0 | 4.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 417.8 | 102.0 | 4.10× faster |
| expand dims | 3 elements | 1,112.1 | 271.1 | 4.10× faster |
| isposinf | 1,024 elements | 1,199.2 | 290.7 | 4.13× faster |
| Arguments: var correction | 512 × 3, float64 | 16,513.2 | 3,995.7 | 4.13× faster |
| zeros like: dtype=bool | 512 elements | 729.0 | 176.1 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,829.0 | 683.0 | 4.14× faster |
| Array method: all | 3 elements | 563.9 | 136.1 | 4.14× faster |
| integer true divide | 1,024 elements, int64 | 1,106.8 | 267.0 | 4.15× faster |
| Arguments: fromiter count | 512 Python integers | 6,986.3 | 1,680.4 | 4.16× faster |
| hypot | 3 elements | 439.1 | 105.6 | 4.16× faster |
| 3D vector subtraction | existing row, tuple as right operand | 424.6 | 101.9 | 4.17× faster |
| repeat | 1,024 elements | 1,597.9 | 383.2 | 4.17× faster |
| Array protocol: iter | 1,024 int64 elements | 19,810.0 | 4,743.2 | 4.18× faster |
| take | 3 elements | 650.1 | 155.6 | 4.18× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 416.9 | 99.1 | 4.21× faster |
| rollaxis | 1 × 3 | 442.2 | 104.6 | 4.23× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,200.4 | 520.1 | 4.23× faster |
| interp | 1,024 elements | 2,924.5 | 691.1 | 4.23× faster |
| zeros like: dtype=int | 8 elements | 704.5 | 166.4 | 4.23× faster |
| zeros like: dtype=float | 8 elements | 704.5 | 166.4 | 4.23× faster |
| Array method: flatten | 3 elements | 410.7 | 96.7 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.3 | 101.5 | 4.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,590.0 | 2,250.9 | 4.26× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,280.2 | 300.0 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,067.0 | 1,418.5 | 4.28× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,936.0 | 685.0 | 4.29× faster |
| integer operator.true divide | 3 elements, int64 | 506.5 | 117.8 | 4.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,516.7 | 352.3 | 4.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,120.2 | 260.2 | 4.31× faster |
| broadcast to | 1,024 elements | 1,456.8 | 336.7 | 4.33× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,631.1 | 1,300.2 | 4.33× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,140.2 | 263.2 | 4.33× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,421.8 | 557.8 | 4.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,953.5 | 2,055.0 | 4.36× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,440.3 | 330.2 | 4.36× faster |
| full like | 3 elements | 515.8 | 118.1 | 4.37× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,455.7 | 790.1 | 4.37× faster |
| 2D vector cross product | pre-existing rows | 316.3 | 71.9 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,462.0 | 2,146.0 | 4.41× faster |
| Output reuse: amax | 512 × 3, float64 | 7,636.5 | 1,731.0 | 4.41× faster |
| operator.matmul | 3 elements | 373.8 | 84.6 | 4.42× faster |
| unique: return index | 512 elements | 7,206.8 | 1,629.2 | 4.42× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,475.7 | 785.2 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,048.0 | 1,366.0 | 4.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 25,847.5 | 5,831.9 | 4.43× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,952.1 | 440.4 | 4.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,952.1 | 440.3 | 4.43× faster |
| Output reuse: mean | 512 × 3, float64 | 6,581.3 | 1,480.8 | 4.44× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,559.5 | 2,146.0 | 4.45× faster |
| round | 1,024 elements | 777.8 | 174.5 | 4.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,535.0 | 1,463.0 | 4.47× faster |
| Output reuse: round | 8 × 3, float64 | 670.1 | 150.0 | 4.47× faster |
| linspace: endpoint=False | 512 samples | 2,451.2 | 548.0 | 4.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,462.0 | 1,219.5 | 4.48× faster |
| ptp | 1,024 elements | 1,399.3 | 311.7 | 4.49× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 880.7 | 195.7 | 4.50× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,313.2 | 3,620.7 | 4.51× faster |
| distance | 1,024 elements | 1,533.9 | 339.6 | 4.52× faster |
| zeros like: dtype=float | 512 elements | 841.5 | 185.9 | 4.53× faster |
| rollaxis | 16 × 64 | 474.3 | 104.6 | 4.53× faster |
| expand dims | 1,024 elements | 1,115.1 | 245.6 | 4.54× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 73,193.0 | 16,048.0 | 4.56× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,394.0 | 2,055.0 | 4.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,608.0 | 2,536.0 | 4.58× faster |
| clip | 1,024 elements | 1,506.6 | 329.0 | 4.58× faster |
| array split | 1,024 elements | 4,043.7 | 882.5 | 4.58× faster |
| vecdot | 1,024 elements | 730.1 | 159.1 | 4.59× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,883.0 | 2,153.0 | 4.59× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,046.3 | 1,530.3 | 4.60× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,245.0 | 6,125.6 | 4.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 830.1 | 180.0 | 4.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,920.5 | 1,272.0 | 4.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,097.0 | 878.0 | 4.67× faster |
| full | 3 elements | 418.2 | 89.6 | 4.67× faster |
| integer divide | 1,024 elements, int64 | 1,136.8 | 243.4 | 4.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,050.9 | 1,080.2 | 4.68× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,051.0 | 1,080.2 | 4.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,078.5 | 2,153.0 | 4.68× faster |
| meshgrid | two 3-element vectors | 6,408.6 | 1,365.7 | 4.69× faster |
| interp | 3 elements | 464.4 | 98.1 | 4.73× faster |
| Output reuse: take | 512 × 3, float64 | 1,850.3 | 390.2 | 4.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,707.0 | 780.0 | 4.75× faster |
| split | 3 elements | 3,953.7 | 829.5 | 4.77× faster |
| interp.unordered | 3 elements | 472.4 | 99.1 | 4.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,048.0 | 1,268.0 | 4.77× faster |
| split | 1,024 elements | 4,515.5 | 946.0 | 4.77× faster |
| array | 1,024 elements | 17,081.9 | 3,575.8 | 4.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 860.2 | 180.0 | 4.78× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,323.5 | 2,152.0 | 4.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,927.7 | 401.1 | 4.81× faster |
| broadcast to | 3 elements | 1,495.8 | 311.2 | 4.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,231.0 | 2,544.0 | 4.81× faster |
| hypot | 1,024 elements | 3,725.5 | 774.4 | 4.81× faster |
| dot | 3 elements | 326.2 | 67.7 | 4.82× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,580.7 | 740.1 | 4.84× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,094.0 | 430.5 | 4.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,559.5 | 1,951.0 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,966.8 | 401.2 | 4.90× faster |
| argwhere | 1,024 elements | 3,040.6 | 619.0 | 4.91× faster |
| operator.matmul | 1,024 elements | 759.7 | 154.1 | 4.93× faster |
| array split | 3 elements | 3,438.4 | 696.4 | 4.94× faster |
| squared length | 1,024 elements | 689.4 | 139.6 | 4.94× faster |
| inner | 1,024 elements | 760.2 | 153.6 | 4.95× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,640.4 | 330.2 | 4.97× faster |
| inner | 3 elements | 398.8 | 80.1 | 4.98× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,338.7 | 5,078.5 | 4.99× faster |
| around | 1,024 elements | 862.8 | 172.7 | 5.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,275.0 | 2,055.0 | 5.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,341.0 | 1,268.1 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,902.0 | 780.0 | 5.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 755.2 | 150.0 | 5.03× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 10,876.5 | 2,146.0 | 5.07× faster |
| dot | 1,024 elements | 791.8 | 156.1 | 5.07× faster |
| cumsum | 1,024 elements | 4,387.9 | 862.0 | 5.09× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,380.9 | 860.2 | 5.09× faster |
| Output reuse: prod | 512 × 3, float64 | 4,285.8 | 840.4 | 5.10× faster |
| prod | 1,024 elements | 1,922.6 | 376.7 | 5.10× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,130.2 | 220.0 | 5.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,550.3 | 300.1 | 5.17× faster |
| Array method: mean | 1,024 elements | 1,505.3 | 290.8 | 5.18× faster |
| Output reuse: logical or | 8 × 3, float64 | 880.2 | 170.0 | 5.18× faster |
| Output reuse: stack | 512 × 3, float64 | 4,756.0 | 915.5 | 5.19× faster |
| linalg.det | 32 × 32 | 5,339.3 | 1,026.8 | 5.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 919.8 | 176.1 | 5.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,945.4 | 4,961.1 | 5.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,100.2 | 210.0 | 5.24× faster |
| determinant | 32 × 32 | 5,351.9 | 1,020.6 | 5.24× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,460.9 | 850.2 | 5.25× faster |
| Output reuse: amax | 8 × 3, float64 | 1,210.2 | 230.0 | 5.26× faster |
| 3D vector dot product | pre-existing rows | 331.6 | 63.0 | 5.26× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,793.7 | 528.4 | 5.29× faster |
| 2D vector squared length | pre-existing rows | 364.3 | 68.8 | 5.30× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,091.0 | 960.5 | 5.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,730.5 | 1,268.0 | 5.31× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.3 | 220.1 | 5.32× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,448.0 | 2,152.5 | 5.32× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,600.3 | 300.1 | 5.33× faster |
| flatnonzero | 1,024 elements | 2,367.1 | 442.9 | 5.34× faster |
| 3D vector squared length | pre-existing rows | 368.9 | 69.0 | 5.35× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,946.6 | 1,480.8 | 5.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.9 | 499.0 | 5.39× faster |
| 2D vector dot product | pre-existing rows | 334.2 | 61.9 | 5.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,804.5 | 1,073.0 | 5.41× faster |
| amin | 1,024 elements | 947.7 | 175.1 | 5.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,706.0 | 683.0 | 5.43× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,155.0 | 2,055.0 | 5.43× faster |
| Output reuse: take | 8 × 3, float64 | 980.2 | 180.0 | 5.45× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,615.5 | 480.1 | 5.45× faster |
| amax | 1,024 elements | 957.3 | 175.1 | 5.47× faster |
| nonzero | 1,024 elements | 2,034.3 | 371.8 | 5.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,681.5 | 1,951.0 | 5.47× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,268.3 | 3,145.6 | 5.49× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,105.3 | 200.1 | 5.52× faster |
| Output reuse: all | 8 × 3, float64 | 1,160.2 | 210.0 | 5.52× faster |
| squared length | 3 elements | 358.4 | 64.8 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,951.0 | 1,073.0 | 5.55× faster |
| repeat | 3 elements | 643.4 | 115.6 | 5.57× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,230.4 | 400.1 | 5.57× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,095.9 | 195.7 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,096.5 | 731.5 | 5.60× faster |
| Output reuse: any | 8 × 3, float64 | 1,180.2 | 210.0 | 5.62× faster |
| diagflat | 32 elements | 2,331.3 | 414.7 | 5.62× faster |
| argmin | 3 elements | 676.6 | 119.6 | 5.66× faster |
| bincount | 1,024 elements | 1,106.5 | 195.2 | 5.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,096.5 | 1,073.0 | 5.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,096.5 | 1,073.0 | 5.68× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,385.7 | 595.2 | 5.69× faster |
| Output reuse: amin | 8 × 3, float64 | 1,230.2 | 215.0 | 5.72× faster |
| Array method: mean | 3 elements | 1,326.2 | 230.2 | 5.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,658.0 | 975.0 | 5.80× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.3 | 255.0 | 5.81× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,515.3 | 260.2 | 5.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,291.5 | 1,073.0 | 5.86× faster |
| Arguments: unique options | 512 elements | 14,142.7 | 2,410.5 | 5.87× faster |
| Output reuse: isposinf | 8 × 3, float64 | 940.2 | 160.0 | 5.88× faster |
| Output reuse: amin | 512 × 3, float64 | 7,286.4 | 1,230.7 | 5.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,750.9 | 800.1 | 5.94× faster |
| argmax | 3 elements | 715.6 | 120.1 | 5.96× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,178.7 | 2,377.8 | 5.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,659.9 | 1,448.2 | 5.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 5,871.0 | 979.0 | 6.00× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,981.0 | 1,664.0 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,438.0 | 1,073.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,498.5 | 1,414.0 | 6.01× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,417.0 | 401.2 | 6.02× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,245.7 | 371.9 | 6.04× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,309.3 | 381.7 | 6.05× faster |
| random.uniform | 3 elements | 959.3 | 158.1 | 6.07× faster |
| hstack | 3 elements | 837.2 | 137.8 | 6.08× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,446.3 | 401.2 | 6.10× faster |
| Array protocol: contains | 1,024 int64 elements | 1,063.6 | 173.4 | 6.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,086.1 | 176.2 | 6.16× faster |
| argmin | 1,024 elements | 967.8 | 156.1 | 6.20× faster |
| ones | 3 elements | 504.3 | 81.1 | 6.22× faster |
| isclose | 1,024 elements | 9,404.7 | 1,483.3 | 6.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,007.2 | 1,404.1 | 6.41× faster |
| sum | 1,024 elements | 1,040.9 | 161.6 | 6.44× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,976.3 | 1,080.2 | 6.46× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,134.0 | 1,859.0 | 6.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,755.0 | 878.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,755.0 | 878.0 | 6.55× faster |
| unique: return index | 8 elements | 2,377.8 | 362.1 | 6.57× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,316.2 | 960.2 | 6.58× faster |
| around | 3 elements | 668.6 | 101.1 | 6.61× faster |
| ones like | 3 elements | 656.4 | 99.1 | 6.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,146.0 | 926.5 | 6.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,120.5 | 1,073.0 | 6.64× faster |
| ravel multi index | 1,024 elements | 3,596.1 | 541.5 | 6.64× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,381.4 | 1,110.6 | 6.65× faster |
| linspace: dtype=int64 | 8 samples | 2,749.6 | 411.0 | 6.69× faster |
| linspace: dtype=float64 | 8 samples | 2,426.7 | 362.0 | 6.70× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,210.3 | 180.0 | 6.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,555.3 | 230.0 | 6.76× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,583.5 | 1,561.0 | 6.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,999.0 | 878.0 | 6.83× faster |
| zeros like | 1,024 elements | 827.1 | 121.0 | 6.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,682.5 | 975.0 | 6.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,365.0 | 780.0 | 6.88× faster |
| logical xor | 1,024 elements | 1,696.6 | 246.1 | 6.89× faster |
| argsort | 3 elements, non-monotonic | 756.2 | 109.6 | 6.90× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,535.3 | 220.0 | 6.98× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,105.9 | 730.1 | 6.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,145.5 | 878.0 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,463.0 | 780.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,463.0 | 780.0 | 7.00× faster |
| linspace: endpoint=False | 8 samples | 2,059.7 | 293.5 | 7.02× faster |
| linspace: dtype=bool | 8 samples | 2,622.4 | 371.9 | 7.05× faster |
| round | 3 elements | 631.1 | 89.4 | 7.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.2 | 170.0 | 7.18× faster |
| diagflat | 3 elements | 2,065.6 | 286.7 | 7.20× faster |
| linspace | 1,024 elements | 2,842.3 | 394.4 | 7.21× faster |
| linspace: retstep=True | 8 samples | 2,260.3 | 313.2 | 7.22× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,788.7 | 381.6 | 7.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,438.0 | 878.0 | 7.33× faster |
| prod | 3 elements | 888.0 | 120.6 | 7.36× faster |
| tile | 1,024 elements | 2,057.1 | 277.2 | 7.42× faster |
| searchsorted | 3 elements | 607.0 | 81.6 | 7.44× faster |
| zeros like | 3 elements | 618.3 | 82.9 | 7.46× faster |
| allclose | 1,024 elements | 10,514.2 | 1,397.7 | 7.52× faster |
| ptp | 3 elements | 1,203.2 | 159.6 | 7.54× faster |
| cumsum | 3 elements | 1,016.6 | 134.1 | 7.58× faster |
| 2D vector squared distance | pre-existing rows | 526.5 | 69.4 | 7.59× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,457.9 | 2,010.4 | 7.69× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,048.0 | 780.0 | 7.75× faster |
| outer | 3 elements | 1,033.6 | 133.1 | 7.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,828.0 | 878.0 | 7.78× faster |
| Arguments: interp period | 8 elements | 4,961.0 | 635.1 | 7.81× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,389.5 | 176.1 | 7.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,580.3 | 200.1 | 7.90× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,589.1 | 2,857.3 | 7.91× faster |
| isneginf | 3 elements | 725.4 | 91.1 | 7.96× faster |
| unique with inverse indices | 8 elements, int64, reversed | 7,023.0 | 878.0 | 8.00× faster |
| 3D vector squared distance | pre-existing rows | 556.4 | 69.5 | 8.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,690.3 | 210.0 | 8.05× faster |
| any | 3 elements | 1,090.6 | 133.6 | 8.16× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,941.6 | 970.2 | 8.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,304.9 | 1,497.1 | 8.22× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,877.9 | 3,380.8 | 8.25× faster |
| interp.unordered | 1,024 elements | 41,096.8 | 4,982.8 | 8.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,650.3 | 200.0 | 8.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,580.3 | 190.1 | 8.31× faster |
| squared distance | 3 elements | 565.9 | 67.7 | 8.36× faster |
| indices | 2 × 2 | 1,556.9 | 186.2 | 8.36× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,535.5 | 780.0 | 8.38× faster |
| nansum | 1,024 elements, finite/NaN | 3,930.2 | 468.3 | 8.39× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,314.2 | 274.0 | 8.45× faster |
| amax | 3 elements | 830.5 | 98.1 | 8.47× faster |
| cumprod | 3 elements | 872.0 | 101.7 | 8.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,962.0 | 2,896.4 | 8.62× faster |
| mean | 1,024 elements | 1,730.5 | 200.1 | 8.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,869.0 | 2,867.1 | 8.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,991.3 | 2,876.8 | 8.69× faster |
| amin | 3 elements | 848.9 | 97.5 | 8.71× faster |
| clip | 3 elements | 1,202.1 | 134.9 | 8.91× faster |
| sum | 3 elements | 890.1 | 99.7 | 8.93× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,219.4 | 2,896.4 | 9.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,420.0 | 2,916.0 | 9.06× faster |
| std | 1,024 elements | 5,338.6 | 589.0 | 9.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,148.0 | 782.8 | 9.13× faster |
| linalg.norm | 3 elements | 683.0 | 74.4 | 9.18× faster |
| any | 1,024 elements | 1,223.2 | 133.1 | 9.19× faster |
| Output reuse: mean | 8 × 3, float64 | 2,035.4 | 220.1 | 9.25× faster |
| Output reuse: any | 512 × 3, float64 | 4,270.8 | 460.3 | 9.28× faster |
| var | 1,024 elements | 5,025.9 | 539.0 | 9.32× faster |
| interp.periodic | 3 elements | 4,792.2 | 512.4 | 9.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,245.8 | 234.9 | 9.56× faster |
| roll | 1,024 elements | 4,552.5 | 475.3 | 9.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,741.0 | 2,886.6 | 9.61× faster |
| distance | 3 elements | 937.2 | 97.5 | 9.61× faster |
| 3D vector length (norm) | pre-existing rows | 710.5 | 73.8 | 9.63× faster |
| isposinf | 3 elements | 879.5 | 90.6 | 9.71× faster |
| 2D vector distance | pre-existing rows | 963.5 | 99.1 | 9.72× faster |
| cross | 1,024 × 3 | 14,984.7 | 1,536.4 | 9.75× faster |
| all | 3 elements | 952.6 | 96.7 | 9.85× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,736.9 | 176.1 | 9.86× faster |
| nansum | 3 elements, finite/NaN | 2,068.6 | 208.1 | 9.94× faster |
| fabs | 1,024 elements | 1,852.5 | 185.1 | 10.01× faster |
| Output reuse: all | 512 × 3, float64 | 4,355.9 | 430.2 | 10.13× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,695.0 | 1,634.9 | 10.21× faster |
| 2D vector length (norm) | pre-existing rows | 715.3 | 69.5 | 10.29× faster |
| sin | 1,024 elements | 3,810.0 | 367.9 | 10.36× faster |
| tan | 1,024 elements | 3,692.1 | 355.1 | 10.40× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,640.5 | 250.2 | 10.55× faster |
| 3D vector distance | pre-existing rows | 960.9 | 87.5 | 10.98× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,964.4 | 1,401.2 | 11.39× faster |
| cos | 1,024 elements | 4,125.0 | 357.8 | 11.53× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,425.5 | 210.1 | 11.54× faster |
| Output reuse: var | 8 × 3, float64 | 4,540.9 | 390.1 | 11.64× faster |
| normalize | 3 elements | 1,044.2 | 89.6 | 11.65× faster |
| Output reuse: std | 8 × 3, float64 | 4,765.9 | 400.1 | 11.91× faster |
| random.randint | 3 elements | 2,416.6 | 201.2 | 12.01× faster |
| mean | 3 elements | 1,586.4 | 130.6 | 12.15× faster |
| determinant | 3 × 3 | 1,274.4 | 104.7 | 12.17× faster |
| linalg.det | 3 × 3 | 1,238.3 | 99.2 | 12.48× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,189.3 | 890.4 | 12.57× faster |
| linspace | 3 elements | 2,207.0 | 173.2 | 12.74× faster |
| 3D vector normalization | pre-existing rows | 1,166.6 | 91.5 | 12.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,972.8 | 2,103.8 | 12.82× faster |
| unique: return counts | 8 elements | 4,266.3 | 332.7 | 12.82× faster |
| tile | 3 elements | 1,791.0 | 137.6 | 13.02× faster |
| roll | 3 elements | 3,802.1 | 290.7 | 13.08× faster |
| Arguments: unique equal nan | 8 elements | 4,320.9 | 330.1 | 13.09× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,558.0 | 2,084.3 | 13.70× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 24,179.2 | 1,751.6 | 13.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,590.3 | 474.5 | 13.89× faster |
| argwhere | 3 elements | 1,409.8 | 101.2 | 13.93× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,780.9 | 340.1 | 14.06× faster |
| Arguments: var correction | 8 × 3, float64 | 4,640.9 | 330.0 | 14.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 24,746.7 | 1,756.5 | 14.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,030.7 | 2,094.0 | 14.34× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,057.1 | 2,015.7 | 14.42× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,245.8 | 1,741.7 | 14.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 25,265.4 | 1,731.9 | 14.59× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,358.5 | 499.1 | 14.74× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,686.3 | 450.1 | 14.86× faster |
| Array protocol: contains | 3 int64 elements | 897.6 | 60.0 | 14.96× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,991.0 | 330.1 | 15.12× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,605.9 | 300.1 | 15.35× faster |
| nanmax | 3 elements, finite/NaN | 1,508.8 | 98.1 | 15.38× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 23,983.5 | 1,546.1 | 15.51× faster |
| Arguments: unique options | 8 elements | 7,471.4 | 480.1 | 15.56× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,830.9 | 310.1 | 15.58× faster |
| Arguments: std correction | 8 × 3, float64 | 4,890.9 | 310.1 | 15.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 20,754.3 | 1,311.2 | 15.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,009.9 | 1,340.5 | 17.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 23,122.4 | 1,340.6 | 17.25× faster |
| nanmin | 3 elements, finite/NaN | 1,592.4 | 91.6 | 17.38× faster |
| unique | 1,024 elements | 7,128.7 | 389.6 | 18.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,087.9 | 710.4 | 21.24× faster |
| unique | 3 elements | 4,322.0 | 185.2 | 23.34× faster |
| 2D vector normalization | pre-existing rows | 2,238.6 | 90.1 | 24.85× faster |
| std | 3 elements | 4,684.1 | 155.1 | 30.20× faster |
| isclose | 3 elements | 7,673.7 | 249.2 | 30.79× faster |
| unique: axis=0, return index | 8 × 2 | 13,337.2 | 420.7 | 31.70× faster |
| unique: axis=0, return counts | 512 × 2 | 125,719.9 | 3,581.3 | 35.10× faster |
| unique: axis=0, return counts | 8 × 2 | 15,171.9 | 430.6 | 35.23× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,497.0 | 548.0 | 35.58× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 139,737.1 | 3,845.6 | 36.34× faster |
| var | 3 elements | 4,288.2 | 115.6 | 37.10× faster |
| unique: axis=0, return index | 512 × 2 | 131,092.0 | 3,234.0 | 40.54× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 179,434.4 | 4,260.9 | 42.11× faster |
| allclose | 3 elements | 8,652.0 | 132.6 | 65.25× faster |
| cross | 3 elements | 10,101.7 | 87.7 | 115.18× faster |
| 3D vector cross product | pre-existing rows | 10,294.5 | 89.2 | 115.41× faster |
| Array protocol: repr | 3 int64 elements | 11,978.0 | 95.9 | 124.90× faster |
| coplanar | 4 points | 12,034.0 | 53.0 | 227.06× faster |
| coplanar | 1,024 points | 632,049.2 | 916.9 | 689.33× faster |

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
