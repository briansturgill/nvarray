# nvarray common-path full benchmark (x86_64, linux)

Measured on `bill-wsl on Ubuntu x86-64` with Clang 21.1.8 from the `integration/shared-transcendentals` worktree. Both hosts used the same source archive (SHA-256 prefix `e2a02eb59138`) and NumPy 2.5.5.

**2026-12-14 19:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1774/1997**
Median nvarray vs NumPy: **2.43× faster** · Average nvarray vs NumPy: **4.17× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| vector norm: ord=-1, axis=0 **NumPy wins** | 512 elements | 5,290.0 | 1,965,571.5 | 371.56× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 512 elements | 12,115.1 | 2,023,142.1 | 166.99× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 512 elements | 12,405.1 | 2,056,647.5 | 165.79× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 512 elements | 2,570.1 | 98,261.1 | 38.23× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 512 elements | 2,540.1 | 95,091.1 | 37.44× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 512 elements | 3,010.1 | 103,941.1 | 34.53× slower |
| 2D vector cross product **NumPy wins** | pre-existing rows | 526.4 | 15,643.2 | 29.72× slower |
| vector norm: ord=inf, axis=0 **NumPy wins** | 512 elements | 3,460.0 | 97,701.0 | 28.24× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 31,120.3 | 834,574.2 | 26.82× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 31,260.3 | 837,719.1 | 26.80× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 31,395.3 | 836,544.1 | 26.65× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 750.0 | 15,300.2 | 20.40× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 710.0 | 13,605.2 | 19.16× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 710.0 | 13,380.2 | 18.85× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 740.0 | 13,910.2 | 18.80× slower |
| vector norm: ord=0, axis=0 **NumPy wins** | 512 elements | 4,160.1 | 65,230.7 | 15.68× slower |
| vector norm: ord=-1, axis=0 **NumPy wins** | 8 elements | 4,150.1 | 37,985.4 | 9.15× slower |
| isfinite **NumPy wins** | 1,024 elements | 713.0 | 5,988.6 | 8.40× slower |
| isnan **NumPy wins** | 1,024 elements | 675.5 | 5,662.6 | 8.38× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 8 elements | 4,665.0 | 37,655.4 | 8.07× slower |
| isinf **NumPy wins** | 1,024 elements | 760.0 | 6,016.6 | 7.92× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 8 elements | 5,030.0 | 38,240.4 | 7.60× slower |
| minimum **NumPy wins** | 1,024 elements | 785.3 | 5,923.6 | 7.54× slower |
| maximum **NumPy wins** | 1,024 elements | 781.9 | 5,648.1 | 7.22× slower |
| signbit **NumPy wins** | 1,024 elements | 959.0 | 5,797.6 | 6.05× slower |
| divide **NumPy wins** | 1,024 elements | 950.0 | 5,410.3 | 5.70× slower |
| true divide **NumPy wins** | 1,024 elements | 952.7 | 5,351.1 | 5.62× slower |
| Output reuse: isneginf **NumPy wins** | 512 × 3, float64 | 2,295.1 | 12,630.2 | 5.50× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,300.1 | 21,775.2 | 5.06× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,365.1 | 21,760.2 | 4.99× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,520.0 | 22,030.2 | 4.87× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,720.0 | 22,045.2 | 4.67× slower |
| Output reuse: isposinf **NumPy wins** | 512 × 3, float64 | 2,830.0 | 12,505.1 | 4.42× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 4,050.0 | 15,700.0 | 3.88× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 4,100.0 | 15,800.0 | 3.85× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 4,300.0 | 16,050.5 | 3.73× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 8 × 3, float64 | 1,060.0 | 3,880.1 | 3.66× slower |
| Output reuse: vecdot **NumPy wins** | 8 × 3, float64 | 950.0 | 3,395.1 | 3.57× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 870.0 | 3,090.0 | 3.55× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 4,400.0 | 15,600.0 | 3.55× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 25,850.3 | 86,405.9 | 3.34× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 26,085.3 | 85,780.9 | 3.29× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 27,125.3 | 86,731.0 | 3.20× slower |
| matrix norm: ord=None, axis=(2,0) **NumPy wins** | 2 × 8 × 8, float64 | 4,060.0 | 12,310.1 | 3.03× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 860.0 | 2,585.0 | 3.01× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 860.0 | 2,580.1 | 3.00× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 870.0 | 2,600.0 | 2.99× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 3,300.0 | 9,700.0 | 2.94× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,400.0 | 6,820.1 | 2.84× slower |
| isneginf **NumPy wins** | 1,024 elements | 2,153.0 | 6,009.6 | 2.79× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,430.0 | 3,800.1 | 2.66× slower |
| trunc **NumPy wins** | 1,024 elements | 778.5 | 2,056.5 | 2.64× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 3,300.0 | 8,400.0 | 2.55× slower |
| ceil **NumPy wins** | 1,024 elements | 656.9 | 1,589.6 | 2.42× slower |
| normalize **NumPy wins** | 1,024 elements | 3,140.3 | 7,491.6 | 2.39× slower |
| floor **NumPy wins** | 1,024 elements | 749.8 | 1,784.2 | 2.38× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,410.1 | 3,350.0 | 2.38× slower |
| rint **NumPy wins** | 1,024 elements | 753.5 | 1,742.5 | 2.31× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,440.0 | 3,260.1 | 2.26× slower |
| cross **NumPy wins** | 3 elements | 22,646.2 | 51,121.0 | 2.26× slower |
| matrix norm: ord=None, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 3,620.1 | 8,075.1 | 2.23× slower |
| isposinf **NumPy wins** | 1,024 elements | 2,652.5 | 5,833.1 | 2.20× slower |
| power **NumPy wins** | 1,024 elements | 14,204.1 | 30,557.3 | 2.15× slower |
| 3D vector cross product **NumPy wins** | pre-existing rows | 22,682.2 | 48,355.5 | 2.13× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,725.1 | 3,648.1 | 2.11× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,460.1 | 9,295.1 | 2.08× slower |
| fmin.different **NumPy wins** | 1,024 elements | 803.0 | 1,671.0 | 2.08× slower |
| pow **NumPy wins** | 1,024 elements | 15,671.2 | 32,593.4 | 2.08× slower |
| matrix norm: ord=fro, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 3,770.1 | 7,810.1 | 2.07× slower |
| 3D vector length (norm) **NumPy wins** | pre-existing rows | 1,543.4 | 3,116.3 | 2.02× slower |
| fmin **NumPy wins** | 1,024 elements | 904.0 | 1,793.0 | 1.98× slower |
| 2D vector length (norm) **NumPy wins** | pre-existing rows | 1,532.8 | 3,021.0 | 1.97× slower |
| linalg.norm **NumPy wins** | 3 elements | 1,550.9 | 3,043.8 | 1.96× slower |
| divide **NumPy wins** | 3 elements | 392.8 | 729.5 | 1.86× slower |
| true divide **NumPy wins** | 3 elements | 396.4 | 730.2 | 1.84× slower |
| fmax **NumPy wins** | 1,024 elements | 915.0 | 1,681.5 | 1.84× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,415.0 | 2,520.1 | 1.78× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,992.2 | 5,134.4 | 1.72× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 20,995.2 | 35,805.4 | 1.71× slower |
| subtract **NumPy wins** | 3 elements | 405.0 | 685.4 | 1.69× slower |
| pow **NumPy wins** | 3 elements | 499.6 | 838.7 | 1.68× slower |
| add **NumPy wins** | 3 elements | 403.9 | 677.1 | 1.68× slower |
| power **NumPy wins** | 3 elements | 452.9 | 758.6 | 1.67× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 8,950.1 | 14,895.1 | 1.66× slower |
| multiply **NumPy wins** | 3 elements | 402.2 | 664.8 | 1.65× slower |
| 3D vector component-wise division **NumPy wins** | pre-existing rows | 429.6 | 705.1 | 1.64× slower |
| cross **NumPy wins** | 1,024 × 3 | 31,443.3 | 51,300.6 | 1.63× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,255.1 | 14,900.2 | 1.61× slower |
| mod **NumPy wins** | 3 elements | 417.8 | 672.2 | 1.61× slower |
| vecdot **NumPy wins** | 1,024 elements | 871.5 | 1,399.5 | 1.61× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,666.1 | 10,676.6 | 1.60× slower |
| 2D vector component-wise division **NumPy wins** | pre-existing rows | 439.6 | 703.9 | 1.60× slower |
| remainder **NumPy wins** | 3 elements | 422.0 | 670.4 | 1.59× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 10,920.1 | 17,270.2 | 1.58× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,260.1 | 19,380.3 | 1.58× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,300.1 | 13,020.2 | 1.57× slower |
| 2D vector addition **NumPy wins** | pre-existing rows | 465.6 | 727.0 | 1.56× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,420.1 | 2,200.1 | 1.55× slower |
| 3D vector addition **NumPy wins** | pre-existing rows | 471.9 | 724.7 | 1.54× slower |
| 3D vector subtraction **NumPy wins** | pre-existing rows | 440.8 | 660.6 | 1.50× slower |
| 2D vector subtraction **NumPy wins** | pre-existing rows | 441.9 | 657.0 | 1.49× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,467.9 | 5,149.3 | 1.48× slower |
| 3D vector component-wise multiplication **NumPy wins** | pre-existing rows | 441.3 | 654.8 | 1.48× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,255.2 | 19,650.2 | 1.48× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,910.0 | 2,830.1 | 1.48× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,610.0 | 2,360.0 | 1.47× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,100.5 | 29,201.0 | 1.45× slower |
| arctan **NumPy wins** | 1,024 elements | 6,556.1 | 9,445.6 | 1.44× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 29,000.5 | 1.44× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 512 × 3, float64 | 4,590.1 | 6,485.0 | 1.41× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,225.0 | 5,945.0 | 1.41× slower |
| round.decimals **NumPy wins** | 1,024 elements | 5,219.6 | 7,341.1 | 1.41× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,470.1 | 2,055.1 | 1.40× slower |
| around.decimals **NumPy wins** | 1,024 elements | 5,313.1 | 7,373.6 | 1.39× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 20,480.2 | 28,245.3 | 1.38× slower |
| 2D vector normalization **NumPy wins** | pre-existing rows | 2,599.6 | 3,564.5 | 1.37× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,240.0 | 5,750.0 | 1.36× slower |
| 2D vector component-wise multiplication **NumPy wins** | pre-existing rows | 481.1 | 651.6 | 1.35× slower |
| Output reuse: logical and **NumPy wins** | 512 × 3, float64 | 3,610.1 | 4,885.0 | 1.35× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,180.1 | 9,710.1 | 1.35× slower |
| Output reuse: logical xor **NumPy wins** | 8 × 3, float64 | 1,760.0 | 2,380.0 | 1.35× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,600.0 | 26,400.0 | 1.35× slower |
| Output reuse: logical or **NumPy wins** | 8 × 3, float64 | 1,750.0 | 2,350.0 | 1.34× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,620.0 | 2,170.0 | 1.34× slower |
| maximum **NumPy wins** | 3 elements | 411.6 | 551.3 | 1.34× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,800.0 | 26,400.0 | 1.33× slower |
| Output reuse: logical and **NumPy wins** | 8 × 3, float64 | 1,740.0 | 2,300.0 | 1.32× slower |
| Output reuse: logical or **NumPy wins** | 512 × 3, float64 | 3,140.0 | 4,135.0 | 1.32× slower |
| Output reuse: vecdot **NumPy wins** | 512 × 3, float64 | 4,355.0 | 5,725.0 | 1.31× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,530.0 | 5,905.1 | 1.30× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,525.0 | 5,880.0 | 1.30× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,600.5 | 24,000.0 | 1.29× slower |
| minimum **NumPy wins** | 3 elements | 417.1 | 534.2 | 1.28× slower |
| arccos **NumPy wins** | 1,024 elements | 6,566.7 | 8,400.5 | 1.28× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,850.5 | 24,000.5 | 1.27× slower |
| normalize **NumPy wins** | 3 elements | 2,456.8 | 3,121.3 | 1.27× slower |
| 3D vector normalization **NumPy wins** | pre-existing rows | 2,842.2 | 3,575.4 | 1.26× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,130.5 | 1,417.3 | 1.25× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,200.0 | 19,000.5 | 1.25× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,740.1 | 9,620.1 | 1.24× slower |
| vecdot **NumPy wins** | 3 elements | 781.0 | 969.0 | 1.24× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 771.2 | 956.2 | 1.24× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,000.0 | 19,800.0 | 1.24× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 8 elements | 2,030.0 | 2,510.1 | 1.24× slower |
| subtract **NumPy wins** | 1,024 elements | 730.6 | 896.1 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,701.0 | 22,900.0 | 1.22× slower |
| Array method: min **NumPy wins** | 1,024 elements | 883.4 | 1,080.1 | 1.22× slower |
| log **NumPy wins** | 1,024 elements | 5,542.1 | 6,759.1 | 1.22× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 712.0 | 865.1 | 1.22× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,500.0 | 19,950.5 | 1.21× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,800.0 | 19,100.0 | 1.21× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,100.5 | 25,500.0 | 1.21× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,020.1 | 12,080.2 | 1.21× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 706.7 | 851.4 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,445.1 | 1,740.0 | 1.20× slower |
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, float64, reversed | 13,500.5 | 16,100.0 | 1.19× slower |
| add **NumPy wins** | 1,024 elements | 811.4 | 962.4 | 1.19× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 719.7 | 853.4 | 1.19× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,900.0 | 20,000.0 | 1.18× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 838.0 | 988.7 | 1.18× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 8 elements | 2,145.0 | 2,530.0 | 1.18× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,000.0 | 20,000.0 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,322.1 | 7,350.1 | 1.16× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 2,900.0 | 1.16× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 742.9 | 861.2 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,701.0 | 22,700.5 | 1.15× slower |
| log2 **NumPy wins** | 1,024 elements | 5,804.6 | 6,683.1 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,700.0 | 22,500.5 | 1.14× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 8 elements | 2,440.0 | 2,775.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,800.0 | 22,500.0 | 1.14× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,150.0 | 1,300.0 | 1.13× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 749.5 | 844.4 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,400.0 | 19,600.0 | 1.13× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,600.5 | 24,300.0 | 1.12× slower |
| Array method: max **NumPy wins** | 1,024 elements | 862.0 | 967.6 | 1.12× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 755.9 | 846.8 | 1.12× slower |
| arctan2 **NumPy wins** | 1,024 elements | 15,022.2 | 16,672.2 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,600.0 | 19,500.0 | 1.11× slower |
| Output reuse: isinf **NumPy wins** | 8 × 3, float64 | 425.0 | 470.0 | 1.11× slower |
| right shift **NumPy wins** | 1,024 elements | 899.7 | 987.3 | 1.10× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, reversed | 1,550.5 | 1,700.0 | 1.10× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,100.0 | 1,200.0 | 1.09× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 550.0 | 600.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,100.0 | 19,700.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,100.5 | 19,700.5 | 1.09× slower |
| log1p **NumPy wins** | 1,024 elements | 7,407.6 | 8,025.6 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.0 | 19,500.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.0 | 19,500.0 | 1.08× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,200.0 | 1,300.0 | 1.08× slower |
| argmin **NumPy wins** | 1,024 elements | 1,755.5 | 1,900.5 | 1.08× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 783.3 | 845.7 | 1.08× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,200.0 | 17,300.5 | 1.07× slower |
| multiply **NumPy wins** | 1,024 elements | 852.9 | 910.8 | 1.07× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, transposed-strided | 1,500.0 | 1,600.0 | 1.07× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,570.2 | 17,635.2 | 1.06× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 1,600.0 | 1,700.0 | 1.06× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, float64, reversed | 1,600.0 | 1,700.0 | 1.06× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 1,600.0 | 1,700.0 | 1.06× slower |
| argmax **NumPy wins** | 1,024 elements | 1,731.0 | 1,835.5 | 1.06× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,600.0 | 17,500.0 | 1.05× slower |
| sign **NumPy wins** | 1,024 elements | 1,245.9 | 1,311.7 | 1.05× slower |
| sqrt out **NumPy wins** | 512 elements | 980.0 | 1,030.0 | 1.05× slower |
| 2D vector component-wise division **NumPy wins** | existing row, tuple as left operand | 759.3 | 796.3 | 1.05× slower |
| Output reuse: isnan **NumPy wins** | 8 × 3, float64 | 440.0 | 460.1 | 1.05× slower |
| 2D vector component-wise division **NumPy wins** | existing row, tuple as right operand | 767.2 | 799.3 | 1.04× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,255.1 | 3,390.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 125.0 | 1.04× slower |
| 3D vector component-wise division **NumPy wins** | existing row, tuple as right operand | 787.6 | 813.1 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 8,335.1 | 8,570.1 | 1.03× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,150.0 | 2,200.0 | 1.02× slower |
| 3D vector component-wise division **NumPy wins** | existing row, tuple as left operand | 801.0 | 818.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 116.0 | 117.5 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 23,700.5 | 23,901.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 119.5 | 120.5 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 121.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 78.6 | 79.0 | 1.01× slower |
| 2D vector addition **NumPy wins** | existing row, tuple as right operand | 776.7 | 778.1 | 1.00× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,661.1 | 5,668.1 | 1.00× slower |
| 2D tan finite-domain | 48 × 64, float64, reversed | 24,000.0 | 24,000.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,200.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| logical xor | 1,024 elements | 1,573.0 | 1,571.5 | 1.00× faster |
| Output reuse: exp | 512 × 3, float64 | 7,210.1 | 7,200.1 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 79.0 | 78.4 | 1.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 773.2 | 763.7 | 1.01× faster |
| bincount | 1,024 elements | 1,453.0 | 1,414.0 | 1.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 791.2 | 767.2 | 1.03× faster |
| Output reuse: isfinite | 8 × 3, float64 | 445.0 | 430.0 | 1.03× faster |
| integer equal | 1,024 elements, int64 | 659.9 | 636.8 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,000.0 | 15,400.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 24,335.3 | 23,391.2 | 1.04× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,340.7 | 19,460.7 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 142,291.6 | 135,903.0 | 1.05× faster |
| 2D vector addition | existing row, tuple as left operand | 785.1 | 748.8 | 1.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 799.4 | 760.4 | 1.05× faster |
| Array method: tolist | 3 elements | 202.4 | 192.4 | 1.05× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,544.7 | 19,476.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 119,304.3 | 112,951.2 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 818.9 | 772.4 | 1.06× faster |
| exp | 1,024 elements | 5,727.6 | 5,399.6 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,350.5 | 15,400.0 | 1.06× faster |
| left shift | 1,024 elements | 771.7 | 725.1 | 1.06× faster |
| Output reuse: power | 8 × 3, float64 | 970.0 | 910.0 | 1.07× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,840.0 | 2,660.0 | 1.07× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 946.7 | 886.5 | 1.07× faster |
| integer not equal | 1,024 elements, int64 | 684.4 | 638.5 | 1.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 400.0 | 1.07× faster |
| logical not | 1,024 elements | 1,067.6 | 991.7 | 1.08× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.1 | 520.0 | 1.08× faster |
| 3D vector addition | existing row, tuple as right operand | 806.8 | 748.9 | 1.08× faster |
| determinant | 32 × 32 | 10,182.6 | 9,440.0 | 1.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 946.2 | 876.7 | 1.08× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,480.0 | 1,370.0 | 1.08× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 964.2 | 891.1 | 1.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 804.8 | 742.8 | 1.08× faster |
| linalg.det | 32 × 32 | 10,241.1 | 9,413.0 | 1.09× faster |
| 2D vector subtraction | existing row, tuple as left operand | 791.5 | 727.1 | 1.09× faster |
| Output reuse: cos | 512 × 3, float64 | 8,420.1 | 7,680.0 | 1.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 831.3 | 757.5 | 1.10× faster |
| 3D vector subtraction | existing row, tuple as left operand | 813.6 | 740.3 | 1.10× faster |
| Array method: transpose | 1,024 elements | 324.0 | 294.5 | 1.10× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 480.0 | 1.10× faster |
| less | 1,024 elements | 587.9 | 532.4 | 1.10× faster |
| 3D vector addition | existing row, tuple as left operand | 824.4 | 744.6 | 1.11× faster |
| divmod | 1,024 elements | 9,156.4 | 8,269.1 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 420.3 | 378.7 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| integer operator.equal | 1,024 elements, int64 | 705.3 | 634.7 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 283.1 | 254.6 | 1.11× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,010.0 | 904.1 | 1.12× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,765.1 | 5,155.1 | 1.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 3,300.0 | 1.12× faster |
| Array method: tobytes | 3 elements | 151.9 | 135.2 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 160.0 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,500.0 | 16,400.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 113,728.2 | 100,727.1 | 1.13× faster |
| less equal | 1,024 elements | 591.7 | 523.8 | 1.13× faster |
| remainder | 1,024 elements | 7,454.0 | 6,593.7 | 1.13× faster |
| random.uniform | 1,024 elements | 8,408.1 | 7,431.6 | 1.13× faster |
| operator.left shift | 1,024 elements | 797.1 | 704.2 | 1.13× faster |
| greater | 1,024 elements | 601.4 | 531.3 | 1.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 975.7 | 861.4 | 1.13× faster |
| Array method: transpose | 3 elements | 323.5 | 285.0 | 1.14× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 500.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 345.0 | 302.0 | 1.14× faster |
| Array method: reshape | 1,024 elements | 267.1 | 233.4 | 1.14× faster |
| rad2deg | 3 elements | 373.1 | 325.1 | 1.15× faster |
| Output reuse: sin | 512 × 3, float64 | 9,045.1 | 7,880.1 | 1.15× faster |
| integer operator.not equal | 1,024 elements, int64 | 731.1 | 635.7 | 1.15× faster |
| equal | 1,024 elements | 610.5 | 529.9 | 1.15× faster |
| 3D vector addition | indexed row, tuple as right operand | 992.0 | 859.3 | 1.15× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.0 | 580.0 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,100.5 | 16,500.0 | 1.16× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 19,000.5 | 16,400.0 | 1.16× faster |
| not equal | 1,024 elements | 611.7 | 526.3 | 1.16× faster |
| greater equal | 1,024 elements | 665.1 | 569.9 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 710.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,500.0 | 1.17× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 946.1 | 807.2 | 1.17× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 949.2 | 809.6 | 1.17× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,910.0 | 2,480.0 | 1.17× faster |
| Output reuse: log2 | 8 × 3, float64 | 540.0 | 460.0 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 910.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 964.6 | 818.6 | 1.18× faster |
| Output reuse: degrees | 8 × 3, float64 | 460.0 | 390.0 | 1.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 983.7 | 833.8 | 1.18× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,700.0 | 1.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 999.6 | 842.0 | 1.19× faster |
| mod | 1,024 elements | 7,850.1 | 6,591.6 | 1.19× faster |
| 2D vector addition | indexed row, tuple as left operand | 985.1 | 826.3 | 1.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,390.0 | 2,840.0 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,600.0 | 16,400.0 | 1.20× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 435.0 | 1.20× faster |
| interp | 1,024 elements | 6,512.1 | 5,436.6 | 1.20× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.0 | 500.0 | 1.20× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 440.0 | 1.20× faster |
| log | 3 elements | 455.0 | 377.0 | 1.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 992.4 | 821.9 | 1.21× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,860.2 | 9,810.1 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 95,165.0 | 78,212.9 | 1.22× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,001.8 | 822.6 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: trunc | 8 × 3, float64 | 440.0 | 360.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,000.0 | 1.22× faster |
| degrees | 3 elements | 469.0 | 382.5 | 1.23× faster |
| expm1 | 3 elements | 445.5 | 363.0 | 1.23× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,300.0 | 20,600.0 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,021.9 | 830.3 | 1.23× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,300.0 | 1.23× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,300.0 | 1.23× faster |
| floor divide | 1,024 elements | 8,385.0 | 6,790.7 | 1.23× faster |
| Output reuse: equal | 512 × 3, float64 | 890.0 | 720.0 | 1.24× faster |
| Output reuse: not equal | 512 × 3, float64 | 890.0 | 720.0 | 1.24× faster |
| Output reuse: less | 512 × 3, float64 | 890.0 | 720.0 | 1.24× faster |
| log2 | 3 elements | 445.5 | 359.5 | 1.24× faster |
| arcsin | 3 elements | 447.0 | 359.5 | 1.24× faster |
| 2D vector distance | pre-existing rows | 2,187.9 | 1,754.4 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 200.0 | 160.0 | 1.25× faster |
| sinh | 3 elements | 446.0 | 356.5 | 1.25× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 256.0 | 204.5 | 1.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,013.8 | 808.8 | 1.25× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,000.0 | 20,700.0 | 1.26× faster |
| Output reuse: divide | 512 × 3, float64 | 1,460.0 | 1,160.0 | 1.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 1,350.5 | 1.26× faster |
| arctan | 3 elements | 456.5 | 362.0 | 1.26× faster |
| Output reuse: tan | 512 × 3, float64 | 11,000.2 | 8,720.1 | 1.26× faster |
| round | 1,024 elements | 1,974.8 | 1,563.3 | 1.26× faster |
| std | 1,024 elements | 14,375.2 | 11,356.6 | 1.27× faster |
| log10 | 3 elements | 456.0 | 360.0 | 1.27× faster |
| log1p | 3 elements | 463.5 | 364.5 | 1.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,310.0 | 1,030.0 | 1.27× faster |
| log10 | 1,024 elements | 8,820.6 | 6,927.6 | 1.27× faster |
| Output reuse: less equal | 512 × 3, float64 | 920.0 | 720.0 | 1.28× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 720.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 4,300.0 | 1.28× faster |
| square | 3 elements | 443.5 | 346.0 | 1.28× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,000.0 | 780.0 | 1.28× faster |
| std | 3 elements | 12,560.6 | 9,775.6 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.5 | 3,800.0 | 1.29× faster |
| arcsinh | 3 elements | 474.5 | 367.0 | 1.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,935.1 | 3,030.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 4,300.0 | 1.30× faster |
| around | 1,024 elements | 2,166.0 | 1,658.5 | 1.31× faster |
| Output reuse: floor divide | 8 × 3, float64 | 810.0 | 620.0 | 1.31× faster |
| sinh | 1,024 elements | 11,861.1 | 9,074.1 | 1.31× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,300.0 | 1.31× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 420.1 | 1.31× faster |
| exp | 3 elements | 460.5 | 351.5 | 1.31× faster |
| trunc | 3 elements | 478.5 | 365.0 | 1.31× faster |
| Array method: astype | 3 elements | 396.6 | 302.2 | 1.31× faster |
| Array method: reshape | 3 elements | 254.3 | 193.4 | 1.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,450.5 | 4,900.0 | 1.32× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 720.0 | 1.32× faster |
| sin | 1,024 elements | 6,355.9 | 4,810.9 | 1.32× faster |
| sin out | 512 elements | 4,100.0 | 3,090.0 | 1.33× faster |
| Output reuse: sinh | 512 × 3, float64 | 16,660.2 | 12,530.2 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,200.0 | 1.33× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,440.0 | 1,080.0 | 1.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,930.0 | 2,930.0 | 1.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 4,100.0 | 1.34× faster |
| flip | 1,024 elements | 561.0 | 418.0 | 1.34× faster |
| Array method: ravel | 3 elements | 181.9 | 135.2 | 1.35× faster |
| Array method: ravel | 1,024 elements | 182.4 | 134.4 | 1.36× faster |
| repeat | 1,024 elements | 3,110.0 | 2,283.5 | 1.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,300.0 | 25,800.0 | 1.37× faster |
| cos | 1,024 elements | 6,606.3 | 4,823.9 | 1.37× faster |
| flip | 3 elements | 562.0 | 409.5 | 1.37× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.1 | 590.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 4,000.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,650.0 | 1,200.0 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 3,000.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,300.0 | 1.38× faster |
| Output reuse: remainder | 8 × 3, float64 | 810.0 | 580.0 | 1.40× faster |
| floor divide | 3 elements | 423.0 | 302.4 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 36,101.0 | 25,701.0 | 1.40× faster |
| Arguments: astype copy | 512 × 3, float64 | 225.0 | 160.0 | 1.41× faster |
| fromiter | 1,024 elements | 21,817.7 | 15,436.2 | 1.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,000.0 | 9,900.0 | 1.41× faster |
| squared distance | 1,024 elements | 1,823.6 | 1,283.4 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 570.0 | 400.0 | 1.43× faster |
| empty | 1,024 elements | 235.6 | 165.2 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 782.0 | 547.9 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,450.5 | 4,500.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 774.1 | 536.3 | 1.44× faster |
| ptp | 1,024 elements | 3,184.0 | 2,193.5 | 1.45× faster |
| empty | 3 elements | 212.0 | 146.0 | 1.45× faster |
| squeeze | 1 × 3 | 375.5 | 258.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 380.0 | 260.0 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 950.0 | 1.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,450.0 | 9,800.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 4,200.0 | 1.48× faster |
| nvarray | 3 elements | 206.2 | 139.6 | 1.48× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,350.0 | 1.48× faster |
| 2D vector squared distance | pre-existing rows | 1,107.6 | 747.4 | 1.48× faster |
| float64 | scalar 3 | 207.5 | 140.0 | 1.48× faster |
| Arguments: fromiter count | 512 Python integers | 10,345.1 | 6,965.0 | 1.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 3,500.0 | 1.49× faster |
| random.seed | seed value | 1,692.0 | 1,137.0 | 1.49× faster |
| float64 | scalar 1,024 | 208.0 | 139.0 | 1.50× faster |
| unique | 1,024 elements | 12,157.1 | 8,118.8 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 420.0 | 280.0 | 1.50× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 585.0 | 390.0 | 1.50× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| zeros | 3 elements | 209.4 | 138.1 | 1.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,860.0 | 2,545.0 | 1.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,600.1 | 1,050.0 | 1.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,650.5 | 8,300.0 | 1.52× faster |
| atleast 1d | 3 elements | 378.5 | 248.0 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,900.0 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,080.0 | 705.0 | 1.53× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,530.0 | 995.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| iterable | 3 elements | 192.0 | 124.5 | 1.54× faster |
| Output reuse: cos | 8 × 3, float64 | 540.0 | 350.0 | 1.54× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: take clip | 512 × 3, float64 | 2,705.0 | 1,750.0 | 1.55× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 479.4 | 309.6 | 1.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,100.0 | 710.0 | 1.55× faster |
| Array method: astype | 1,024 elements | 858.9 | 553.7 | 1.55× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,320.1 | 850.0 | 1.55× faster |
| zeros | 1,024 elements | 333.2 | 214.4 | 1.55× faster |
| fabs | 3 elements | 422.5 | 271.5 | 1.56× faster |
| concatenate | 1,024 elements | 1,106.5 | 710.5 | 1.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,895.1 | 2,500.0 | 1.56× faster |
| integer multiply | 1,024 elements, int64 | 798.9 | 512.6 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 6,200.0 | 1.56× faster |
| iterable | 1,024 elements | 194.0 | 124.0 | 1.56× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,660.0 | 1,700.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,800.0 | 6,900.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Array method: prod | 1,024 elements | 2,035.0 | 1,297.5 | 1.57× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.5 | 3,750.5 | 1.57× faster |
| Output reuse: invert | 512 × 3, int64 | 795.0 | 505.1 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 920.0 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,815.1 | 7,495.1 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.1 | 690.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| atleast 1d | 1,024 elements | 364.5 | 228.5 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,951.0 | 15,000.0 | 1.60× faster |
| var | 1,024 elements | 13,763.2 | 8,604.6 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: sin | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| var | 3 elements | 11,659.6 | 7,281.6 | 1.60× faster |
| isinf | 3 elements | 630.5 | 392.5 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,100.5 | 15,000.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,800.0 | 1.61× faster |
| Output reuse: radians | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 60,335.7 | 37,510.4 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 845.5 | 525.2 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 6,700.0 | 1.61× faster |
| concatenate | 3 elements | 714.0 | 442.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 6,000.0 | 1.62× faster |
| hypot | 1,024 elements | 9,559.5 | 5,889.7 | 1.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 4,300.0 | 1.63× faster |
| Output reuse: add | 512 × 3, float64 | 1,150.0 | 705.0 | 1.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,200.0 | 15,400.0 | 1.64× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| take | 1,024 elements | 2,475.5 | 1,511.5 | 1.64× faster |
| tan | 1,024 elements | 8,573.9 | 5,209.7 | 1.65× faster |
| squared distance | 3 elements | 1,141.4 | 693.4 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 3,700.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,650.0 | 14,950.5 | 1.65× faster |
| 3D vector squared distance | pre-existing rows | 1,157.3 | 701.6 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 1,000.0 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 1,000.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,600.5 | 15,500.0 | 1.65× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,590.0 | 1,565.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,000.0 | 15,700.0 | 1.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,110.0 | 670.0 | 1.66× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,895.7 | 39,765.4 | 1.66× faster |
| Arguments: bincount weights | 8 elements | 580.0 | 350.0 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,200.5 | 14,000.0 | 1.66× faster |
| Output reuse: negative | 512 × 3, float64 | 780.0 | 470.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,650.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 3,900.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place power | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: tan | 8 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,250.5 | 13,950.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,500.5 | 2,700.0 | 1.67× faster |
| clip | 1,024 elements | 3,428.5 | 2,052.5 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,800.0 | 14,800.0 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,200.0 | 15,600.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,051.0 | 15,500.0 | 1.68× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 950.0 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,900.0 | 3,500.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 4,200.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,400.0 | 13,200.5 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,650.0 | 15,700.0 | 1.70× faster |
| Array method: flatten | 3 elements | 289.8 | 170.7 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,500.5 | 15,000.0 | 1.70× faster |
| radians | 3 elements | 372.8 | 219.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,700.0 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,280.0 | 750.0 | 1.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,340.0 | 1,370.0 | 1.71× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,100.0 | 2,400.0 | 1.71× faster |
| logical and | 3 elements | 407.0 | 238.1 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,600.0 | 13,200.0 | 1.71× faster |
| array | 3 elements | 396.4 | 230.9 | 1.72× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,170.0 | 680.0 | 1.72× faster |
| Arguments: transpose axes | 8 × 3, float64 | 620.0 | 360.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,550.0 | 1.73× faster |
| copysign | 3 elements | 457.5 | 264.5 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 640.0 | 370.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,600.0 | 1.73× faster |
| Array method: copy | 3 elements | 291.5 | 168.2 | 1.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,100.0 | 15,001.0 | 1.74× faster |
| deg2rad | 3 elements | 379.2 | 217.9 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,256.3 | 3,014.9 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,600.5 | 11,800.5 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: concatenate | 8 × 3, float64 | 840.0 | 480.0 | 1.75× faster |
| frombuffer.writable | 1,024 elements | 318.0 | 181.0 | 1.76× faster |
| frombuffer.writable | 3 elements | 317.5 | 180.5 | 1.76× faster |
| bincount | 3 elements | 432.0 | 245.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 2,500.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,900.0 | 11,850.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,530.1 | 2,565.1 | 1.77× faster |
| fmax | 3 elements | 470.0 | 266.0 | 1.77× faster |
| square | 1,024 elements | 856.0 | 484.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 850.0 | 480.0 | 1.77× faster |
| atleast 2d | 1,024 elements | 616.5 | 348.0 | 1.77× faster |
| logical or | 1,024 elements | 1,580.7 | 891.2 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,650.0 | 6,000.0 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 870.0 | 490.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: divide | 8 × 3, float64 | 640.0 | 360.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,600.5 | 5,400.0 | 1.78× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,220.0 | 685.0 | 1.78× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,160.1 | 650.0 | 1.78× faster |
| Output reuse: floor | 8 × 3, float64 | 430.0 | 240.0 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 430.0 | 240.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,500.0 | 1.80× faster |
| integer add | 1,024 elements, int64 | 725.9 | 402.9 | 1.80× faster |
| arcsinh | 1,024 elements | 18,589.7 | 10,314.6 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 729.7 | 404.1 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 560.0 | 310.0 | 1.81× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,975.8 | 38,120.4 | 1.81× faster |
| fmin | 3 elements | 492.5 | 272.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,550.0 | 12,450.5 | 1.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,700.0 | 1.81× faster |
| isscalar | 3 elements | 833.0 | 458.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,350.5 | 12,300.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,950.0 | 14,800.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| diagonal | 32 × 32 | 936.0 | 513.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 22,450.0 | 12,300.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| Output reuse: ceil | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| where(condition): 2d | 512 × 2 | 5,240.1 | 2,850.0 | 1.84× faster |
| sin out | 8 elements | 570.0 | 310.0 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.5 | 950.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,950.5 | 4,300.0 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 740.0 | 400.0 | 1.85× faster |
| integer absolute | 1,024 elements, int64 | 705.9 | 381.5 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,650.5 | 14,900.0 | 1.86× faster |
| bitwise and | 1,024 elements | 791.8 | 426.4 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| integer abs | 1,024 elements, int64 | 708.9 | 381.5 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,800.0 | 11,700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,050.5 | 1,100.0 | 1.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,525.8 | 37,820.5 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| atleast 2d | 3 elements | 622.0 | 331.5 | 1.88× faster |
| Output reuse: multiply | 8 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,601.0 | 12,000.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,050.0 | 11,700.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,000.0 | 14,300.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| logical xor | 3 elements | 399.2 | 211.1 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 3,800.0 | 1.89× faster |
| squeeze | 1 × 16 × 64 | 367.0 | 193.5 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,000.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 570.0 | 300.0 | 1.90× faster |
| nvarray | 1,024 elements | 361.4 | 190.1 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| logical and | 1,024 elements | 1,592.1 | 833.6 | 1.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 340.0 | 1.91× faster |
| Output reuse: abs | 8 × 3, float64 | 450.0 | 235.0 | 1.91× faster |
| arctan2 | 3 elements | 433.0 | 226.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,350.0 | 5,400.0 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 4,708.9 | 2,456.2 | 1.92× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,210.0 | 630.0 | 1.92× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,300.0 | 1.92× faster |
| operator.xor | 1,024 elements | 779.2 | 405.1 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 4,100.0 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,350.0 | 700.0 | 1.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 766.9 | 397.1 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 764.2 | 395.1 | 1.93× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,100.3 | 14,505.1 | 1.94× faster |
| logical or | 3 elements | 403.9 | 208.4 | 1.94× faster |
| amin | 1,024 elements | 2,120.0 | 1,092.2 | 1.94× faster |
| integer operator.absolute | 1,024 elements, int64 | 711.3 | 366.1 | 1.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,750.0 | 900.0 | 1.94× faster |
| isfinite | 3 elements | 453.5 | 233.0 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 740.0 | 380.0 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 740.0 | 380.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 3,900.0 | 1.95× faster |
| arange | 1,024 elements | 791.4 | 406.1 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,500.0 | 5,900.0 | 1.95× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 210.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.5 | 2,100.0 | 1.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,900.0 | 14,800.0 | 1.95× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 34,415.4 | 17,620.2 | 1.95× faster |
| signbit | 3 elements | 452.5 | 231.5 | 1.95× faster |
| Arguments: take clip | 8 × 3, float64 | 1,290.1 | 660.0 | 1.95× faster |
| empty like | 3 elements | 377.5 | 193.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,300.0 | 1.96× faster |
| rint | 3 elements | 437.5 | 223.5 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 2,400.5 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 2,400.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,100.0 | 14,800.0 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,695.0 | 1,370.0 | 1.97× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 750.0 | 380.0 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,051.0 | 14,200.5 | 1.98× faster |
| isnan | 3 elements | 417.0 | 211.0 | 1.98× faster |
| frombuffer | 3 elements | 362.0 | 183.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 5,100.0 | 1.98× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,930.1 | 6,520.1 | 1.98× faster |
| ndim | 1,024 elements | 300.0 | 151.0 | 1.99× faster |
| frombuffer | 1,024 elements | 348.0 | 175.0 | 1.99× faster |
| ndim | 3 elements | 299.5 | 150.5 | 1.99× faster |
| bitwise xor | 1,024 elements | 769.5 | 386.4 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,200.0 | 12,650.5 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,800.0 | 12,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 850.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| sqrt out | 8 elements | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 600.0 | 300.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 225.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| diagonal | 1 × 3 | 900.0 | 449.0 | 2.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,505.0 | 1,740.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,400.0 | 12,100.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 2,700.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.5 | 5,400.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,900.0 | 2.02× faster |
| bitwise or | 1,024 elements | 788.3 | 389.4 | 2.02× faster |
| fromiter | 3 elements | 827.5 | 407.5 | 2.03× faster |
| fmin.different | 3 elements | 420.0 | 206.5 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,050.5 | 12,800.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,201.0 | 14,300.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,301.0 | 12,350.5 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,100.5 | 14,200.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,450.0 | 12,900.0 | 2.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,300.5 | 25,500.5 | 2.05× faster |
| matmul | 1,024 elements | 975.7 | 474.8 | 2.05× faster |
| Output reuse: right shift | 8 × 3, int64 | 720.1 | 350.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,150.0 | 2,500.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,450.5 | 12,800.0 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 750.0 | 2.07× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,385.0 | 670.0 | 2.07× faster |
| invert | 1,024 elements | 645.3 | 311.6 | 2.07× faster |
| integer less | 3 elements, int64 | 398.1 | 192.2 | 2.07× faster |
| integer negative | 1,024 elements, int64 | 664.6 | 320.8 | 2.07× faster |
| isscalar | 1,024 elements | 849.5 | 410.0 | 2.07× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,950.5 | 3,835.4 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,900.5 | 25,501.0 | 2.07× faster |
| size | 1,024 elements | 341.5 | 164.5 | 2.08× faster |
| arccos | 3 elements | 391.2 | 188.4 | 2.08× faster |
| size | 3 elements | 342.0 | 164.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: sign | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: take | 8 × 3, float64 | 1,840.0 | 880.0 | 2.09× faster |
| copy | 3 elements | 612.5 | 292.5 | 2.09× faster |
| Output reuse: positive | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,050.0 | 500.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,850.0 | 12,300.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: stack | 512 × 3, float64 | 7,460.1 | 3,540.0 | 2.11× faster |
| dot | 1,024 elements | 756.7 | 358.9 | 2.11× faster |
| integer operator.subtract | 1,024 elements, int64 | 758.1 | 359.2 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer operator.add | 1,024 elements, int64 | 762.3 | 360.5 | 2.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,800.5 | 5,100.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,500.0 | 2.12× faster |
| bitwise and | 3 elements | 409.4 | 192.9 | 2.12× faster |
| Array method: copy | 1,024 elements | 515.8 | 242.9 | 2.12× faster |
| integer operator.negative | 1,024 elements, int64 | 670.4 | 315.7 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,400.0 | 2.12× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 850.1 | 400.0 | 2.13× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,320.0 | 620.0 | 2.13× faster |
| Output reuse: std | 512 × 3, float64 | 30,225.4 | 14,185.1 | 2.13× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,545.0 | 1,191.8 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| arange | 3 elements | 470.6 | 219.5 | 2.14× faster |
| operator.divmod | 3 elements | 995.1 | 462.6 | 2.15× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 614.5 | 285.5 | 2.15× faster |
| negative | 1,024 elements | 665.2 | 308.6 | 2.16× faster |
| integer pow | 3 elements, int64 | 415.0 | 192.4 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| in-place mod | 1,024 elements | 8,000.0 | 3,700.0 | 2.16× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| integer power | 3 elements, int64 | 416.6 | 191.9 | 2.17× faster |
| amax | 1,024 elements | 2,119.2 | 972.1 | 2.18× faster |
| abs | 1,024 elements | 698.8 | 320.4 | 2.18× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| right shift | 3 elements | 396.8 | 181.1 | 2.19× faster |
| integer remainder | 1,024 elements, int64 | 8,034.5 | 3,662.5 | 2.19× faster |
| integer mod | 1,024 elements, int64 | 8,004.8 | 3,646.7 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,500.0 | 2,500.0 | 2.20× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,990.1 | 5,880.0 | 2.21× faster |
| column stack | 1,024 elements | 3,192.5 | 1,444.5 | 2.21× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 39,906.9 | 18,047.7 | 2.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 2,800.0 | 2.21× faster |
| absolute | 1,024 elements | 699.6 | 315.6 | 2.22× faster |
| cos | 3 elements | 393.0 | 177.2 | 2.22× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.4 | 605.2 | 2.22× faster |
| bitwise or | 3 elements | 411.5 | 185.5 | 2.22× faster |
| not equal | 3 elements | 407.9 | 183.6 | 2.22× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,155.1 | 2,320.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| round.decimals | 3 elements | 3,516.0 | 1,582.0 | 2.22× faster |
| integer divmod | 3 elements, int64 | 1,006.2 | 452.1 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,250.0 | 2,800.0 | 2.23× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 7,397.2 | 3,304.1 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 2,500.0 | 2.24× faster |
| sin | 3 elements | 397.6 | 177.4 | 2.24× faster |
| less | 3 elements | 407.6 | 181.8 | 2.24× faster |
| equal | 3 elements | 406.8 | 181.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,600.5 | 2.25× faster |
| greater equal | 3 elements | 433.9 | 192.9 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,050.5 | 1,800.0 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 413.7 | 183.7 | 2.25× faster |
| bitwise invert | 1,024 elements | 647.1 | 287.2 | 2.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,620.3 | 13,565.2 | 2.26× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,240.1 | 2,320.0 | 2.26× faster |
| integer subtract | 3 elements, int64 | 392.1 | 173.4 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,600.0 | 3,800.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.5 | 3,400.0 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 750.0 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 750.0 | 2.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 300.0 | 2.27× faster |
| left shift | 3 elements | 402.0 | 177.1 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,000.0 | 2,200.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,500.0 | 12,100.0 | 2.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 330.0 | 2.27× faster |
| bitwise not | 1,024 elements | 646.6 | 284.5 | 2.27× faster |
| integer remainder | 3 elements, int64 | 435.4 | 191.5 | 2.27× faster |
| integer greater | 3 elements, int64 | 409.4 | 179.7 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,500.0 | 2.28× faster |
| integer floor divide | 3 elements, int64 | 441.8 | 193.7 | 2.28× faster |
| integer divide | 1,024 elements, int64 | 2,620.0 | 1,148.0 | 2.28× faster |
| diff | 1,024 elements | 3,395.0 | 1,486.0 | 2.28× faster |
| Array method: flatten | 1,024 elements | 528.1 | 231.1 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 29,035.4 | 12,680.1 | 2.29× faster |
| distance | 1,024 elements | 3,065.6 | 1,337.8 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,400.0 | 2.29× faster |
| logical not | 3 elements | 373.7 | 162.9 | 2.29× faster |
| sign | 3 elements | 392.2 | 170.8 | 2.30× faster |
| integer mod | 3 elements, int64 | 439.5 | 191.3 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,540.0 | 670.0 | 2.30× faster |
| integer operator.power | 1,024 elements, int64 | 1,990.2 | 864.7 | 2.30× faster |
| greater | 3 elements | 417.6 | 181.4 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,600.0 | 4,600.0 | 2.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| integer pow | 1,024 elements, int64 | 2,107.6 | 912.1 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 656.4 | 283.4 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,500.0 | 4,100.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,800.0 | 2,500.0 | 2.32× faster |
| integer equal | 3 elements, int64 | 417.3 | 179.7 | 2.32× faster |
| array split | 1,024 elements | 9,677.6 | 4,164.5 | 2.32× faster |
| tan | 3 elements | 412.8 | 177.3 | 2.33× faster |
| ceil | 3 elements | 415.1 | 178.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,400.0 | 9,600.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,000.0 | 3,000.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| integer positive | 3 elements, int64 | 375.1 | 160.7 | 2.33× faster |
| positive | 3 elements | 379.1 | 162.4 | 2.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,460.4 | 12,605.2 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,700.0 | 8,850.5 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,050.0 | 2.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,450.0 | 1,900.0 | 2.34× faster |
| floor | 3 elements | 461.0 | 196.8 | 2.34× faster |
| integer multiply | 3 elements, int64 | 408.2 | 174.2 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,050.5 | 1,300.0 | 2.35× faster |
| integer power | 1,024 elements, int64 | 2,128.8 | 906.8 | 2.35× faster |
| around.decimals | 3 elements | 3,628.5 | 1,545.5 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,350.5 | 9,500.0 | 2.35× faster |
| integer add | 3 elements, int64 | 409.2 | 173.8 | 2.35× faster |
| bitwise xor | 3 elements | 421.5 | 179.0 | 2.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,230.1 | 1,370.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,350.5 | 12,000.0 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,100.0 | 3,000.0 | 2.37× faster |
| integer not equal | 3 elements, int64 | 431.0 | 181.9 | 2.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 2,300.0 | 2.37× faster |
| Array method: all | 1,024 elements | 1,608.7 | 678.7 | 2.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,700.0 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 265.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,301.0 | 11,450.0 | 2.38× faster |
| empty like | 1,024 elements | 432.0 | 181.0 | 2.39× faster |
| less equal | 3 elements | 429.5 | 179.9 | 2.39× faster |
| integer true divide | 1,024 elements, int64 | 2,739.4 | 1,145.5 | 2.39× faster |
| nonzero | 3 elements | 720.0 | 301.0 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 750.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 404.2 | 168.4 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 2,000.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,400.0 | 11,400.0 | 2.40× faster |
| operator.matmul | 1,024 elements | 958.5 | 398.5 | 2.41× faster |
| integer abs | 3 elements, int64 | 381.5 | 158.4 | 2.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,200.0 | 2.41× faster |
| integer maximum | 3 elements, int64 | 418.3 | 173.6 | 2.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 33,280.4 | 13,805.1 | 2.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,000.0 | 2,900.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,501.0 | 8,900.5 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,700.0 | 3,600.0 | 2.42× faster |
| inner | 1,024 elements | 1,005.0 | 415.5 | 2.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,350.5 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.5 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| integer minimum | 3 elements, int64 | 415.0 | 170.6 | 2.43× faster |
| integer absolute | 3 elements, int64 | 380.0 | 156.1 | 2.43× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,790.0 | 1,145.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,610.0 | 660.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,500.0 | 2.44× faster |
| bitwise not | 3 elements | 396.1 | 162.2 | 2.44× faster |
| operator.floordiv | 3 elements | 471.3 | 192.9 | 2.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| result type | 3 elements | 258.7 | 105.8 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 820.0 | 335.0 | 2.45× faster |
| cumprod | 1,024 elements | 5,419.5 | 2,213.9 | 2.45× faster |
| invert | 3 elements | 393.9 | 160.8 | 2.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| integer negative | 3 elements, int64 | 396.7 | 161.7 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,060.0 | 2,050.0 | 2.47× faster |
| bitwise invert | 3 elements | 396.8 | 160.6 | 2.47× faster |
| integer operator.power | 3 elements, int64 | 445.5 | 180.1 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| divmod | 3 elements | 989.6 | 399.5 | 2.48× faster |
| copysign | 1,024 elements | 1,386.5 | 559.5 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,300.0 | 2.48× faster |
| 3D vector distance | pre-existing rows | 2,197.1 | 885.4 | 2.48× faster |
| copy | 1,024 elements | 870.5 | 350.5 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,850.0 | 2.49× faster |
| integer less equal | 3 elements, int64 | 442.6 | 177.9 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 400.7 | 160.7 | 2.49× faster |
| sqrt | 3 elements | 377.1 | 151.2 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,950.0 | 12,000.0 | 2.50× faster |
| result type | 1,024 elements | 258.6 | 103.5 | 2.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,558.1 | 3,424.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.5 | 600.0 | 2.50× faster |
| Arguments: std correction | 512 × 3, float64 | 33,470.3 | 13,335.2 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,800.0 | 3,500.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,950.5 | 11,500.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| squared length | 1,024 elements | 840.5 | 333.0 | 2.52× faster |
| hypot | 3 elements | 454.2 | 179.9 | 2.52× faster |
| absolute | 3 elements | 388.1 | 153.3 | 2.53× faster |
| shape | 3 elements | 316.0 | 124.5 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| diff | 3 elements | 2,670.5 | 1,051.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,500.5 | 12,000.0 | 2.54× faster |
| shape | 1,024 elements | 316.5 | 124.5 | 2.54× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 837.3 | 327.3 | 2.56× faster |
| operator.right shift | 3 elements | 458.1 | 178.7 | 2.56× faster |
| operator.left shift | 3 elements | 452.7 | 176.5 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 700.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| random.randint | 1,024 elements | 14,402.2 | 5,597.6 | 2.57× faster |
| Arguments: var correction | 512 × 3, float64 | 32,590.3 | 12,660.1 | 2.57× faster |
| Output reuse: fmax | 8 × 3, float64 | 670.0 | 260.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 1,900.0 | 2.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 456.3 | 176.7 | 2.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,610.0 | 1,010.0 | 2.58× faster |
| Arguments: var dtype | 512 × 3, float64 | 32,745.3 | 12,655.1 | 2.59× faster |
| abs | 3 elements | 391.5 | 151.2 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,300.0 | 3,200.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,600.5 | 11,400.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| split | 1,024 elements | 11,326.1 | 4,353.5 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,900.0 | 3,800.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,650.5 | 1,400.0 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,280.1 | 870.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,750.0 | 4,100.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,700.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| integer operator.remainder | 3 elements, int64 | 504.3 | 191.1 | 2.64× faster |
| integer operator.equal | 3 elements, int64 | 470.6 | 178.2 | 2.64× faster |
| prod | 1,024 elements | 2,971.5 | 1,124.0 | 2.64× faster |
| 2D vector unary plus | pre-existing rows | 412.1 | 155.8 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,100.0 | 1,550.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| integer operator.not equal | 3 elements, int64 | 466.7 | 175.7 | 2.66× faster |
| integer operator.bitwise and | 3 elements, int64 | 461.4 | 173.7 | 2.66× faster |
| Arguments: interp period | 512 elements | 17,060.2 | 6,420.1 | 2.66× faster |
| 3D vector unary plus | pre-existing rows | 414.7 | 155.6 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| integer operator.greater equal | 3 elements, int64 | 469.1 | 175.6 | 2.67× faster |
| integer operator.less | 3 elements, int64 | 469.9 | 175.7 | 2.67× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 670.0 | 250.0 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 454.4 | 169.2 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,600.0 | 2.69× faster |
| operator.xor | 3 elements | 475.5 | 176.9 | 2.69× faster |
| unravel index | 3 elements | 953.0 | 354.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,130.1 | 790.0 | 2.70× faster |
| integer operator.less equal | 3 elements, int64 | 476.0 | 176.5 | 2.70× faster |
| negative | 3 elements | 413.9 | 153.0 | 2.71× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,005.1 | 740.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.greater | 3 elements, int64 | 475.5 | 174.9 | 2.72× faster |
| reshape | 1,024 elements | 950.5 | 348.5 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| column stack | 3 elements | 1,998.5 | 729.0 | 2.74× faster |
| interp.unordered | 3 elements | 867.5 | 316.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Array method: prod | 3 elements | 821.5 | 298.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 1,850.0 | 2.76× faster |
| array equiv | 1,024 elements | 2,801.0 | 1,015.5 | 2.76× faster |
| Output reuse: round | 8 × 3, float64 | 1,270.0 | 460.0 | 2.76× faster |
| array split | 3 elements | 9,113.6 | 3,300.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| integer operator.add | 3 elements, int64 | 464.8 | 168.1 | 2.77× faster |
| integer floor divide | 1,024 elements, int64 | 8,107.5 | 2,931.0 | 2.77× faster |
| array equal | 1,024 elements | 2,383.0 | 860.0 | 2.77× faster |
| where | 1,024 elements | 1,864.3 | 672.8 | 2.77× faster |
| Output reuse: take | 512 × 3, float64 | 3,880.0 | 1,400.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,250.0 | 9,800.0 | 2.78× faster |
| Output reuse: not equal | 8 × 3, float64 | 640.0 | 230.0 | 2.78× faster |
| Output reuse: less equal | 8 × 3, float64 | 640.0 | 230.0 | 2.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| nanmin | 1,024 elements, finite/NaN | 3,898.5 | 1,397.0 | 2.79× faster |
| operator.divmod | 1,024 elements | 9,352.9 | 3,351.1 | 2.79× faster |
| operator.floordiv | 1,024 elements | 7,763.1 | 2,780.6 | 2.79× faster |
| distance | 3 elements | 2,156.3 | 771.1 | 2.80× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: copysign | 8 × 3, float64 | 645.0 | 230.0 | 2.80× faster |
| integer operator.negative | 3 elements, int64 | 452.2 | 161.2 | 2.81× faster |
| integer operator.positive | 3 elements, int64 | 437.6 | 155.7 | 2.81× faster |
| integer operator.multiply | 3 elements, int64 | 478.4 | 170.2 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.5 | 1,600.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,800.0 | 1,700.0 | 2.82× faster |
| nanmax | 1,024 elements, finite/NaN | 3,921.0 | 1,388.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| Output reuse: equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| Output reuse: less | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| vstack | 1,024 elements | 3,073.0 | 1,081.0 | 2.84× faster |
| integer divmod | 1,024 elements, int64 | 9,084.2 | 3,194.3 | 2.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| integer divide | 3 elements, int64 | 873.6 | 305.8 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,750.0 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,100.0 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 438.6 | 153.5 | 2.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,260.1 | 1,490.0 | 2.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,750.0 | 960.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,320.0 | 460.0 | 2.87× faster |
| Output reuse: greater | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,750.0 | 2,700.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| integer operator.invert | 3 elements, int64 | 443.3 | 154.0 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,080.0 | 720.1 | 2.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,950.5 | 2,400.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,800.0 | 5,100.0 | 2.90× faster |
| Array method: max | 3 elements | 625.7 | 215.5 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,000.0 | 5,500.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| Array method: min | 3 elements | 629.8 | 215.7 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,900.0 | 5,100.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| transpose | 16 × 64 | 547.0 | 186.5 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,900.0 | 5,400.0 | 2.94× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,900.5 | 5,400.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,601.0 | 9,700.0 | 2.95× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,155.0 | 730.0 | 2.95× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,740.2 | 5,660.0 | 2.96× faster |
| nonzero | 1,024 elements | 3,286.0 | 1,106.0 | 2.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,190.0 | 400.0 | 2.97× faster |
| transpose | 1 × 3 | 555.5 | 186.5 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,900.0 | 5,000.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,800.0 | 5,300.0 | 2.98× faster |
| 2D vector negation | pre-existing rows | 446.4 | 149.2 | 2.99× faster |
| 3D vector negation | pre-existing rows | 442.7 | 147.8 | 3.00× faster |
| reshape | 3 elements | 959.5 | 320.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,000.0 | 5,000.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,320.0 | 440.0 | 3.00× faster |
| random.rand | 3 elements | 827.5 | 275.0 | 3.01× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 507.0 | 168.0 | 3.02× faster |
| count nonzero | 3 elements | 421.0 | 139.5 | 3.02× faster |
| bool | scalar 3 | 365.5 | 120.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,250.5 | 5,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,300.0 | 5,000.0 | 3.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,000.0 | 4,900.0 | 3.06× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 770.0 | 3.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,500.0 | 3.07× faster |
| eye | 2 × 2 | 1,303.5 | 425.0 | 3.07× faster |
| integer true divide | 3 elements, int64 | 947.1 | 308.6 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,700.0 | 875.0 | 3.09× faster |
| diag | 32 elements | 1,800.0 | 582.0 | 3.09× faster |
| bool | scalar 1,024 | 374.5 | 121.0 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,600.5 | 4,700.0 | 3.11× faster |
| integer positive | 1,024 elements, int64 | 691.1 | 222.3 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,000.5 | 4,500.0 | 3.11× faster |
| degrees | 1,024 elements | 2,025.7 | 649.7 | 3.12× faster |
| split | 3 elements | 10,346.1 | 3,313.5 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,200.0 | 5,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,200.0 | 5,500.0 | 3.13× faster |
| Array method: sum | 1,024 elements | 937.3 | 299.7 | 3.13× faster |
| vstack | 3 elements | 2,399.5 | 766.5 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,250.5 | 5,500.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,150.5 | 4,500.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,500.0 | 4,600.0 | 3.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,250.5 | 4,500.0 | 3.17× faster |
| integer operator.true divide | 3 elements, int64 | 920.3 | 290.1 | 3.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,213.9 | 10,771.1 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,600.0 | 4,900.0 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| sort | 3 elements, non-monotonic | 1,042.0 | 326.5 | 3.19× faster |
| integer operator.positive | 1,024 elements, int64 | 703.5 | 220.3 | 3.19× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 1,500.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| rad2deg | 1,024 elements | 1,799.7 | 559.4 | 3.22× faster |
| diag | 3 elements | 1,413.5 | 439.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,500.0 | 1,700.0 | 3.24× faster |
| fliplr | 3 elements | 477.5 | 147.5 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| in-place bitwise or | 1,024 elements | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,300.0 | 400.0 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| Output reuse: stack | 8 × 3, float64 | 2,860.0 | 870.0 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 1,085.0 | 330.0 | 3.29× faster |
| flatnonzero | 1,024 elements | 4,078.5 | 1,240.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,500.0 | 5,300.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,300.0 | 3.31× faster |
| Array protocol: iter | 1,024 int64 elements | 35,189.9 | 10,629.1 | 3.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.5 | 1,900.0 | 3.32× faster |
| eye | 32 × 32 | 1,819.5 | 547.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,300.0 | 4,900.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Array protocol: iter | 3 int64 elements | 742.1 | 222.4 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,400.0 | 4,900.0 | 3.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,640.0 | 490.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,900.0 | 4,150.5 | 3.35× faster |
| Output reuse: clip | 8 × 3, float64 | 2,380.0 | 710.0 | 3.35× faster |
| Arguments: index range | 512 × 3, float64 | 28,665.4 | 8,550.1 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,750.0 | 4,100.0 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,500.5 | 4,900.0 | 3.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,550.0 | 4,300.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,150.0 | 3.39× faster |
| int64 | scalar 3 | 397.5 | 117.0 | 3.40× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,100.5 | 4,150.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,650.0 | 4,900.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| int64 | scalar 1,024 | 398.0 | 117.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 1,850.0 | 3.41× faster |
| array equiv | 3 elements | 2,171.5 | 636.5 | 3.41× faster |
| trace | 1 × 3 | 1,674.5 | 489.0 | 3.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 2,300.0 | 3.43× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,650.1 | 480.0 | 3.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,600.0 | 2,500.0 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| searchsorted | 1,024 elements | 15,109.2 | 4,373.5 | 3.45× faster |
| intp | scalar 1,024 | 403.0 | 116.5 | 3.46× faster |
| Output reuse: radians | 512 × 3, float64 | 2,320.0 | 670.0 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 750.0 | 3.47× faster |
| stack | 1,024 elements | 3,320.3 | 956.7 | 3.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| fliplr | 1,024 elements | 514.0 | 148.0 | 3.47× faster |
| interp | 3 elements | 1,046.0 | 301.0 | 3.48× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,900.5 | 4,000.0 | 3.48× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,650.0 | 4,200.0 | 3.49× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,640.0 | 470.0 | 3.49× faster |
| broadcast arrays | 1,024 elements | 1,623.5 | 464.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.5 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,600.0 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,855.0 | 520.0 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| Output reuse: std | 8 × 3, float64 | 11,625.1 | 3,250.1 | 3.58× faster |
| intp | scalar 3 | 420.0 | 117.0 | 3.59× faster |
| flatnonzero | 3 elements | 1,486.5 | 413.5 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,615.1 | 2,950.1 | 3.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,550.0 | 3.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| count nonzero | 1,024 elements | 961.0 | 264.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,200.0 | 3,900.0 | 3.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,400.0 | 3.64× faster |
| broadcast shapes | 3 elements | 1,433.5 | 393.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,700.5 | 4,300.5 | 3.65× faster |
| array equal | 3 elements | 1,771.5 | 485.0 | 3.65× faster |
| outer | 1,024 elements | 11,969.1 | 3,272.5 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,800.0 | 4,300.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,050.0 | 1,100.0 | 3.68× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,685.1 | 3,170.1 | 3.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,500.5 | 4,200.0 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,700.0 | 4,250.0 | 3.69× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,645.2 | 3,130.1 | 3.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: std correction | 8 × 3, float64 | 11,635.1 | 3,120.0 | 3.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,600.0 | 3,900.5 | 3.74× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,250.0 | 1,930.1 | 3.76× faster |
| broadcast arrays | 3 elements | 1,601.5 | 425.5 | 3.76× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.5 | 500.0 | 3.80× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,460.0 | 910.0 | 3.80× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,500.0 | 920.0 | 3.80× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,220.0 | 320.0 | 3.81× faster |
| ravel multi index | 3 elements | 1,045.5 | 273.5 | 3.82× faster |
| trace | 32 × 32 | 1,477.5 | 386.0 | 3.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 1,400.0 | 3.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,245.0 | 580.0 | 3.87× faster |
| matmul | 3 elements | 848.5 | 219.2 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,150.0 | 3,900.0 | 3.88× faster |
| frombuffer.offset | 1,024 elements | 730.5 | 188.0 | 3.89× faster |
| frombuffer.offset | 3 elements | 715.0 | 183.5 | 3.90× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,600.0 | 410.0 | 3.90× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,250.0 | 320.0 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,250.0 | 3,900.0 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.5 | 1,300.0 | 3.92× faster |
| Array method: any | 3 elements | 1,599.0 | 407.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,900.0 | 4,300.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,950.0 | 4,300.0 | 3.94× faster |
| positive | 1,024 elements | 907.3 | 229.8 | 3.95× faster |
| full | 1,024 elements | 1,134.0 | 286.5 | 3.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,050.5 | 3,800.0 | 3.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,500.0 | 3,400.0 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,100.0 | 4,300.0 | 3.98× faster |
| Output reuse: var | 8 × 3, float64 | 11,425.1 | 2,870.0 | 3.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,150.5 | 4,300.0 | 3.99× faster |
| full like | 1,024 elements | 1,419.0 | 355.5 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| stack | 3 elements | 2,431.8 | 604.2 | 4.02× faster |
| broadcast shapes | 1,024 elements | 1,495.5 | 371.5 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,910.1 | 2,210.0 | 4.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,650.0 | 1,400.0 | 4.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,350.0 | 3,800.0 | 4.04× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,010.0 | 250.0 | 4.04× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,450.0 | 1,100.0 | 4.05× faster |
| Arguments: var correction | 8 × 3, float64 | 11,210.1 | 2,770.1 | 4.05× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,140.1 | 2,750.0 | 4.05× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,500.0 | 4.07× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,320.0 | 1,060.1 | 4.08× faster |
| cumsum | 1,024 elements | 4,623.1 | 1,130.5 | 4.09× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,415.1 | 2,785.0 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,100.0 | 3,900.0 | 4.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Array method: sum | 3 elements | 679.5 | 164.0 | 4.14× faster |
| Arguments: searchsorted right | 512 elements | 1,245.1 | 300.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,700.0 | 3,300.0 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,330.1 | 320.0 | 4.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,670.1 | 2,085.0 | 4.16× faster |
| linspace: dtype=int64 | 512 samples | 8,575.1 | 2,060.0 | 4.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| rollaxis | 1 × 3 | 914.0 | 217.5 | 4.20× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,270.0 | 540.0 | 4.20× faster |
| interp.unordered | 1,024 elements | 58,082.6 | 13,786.2 | 4.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,400.0 | 4.21× faster |
| moveaxis | 16 × 64 | 3,760.0 | 892.0 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,310.0 | 310.0 | 4.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,885.4 | 7,510.1 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,250.5 | 1,000.0 | 4.25× faster |
| ix  | 1,024 elements | 3,174.6 | 745.3 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,200.5 | 3,800.0 | 4.26× faster |
| all | 1,024 elements | 2,756.3 | 643.4 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,330.0 | 310.0 | 4.29× faster |
| integer operator.matmul | 3 elements, int64 | 803.2 | 187.2 | 4.29× faster |
| rollaxis | 16 × 64 | 966.5 | 225.0 | 4.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| in-place bitwise and | 1,024 elements | 1,300.0 | 300.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,500.0 | 3,800.0 | 4.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,150.5 | 3,700.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| moveaxis | 1 × 3 | 3,859.5 | 880.0 | 4.39× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 11,225.1 | 2,550.0 | 4.40× faster |
| Output reuse: sum | 512 × 3, float64 | 8,875.1 | 2,010.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| identity | 2 × 2 | 2,135.5 | 483.5 | 4.42× faster |
| ix  | 3 elements | 3,149.9 | 712.7 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,400.0 | 1,900.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| take | 3 elements | 1,215.5 | 273.0 | 4.45× faster |
| fabs | 1,024 elements | 1,843.5 | 412.5 | 4.47× faster |
| where | 3 elements | 921.8 | 205.3 | 4.49× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,350.0 | 300.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,350.0 | 300.0 | 4.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,700.5 | 1,700.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 1,600.0 | 4.56× faster |
| Array method: any | 1,024 elements | 1,987.0 | 435.5 | 4.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.5 | 700.0 | 4.57× faster |
| hstack | 1,024 elements | 2,517.1 | 548.9 | 4.59× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,620.1 | 570.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 260.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,460.0 | 745.0 | 4.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,260.0 | 700.0 | 4.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 750.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,550.5 | 1,400.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,450.0 | 4.69× faster |
| full | 3 elements | 800.5 | 170.5 | 4.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| deg2rad | 1,024 elements | 1,798.6 | 378.8 | 4.75× faster |
| unique: return counts | 512 elements | 14,960.1 | 3,140.0 | 4.76× faster |
| ones | 1,024 elements | 1,311.6 | 275.1 | 4.77× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.5 | 1,100.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,350.5 | 700.0 | 4.79× faster |
| radians | 1,024 elements | 1,818.3 | 379.2 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,250.0 | 1,300.0 | 4.81× faster |
| Arguments: searchsorted right | 8 elements | 1,250.0 | 260.0 | 4.81× faster |
| Arguments: index range | 8 × 3, float64 | 2,935.0 | 610.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,600.0 | 5,900.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,050.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,400.0 | 700.0 | 4.86× faster |
| identity | 32 × 32 | 2,632.0 | 541.5 | 4.86× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,550.1 | 2,170.1 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,300.5 | 1,500.0 | 4.87× faster |
| expand dims | 1,024 elements | 2,159.5 | 441.5 | 4.89× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 650.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,660.1 | 740.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 1,200.0 | 4.96× faster |
| full like | 3 elements | 1,074.0 | 216.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.5 | 700.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.5 | 700.0 | 5.00× faster |
| indices | 32 × 32 | 4,137.5 | 823.0 | 5.03× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,915.1 | 1,770.0 | 5.04× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 11,360.2 | 2,240.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,050.0 | 600.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.5 | 1,200.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.5 | 600.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,050.5 | 600.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 550.0 | 5.09× faster |
| expand dims | 3 elements | 2,208.5 | 431.5 | 5.12× faster |
| unique: return index | 512 elements | 14,835.2 | 2,895.1 | 5.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.0 | 1,150.0 | 5.13× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,515.0 | 490.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,701.0 | 1,500.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.5 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.5 | 1,350.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,350.0 | 650.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,750.0 | 1,500.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 600.0 | 5.17× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,110.0 | 1,370.0 | 5.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| repeat | 3 elements | 1,305.5 | 251.0 | 5.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,200.0 | 5.21× faster |
| zeros like: dtype=int | 8 elements | 1,250.0 | 240.0 | 5.21× faster |
| zeros like: dtype=float | 8 elements | 1,200.0 | 230.0 | 5.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 650.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,100.1 | 400.0 | 5.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,150.5 | 600.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,600.0 | 5,400.0 | 5.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,150.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| inner | 3 elements | 875.5 | 164.5 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,750.0 | 700.0 | 5.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: unique equal nan | 512 elements | 15,085.2 | 2,810.1 | 5.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 1,360.0 | 250.0 | 5.44× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,290.0 | 420.0 | 5.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,400.1 | 440.0 | 5.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,575.0 | 470.0 | 5.48× faster |
| ones like | 1,024 elements | 1,704.5 | 310.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 4,600.0 | 5.52× faster |
| array | 1,024 elements | 29,018.3 | 5,247.8 | 5.53× faster |
| Array method: all | 3 elements | 1,248.8 | 223.8 | 5.58× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,585.1 | 820.0 | 5.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,370.1 | 600.0 | 5.62× faster |
| broadcast to | 3 elements | 3,332.5 | 592.5 | 5.62× faster |
| broadcast to | 1,024 elements | 3,296.0 | 584.5 | 5.64× faster |
| meshgrid | two 32-element vectors | 18,166.2 | 3,210.5 | 5.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 650.0 | 5.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,300.0 | 1,100.0 | 5.73× faster |
| operator.matmul | 3 elements | 888.5 | 154.5 | 5.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,450.5 | 600.0 | 5.75× faster |
| Output reuse: mean | 512 × 3, float64 | 12,425.1 | 2,160.0 | 5.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,000.1 | 1,390.0 | 5.76× faster |
| zeros like: dtype=float | 512 elements | 1,560.0 | 270.0 | 5.78× faster |
| dot | 3 elements | 643.6 | 110.5 | 5.82× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,875.1 | 1,340.0 | 5.88× faster |
| linspace: dtype=float64 | 512 samples | 6,950.1 | 1,180.1 | 5.89× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| zeros like: dtype=int | 512 elements | 1,540.1 | 260.0 | 5.92× faster |
| outer | 3 elements | 2,236.5 | 377.0 | 5.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 200.0 | 6.00× faster |
| argwhere | 1,024 elements | 6,481.8 | 1,076.7 | 6.02× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,220.7 | 11,315.1 | 6.03× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,000.1 | 1,325.0 | 6.04× faster |
| ravel multi index | 1,024 elements | 5,163.6 | 855.0 | 6.04× faster |
| 3D vector dot product | pre-existing rows | 633.2 | 104.6 | 6.05× faster |
| 2D vector dot product | pre-existing rows | 634.4 | 104.1 | 6.09× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,845.1 | 2,260.0 | 6.13× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,205.0 | 1,170.0 | 6.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,425.1 | 550.1 | 6.23× faster |
| Output reuse: ptp | 512 × 3, float64 | 34,830.4 | 5,590.1 | 6.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,145.7 | 10,445.1 | 6.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,700.0 | 3,950.0 | 6.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,000.0 | 6.30× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,675.7 | 11,050.1 | 6.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Array method: mean | 1,024 elements | 3,777.5 | 596.0 | 6.34× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 16,355.2 | 2,575.0 | 6.35× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,320.0 | 820.0 | 6.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,000.0 | 6.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,970.7 | 10,575.1 | 6.52× faster |
| ones | 3 elements | 928.3 | 141.1 | 6.58× faster |
| 2D vector squared length | pre-existing rows | 687.7 | 104.4 | 6.59× faster |
| random.uniform | 3 elements | 2,199.5 | 330.5 | 6.66× faster |
| Array protocol: contains | 1,024 int64 elements | 2,310.3 | 345.6 | 6.68× faster |
| 3D vector squared length | pre-existing rows | 701.4 | 104.4 | 6.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,310.1 | 790.0 | 6.72× faster |
| sum | 1,024 elements | 2,114.1 | 312.6 | 6.76× faster |
| argmax | 3 elements | 1,398.0 | 206.5 | 6.77× faster |
| ptp | 3 elements | 2,455.0 | 362.5 | 6.77× faster |
| linspace: dtype=bool | 512 samples | 7,730.1 | 1,140.0 | 6.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,145.1 | 1,050.0 | 6.80× faster |
| meshgrid | two 3-element vectors | 16,760.2 | 2,462.0 | 6.81× faster |
| squared length | 3 elements | 724.5 | 106.2 | 6.82× faster |
| isneginf | 3 elements | 1,575.0 | 230.0 | 6.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,250.1 | 765.0 | 6.86× faster |
| Output reuse: prod | 512 × 3, float64 | 8,490.1 | 1,235.0 | 6.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,180.2 | 2,745.0 | 6.99× faster |
| ones like | 3 elements | 1,321.0 | 189.0 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,345.1 | 750.0 | 7.13× faster |
| hstack | 3 elements | 1,715.6 | 240.1 | 7.15× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,870.0 | 400.0 | 7.18× faster |
| Arguments: interp period | 8 elements | 10,685.1 | 1,480.1 | 7.22× faster |
| argmin | 3 elements | 1,545.5 | 214.0 | 7.22× faster |
| argsort | 3 elements, non-monotonic | 1,696.0 | 234.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.5 | 400.0 | 7.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,710.2 | 1,470.0 | 7.29× faster |
| around | 3 elements | 1,554.0 | 212.5 | 7.31× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,560.0 | 895.0 | 7.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: sum | 8 × 3, float64 | 2,295.1 | 310.0 | 7.40× faster |
| Output reuse: prod | 8 × 3, float64 | 2,170.0 | 290.0 | 7.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| searchsorted | 3 elements | 1,290.5 | 172.0 | 7.50× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,410.0 | 320.0 | 7.53× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,960.3 | 3,710.1 | 7.54× faster |
| Output reuse: amax | 512 × 3, float64 | 18,165.2 | 2,410.1 | 7.54× faster |
| zeros like | 3 elements | 1,103.0 | 145.9 | 7.56× faster |
| zeros like | 1,024 elements | 1,501.1 | 197.8 | 7.59× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,665.2 | 2,590.0 | 7.59× faster |
| Array method: mean | 3 elements | 3,045.0 | 400.5 | 7.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,425.7 | 7,570.1 | 7.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Array protocol: repr | 1,024 int64 elements | 43,227.6 | 5,532.0 | 7.81× faster |
| Output reuse: amax | 8 × 3, float64 | 2,385.0 | 305.0 | 7.82× faster |
| Output reuse: amin | 8 × 3, float64 | 2,430.0 | 310.0 | 7.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| linspace: dtype=int64 | 8 samples | 6,980.1 | 870.0 | 8.02× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,790.1 | 970.0 | 8.03× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,100.7 | 7,565.1 | 8.08× faster |
| linspace: endpoint=False | 512 samples | 5,660.1 | 700.0 | 8.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,100.7 | 7,550.1 | 8.09× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,820.6 | 6,895.1 | 8.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,800.0 | 1,950.0 | 8.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,180.1 | 1,130.0 | 8.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,450.6 | 7,560.1 | 8.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,115.1 | 740.0 | 8.26× faster |
| interp.periodic | 3 elements | 11,944.6 | 1,445.0 | 8.27× faster |
| round | 3 elements | 1,337.9 | 161.5 | 8.28× faster |
| diagflat | 32 elements | 5,129.1 | 614.0 | 8.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,575.7 | 7,245.1 | 8.36× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,145.7 | 7,290.1 | 8.39× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,825.7 | 7,345.1 | 8.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: any | 8 × 3, float64 | 2,380.0 | 280.0 | 8.50× faster |
| linspace: retstep=True | 512 samples | 6,320.1 | 740.0 | 8.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,400.0 | 1,800.0 | 8.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,401.0 | 1,800.0 | 8.56× faster |
| prod | 3 elements | 1,769.5 | 206.5 | 8.57× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,660.1 | 425.0 | 8.61× faster |
| linspace | 1,024 elements | 7,099.7 | 824.0 | 8.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,340.0 | 270.0 | 8.67× faster |
| Output reuse: all | 512 × 3, float64 | 8,495.1 | 980.0 | 8.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 58,765.7 | 6,760.0 | 8.69× faster |
| isposinf | 3 elements | 1,931.0 | 222.0 | 8.70× faster |
| Arguments: unique options | 512 elements | 33,365.3 | 3,835.1 | 8.70× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,010.1 | 690.0 | 8.71× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,115.6 | 6,655.0 | 8.73× faster |
| Output reuse: amin | 512 × 3, float64 | 17,790.1 | 2,030.1 | 8.76× faster |
| cumsum | 3 elements | 1,989.5 | 227.0 | 8.76× faster |
| Output reuse: all | 8 × 3, float64 | 2,480.0 | 280.0 | 8.86× faster |
| indices | 2 × 2 | 3,064.5 | 344.0 | 8.91× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 63,975.7 | 7,140.1 | 8.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,220.0 | 690.0 | 9.01× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,620.7 | 6,900.1 | 9.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 60,010.7 | 6,610.1 | 9.08× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,265.1 | 690.0 | 9.08× faster |
| diagflat | 3 elements | 4,801.1 | 528.0 | 9.09× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,690.7 | 6,775.1 | 9.25× faster |
| isclose | 1,024 elements | 23,047.3 | 2,487.5 | 9.27× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,600.4 | 3,730.1 | 9.28× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,040.7 | 6,650.1 | 9.48× faster |
| unique: return index | 8 elements | 6,030.0 | 630.0 | 9.57× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,285.7 | 6,560.1 | 9.65× faster |
| tile | 1,024 elements | 5,070.6 | 525.0 | 9.66× faster |
| linspace: dtype=float64 | 8 samples | 6,045.0 | 620.0 | 9.75× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,450.0 | 250.0 | 9.80× faster |
| cumprod | 3 elements | 1,798.2 | 176.7 | 10.18× faster |
| mean | 1,024 elements | 4,075.0 | 397.5 | 10.25× faster |
| clip | 3 elements | 2,568.2 | 248.7 | 10.33× faster |
| linspace: dtype=bool | 8 samples | 6,635.0 | 635.0 | 10.45× faster |
| any | 3 elements | 2,640.5 | 251.0 | 10.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 1,500.0 | 10.53× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,900.5 | 2,700.0 | 10.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,440.1 | 320.0 | 10.75× faster |
| amin | 3 elements | 1,790.6 | 166.4 | 10.76× faster |
| determinant | 3 × 3 | 3,119.6 | 287.9 | 10.84× faster |
| linalg.det | 3 × 3 | 3,136.7 | 288.9 | 10.86× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,510.1 | 320.0 | 10.97× faster |
| sum | 3 elements | 1,759.2 | 159.8 | 11.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,500.0 | 1,400.0 | 11.07× faster |
| linspace: retstep=True | 8 samples | 5,570.0 | 490.0 | 11.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,100.0 | 1,400.0 | 11.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,100.0 | 180.0 | 11.67× faster |
| linspace: endpoint=False | 8 samples | 5,155.1 | 440.0 | 11.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,650.5 | 2,600.0 | 11.79× faster |
| amax | 3 elements | 1,963.5 | 166.4 | 11.80× faster |
| allclose | 1,024 elements | 25,844.8 | 2,175.5 | 11.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,790.0 | 310.0 | 12.23× faster |
| any | 1,024 elements | 3,225.0 | 251.0 | 12.85× faster |
| nansum | 1,024 elements, finite/NaN | 8,690.1 | 663.5 | 13.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 450.0 | 13.56× faster |
| unravel index | 1,024 elements | 15,257.7 | 1,090.5 | 13.99× faster |
| mean | 3 elements | 3,495.0 | 239.5 | 14.59× faster |
| all | 3 elements | 2,460.4 | 162.3 | 15.16× faster |
| Output reuse: any | 512 × 3, float64 | 7,990.1 | 520.0 | 15.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,395.3 | 1,440.0 | 15.55× faster |
| nansum | 3 elements, finite/NaN | 5,176.1 | 331.0 | 15.64× faster |
| Output reuse: mean | 8 × 3, float64 | 5,005.0 | 320.0 | 15.64× faster |
| linspace | 3 elements | 5,589.4 | 343.0 | 16.30× faster |
| argwhere | 3 elements | 3,047.8 | 186.3 | 16.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 400.0 | 17.25× faster |
| roll | 1,024 elements | 10,434.1 | 604.0 | 17.28× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 337,108.7 | 19,495.2 | 17.29× faster |
| tile | 3 elements | 4,340.6 | 248.5 | 17.47× faster |
| Array protocol: contains | 3 int64 elements | 1,782.1 | 98.5 | 18.09× faster |
| nanmax | 3 elements, finite/NaN | 3,524.0 | 189.5 | 18.60× faster |
| unique: axis=0, return counts | 512 × 2 | 236,727.5 | 12,515.1 | 18.92× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,875.1 | 310.1 | 18.95× faster |
| nanmin | 3 elements, finite/NaN | 3,531.0 | 183.0 | 19.30× faster |
| roll | 3 elements | 9,573.1 | 466.5 | 20.52× faster |
| unique: axis=0, return index | 512 × 2 | 252,837.8 | 12,310.2 | 20.54× faster |
| Arguments: unique equal nan | 8 elements | 10,305.1 | 500.0 | 20.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,743.0 | 12,800.1 | 21.46× faster |
| random.randint | 3 elements | 7,098.6 | 323.5 | 21.94× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,020.2 | 880.0 | 22.75× faster |
| unique: return counts | 8 elements | 11,600.1 | 490.0 | 23.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,700.5 | 600.0 | 24.50× faster |
| Arguments: unique options | 8 elements | 21,005.3 | 810.0 | 25.93× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,545.2 | 830.0 | 25.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,300.0 | 600.0 | 27.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,450.0 | 550.0 | 28.09× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,501.0 | 500.0 | 33.00× faster |
| isclose | 3 elements | 18,592.2 | 558.0 | 33.32× faster |
| unique | 3 elements | 10,900.0 | 321.7 | 33.88× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,340.6 | 950.0 | 57.20× faster |
| allclose | 3 elements | 21,880.7 | 353.5 | 61.90× faster |
| unique: axis=0, return index | 8 × 2 | 45,340.5 | 710.0 | 63.86× faster |
| unique: axis=0, return counts | 8 × 2 | 52,005.6 | 720.0 | 72.23× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 64,285.7 | 860.0 | 74.75× faster |
| Array protocol: repr | 3 int64 elements | 30,512.3 | 159.6 | 191.18× faster |
| coplanar | 4 points | 30,727.8 | 77.0 | 399.06× faster |
| coplanar | 1,024 points | 1,415,906.5 | 1,599.5 | 885.22× faster |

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
