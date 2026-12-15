# nvarray common-path full benchmark (arm64, darwin)

**2026-12-14 18:09 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1836/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **3.67× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| vector norm: ord=-1, axis=0 **NumPy wins** | 512 elements | 2,229.1 | 909,527.0 | 408.02× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 512 elements | 6,281.2 | 931,520.9 | 148.30× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 512 elements | 6,758.3 | 924,658.3 | 136.82× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 512 elements | 1,150.0 | 48,043.7 | 41.78× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 512 elements | 1,187.5 | 45,881.3 | 38.64× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 512 elements | 1,356.2 | 51,097.9 | 37.68× slower |
| vector norm: ord=inf, axis=0 **NumPy wins** | 512 elements | 1,404.1 | 48,389.6 | 34.46× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 15,452.0 | 428,566.6 | 27.74× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 15,504.2 | 426,743.7 | 27.52× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 15,662.5 | 426,956.2 | 27.26× slower |
| 2D vector cross product **NumPy wins** | pre-existing rows | 298.2 | 7,333.5 | 24.59× slower |
| vector norm: ord=0, axis=0 **NumPy wins** | 512 elements | 2,085.4 | 31,791.6 | 15.24× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 375.0 | 4,308.4 | 11.49× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 400.0 | 4,372.9 | 10.93× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 420.9 | 4,200.0 | 9.98× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 420.9 | 4,058.3 | 9.64× slower |
| vector norm: ord=-1, axis=0 **NumPy wins** | 8 elements | 1,872.9 | 16,964.6 | 9.06× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 8 elements | 2,187.5 | 17,445.8 | 7.98× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 8 elements | 2,208.3 | 17,166.7 | 7.77× slower |
| signbit **NumPy wins** | 1,024 elements | 356.9 | 2,507.1 | 7.02× slower |
| isfinite **NumPy wins** | 1,024 elements | 373.1 | 2,506.9 | 6.72× slower |
| isinf **NumPy wins** | 1,024 elements | 388.8 | 2,423.8 | 6.23× slower |
| isnan **NumPy wins** | 1,024 elements | 386.3 | 2,384.8 | 6.17× slower |
| true divide **NumPy wins** | 1,024 elements | 487.9 | 2,963.9 | 6.07× slower |
| divide **NumPy wins** | 1,024 elements | 488.8 | 2,962.0 | 6.06× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,708.0 | 8,792.0 | 5.15× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,750.0 | 8,917.0 | 5.10× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 2,162.5 | 10,379.1 | 4.80× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 2,210.5 | 10,422.9 | 4.72× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 2,160.4 | 10,079.2 | 4.67× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 2,206.3 | 10,035.4 | 4.55× slower |
| Array method: min **NumPy wins** | 1,024 elements | 479.7 | 2,070.5 | 4.32× slower |
| minimum **NumPy wins** | 1,024 elements | 497.8 | 2,090.3 | 4.20× slower |
| maximum **NumPy wins** | 1,024 elements | 501.8 | 2,090.3 | 4.17× slower |
| argmax **NumPy wins** | 1,024 elements | 1,295.2 | 5,141.3 | 3.97× slower |
| argmin **NumPy wins** | 1,024 elements | 1,309.0 | 5,137.5 | 3.92× slower |
| Output reuse: isneginf **NumPy wins** | 512 × 3, float64 | 1,220.9 | 4,616.6 | 3.78× slower |
| matrix norm: ord=None, axis=(2,0) **NumPy wins** | 2 × 8 × 8, float64 | 1,800.0 | 6,512.5 | 3.62× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 12,535.4 | 41,170.9 | 3.28× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 12,587.6 | 41,125.0 | 3.27× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 12,777.1 | 41,431.2 | 3.24× slower |
| Output reuse: vecdot **NumPy wins** | 8 × 3, float64 | 595.9 | 1,800.0 | 3.02× slower |
| Output reuse: isposinf **NumPy wins** | 512 × 3, float64 | 1,533.3 | 4,539.6 | 2.96× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 8 × 3, float64 | 741.6 | 2,189.6 | 2.95× slower |
| fmin.different **NumPy wins** | 1,024 elements | 480.0 | 1,380.8 | 2.88× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,208.0 | 8,917.0 | 2.78× slower |
| fmin **NumPy wins** | 1,024 elements | 505.4 | 1,402.5 | 2.78× slower |
| fmax **NumPy wins** | 1,024 elements | 508.1 | 1,405.2 | 2.77× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,187.5 | 8,750.0 | 2.75× slower |
| normalize **NumPy wins** | 1,024 elements | 1,473.5 | 3,932.8 | 2.67× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 979.2 | 2,473.0 | 2.53× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 970.9 | 2,435.5 | 2.51× slower |
| matrix norm: ord=None, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 1,704.1 | 4,175.0 | 2.45× slower |
| cross **NumPy wins** | 3 elements | 9,543.7 | 23,186.3 | 2.43× slower |
| matrix norm: ord=fro, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 1,729.2 | 4,183.3 | 2.42× slower |
| 3D vector cross product **NumPy wins** | pre-existing rows | 9,525.4 | 23,043.3 | 2.42× slower |
| isneginf **NumPy wins** | 1,024 elements | 1,144.8 | 2,709.4 | 2.37× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 1,504.2 | 3,525.0 | 2.34× slower |
| Array method: max **NumPy wins** | 1,024 elements | 476.9 | 1,111.4 | 2.33× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,042.0 | 4,708.0 | 2.31× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,042.0 | 4,666.0 | 2.29× slower |
| amin **NumPy wins** | 1,024 elements | 921.4 | 2,035.5 | 2.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 4,709.0 | 2.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 4,729.5 | 2.12× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,112.5 | 4,437.5 | 2.10× slower |
| ptp **NumPy wins** | 1,024 elements | 1,529.0 | 3,128.5 | 2.05× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 822.9 | 1,608.3 | 1.95× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 825.0 | 1,608.3 | 1.95× slower |
| 2D vector length (norm) **NumPy wins** | pre-existing rows | 683.2 | 1,261.5 | 1.85× slower |
| isposinf **NumPy wins** | 1,024 elements | 1,468.3 | 2,709.4 | 1.85× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 823.3 | 1,515.5 | 1.84× slower |
| 3D vector length (norm) **NumPy wins** | pre-existing rows | 683.3 | 1,257.7 | 1.84× slower |
| linalg.norm **NumPy wins** | 3 elements | 684.9 | 1,257.1 | 1.84× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 3,875.0 | 1.79× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 4,208.0 | 1.76× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 3,875.0 | 1.75× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 4,208.5 | 1.74× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,434.4 | 14,676.7 | 1.74× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 825.0 | 1,422.9 | 1.72× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 825.0 | 1,420.9 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 4,042.0 | 1.67× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 4,084.0 | 1.66× slower |
| around.decimals **NumPy wins** | 1,024 elements | 1,940.4 | 3,220.2 | 1.66× slower |
| round.decimals **NumPy wins** | 1,024 elements | 1,965.2 | 3,227.7 | 1.64× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 4,750.0 | 1.63× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 4,750.0 | 1.61× slower |
| cross **NumPy wins** | 1,024 × 3 | 15,076.5 | 23,852.5 | 1.58× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,767.9 | 5,875.6 | 1.56× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 2,047.9 | 2,977.0 | 1.45× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 2,091.6 | 3,002.1 | 1.44× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 2,073.0 | 2,968.8 | 1.43× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 2,102.1 | 3,010.4 | 1.43× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 4,208.0 | 1.42× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 4,208.0 | 1.40× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,484.1 | 2,053.8 | 1.38× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 3,916.0 | 1.36× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 4,083.0 | 1.36× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 4,125.0 | 1.36× slower |
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, float64, reversed | 5,917.0 | 8,000.0 | 1.35× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, reversed | 11,750.0 | 15,562.5 | 1.32× slower |
| divide **NumPy wins** | 3 elements | 255.7 | 337.8 | 1.32× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, contiguous | 11,646.0 | 15,354.5 | 1.32× slower |
| true divide **NumPy wins** | 3 elements | 255.5 | 335.5 | 1.31× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 3,875.0 | 1.30× slower |
| normalize **NumPy wins** | 3 elements | 1,086.6 | 1,399.3 | 1.29× slower |
| Output reuse: logical xor **NumPy wins** | 8 × 3, float64 | 929.1 | 1,187.5 | 1.28× slower |
| Output reuse: logical or **NumPy wins** | 8 × 3, float64 | 935.4 | 1,179.1 | 1.26× slower |
| Output reuse: logical and **NumPy wins** | 8 × 3, float64 | 937.5 | 1,181.2 | 1.26× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 8 elements | 954.2 | 1,195.9 | 1.25× slower |
| 2D vector normalization **NumPy wins** | pre-existing rows | 1,113.5 | 1,393.3 | 1.25× slower |
| 3D vector normalization **NumPy wins** | pre-existing rows | 1,117.4 | 1,391.0 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,584.0 | 10,667.0 | 1.24× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 8 elements | 1,104.1 | 1,366.6 | 1.24× slower |
| add **NumPy wins** | 3 elements | 264.0 | 326.3 | 1.24× slower |
| subtract **NumPy wins** | 3 elements | 262.5 | 323.6 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,666.0 | 10,666.0 | 1.23× slower |
| power **NumPy wins** | 1,024 elements | 7,669.8 | 9,424.8 | 1.23× slower |
| multiply **NumPy wins** | 3 elements | 263.1 | 323.1 | 1.23× slower |
| pow **NumPy wins** | 1,024 elements | 7,687.3 | 9,415.7 | 1.22× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 800.0 | 975.0 | 1.22× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 8 elements | 964.6 | 1,170.9 | 1.21× slower |
| 3D vector component-wise division **NumPy wins** | pre-existing rows | 272.0 | 328.1 | 1.21× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 512 × 3, float64 | 3,458.3 | 4,150.0 | 1.20× slower |
| 2D vector component-wise division **NumPy wins** | pre-existing rows | 271.0 | 324.8 | 1.20× slower |
| linalg.det **NumPy wins** | 32 × 32 | 4,798.8 | 5,693.9 | 1.19× slower |
| determinant **NumPy wins** | 32 × 32 | 4,792.3 | 5,664.1 | 1.18× slower |
| amax **NumPy wins** | 1,024 elements | 921.1 | 1,078.7 | 1.17× slower |
| Output reuse: vecdot **NumPy wins** | 512 × 3, float64 | 3,291.6 | 3,808.4 | 1.16× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,130.8 | 5,920.6 | 1.15× slower |
| 3D vector subtraction **NumPy wins** | pre-existing rows | 277.8 | 320.3 | 1.15× slower |
| Output reuse: logical and **NumPy wins** | 512 × 3, float64 | 2,158.3 | 2,487.5 | 1.15× slower |
| pow **NumPy wins** | 3 elements | 279.5 | 321.9 | 1.15× slower |
| power **NumPy wins** | 3 elements | 279.6 | 321.8 | 1.15× slower |
| 2D vector subtraction **NumPy wins** | pre-existing rows | 277.5 | 318.1 | 1.15× slower |
| 3D vector component-wise multiplication **NumPy wins** | pre-existing rows | 280.6 | 320.4 | 1.14× slower |
| 2D vector component-wise multiplication **NumPy wins** | pre-existing rows | 279.4 | 318.5 | 1.14× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,254.1 | 2,562.5 | 1.14× slower |
| 2D vector addition **NumPy wins** | pre-existing rows | 280.6 | 318.1 | 1.13× slower |
| 3D vector addition **NumPy wins** | pre-existing rows | 281.4 | 318.7 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,459.0 | 10,500.0 | 1.11× slower |
| vecdot **NumPy wins** | 1,024 elements | 619.8 | 687.5 | 1.11× slower |
| remainder **NumPy wins** | 3 elements | 276.7 | 301.0 | 1.09× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,125.0 | 9,917.0 | 1.09× slower |
| mod **NumPy wins** | 3 elements | 277.2 | 301.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 9,604.5 | 1.08× slower |
| minimum **NumPy wins** | 3 elements | 266.0 | 286.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 9,667.0 | 1.07× slower |
| maximum **NumPy wins** | 3 elements | 266.3 | 285.6 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,916.0 | 9,458.0 | 1.06× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,333.0 | 9,895.5 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,958.0 | 9,458.0 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,091.7 | 8,450.0 | 1.04× slower |
| Output reuse: logical or **NumPy wins** | 512 × 3, float64 | 2,325.0 | 2,408.3 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,208.5 | 10,500.0 | 1.03× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 12,079.2 | 12,295.9 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.2 | 60.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 60.6 | 61.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 61.0 | 61.3 | 1.00× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 59.8 | 1.00× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 791.0 | 792.0 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| subtract | 1,024 elements | 459.1 | 457.9 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 38.1 | 38.0 | 1.00× faster |
| add | 1,024 elements | 459.2 | 455.6 | 1.01× faster |
| multiply | 1,024 elements | 459.1 | 454.2 | 1.01× faster |
| Output reuse: sin | 512 × 3, float64 | 3,768.7 | 3,700.0 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,729.5 | 9,459.0 | 1.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,670.8 | 1,620.8 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 9,458.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 207.1 | 200.3 | 1.03× faster |
| Output reuse: tan | 512 × 3, float64 | 4,520.8 | 4,366.6 | 1.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.8 | 2,166.6 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 206.7 | 198.9 | 1.04× faster |
| logical not | 1,024 elements | 640.7 | 614.3 | 1.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 791.0 | 1.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 781.3 | 737.5 | 1.06× faster |
| Output reuse: cos | 512 × 3, float64 | 3,762.5 | 3,541.7 | 1.06× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,231.2 | 1,158.4 | 1.06× faster |
| vecdot | 3 elements | 469.2 | 440.6 | 1.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 2,042.0 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 2,042.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,841.7 | 7,212.5 | 1.09× faster |
| Array method: tolist | 3 elements | 108.2 | 98.9 | 1.09× faster |
| Array method: tobytes | 3 elements | 81.1 | 73.4 | 1.10× faster |
| divmod | 1,024 elements | 5,278.6 | 4,757.6 | 1.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 750.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,066.7 | 10,862.5 | 1.11× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,998.0 | 9,000.0 | 1.11× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 6,708.0 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,542.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,670.8 | 46,714.4 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,479.0 | 9,292.0 | 1.13× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,552.0 | 1,375.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 9,292.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,307.7 | 58,476.9 | 1.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 3,333.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,620.6 | 51,363.7 | 1.14× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.8 | 2,233.4 | 1.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.0 | 1,875.0 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,708.5 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,484.6 | 38,261.9 | 1.16× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,542.0 | 1.17× faster |
| Array method: transpose | 3 elements | 150.8 | 129.0 | 1.17× faster |
| hypot | 1,024 elements | 2,276.5 | 1,946.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,254.5 | 1,067.8 | 1.17× faster |
| logical xor | 1,024 elements | 976.6 | 830.8 | 1.18× faster |
| Array method: transpose | 1,024 elements | 151.7 | 129.0 | 1.18× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 446.8 | 378.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,675.0 | 7,316.6 | 1.19× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,841.7 | 1.19× faster |
| floor divide | 1,024 elements | 5,151.3 | 4,316.4 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,875.0 | 1.20× faster |
| std | 3 elements | 4,738.3 | 3,941.0 | 1.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 5,167.0 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,089.6 | 5,029.2 | 1.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 470.7 | 388.1 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,737.5 | 7,191.7 | 1.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,083.0 | 7,458.0 | 1.22× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 452.9 | 370.7 | 1.22× faster |
| random.seed | seed value | 1,522.3 | 1,245.8 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 1,875.0 | 1.22× faster |
| std | 1,024 elements | 5,485.2 | 4,479.2 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,742.1 | 1,420.8 | 1.23× faster |
| arctan2 | 1,024 elements | 6,842.0 | 5,579.3 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 1,791.0 | 1.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 709.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,583.5 | 3,708.0 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| remainder | 1,024 elements | 5,206.2 | 4,201.7 | 1.24× faster |
| logical and | 1,024 elements | 1,066.6 | 859.6 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 173.3 | 139.4 | 1.24× faster |
| mod | 1,024 elements | 5,252.6 | 4,221.3 | 1.24× faster |
| sin | 1,024 elements | 2,779.2 | 2,231.8 | 1.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 473.3 | 379.6 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 3,709.0 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,125.0 | 7,291.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,791.0 | 1.26× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,292.0 | 8,167.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 766.6 | 608.3 | 1.26× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,334.0 | 7,395.5 | 1.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,652.1 | 1,308.4 | 1.26× faster |
| Output reuse: signbit | 8 × 3, float64 | 258.3 | 204.2 | 1.26× faster |
| fromiter | 1,024 elements | 11,800.2 | 9,320.4 | 1.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 625.0 | 1.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 457.5 | 361.0 | 1.27× faster |
| Output reuse: log | 512 × 3, float64 | 4,700.0 | 3,704.2 | 1.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,670.8 | 1,316.7 | 1.27× faster |
| tan | 1,024 elements | 3,567.9 | 2,807.2 | 1.27× faster |
| right shift | 1,024 elements | 495.8 | 390.0 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 136.0 | 106.9 | 1.27× faster |
| Array method: ravel | 1,024 elements | 95.1 | 74.6 | 1.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 4,833.0 | 1.28× faster |
| Array method: ravel | 3 elements | 95.3 | 74.6 | 1.28× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 523.6 | 409.5 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,095.8 | 4,766.7 | 1.28× faster |
| clip | 1,024 elements | 1,895.7 | 1,476.2 | 1.28× faster |
| Output reuse: isfinite | 8 × 3, float64 | 262.5 | 204.2 | 1.29× faster |
| concatenate | 3 elements | 390.0 | 303.3 | 1.29× faster |
| Output reuse: isinf | 8 × 3, float64 | 262.5 | 204.1 | 1.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,542.0 | 8,167.0 | 1.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 456.3 | 352.3 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,583.0 | 7,395.5 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 3,500.0 | 1.30× faster |
| 2D vector addition | existing row, tuple as left operand | 464.0 | 356.3 | 1.30× faster |
| log | 1,024 elements | 3,245.8 | 2,490.0 | 1.30× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 548.1 | 420.0 | 1.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 465.1 | 356.0 | 1.31× faster |
| cos | 1,024 elements | 2,852.1 | 2,177.7 | 1.31× faster |
| Output reuse: isnan | 8 × 3, float64 | 262.5 | 200.0 | 1.31× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 529.6 | 403.5 | 1.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 458.9 | 349.6 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.5 | 3,458.5 | 1.31× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 791.0 | 1.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 1,833.0 | 1.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 482.0 | 365.5 | 1.32× faster |
| operator.right shift | 1,024 elements | 508.2 | 384.8 | 1.32× faster |
| 2D vector addition | existing row, tuple as right operand | 460.8 | 348.9 | 1.32× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 7,209.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 625.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 1,750.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,741.7 | 3,550.0 | 1.34× faster |
| Array method: reshape | 1,024 elements | 141.2 | 105.6 | 1.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 552.0 | 412.6 | 1.34× faster |
| 3D vector addition | existing row, tuple as left operand | 487.8 | 363.5 | 1.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 479.4 | 356.8 | 1.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 490.7 | 363.4 | 1.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,792.0 | 7,250.0 | 1.35× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 7,333.0 | 1.35× faster |
| squeeze | 1 × 3 | 193.5 | 142.9 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,750.0 | 1.36× faster |
| zeros | 1,024 elements | 240.1 | 176.9 | 1.36× faster |
| 3D vector addition | existing row, tuple as right operand | 484.3 | 356.7 | 1.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 483.9 | 356.2 | 1.36× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 325.0 | 1.36× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 537.3 | 394.4 | 1.36× faster |
| log2 | 1,024 elements | 3,299.8 | 2,418.3 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,770.5 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 275.0 | 200.0 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 593.8 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 814.6 | 591.7 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 1,750.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,666.0 | 6,250.0 | 1.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,937.5 | 6,437.5 | 1.39× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 537.8 | 387.1 | 1.39× faster |
| Output reuse: logical not | 8 × 3, float64 | 266.7 | 191.6 | 1.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 542.9 | 389.7 | 1.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 535.7 | 383.9 | 1.40× faster |
| concatenate | 1,024 elements | 698.8 | 500.6 | 1.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,041.0 | 6,458.0 | 1.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 6,250.0 | 1.40× faster |
| Output reuse: square | 8 × 3, float64 | 262.5 | 187.5 | 1.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 544.1 | 387.4 | 1.40× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 559.8 | 398.3 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,687.5 | 3,333.0 | 1.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 541.3 | 384.7 | 1.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 3,750.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.5 | 3,333.0 | 1.41× faster |
| squared distance | 1,024 elements | 983.8 | 696.1 | 1.41× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.1 | 462.5 | 1.41× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 554.7 | 391.5 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,416.5 | 8,042.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,416.5 | 8,041.0 | 1.42× faster |
| 3D vector addition | indexed row, tuple as left operand | 567.0 | 397.4 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,812.5 | 8,270.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,041.0 | 1.43× faster |
| log10 | 1,024 elements | 3,572.3 | 2,497.1 | 1.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 566.3 | 395.2 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 513.1 | 357.9 | 1.43× faster |
| sin out | 512 elements | 1,775.0 | 1,237.5 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,812.5 | 8,208.0 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,167.0 | 5,666.5 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 514.0 | 356.6 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,291.0 | 1.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 565.0 | 391.2 | 1.44× faster |
| float64 | scalar 3 | 89.8 | 62.1 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 7,833.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,042.0 | 1.45× faster |
| float64 | scalar 1,024 | 89.4 | 61.7 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 1,667.0 | 1.45× faster |
| 3D vector addition | indexed row, tuple as right operand | 566.0 | 390.4 | 1.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,042.0 | 6,916.5 | 1.45× faster |
| bincount | 1,024 elements | 1,548.5 | 1,065.8 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 458.0 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 837.5 | 575.0 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,417.0 | 7,833.0 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,145.5 | 6,958.0 | 1.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,396.0 | 7,125.0 | 1.46× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 302.1 | 1.46× faster |
| var | 3 elements | 4,415.8 | 3,014.4 | 1.46× faster |
| var | 1,024 elements | 5,181.9 | 3,533.5 | 1.47× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.5 | 312.5 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,771.0 | 8,020.5 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 8,000.0 | 1.47× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,584.0 | 6,500.0 | 1.47× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,292.0 | 9,000.0 | 1.48× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,375.0 | 5,667.0 | 1.48× faster |
| frombuffer.writable | 3 elements | 139.8 | 94.4 | 1.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 7,083.0 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,458.0 | 1.49× faster |
| Output reuse: round | 512 × 3, float64 | 825.0 | 554.2 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,609.3 | 1,079.9 | 1.49× faster |
| nvarray | 1,024 elements | 238.3 | 159.9 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 140.6 | 94.2 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,683.3 | 2,466.6 | 1.49× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,191.6 | 3,475.0 | 1.49× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,646.0 | 7,125.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,607.5 | 1,075.2 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,084.1 | 1,393.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 1,500.0 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 216.6 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.5 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 218.8 | 1.50× faster |
| exp | 1,024 elements | 2,745.6 | 1,823.1 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 250.0 | 166.0 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 250.0 | 166.0 | 1.51× faster |
| flip | 1,024 elements | 267.1 | 177.1 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 2,125.0 | 1.51× faster |
| Output reuse: log | 8 × 3, float64 | 320.8 | 212.5 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,270.5 | 2,166.0 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 327.1 | 216.6 | 1.51× faster |
| atleast 1d | 3 elements | 162.7 | 107.7 | 1.51× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,541.0 | 8,959.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,459.0 | 1.51× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,458.0 | 1.51× faster |
| atleast 1d | 1,024 elements | 162.7 | 107.3 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 2,083.0 | 1.52× faster |
| Output reuse: var | 512 × 3, float64 | 13,066.7 | 8,575.0 | 1.52× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.9 | 210.4 | 1.53× faster |
| Output reuse: std | 512 × 3, float64 | 13,533.3 | 8,870.9 | 1.53× faster |
| flip | 3 elements | 270.2 | 177.1 | 1.53× faster |
| repeat | 1,024 elements | 1,252.1 | 817.5 | 1.53× faster |
| sqrt | 1,024 elements | 600.7 | 391.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 2,250.0 | 1.54× faster |
| sinh | 1,024 elements | 3,491.2 | 2,270.8 | 1.54× faster |
| Array method: reshape | 3 elements | 141.4 | 91.9 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,458.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,253.5 | 1,456.8 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,229.2 | 1,440.7 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 1,750.0 | 1.55× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,083.0 | 6,500.0 | 1.55× faster |
| sqrt out | 512 elements | 433.3 | 279.2 | 1.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 583.0 | 375.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,150.0 | 8,441.6 | 1.56× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,625.0 | 8,745.8 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 2,084.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 2,083.5 | 1.56× faster |
| Arguments: var correction | 512 × 3, float64 | 13,179.2 | 8,433.4 | 1.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,292.0 | 6,583.0 | 1.56× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,231.2 | 8,462.5 | 1.56× faster |
| Arguments: std correction | 512 × 3, float64 | 13,654.2 | 8,727.1 | 1.56× faster |
| prod | 1,024 elements | 2,163.7 | 1,381.5 | 1.57× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,745.8 | 8,750.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,750.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 175.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.0 | 2,250.0 | 1.57× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,650.0 | 4,218.7 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 270.8 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,709.0 | 6,125.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,562.5 | 2,875.0 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 437.5 | 275.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,417.0 | 5,916.0 | 1.59× faster |
| log1p | 1,024 elements | 4,583.3 | 2,879.2 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,729.0 | 6,104.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 2,062.5 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 445.9 | 279.2 | 1.60× faster |
| Output reuse: negative | 512 × 3, float64 | 445.9 | 279.2 | 1.60× faster |
| empty | 1,024 elements | 142.2 | 88.9 | 1.60× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,250.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,479.0 | 5,916.0 | 1.60× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,700.0 | 2,929.2 | 1.60× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 275.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 2,875.0 | 1.61× faster |
| Output reuse: exp | 8 × 3, float64 | 308.4 | 191.7 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,291.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 1,833.0 | 1.61× faster |
| Output reuse: log1p | 8 × 3, float64 | 350.0 | 216.7 | 1.62× faster |
| Output reuse: exp | 512 × 3, float64 | 3,966.7 | 2,454.2 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 445.8 | 275.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,312.5 | 2,042.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,470.8 | 3,358.4 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,917.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,812.5 | 1.63× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.4 | 158.3 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 912.5 | 558.3 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,167.0 | 1,937.5 | 1.63× faster |
| iterable | 1,024 elements | 96.9 | 59.2 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,292.0 | 1.64× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.1 | 200.0 | 1.65× faster |
| iterable | 3 elements | 97.1 | 59.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,020.5 | 1,833.0 | 1.65× faster |
| nvarray | 3 elements | 121.7 | 73.8 | 1.65× faster |
| zeros | 3 elements | 121.5 | 73.6 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 1,792.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 1,791.0 | 1.65× faster |
| Output reuse: sin | 8 × 3, float64 | 316.6 | 191.6 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,882.8 | 1,134.2 | 1.66× faster |
| array | 3 elements | 222.3 | 133.9 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| Output reuse: ceil | 512 × 3, float64 | 445.8 | 266.7 | 1.67× faster |
| empty | 3 elements | 117.2 | 70.0 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.9 | 191.6 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,791.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.0 | 1,542.0 | 1.68× faster |
| Array method: flatten | 1,024 elements | 332.9 | 198.6 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,708.0 | 1.68× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 208.3 | 1.68× faster |
| square | 3 elements | 237.1 | 140.6 | 1.69× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.5 | 200.0 | 1.69× faster |
| Array method: copy | 1,024 elements | 330.7 | 195.9 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 404.2 | 1.69× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 541.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,604.5 | 2,708.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 1,542.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 416.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| Output reuse: power | 8 × 3, float64 | 589.6 | 345.9 | 1.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,500.0 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 312.5 | 183.3 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 292.0 | 1.71× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,875.0 | 1,675.0 | 1.72× faster |
| ndim | 1,024 elements | 120.2 | 70.0 | 1.72× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,729.5 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.8 | 316.7 | 1.72× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.3 | 1,672.9 | 1.72× faster |
| Output reuse: cos | 8 × 3, float64 | 316.7 | 183.4 | 1.73× faster |
| frombuffer | 1,024 elements | 160.8 | 93.1 | 1.73× faster |
| frombuffer | 3 elements | 159.8 | 92.5 | 1.73× faster |
| ndim | 3 elements | 120.0 | 69.4 | 1.73× faster |
| diagonal | 1 × 3 | 397.5 | 229.6 | 1.73× faster |
| trunc | 3 elements | 237.1 | 136.7 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 479.5 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 479.5 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,024.4 | 1,739.9 | 1.74× faster |
| square | 1,024 elements | 408.1 | 234.4 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 7,750.0 | 1.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,823.1 | 1,046.0 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,166.5 | 7,541.5 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,167.0 | 7,541.5 | 1.75× faster |
| diagonal | 32 × 32 | 400.0 | 229.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 166.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,541.5 | 7,729.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 166.0 | 1.75× faster |
| integer mod | 1,024 elements, int64 | 1,841.5 | 1,048.8 | 1.76× faster |
| integer remainder | 1,024 elements, int64 | 1,842.2 | 1,047.2 | 1.76× faster |
| 2D vector squared distance | pre-existing rows | 628.9 | 356.0 | 1.77× faster |
| log | 3 elements | 239.2 | 135.2 | 1.77× faster |
| fromiter | 3 elements | 345.0 | 195.0 | 1.77× faster |
| squared distance | 3 elements | 630.1 | 356.1 | 1.77× faster |
| 3D vector squared distance | pre-existing rows | 632.2 | 356.7 | 1.77× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 366.7 | 1.77× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 366.7 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 458.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,020.9 | 5,645.9 | 1.77× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 658.3 | 370.8 | 1.78× faster |
| expm1 | 1,024 elements | 3,227.9 | 1,818.1 | 1.78× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,771.7 | 15,636.9 | 1.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 3,084.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,485.5 | 833.4 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| sin out | 8 elements | 275.0 | 154.1 | 1.78× faster |
| interp | 1,024 elements | 4,936.2 | 2,765.8 | 1.78× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,593.8 | 17,104.2 | 1.79× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,829.2 | 3,258.3 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.0 | 1,792.0 | 1.79× faster |
| log10 | 3 elements | 240.0 | 134.0 | 1.79× faster |
| log1p | 3 elements | 240.8 | 134.4 | 1.79× faster |
| array split | 1,024 elements | 3,557.9 | 1,983.3 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 1,417.0 | 1.79× faster |
| expm1 | 3 elements | 239.6 | 133.3 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,252.1 | 695.8 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 416.5 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 435.5 | 241.7 | 1.80× faster |
| log2 | 3 elements | 239.6 | 132.9 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,737.5 | 3,733.3 | 1.80× faster |
| trunc | 1,024 elements | 410.6 | 227.3 | 1.81× faster |
| distance | 1,024 elements | 1,309.3 | 724.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,020.5 | 1,667.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,250.0 | 1,792.0 | 1.81× faster |
| Output reuse: positive | 8 × 3, float64 | 264.5 | 145.8 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 459.0 | 1.81× faster |
| Array method: astype | 3 elements | 206.9 | 113.8 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 458.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,270.5 | 7,292.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 258.3 | 141.6 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 479.5 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 479.5 | 1.82× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,168.8 | 17,066.7 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 7,250.0 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,895.5 | 7,042.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 527.0 | 287.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.0 | 1,750.0 | 1.83× faster |
| Arguments: take clip | 8 × 3, float64 | 741.7 | 404.2 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 7,083.5 | 1.84× faster |
| exp | 3 elements | 237.1 | 128.8 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,145.5 | 1,708.0 | 1.84× faster |
| rad2deg | 3 elements | 236.0 | 128.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,541.0 | 2,458.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.0 | 1,666.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 1,417.0 | 1.85× faster |
| Output reuse: abs | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| Array method: flatten | 3 elements | 171.6 | 92.5 | 1.86× faster |
| arange | 1,024 elements | 425.1 | 228.9 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,104.5 | 2,208.5 | 1.86× faster |
| degrees | 3 elements | 235.5 | 126.7 | 1.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.4 | 354.2 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 291.0 | 1.86× faster |
| arcsin | 3 elements | 240.4 | 129.2 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,500.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.4 | 166.6 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.5 | 2,459.0 | 1.86× faster |
| arcsinh | 3 elements | 251.9 | 134.4 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,667.0 | 6,750.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| arctan | 3 elements | 241.2 | 128.5 | 1.88× faster |
| Array method: copy | 3 elements | 167.1 | 89.0 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 979.1 | 520.8 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 354.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 1,417.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 266.7 | 141.7 | 1.88× faster |
| sinh | 3 elements | 242.3 | 128.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 185.4 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 529.2 | 279.2 | 1.90× faster |
| Output reuse: concatenate | 8 × 3, float64 | 529.2 | 279.1 | 1.90× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,250.0 | 6,458.5 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,631.0 | 859.0 | 1.90× faster |
| arctan | 1,024 elements | 3,960.0 | 2,084.6 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,959.0 | 2,084.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 416.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 416.0 | 1.90× faster |
| sqrt out | 8 elements | 250.0 | 131.2 | 1.91× faster |
| Output reuse: rint | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,629.2 | 854.2 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 458.5 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 458.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,875.0 | 1.91× faster |
| dot | 1,024 elements | 504.8 | 264.1 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,459.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,459.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| split | 1,024 elements | 3,922.5 | 2,039.6 | 1.92× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,459.0 | 2,834.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,459.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 1,875.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 258.4 | 133.3 | 1.94× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 375.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 158.3 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,020.5 | 2,062.5 | 1.95× faster |
| left shift | 1,024 elements | 465.4 | 238.2 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,416.5 | 5,833.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 1,625.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 539.6 | 275.0 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,595.8 | 17,116.6 | 1.96× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.8 | 3,168.8 | 1.96× faster |
| size | 1,024 elements | 144.0 | 73.3 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,791.5 | 6,000.0 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 850.3 | 432.2 | 1.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.2 | 383.3 | 1.97× faster |
| Output reuse: sign | 8 × 3, float64 | 266.7 | 135.5 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,812.5 | 6,000.0 | 1.97× faster |
| Output reuse: floor | 8 × 3, float64 | 262.5 | 133.3 | 1.97× faster |
| atleast 2d | 3 elements | 309.8 | 157.1 | 1.97× faster |
| Output reuse: add | 512 × 3, float64 | 608.3 | 308.3 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 1,625.0 | 1.97× faster |
| size | 3 elements | 144.8 | 73.3 | 1.98× faster |
| arcsin | 1,024 elements | 4,501.5 | 2,276.2 | 1.98× faster |
| array split | 3 elements | 3,053.8 | 1,542.7 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| empty like | 3 elements | 182.5 | 92.1 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,479.0 | 5,792.0 | 1.98× faster |
| integer add | 1,024 elements, int64 | 459.4 | 231.8 | 1.98× faster |
| atleast 2d | 1,024 elements | 310.6 | 156.7 | 1.98× faster |
| bitwise and | 1,024 elements | 455.1 | 229.2 | 1.99× faster |
| integer subtract | 1,024 elements, int64 | 459.8 | 231.4 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 1,750.0 | 1.99× faster |
| Output reuse: multiply | 512 × 3, float64 | 606.3 | 304.2 | 1.99× faster |
| interp.periodic | 1,024 elements | 21,926.2 | 10,994.8 | 1.99× faster |
| bitwise or | 1,024 elements | 456.4 | 228.8 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| squared length | 1,024 elements | 524.9 | 262.9 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| bincount | 3 elements | 235.2 | 117.7 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 258.3 | 129.2 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.3 | 154.2 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| Output reuse: subtract | 512 × 3, float64 | 608.3 | 304.2 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.5 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 458.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 916.0 | 458.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.5 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,041.5 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 175.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,583.0 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 333.3 | 166.6 | 2.00× faster |
| bitwise xor | 1,024 elements | 455.6 | 227.7 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| copysign | 3 elements | 257.7 | 128.1 | 2.01× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 812.5 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,429.2 | 2,195.9 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,209.0 | 1,584.0 | 2.03× faster |
| ceil | 1,024 elements | 409.9 | 202.2 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,458.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,458.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,791.5 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 583.3 | 287.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,416.5 | 5,625.0 | 2.03× faster |
| fabs | 3 elements | 236.5 | 116.5 | 2.03× faster |
| copy | 1,024 elements | 439.4 | 216.3 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,166.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,292.0 | 2.04× faster |
| rint | 1,024 elements | 415.6 | 204.0 | 2.04× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 508.4 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 435.5 | 212.8 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,770.5 | 5,750.0 | 2.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 479.2 | 233.4 | 2.05× faster |
| fmax | 3 elements | 267.5 | 130.2 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,709.0 | 2,292.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,479.5 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,458.5 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,604.5 | 1,750.0 | 2.06× faster |
| integer less | 1,024 elements, int64 | 438.6 | 212.9 | 2.06× faster |
| floor | 1,024 elements | 411.3 | 199.6 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 734.4 | 356.3 | 2.06× faster |
| operator.left shift | 1,024 elements | 480.3 | 233.0 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 440.0 | 213.4 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 440.0 | 213.3 | 2.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 333.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,458.0 | 5,542.0 | 2.07× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 483.3 | 233.3 | 2.07× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 479.2 | 231.3 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| fmin | 3 elements | 267.1 | 128.3 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 443.6 | 213.0 | 2.08× faster |
| arange | 3 elements | 258.7 | 124.2 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 409.8 | 196.6 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 979.5 | 2.08× faster |
| matmul | 1,024 elements | 661.2 | 317.1 | 2.09× faster |
| diff | 1,024 elements | 1,343.1 | 644.0 | 2.09× faster |
| Arguments: index range | 512 × 3, float64 | 16,795.9 | 8,047.9 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 472.6 | 226.0 | 2.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 471.5 | 225.4 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 437.5 | 209.0 | 2.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 418.8 | 200.0 | 2.09× faster |
| Output reuse: fabs | 8 × 3, float64 | 279.2 | 133.3 | 2.09× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 473.1 | 225.6 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 834.0 | 2.10× faster |
| split | 3 elements | 3,396.7 | 1,618.1 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.5 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 959.0 | 2.11× faster |
| operator.xor | 1,024 elements | 473.1 | 224.5 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| logical and | 3 elements | 269.2 | 127.6 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.5 | 375.0 | 2.11× faster |
| integer not equal | 1,024 elements, int64 | 450.3 | 213.3 | 2.11× faster |
| integer operator.add | 1,024 elements, int64 | 474.6 | 224.8 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 4,083.0 | 2.11× faster |
| negative | 1,024 elements | 421.7 | 199.6 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 4,250.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 4,250.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,750.0 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,125.0 | 1,000.0 | 2.12× faster |
| absolute | 1,024 elements | 409.6 | 192.7 | 2.13× faster |
| integer negative | 1,024 elements, int64 | 413.1 | 194.3 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| bitwise invert | 1,024 elements | 421.3 | 198.1 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 745.8 | 350.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,708.0 | 4,083.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 312.5 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 2,830.1 | 1,326.2 | 2.13× faster |
| integer abs | 1,024 elements, int64 | 409.5 | 191.7 | 2.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 292.0 | 2.14× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,791.0 | 5,500.0 | 2.14× faster |
| abs | 1,024 elements | 418.8 | 195.2 | 2.15× faster |
| bitwise not | 1,024 elements | 434.3 | 202.1 | 2.15× faster |
| integer operator.multiply | 1,024 elements, int64 | 748.6 | 348.3 | 2.15× faster |
| integer operator.positive | 1,024 elements, int64 | 415.3 | 192.7 | 2.16× faster |
| integer absolute | 1,024 elements, int64 | 414.1 | 192.0 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,042.0 | 2.16× faster |
| Output reuse: right shift | 8 × 3, int64 | 477.0 | 220.8 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 791.0 | 2.16× faster |
| result type | 3 elements | 134.7 | 62.3 | 2.16× faster |
| floor divide | 3 elements | 272.3 | 125.9 | 2.16× faster |
| Output reuse: sum | 512 × 3, float64 | 4,245.8 | 1,962.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 454.6 | 209.6 | 2.17× faster |
| rint | 3 elements | 231.7 | 106.7 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 455.7 | 209.8 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 958.5 | 2.17× faster |
| logical xor | 3 elements | 264.9 | 121.8 | 2.17× faster |
| radians | 3 elements | 236.2 | 108.6 | 2.17× faster |
| deg2rad | 3 elements | 236.4 | 108.6 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 334.0 | 2.18× faster |
| integer operator.less | 1,024 elements, int64 | 457.8 | 209.6 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 457.9 | 209.5 | 2.19× faster |
| inner | 1,024 elements | 623.3 | 285.0 | 2.19× faster |
| diff | 3 elements | 1,131.3 | 515.0 | 2.20× faster |
| invert | 1,024 elements | 427.0 | 194.3 | 2.20× faster |
| integer operator.greater equal | 1,024 elements, int64 | 460.7 | 209.3 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,042.0 | 5,459.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,208.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 792.0 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 464.7 | 210.3 | 2.21× faster |
| Output reuse: left shift | 8 × 3, int64 | 479.2 | 216.7 | 2.21× faster |
| logical or | 3 elements | 269.6 | 121.9 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.9 | 450.0 | 2.21× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| unique | 1,024 elements | 13,650.4 | 6,140.3 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 459.0 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.7 | 126.9 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.3 | 90.2 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 354.5 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 354.5 | 2.23× faster |
| signbit | 3 elements | 234.6 | 104.6 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.7 | 186.1 | 2.26× faster |
| shape | 3 elements | 133.3 | 59.0 | 2.26× faster |
| empty like | 1,024 elements | 207.5 | 91.7 | 2.26× faster |
| integer operator.invert | 1,024 elements, int64 | 420.5 | 185.7 | 2.26× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| Array method: all | 1,024 elements | 1,060.8 | 468.2 | 2.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 234.1 | 103.0 | 2.27× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,402.1 | 616.7 | 2.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 750.0 | 2.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,931.2 | 16,647.3 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| fmin.different | 3 elements | 242.9 | 106.5 | 2.28× faster |
| integer operator.negative | 1,024 elements, int64 | 420.9 | 184.5 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 552.1 | 241.7 | 2.28× faster |
| in-place right shift | 1,024 elements | 666.0 | 291.0 | 2.29× faster |
| shape | 1,024 elements | 135.2 | 59.0 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,150.0 | 8,787.5 | 2.29× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,187.5 | 5,750.0 | 2.29× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 179.2 | 2.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 220.8 | 95.9 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 416.0 | 2.30× faster |
| vstack | 1,024 elements | 1,450.8 | 628.5 | 2.31× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.4 | 112.5 | 2.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,416.0 | 5,791.0 | 2.32× faster |
| isfinite | 3 elements | 240.0 | 103.5 | 2.32× faster |
| operator.matmul | 1,024 elements | 675.0 | 291.0 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,578.6 | 679.9 | 2.32× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 895.5 | 2.33× faster |
| isnan | 3 elements | 239.4 | 102.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,587.5 | 680.5 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,042.0 | 875.0 | 2.33× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.8 | 179.2 | 2.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,916.0 | 2.35× faster |
| round.decimals | 3 elements | 1,436.9 | 611.5 | 2.35× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 292.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| isinf | 3 elements | 241.0 | 102.1 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,834.0 | 2.36× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,233.4 | 520.9 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 334.0 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 333.5 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,770.5 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 333.0 | 2.38× faster |
| operator.divmod | 3 elements | 621.9 | 261.4 | 2.38× faster |
| copy | 3 elements | 279.4 | 117.3 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,416.0 | 2,270.5 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,602.6 | 671.4 | 2.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 429.1 | 2.39× faster |
| Output reuse: hypot | 8 × 3, float64 | 448.0 | 187.5 | 2.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 1,750.0 | 2.39× faster |
| around.decimals | 3 elements | 1,426.0 | 594.8 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 500.0 | 208.5 | 2.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 834.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 312.5 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.7 | 433.4 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 604.5 | 250.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 1,083.0 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 404.2 | 166.7 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,729.5 | 1,125.0 | 2.43× faster |
| arccos | 1,024 elements | 4,175.4 | 1,719.5 | 2.43× faster |
| integer divmod | 3 elements, int64 | 610.8 | 250.8 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,042.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,521.0 | 5,542.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 5,520.5 | 2.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,229.5 | 1,729.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 417.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 834.0 | 2.45× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,837.5 | 747.9 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,125.0 | 5,333.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,125.0 | 5,333.0 | 2.46× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Arguments: reshape copy | 512 × 3, float64 | 904.2 | 366.7 | 2.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 979.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.0 | 1,854.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 958.5 | 2.48× faster |
| arctan2 | 3 elements | 272.0 | 109.7 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| 2D vector distance | pre-existing rows | 958.9 | 385.6 | 2.49× faster |
| 3D vector distance | pre-existing rows | 961.4 | 385.5 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 417.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.5 | 1,834.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| unravel index | 3 elements | 465.0 | 185.8 | 2.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 333.0 | 2.50× faster |
| distance | 3 elements | 963.7 | 384.8 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.0 | 2.50× faster |
| unique: return counts | 512 elements | 7,445.9 | 2,970.9 | 2.51× faster |
| Arguments: interp period | 512 elements | 9,483.4 | 3,783.3 | 2.51× faster |
| transpose | 1 × 3 | 238.7 | 95.2 | 2.51× faster |
| transpose | 16 × 64 | 238.1 | 94.8 | 2.51× faster |
| Output reuse: multiply | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| integer power | 3 elements, int64 | 264.3 | 104.8 | 2.52× faster |
| column stack | 1,024 elements | 1,866.3 | 739.8 | 2.52× faster |
| integer pow | 3 elements, int64 | 264.8 | 104.9 | 2.52× faster |
| Output reuse: round | 8 × 3, float64 | 622.9 | 245.9 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,166.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,645.5 | 1,042.0 | 2.54× faster |
| count nonzero | 3 elements | 166.5 | 65.4 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.9 | 575.0 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,079.2 | 420.8 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,146.0 | 5,125.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 292.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| sin | 3 elements | 240.8 | 93.7 | 2.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 291.0 | 2.58× faster |
| arcsinh | 1,024 elements | 7,308.5 | 2,835.4 | 2.58× faster |
| integer floor divide | 3 elements, int64 | 264.0 | 102.2 | 2.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,479.5 | 959.0 | 2.59× faster |
| tan | 3 elements | 242.8 | 93.9 | 2.59× faster |
| cos | 3 elements | 242.2 | 93.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.0 | 5,104.0 | 2.60× faster |
| integer mod | 3 elements, int64 | 264.3 | 101.8 | 2.60× faster |
| integer remainder | 3 elements, int64 | 263.9 | 101.6 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,960.4 | 2,679.1 | 2.60× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,645.8 | 4,095.9 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 208.5 | 2.60× faster |
| nonzero | 3 elements | 337.3 | 129.6 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 208.0 | 2.61× faster |
| arccos | 3 elements | 241.7 | 92.7 | 2.61× faster |
| hypot | 3 elements | 261.0 | 99.9 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.9 | 141.7 | 2.62× faster |
| sign | 3 elements | 242.6 | 92.5 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,895.5 | 4,916.0 | 2.62× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,104.2 | 420.9 | 2.62× faster |
| ceil | 3 elements | 239.1 | 91.1 | 2.62× faster |
| result type | 1,024 elements | 134.5 | 51.2 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,916.5 | 4,916.0 | 2.63× faster |
| integer not equal | 3 elements, int64 | 263.0 | 100.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 854.5 | 2.63× faster |
| floor | 3 elements | 239.2 | 90.7 | 2.64× faster |
| integer greater equal | 3 elements, int64 | 264.9 | 100.4 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| integer equal | 3 elements, int64 | 264.4 | 100.2 | 2.64× faster |
| bitwise or | 3 elements | 259.3 | 97.8 | 2.65× faster |
| integer less equal | 3 elements, int64 | 264.7 | 99.8 | 2.65× faster |
| unravel index | 1,024 elements | 1,877.5 | 707.1 | 2.66× faster |
| bitwise xor | 3 elements | 258.5 | 97.3 | 2.66× faster |
| isscalar | 1,024 elements | 467.3 | 175.8 | 2.66× faster |
| integer less | 3 elements, int64 | 266.9 | 100.4 | 2.66× faster |
| bitwise and | 3 elements | 260.9 | 98.1 | 2.66× faster |
| reshape | 1,024 elements | 403.1 | 151.5 | 2.66× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.4 | 154.2 | 2.66× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.5 | 154.2 | 2.66× faster |
| right shift | 3 elements | 259.9 | 97.6 | 2.66× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,667.0 | 625.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 834.0 | 312.5 | 2.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,229.0 | 1,208.0 | 2.67× faster |
| integer add | 3 elements, int64 | 263.1 | 98.4 | 2.67× faster |
| integer greater | 3 elements, int64 | 266.7 | 99.6 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,270.5 | 2.68× faster |
| integer negative | 3 elements, int64 | 236.1 | 88.0 | 2.68× faster |
| left shift | 3 elements | 260.8 | 97.1 | 2.69× faster |
| searchsorted | 1,024 elements | 8,140.0 | 3,030.6 | 2.69× faster |
| integer multiply | 3 elements, int64 | 266.2 | 99.1 | 2.69× faster |
| integer positive | 3 elements, int64 | 237.9 | 88.5 | 2.69× faster |
| count nonzero | 1,024 elements | 512.9 | 190.8 | 2.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,771.0 | 2,145.5 | 2.69× faster |
| integer abs | 3 elements, int64 | 237.3 | 88.2 | 2.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,084.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,167.0 | 2,291.0 | 2.69× faster |
| integer subtract | 3 elements, int64 | 264.9 | 98.4 | 2.69× faster |
| not equal | 3 elements | 268.5 | 99.7 | 2.69× faster |
| integer maximum | 3 elements, int64 | 261.0 | 96.9 | 2.69× faster |
| Output reuse: mean | 512 × 3, float64 | 5,287.5 | 1,962.5 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,062.5 | 2,250.0 | 2.69× faster |
| invert | 3 elements | 235.8 | 87.5 | 2.69× faster |
| equal | 3 elements | 267.4 | 99.2 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,808.4 | 670.8 | 2.70× faster |
| copysign | 1,024 elements | 701.0 | 260.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,187.0 | 2,291.0 | 2.70× faster |
| less | 3 elements | 269.3 | 99.7 | 2.70× faster |
| positive | 3 elements | 240.4 | 89.0 | 2.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 1,125.0 | 2.70× faster |
| greater | 3 elements | 269.6 | 99.6 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 292.0 | 2.71× faster |
| bitwise invert | 3 elements | 237.1 | 87.5 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 292.0 | 2.71× faster |
| less equal | 3 elements | 268.7 | 99.1 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| bitwise not | 3 elements | 237.4 | 87.5 | 2.71× faster |
| greater equal | 3 elements | 269.9 | 99.4 | 2.72× faster |
| integer absolute | 3 elements, int64 | 240.1 | 88.4 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.5 | 2.72× faster |
| integer minimum | 3 elements, int64 | 263.2 | 96.8 | 2.72× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.4 | 150.0 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,792.0 | 2,125.0 | 2.73× faster |
| logical not | 3 elements | 242.4 | 88.9 | 2.73× faster |
| isscalar | 3 elements | 479.8 | 175.6 | 2.73× faster |
| vstack | 3 elements | 1,138.8 | 416.7 | 2.73× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.4 | 150.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 791.5 | 2.74× faster |
| integer operator.power | 3 elements, int64 | 273.9 | 99.9 | 2.74× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 937.5 | 341.6 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.0 | 333.5 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 333.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 833.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 833.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 333.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 2,084.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,041.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 708.0 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 2,208.0 | 2.77× faster |
| where | 1,024 elements | 1,046.1 | 376.5 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 292.0 | 2.78× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 287.5 | 2.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.5 | 1,937.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 708.0 | 2.80× faster |
| column stack | 3 elements | 1,068.1 | 381.9 | 2.80× faster |
| integer power | 1,024 elements, int64 | 1,824.1 | 652.2 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,479.5 | 1,958.5 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,834.0 | 2,084.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 1,042.0 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,834.0 | 2,083.0 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,826.8 | 651.7 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.81× faster |
| Array method: sum | 1,024 elements | 584.9 | 208.3 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 667.0 | 2.81× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,370.9 | 487.5 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 2,042.0 | 2.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,459.0 | 2,291.0 | 2.82× faster |
| integer operator.remainder | 3 elements, int64 | 273.2 | 96.9 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,208.5 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| absolute | 3 elements | 240.4 | 84.8 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,791.0 | 2,042.0 | 2.84× faster |
| abs | 3 elements | 240.4 | 84.7 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 1,041.5 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 234.8 | 82.5 | 2.85× faster |
| operator.floordiv | 3 elements | 279.0 | 98.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.0 | 1,917.0 | 2.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,875.0 | 2,062.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 292.0 | 2.85× faster |
| sign | 1,024 elements | 986.3 | 345.6 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 241.8 | 84.7 | 2.85× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 291.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.5 | 2.86× faster |
| negative | 3 elements | 241.0 | 84.3 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 291.5 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| sqrt | 3 elements | 233.0 | 81.3 | 2.87× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 291.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,270.5 | 792.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.5 | 2.87× faster |
| stack | 1,024 elements | 1,532.7 | 534.2 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,458.5 | 2,250.0 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,916.0 | 2.87× faster |
| diag | 32 elements | 940.6 | 327.1 | 2.88× faster |
| bool | scalar 1,024 | 163.1 | 56.7 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 958.0 | 333.0 | 2.88× faster |
| bool | scalar 3 | 161.7 | 56.2 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,208.0 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 279.2 | 96.8 | 2.88× faster |
| Output reuse: stack | 8 × 3, float64 | 1,479.2 | 512.5 | 2.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,083.0 | 375.0 | 2.89× faster |
| integer operator.not equal | 3 elements, int64 | 279.3 | 96.7 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,250.0 | 2.89× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 229.2 | 2.89× faster |
| integer operator.less | 3 elements, int64 | 280.4 | 96.9 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 281.0 | 97.1 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,839.9 | 635.2 | 2.90× faster |
| Arguments: tobytes order | 512 × 3, float64 | 883.3 | 304.2 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 2,229.5 | 2.92× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,008.4 | 345.8 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 282.4 | 96.8 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 854.0 | 292.0 | 2.92× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 854.5 | 292.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 414.5 | 141.6 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 625.0 | 2.93× faster |
| Arguments: reshape copy | 8 × 3, float64 | 673.0 | 229.2 | 2.94× faster |
| integer operator.greater | 3 elements, int64 | 283.8 | 96.4 | 2.94× faster |
| Array method: astype | 1,024 elements | 645.1 | 218.8 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,145.5 | 2,083.0 | 2.95× faster |
| 2D vector absolute value | pre-existing rows | 245.6 | 83.1 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 958.0 | 2.96× faster |
| reshape | 3 elements | 407.3 | 137.7 | 2.96× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,835.4 | 6,697.2 | 2.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,187.5 | 2,083.5 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 425.0 | 2.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 2,084.0 | 2.98× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.7 | 93.7 | 2.99× faster |
| operator.right shift | 3 elements | 274.1 | 91.8 | 2.99× faster |
| integer operator.bitwise and | 3 elements, int64 | 279.2 | 93.4 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| fliplr | 3 elements | 228.5 | 76.2 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| integer operator.subtract | 3 elements, int64 | 276.9 | 92.3 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 625.0 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| fliplr | 1,024 elements | 228.7 | 76.2 | 3.00× faster |
| integer operator.multiply | 3 elements, int64 | 280.1 | 93.3 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,639.6 | 545.9 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 2,062.5 | 3.01× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,768.8 | 587.5 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| array | 1,024 elements | 20,036.2 | 6,648.9 | 3.01× faster |
| Output reuse: copysign | 8 × 3, float64 | 402.0 | 133.4 | 3.01× faster |
| integer operator.positive | 3 elements, int64 | 251.3 | 83.3 | 3.02× faster |
| broadcast arrays | 1,024 elements | 770.8 | 255.4 | 3.02× faster |
| take | 1,024 elements | 2,906.0 | 962.3 | 3.02× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,270.5 | 1,083.0 | 3.02× faster |
| operator.left shift | 3 elements | 276.6 | 91.5 | 3.02× faster |
| Output reuse: greater | 8 × 3, float64 | 416.6 | 137.5 | 3.03× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.6 | 137.5 | 3.03× faster |
| Output reuse: equal | 8 × 3, float64 | 416.7 | 137.5 | 3.03× faster |
| Array protocol: iter | 1,024 int64 elements | 20,074.6 | 6,623.4 | 3.03× faster |
| operator.xor | 3 elements | 279.3 | 92.1 | 3.03× faster |
| 3D vector unary plus | pre-existing rows | 252.7 | 83.2 | 3.04× faster |
| 2D vector unary plus | pre-existing rows | 251.7 | 82.8 | 3.04× faster |
| integer operator.add | 3 elements, int64 | 280.2 | 92.1 | 3.04× faster |
| broadcast arrays | 3 elements | 775.6 | 254.8 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,002.0 | 3,941.6 | 3.04× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 245.8 | 3.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,554.2 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 539.6 | 3.06× faster |
| random.rand | 3 elements | 346.0 | 113.1 | 3.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 52,418.8 | 17,100.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 625.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.0 | 3,125.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,125.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 1,042.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,209.0 | 1,042.0 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,229.5 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,416.0 | 459.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,416.0 | 459.0 | 3.08× faster |
| integer operator.negative | 3 elements, int64 | 249.5 | 80.6 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,813.0 | 1,875.0 | 3.10× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,537.5 | 495.8 | 3.10× faster |
| Arguments: unique equal nan | 512 elements | 7,383.4 | 2,379.2 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,166.0 | 3.11× faster |
| integer operator.invert | 3 elements, int64 | 250.3 | 80.5 | 3.11× faster |
| integer operator.absolute | 3 elements, int64 | 250.2 | 80.4 | 3.11× faster |
| sort | 3 elements, non-monotonic | 517.1 | 165.6 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,791.0 | 1,854.5 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 1,222.9 | 391.6 | 3.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 304.1 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 479.5 | 3.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 292.0 | 3.14× faster |
| Arguments: full like shape | 512 × 3, float64 | 968.7 | 308.4 | 3.14× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 983.3 | 312.5 | 3.15× faster |
| Arguments: ones like shape | 512 × 3, float64 | 958.4 | 304.2 | 3.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,020.5 | 958.0 | 3.15× faster |
| array equiv | 3 elements | 951.9 | 301.7 | 3.16× faster |
| Array method: prod | 3 elements | 444.2 | 140.6 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,041.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,416.0 | 1,708.0 | 3.17× faster |
| equal | 1,024 elements | 672.2 | 211.9 | 3.17× faster |
| Array protocol: iter | 3 int64 elements | 402.7 | 126.9 | 3.17× faster |
| not equal | 1,024 elements | 675.4 | 212.8 | 3.17× faster |
| less | 1,024 elements | 675.5 | 212.2 | 3.18× faster |
| Output reuse: std | 8 × 3, float64 | 5,414.6 | 1,700.0 | 3.19× faster |
| greater equal | 1,024 elements | 676.7 | 212.4 | 3.19× faster |
| greater | 1,024 elements | 677.5 | 212.4 | 3.19× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 209.0 | 3.19× faster |
| less equal | 1,024 elements | 676.0 | 211.6 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.5 | 3.20× faster |
| flatnonzero | 3 elements | 583.5 | 182.3 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| Array method: min | 3 elements | 384.0 | 119.8 | 3.21× faster |
| Array method: max | 3 elements | 382.8 | 119.4 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 959.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 583.0 | 3.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 958.5 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 792.0 | 3.24× faster |
| hstack | 1,024 elements | 1,155.1 | 356.6 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,104.0 | 958.0 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,479.5 | 1,687.5 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 250.0 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 833.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.5 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 959.0 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 792.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,637.5 | 806.3 | 3.27× faster |
| diag | 3 elements | 694.8 | 211.9 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 292.0 | 3.28× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,127.1 | 1,562.5 | 3.28× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 812.5 | 3.28× faster |
| positive | 1,024 elements | 637.7 | 194.1 | 3.29× faster |
| eye | 32 × 32 | 1,019.4 | 310.0 | 3.29× faster |
| frombuffer.offset | 3 elements | 324.8 | 98.7 | 3.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,000.0 | 3.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 145.5 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 479.5 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.0 | 959.0 | 3.30× faster |
| cumprod | 1,024 elements | 4,515.8 | 1,367.1 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 325.4 | 98.5 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.5 | 958.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,037.1 | 4,245.1 | 3.31× faster |
| moveaxis | 1 × 3 | 1,569.2 | 474.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.5 | 3.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,187.5 | 958.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 625.0 | 3.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 250.0 | 3.33× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,466.7 | 1,637.5 | 3.34× faster |
| Output reuse: var | 8 × 3, float64 | 5,116.7 | 1,529.2 | 3.35× faster |
| ix  | 1,024 elements | 1,309.9 | 391.1 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.5 | 459.0 | 3.36× faster |
| 3D vector negation | pre-existing rows | 255.0 | 75.9 | 3.36× faster |
| all | 1,024 elements | 1,469.0 | 437.0 | 3.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 792.0 | 3.37× faster |
| nonzero | 1,024 elements | 2,401.9 | 712.5 | 3.37× faster |
| array equal | 3 elements | 778.7 | 230.8 | 3.37× faster |
| int64 | scalar 1,024 | 189.0 | 56.0 | 3.38× faster |
| 2D vector negation | pre-existing rows | 254.8 | 75.3 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 183.4 | 3.38× faster |
| moveaxis | 16 × 64 | 1,601.0 | 472.7 | 3.39× faster |
| int64 | scalar 3 | 189.4 | 55.8 | 3.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 622.9 | 183.4 | 3.40× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 462.7 | 135.9 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,179.1 | 1,520.8 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,754.1 | 1,391.7 | 3.42× faster |
| intp | scalar 1,024 | 187.9 | 55.0 | 3.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,974.9 | 7,600.0 | 3.42× faster |
| rollaxis | 16 × 64 | 387.5 | 113.3 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 542.0 | 3.42× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,591.7 | 1,633.4 | 3.42× faster |
| array equiv | 1,024 elements | 1,413.1 | 412.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,854.5 | 541.0 | 3.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,185.4 | 345.8 | 3.43× faster |
| rollaxis | 1 × 3 | 387.1 | 112.9 | 3.43× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 145.5 | 3.44× faster |
| intp | scalar 3 | 188.1 | 54.6 | 3.45× faster |
| flatnonzero | 1,024 elements | 2,643.5 | 764.6 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,383.3 | 7,612.5 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.5 | 625.0 | 3.47× faster |
| in-place power | 3 elements | 292.0 | 84.0 | 3.48× faster |
| Arguments: std correction | 8 × 3, float64 | 5,550.0 | 1,595.8 | 3.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,042.0 | 3.48× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,391.7 | 7,873.0 | 3.48× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,520.8 | 7,875.0 | 3.49× faster |
| logical or | 1,024 elements | 1,066.4 | 305.0 | 3.50× faster |
| trace | 32 × 32 | 687.3 | 196.5 | 3.50× faster |
| meshgrid | two 32-element vectors | 6,381.7 | 1,824.4 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,520.8 | 7,854.1 | 3.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,183.4 | 1,475.0 | 3.51× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 275.0 | 3.52× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,243.8 | 1,491.7 | 3.52× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,627.1 | 7,850.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,166.5 | 1,750.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,166.5 | 1,750.0 | 3.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,187.5 | 1,750.0 | 3.54× faster |
| full | 1,024 elements | 656.5 | 185.6 | 3.54× faster |
| Arguments: var correction | 8 × 3, float64 | 5,206.2 | 1,470.8 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 541.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| Array method: any | 3 elements | 736.7 | 206.9 | 3.56× faster |
| Output reuse: greater equal | 512 × 3, float64 | 979.2 | 275.0 | 3.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,042.0 | 1,416.0 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 860.4 | 241.6 | 3.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,547.9 | 433.3 | 3.57× faster |
| ix  | 3 elements | 1,315.1 | 367.2 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.5 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 625.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 520.5 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,417.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.5 | 1,583.0 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,166.5 | 1,709.0 | 3.61× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,391.7 | 7,583.3 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,375.0 | 1,208.0 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,712.5 | 1,300.0 | 3.62× faster |
| full like | 1,024 elements | 742.1 | 204.4 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 1,583.0 | 3.63× faster |
| divmod | 3 elements | 617.2 | 169.9 | 3.63× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.1 | 262.5 | 3.63× faster |
| array equal | 1,024 elements | 1,241.9 | 341.2 | 3.64× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,175.0 | 7,441.6 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,812.5 | 495.9 | 3.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,191.7 | 1,958.4 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 258.3 | 3.68× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| eye | 2 × 2 | 718.7 | 194.8 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,459.0 | 1,750.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 417.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,854.5 | 1,583.0 | 3.70× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,266.6 | 1,958.4 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 1,583.0 | 3.71× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 262.5 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,437.5 | 1,458.0 | 3.73× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 266.7 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,916.5 | 1,583.0 | 3.74× faster |
| trace | 1 × 3 | 685.2 | 183.3 | 3.74× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 258.4 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,437.5 | 1,708.5 | 3.77× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,000.0 | 5,833.5 | 3.77× faster |
| Output reuse: less equal | 512 × 3, float64 | 975.0 | 258.4 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 1,708.0 | 3.78× faster |
| take | 3 elements | 587.1 | 154.8 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 1,417.0 | 3.79× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 5,875.0 | 3.80× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,535.4 | 404.1 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 416.5 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,095.8 | 1,866.6 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.5 | 416.5 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,709.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 729.5 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,916.5 | 1,542.0 | 3.84× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,295.9 | 1,637.5 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,472.9 | 1,416.6 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,485.5 | 1,416.6 | 3.87× faster |
| ones | 1,024 elements | 711.3 | 183.6 | 3.87× faster |
| stack | 3 elements | 1,219.5 | 313.8 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,187.5 | 1,583.0 | 3.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,566.7 | 400.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.5 | 1,583.0 | 3.92× faster |
| Output reuse: prod | 512 × 3, float64 | 3,868.7 | 983.3 | 3.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 666.5 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 666.0 | 3.94× faster |
| expand dims | 1,024 elements | 922.1 | 233.3 | 3.95× faster |
| identity | 32 × 32 | 1,271.5 | 321.5 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,271.0 | 1,583.0 | 3.96× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,270.8 | 825.0 | 3.96× faster |
| expand dims | 3 elements | 922.3 | 232.3 | 3.97× faster |
| around | 1,024 elements | 789.0 | 198.1 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.0 | 167.0 | 3.99× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 292.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,667.0 | 667.0 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 667.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,166.0 | 1,542.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 375.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 187.5 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 666.5 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 666.5 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.0 | 458.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 837.5 | 208.4 | 4.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,804.2 | 695.8 | 4.03× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,291.7 | 816.7 | 4.03× faster |
| ravel multi index | 3 elements | 598.3 | 148.3 | 4.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 625.0 | 4.07× faster |
| Output reuse: amax | 512 × 3, float64 | 6,639.6 | 1,629.1 | 4.08× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,770.9 | 3,120.8 | 4.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,081.3 | 41,887.5 | 4.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.5 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,584.0 | 625.0 | 4.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,896.0 | 458.0 | 4.14× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,639.5 | 395.8 | 4.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 833.0 | 4.15× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,160.4 | 279.2 | 4.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 833.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,469.4 | 1,066.0 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 625.0 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 787.5 | 187.5 | 4.20× faster |
| integer true divide | 3 elements, int64 | 535.2 | 127.4 | 4.20× faster |
| broadcast shapes | 3 elements | 780.2 | 185.6 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 770.8 | 183.3 | 4.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,450.0 | 1,054.2 | 4.22× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,143.8 | 270.8 | 4.22× faster |
| round | 1,024 elements | 793.9 | 187.9 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 166.0 | 4.27× faster |
| broadcast shapes | 1,024 elements | 792.9 | 185.8 | 4.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,879.1 | 908.4 | 4.27× faster |
| integer divide | 3 elements, int64 | 544.0 | 127.2 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| Arguments: full like shape | 8 × 3, float64 | 795.9 | 185.5 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| broadcast to | 3 elements | 1,390.2 | 322.9 | 4.31× faster |
| Array method: mean | 1,024 elements | 1,384.4 | 320.8 | 4.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| interp.unordered | 3 elements | 506.2 | 117.1 | 4.32× faster |
| in-place bitwise and | 3 elements | 541.0 | 125.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 150.0 | 4.33× faster |
| broadcast to | 1,024 elements | 1,389.6 | 320.6 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 792.0 | 4.34× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,270.5 | 291.0 | 4.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 792.0 | 4.37× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,166.6 | 266.7 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,020.5 | 917.0 | 4.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 792.0 | 4.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 291.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| interp | 3 elements | 504.0 | 113.3 | 4.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,220.8 | 937.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| integer operator.true divide | 3 elements, int64 | 547.3 | 121.4 | 4.51× faster |
| identity | 2 × 2 | 949.0 | 210.2 | 4.51× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.9 | 137.5 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 166.0 | 4.52× faster |
| Array method: sum | 3 elements | 386.5 | 85.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 312.5 | 4.53× faster |
| meshgrid | two 3-element vectors | 5,823.3 | 1,284.4 | 4.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,834.0 | 625.0 | 4.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,791.5 | 833.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,989.6 | 1,091.7 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| full | 3 elements | 474.6 | 103.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 562.5 | 4.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 750.0 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 770.5 | 167.0 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 460.4 | 4.62× faster |
| indices | 32 × 32 | 2,050.0 | 443.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 625.0 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 937.5 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 937.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 541.0 | 4.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,916.5 | 833.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 416.0 | 4.71× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,373.0 | 291.7 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,375.0 | 292.0 | 4.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,837.5 | 1,450.0 | 4.72× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| ones like | 1,024 elements | 871.7 | 184.8 | 4.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 520.5 | 4.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,542.0 | 750.0 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| full like | 3 elements | 583.8 | 123.3 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.5 | 542.0 | 4.77× faster |
| where | 3 elements | 521.5 | 109.3 | 4.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,604.2 | 6,808.4 | 4.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 604.5 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| zeros like | 1,024 elements | 813.7 | 168.4 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 625.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 500.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,470.8 | 1,129.2 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| matmul | 3 elements | 521.2 | 107.3 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,150.0 | 441.7 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 500.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,193.7 | 445.9 | 4.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 541.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 541.0 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 270.5 | 4.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 291.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 312.5 | 4.93× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 709.0 | 4.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| zeros like: dtype=int | 512 elements | 825.0 | 166.7 | 4.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,270.5 | 458.0 | 4.96× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,841.7 | 975.0 | 4.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 625.0 | 4.97× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,356.2 | 675.0 | 4.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,729.5 | 750.0 | 4.97× faster |
| zeros like: dtype=float | 512 elements | 829.2 | 166.6 | 4.98× faster |
| sum | 1,024 elements | 1,053.5 | 211.4 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,789.5 | 558.3 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 250.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 291.5 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| repeat | 3 elements | 562.9 | 111.9 | 5.03× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,577.1 | 5,879.2 | 5.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 541.0 | 5.05× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 792.0 | 5.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 792.0 | 5.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,479.5 | 292.0 | 5.07× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,825.0 | 4,679.2 | 5.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,845.8 | 4,677.1 | 5.10× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 345.9 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 333.5 | 5.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,264.6 | 441.6 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.9 | 208.4 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,291.5 | 250.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,771.0 | 729.5 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,917.0 | 1,917.0 | 5.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 792.0 | 5.18× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,181.2 | 5,820.9 | 5.18× faster |
| rad2deg | 1,024 elements | 1,279.9 | 246.5 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.5 | 417.0 | 5.20× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,958.0 | 1,916.0 | 5.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 521.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,383.3 | 4,683.3 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 416.0 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 500.6 | 96.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 291.5 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 270.5 | 5.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,146.0 | 792.0 | 5.23× faster |
| degrees | 1,024 elements | 1,279.9 | 244.4 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,312.6 | 4,629.2 | 5.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 458.5 | 5.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 541.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 291.5 | 5.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,187.5 | 792.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.5 | 792.0 | 5.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,874.5 | 917.0 | 5.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,770.5 | 709.0 | 5.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,095.9 | 4,716.7 | 5.32× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 541.0 | 5.39× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,812.5 | 520.9 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,402.1 | 4,693.7 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 437.5 | 5.43× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,239.6 | 4,647.9 | 5.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 583.0 | 5.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.8 | 1,029.1 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,425.0 | 445.8 | 5.44× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 137.5 | 5.45× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 129.2 | 5.48× faster |
| interp.unordered | 1,024 elements | 52,046.7 | 9,484.0 | 5.49× faster |
| Array method: all | 3 elements | 663.8 | 120.9 | 5.49× faster |
| zeros like: dtype=bool | 8 elements | 710.4 | 129.2 | 5.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 250.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,979.5 | 541.0 | 5.51× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.2 | 5.51× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,574.9 | 4,635.4 | 5.52× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,518.8 | 275.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 437.5 | 5.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,520.8 | 275.0 | 5.53× faster |
| linspace: dtype=float64 | 512 samples | 3,041.7 | 550.0 | 5.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| ravel multi index | 1,024 elements | 3,615.4 | 648.3 | 5.58× faster |
| Array method: any | 1,024 elements | 1,116.9 | 200.0 | 5.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.5 | 458.0 | 5.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 312.5 | 5.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,387.5 | 770.8 | 5.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,229.0 | 916.0 | 5.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| deg2rad | 1,024 elements | 1,278.3 | 222.6 | 5.74× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,439.6 | 423.0 | 5.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,291.5 | 917.0 | 5.77× faster |
| radians | 1,024 elements | 1,279.7 | 221.6 | 5.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,375.0 | 584.0 | 5.78× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,416.7 | 416.7 | 5.80× faster |
| tile | 1,024 elements | 1,868.5 | 320.4 | 5.83× faster |
| argwhere | 1,024 elements | 3,744.2 | 640.5 | 5.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 792.0 | 5.89× faster |
| Array method: mean | 3 elements | 1,177.9 | 199.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 584.0 | 5.92× faster |
| fabs | 1,024 elements | 1,285.4 | 216.7 | 5.93× faster |
| argmin | 3 elements | 610.6 | 102.9 | 5.93× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argmax | 3 elements | 611.9 | 102.5 | 5.97× faster |
| searchsorted | 3 elements | 570.0 | 95.2 | 5.99× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 195.8 | 6.00× faster |
| unique: return index | 512 elements | 13,575.0 | 2,252.1 | 6.03× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,525.0 | 418.8 | 6.03× faster |
| inner | 3 elements | 467.5 | 76.9 | 6.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| operator.matmul | 3 elements | 515.4 | 84.4 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.5 | 375.0 | 6.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,625.0 | 264.5 | 6.14× faster |
| hstack | 3 elements | 823.7 | 133.8 | 6.16× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,412.5 | 391.7 | 6.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 458.0 | 6.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,327.1 | 533.3 | 6.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,108.3 | 175.0 | 6.33× faster |
| around | 3 elements | 616.5 | 97.3 | 6.34× faster |
| mean | 1,024 elements | 1,569.4 | 246.5 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 416.0 | 6.41× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.5 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,938.0 | 458.0 | 6.41× faster |
| linspace: dtype=int64 | 512 samples | 3,827.0 | 593.7 | 6.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 416.0 | 6.46× faster |
| Output reuse: prod | 8 × 3, float64 | 1,137.5 | 175.0 | 6.50× faster |
| dot | 3 elements | 363.6 | 55.9 | 6.50× faster |
| 3D vector dot product | pre-existing rows | 363.5 | 55.8 | 6.51× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,768.8 | 270.8 | 6.53× faster |
| argsort | 3 elements, non-monotonic | 761.7 | 115.8 | 6.58× faster |
| diagflat | 32 elements | 2,494.8 | 378.8 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D vector dot product | pre-existing rows | 363.5 | 54.9 | 6.62× faster |
| unique: return index | 8 elements | 2,622.9 | 393.7 | 6.66× faster |
| ones | 3 elements | 535.0 | 80.2 | 6.67× faster |
| Output reuse: amax | 8 × 3, float64 | 1,225.0 | 183.3 | 6.68× faster |
| Output reuse: amin | 512 × 3, float64 | 6,637.5 | 979.1 | 6.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,375.0 | 792.0 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,854.5 | 417.0 | 6.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 395.5 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 4,491.7 | 650.0 | 6.91× faster |
| Arguments: unique options | 512 elements | 20,233.3 | 2,916.7 | 6.94× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,312.5 | 333.0 | 6.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,188.0 | 458.0 | 6.96× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 375.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.6 | 166.6 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| ones like | 3 elements | 704.8 | 100.4 | 7.02× faster |
| squared length | 3 elements | 382.3 | 54.3 | 7.04× faster |
| 3D vector squared length | pre-existing rows | 382.3 | 54.2 | 7.05× faster |
| isclose | 1,024 elements | 9,643.5 | 1,359.6 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| Output reuse: amin | 8 × 3, float64 | 1,214.6 | 170.8 | 7.11× faster |
| Output reuse: any | 8 × 3, float64 | 1,156.2 | 162.5 | 7.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 383.3 | 53.4 | 7.18× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,529.1 | 212.5 | 7.20× faster |
| linspace: dtype=bool | 512 samples | 3,427.1 | 470.8 | 7.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,521.0 | 208.0 | 7.31× faster |
| round | 3 elements | 603.4 | 82.5 | 7.31× faster |
| linspace: dtype=int64 | 8 samples | 3,033.4 | 412.5 | 7.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.5 | 417.0 | 7.39× faster |
| allclose | 1,024 elements | 10,647.5 | 1,424.6 | 7.47× faster |
| outer | 3 elements | 1,086.9 | 143.8 | 7.56× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 51,141.7 | 6,743.8 | 7.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 375.0 | 7.67× faster |
| cumsum | 3 elements | 855.2 | 111.5 | 7.67× faster |
| linspace: dtype=float64 | 8 samples | 2,629.2 | 341.7 | 7.69× faster |
| random.uniform | 3 elements | 1,065.8 | 137.3 | 7.76× faster |
| Array protocol: contains | 1,024 int64 elements | 1,165.6 | 149.1 | 7.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,979.2 | 2,677.1 | 7.84× faster |
| unique: axis=0, return counts | 512 × 2 | 126,789.6 | 16,056.2 | 7.90× faster |
| isneginf | 3 elements | 797.5 | 100.6 | 7.93× faster |
| Arguments: interp period | 8 elements | 5,589.6 | 693.8 | 8.06× faster |
| outer | 1,024 elements | 8,620.6 | 1,063.5 | 8.11× faster |
| prod | 3 elements | 842.7 | 102.5 | 8.22× faster |
| zeros like | 3 elements | 635.3 | 77.2 | 8.23× faster |
| linspace: endpoint=False | 512 samples | 2,658.3 | 318.7 | 8.34× faster |
| indices | 2 × 2 | 1,477.7 | 175.6 | 8.42× faster |
| Output reuse: any | 512 × 3, float64 | 4,166.7 | 493.8 | 8.44× faster |
| linspace: retstep=True | 512 samples | 2,885.4 | 341.7 | 8.44× faster |
| diagflat | 3 elements | 2,213.1 | 261.7 | 8.46× faster |
| linspace: dtype=bool | 8 samples | 2,785.5 | 329.1 | 8.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 167.0 | 8.48× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,212.5 | 141.7 | 8.56× faster |
| ptp | 3 elements | 1,316.2 | 152.9 | 8.61× faster |
| unique: axis=0, return index | 512 × 2 | 133,800.0 | 15,533.3 | 8.61× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,154.2 | 133.3 | 8.66× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,662.5 | 191.7 | 8.67× faster |
| cumprod | 3 elements | 813.5 | 93.5 | 8.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,668.7 | 191.7 | 8.70× faster |
| any | 3 elements | 1,090.6 | 124.6 | 8.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,116.6 | 16,064.5 | 8.78× faster |
| linspace: retstep=True | 8 samples | 2,460.5 | 279.1 | 8.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 958.4 | 108.3 | 8.85× faster |
| linspace: endpoint=False | 8 samples | 2,241.7 | 252.0 | 8.90× faster |
| interp.periodic | 3 elements | 5,324.2 | 576.2 | 9.24× faster |
| linspace | 1,024 elements | 2,989.8 | 311.4 | 9.60× faster |
| sum | 3 elements | 858.5 | 89.0 | 9.65× faster |
| amax | 3 elements | 829.6 | 85.7 | 9.68× faster |
| amin | 3 elements | 829.4 | 84.1 | 9.86× faster |
| isposinf | 3 elements | 1,012.9 | 102.7 | 9.86× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,625.0 | 162.5 | 10.00× faster |
| roll | 1,024 elements | 3,542.1 | 352.3 | 10.05× faster |
| nansum | 1,024 elements, finite/NaN | 4,158.3 | 401.5 | 10.36× faster |
| clip | 3 elements | 1,169.6 | 112.2 | 10.42× faster |
| Output reuse: mean | 8 × 3, float64 | 2,095.9 | 195.8 | 10.70× faster |
| random.randint | 3 elements | 2,202.9 | 202.7 | 10.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,370.9 | 672.9 | 10.95× faster |
| mean | 3 elements | 1,372.1 | 124.0 | 11.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,395.5 | 208.0 | 11.52× faster |
| any | 1,024 elements | 1,472.3 | 124.6 | 11.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,539.6 | 1,225.0 | 11.87× faster |
| nansum | 3 elements, finite/NaN | 2,134.4 | 176.0 | 12.13× faster |
| all | 3 elements | 1,083.2 | 88.4 | 12.25× faster |
| linalg.det | 3 × 3 | 1,395.0 | 110.4 | 12.64× faster |
| determinant | 3 × 3 | 1,407.3 | 110.4 | 12.75× faster |
| unique: return counts | 8 elements | 4,429.1 | 345.8 | 12.81× faster |
| roll | 3 elements | 3,348.5 | 252.5 | 13.26× faster |
| argwhere | 3 elements | 1,256.2 | 92.5 | 13.58× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,564.6 | 187.5 | 13.68× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,650.0 | 556.2 | 13.75× faster |
| tile | 3 elements | 1,605.4 | 115.6 | 13.89× faster |
| Arguments: unique equal nan | 8 elements | 4,402.1 | 314.5 | 14.00× faster |
| linspace | 3 elements | 2,296.0 | 160.0 | 14.35× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,979.0 | 333.0 | 14.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,925.1 | 445.8 | 15.53× faster |
| Arguments: unique options | 8 elements | 7,785.4 | 495.9 | 15.70× faster |
| nanmax | 3 elements, finite/NaN | 1,514.0 | 92.1 | 16.44× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,917.0 | 292.0 | 16.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,646.0 | 334.0 | 16.90× faster |
| nanmin | 3 elements, finite/NaN | 1,513.1 | 89.2 | 16.96× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,667.0 | 333.0 | 17.02× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,218.8 | 700.0 | 18.88× faster |
| Array protocol: contains | 3 int64 elements | 974.2 | 50.5 | 19.29× faster |
| unique | 3 elements | 3,708.5 | 182.9 | 20.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,010.4 | 595.8 | 26.87× faster |
| unique: axis=0, return index | 8 × 2 | 12,933.4 | 429.2 | 30.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,208.3 | 595.8 | 30.56× faster |
| unique: axis=0, return counts | 8 × 2 | 14,772.9 | 433.4 | 34.09× faster |
| isclose | 3 elements | 7,396.5 | 213.5 | 34.64× faster |
| allclose | 3 elements | 8,296.2 | 122.3 | 67.83× faster |
| Array protocol: repr | 3 int64 elements | 10,014.8 | 81.9 | 122.28× faster |
| coplanar | 4 points | 11,742.1 | 49.2 | 238.66× faster |
| coplanar | 1,024 points | 691,825.0 | 1,081.5 | 639.69× faster |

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
