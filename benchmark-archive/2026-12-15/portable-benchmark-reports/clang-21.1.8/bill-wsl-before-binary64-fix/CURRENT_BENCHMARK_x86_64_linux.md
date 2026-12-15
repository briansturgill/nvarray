# nvarray full benchmark (x86_64, linux)

Measured on `bill-wsl on Ubuntu x86-64` with Clang 21.1.8 from the `integration/shared-transcendentals` worktree. Both hosts used the same source archive (SHA-256 prefix `e2a02eb59138`) and NumPy 2.5.5.

**2026-12-14 19:52 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1783/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **4.16× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| vector norm: ord=-1, axis=0 **NumPy wins** | 512 elements | 4,740.0 | 1,973,545.6 | 416.36× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 512 elements | 12,275.1 | 2,015,996.1 | 164.23× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 512 elements | 12,400.1 | 2,024,701.2 | 163.28× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 512 elements | 2,470.1 | 97,781.0 | 39.59× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 512 elements | 2,755.0 | 92,741.0 | 33.66× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 512 elements | 3,100.1 | 103,391.1 | 33.35× slower |
| 2D vector cross product **NumPy wins** | pre-existing rows | 512.1 | 16,237.2 | 31.71× slower |
| vector norm: ord=inf, axis=0 **NumPy wins** | 512 elements | 3,230.0 | 97,746.0 | 30.26× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 30,500.4 | 837,173.8 | 27.45× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 30,605.4 | 833,363.7 | 27.23× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 31,680.3 | 845,093.8 | 26.68× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 700.0 | 12,645.1 | 18.06× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 810.0 | 14,610.2 | 18.04× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 770.1 | 13,175.1 | 17.11× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 750.0 | 12,540.2 | 16.72× slower |
| vector norm: ord=0, axis=0 **NumPy wins** | 512 elements | 4,025.1 | 64,445.7 | 16.01× slower |
| vector norm: ord=-1, axis=0 **NumPy wins** | 8 elements | 4,055.0 | 38,265.4 | 9.44× slower |
| isnan **NumPy wins** | 1,024 elements | 616.5 | 5,577.1 | 9.05× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 8 elements | 4,550.0 | 38,435.4 | 8.45× slower |
| isinf **NumPy wins** | 1,024 elements | 683.0 | 5,764.6 | 8.44× slower |
| signbit **NumPy wins** | 1,024 elements | 630.5 | 5,307.6 | 8.42× slower |
| isfinite **NumPy wins** | 1,024 elements | 729.0 | 5,835.1 | 8.00× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 8 elements | 4,910.0 | 37,330.4 | 7.60× slower |
| minimum **NumPy wins** | 1,024 elements | 782.4 | 5,424.9 | 6.93× slower |
| maximum **NumPy wins** | 1,024 elements | 790.6 | 5,449.0 | 6.89× slower |
| Output reuse: isneginf **NumPy wins** | 512 × 3, float64 | 2,310.1 | 13,475.2 | 5.83× slower |
| true divide **NumPy wins** | 1,024 elements | 995.9 | 5,244.9 | 5.27× slower |
| divide **NumPy wins** | 1,024 elements | 995.2 | 5,215.6 | 5.24× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,310.1 | 22,215.2 | 5.15× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,180.0 | 21,205.2 | 5.07× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,395.1 | 21,630.2 | 4.92× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,340.0 | 21,280.2 | 4.90× slower |
| Output reuse: isposinf **NumPy wins** | 512 × 3, float64 | 2,915.0 | 13,120.1 | 4.50× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 8 × 3, float64 | 1,100.0 | 4,130.1 | 3.75× slower |
| Output reuse: vecdot **NumPy wins** | 8 × 3, float64 | 940.0 | 3,465.1 | 3.69× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 3,600.0 | 13,000.0 | 3.61× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 25,255.3 | 86,660.9 | 3.43× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 3,900.0 | 13,100.0 | 3.36× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 900.0 | 3,010.0 | 3.34× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 26,435.3 | 87,335.9 | 3.30× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 915.0 | 2,960.1 | 3.24× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 26,615.2 | 86,050.9 | 3.23× slower |
| matrix norm: ord=None, axis=(2,0) **NumPy wins** | 2 × 8 × 8, float64 | 3,860.1 | 12,315.1 | 3.19× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,370.0 | 7,210.1 | 3.04× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 4,400.0 | 13,100.0 | 2.98× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 4,400.0 | 12,900.0 | 2.93× slower |
| rint **NumPy wins** | 1,024 elements | 754.5 | 2,137.5 | 2.83× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 860.0 | 2,425.0 | 2.82× slower |
| isneginf **NumPy wins** | 1,024 elements | 2,032.5 | 5,670.6 | 2.79× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 870.0 | 2,390.0 | 2.75× slower |
| floor **NumPy wins** | 1,024 elements | 684.3 | 1,747.6 | 2.55× slower |
| trunc **NumPy wins** | 1,024 elements | 763.5 | 1,946.5 | 2.55× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,470.1 | 3,635.0 | 2.47× slower |
| 3D vector cross product **NumPy wins** | pre-existing rows | 21,181.2 | 50,691.0 | 2.39× slower |
| cross **NumPy wins** | 3 elements | 21,629.2 | 50,142.6 | 2.32× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,460.0 | 3,380.0 | 2.32× slower |
| ceil **NumPy wins** | 1,024 elements | 711.3 | 1,613.5 | 2.27× slower |
| normalize **NumPy wins** | 1,024 elements | 3,334.5 | 7,489.4 | 2.25× slower |
| isposinf **NumPy wins** | 1,024 elements | 2,480.5 | 5,563.1 | 2.24× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,460.0 | 3,240.0 | 2.22× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 3,200.0 | 7,100.0 | 2.22× slower |
| matrix norm: ord=fro, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 3,640.0 | 8,075.0 | 2.22× slower |
| pow **NumPy wins** | 1,024 elements | 14,503.2 | 31,766.4 | 2.19× slower |
| power **NumPy wins** | 1,024 elements | 14,507.2 | 31,574.3 | 2.18× slower |
| fmin.different **NumPy wins** | 1,024 elements | 778.0 | 1,693.0 | 2.18× slower |
| matrix norm: ord=None, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 3,665.0 | 7,910.0 | 2.16× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 3,300.0 | 7,100.0 | 2.15× slower |
| fmin **NumPy wins** | 1,024 elements | 825.5 | 1,766.5 | 2.14× slower |
| 3D vector length (norm) **NumPy wins** | pre-existing rows | 1,514.6 | 3,206.5 | 2.12× slower |
| fmax **NumPy wins** | 1,024 elements | 810.5 | 1,695.0 | 2.09× slower |
| 2D vector length (norm) **NumPy wins** | pre-existing rows | 1,488.6 | 3,057.1 | 2.05× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,716.5 | 3,520.0 | 2.05× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,920.0 | 9,660.1 | 1.96× slower |
| linalg.norm **NumPy wins** | 3 elements | 1,555.7 | 2,933.9 | 1.89× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,400.0 | 2,635.0 | 1.88× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,940.0 | 3,630.0 | 1.87× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 21,515.3 | 38,590.4 | 1.79× slower |
| divide **NumPy wins** | 3 elements | 394.3 | 702.2 | 1.78× slower |
| true divide **NumPy wins** | 3 elements | 401.6 | 707.8 | 1.76× slower |
| pow **NumPy wins** | 3 elements | 440.4 | 740.1 | 1.68× slower |
| power **NumPy wins** | 3 elements | 447.9 | 743.8 | 1.66× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,390.0 | 2,300.0 | 1.65× slower |
| 2D vector component-wise division **NumPy wins** | pre-existing rows | 413.5 | 681.7 | 1.65× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,529.8 | 4,167.7 | 1.65× slower |
| 3D vector component-wise division **NumPy wins** | pre-existing rows | 416.2 | 680.9 | 1.64× slower |
| 2D vector component-wise multiplication **NumPy wins** | pre-existing rows | 437.3 | 712.9 | 1.63× slower |
| add **NumPy wins** | 3 elements | 407.7 | 652.8 | 1.60× slower |
| 2D vector addition **NumPy wins** | pre-existing rows | 430.3 | 684.6 | 1.59× slower |
| subtract **NumPy wins** | 3 elements | 409.1 | 647.9 | 1.58× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,135.1 | 14,425.2 | 1.58× slower |
| around.decimals **NumPy wins** | 1,024 elements | 4,681.5 | 7,276.6 | 1.55× slower |
| 3D vector component-wise multiplication **NumPy wins** | pre-existing rows | 461.3 | 711.9 | 1.54× slower |
| multiply **NumPy wins** | 3 elements | 420.7 | 647.7 | 1.54× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,500.0 | 26,900.0 | 1.54× slower |
| round.decimals **NumPy wins** | 1,024 elements | 4,744.5 | 7,233.6 | 1.52× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,470.2 | 20,495.3 | 1.52× slower |
| remainder **NumPy wins** | 3 elements | 428.3 | 647.3 | 1.51× slower |
| 3D vector normalization **NumPy wins** | pre-existing rows | 2,420.7 | 3,645.6 | 1.51× slower |
| cross **NumPy wins** | 1,024 × 3 | 29,787.3 | 44,650.5 | 1.50× slower |
| mod **NumPy wins** | 3 elements | 430.6 | 645.0 | 1.50× slower |
| 3D vector subtraction **NumPy wins** | pre-existing rows | 439.1 | 657.5 | 1.50× slower |
| 2D vector subtraction **NumPy wins** | pre-existing rows | 439.1 | 656.8 | 1.50× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,900.0 | 26,650.5 | 1.49× slower |
| vecdot **NumPy wins** | 1,024 elements | 865.5 | 1,286.5 | 1.49× slower |
| 3D vector addition **NumPy wins** | pre-existing rows | 432.8 | 636.6 | 1.47× slower |
| 2D vector normalization **NumPy wins** | pre-existing rows | 2,461.7 | 3,619.9 | 1.47× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,650.2 | 14,180.1 | 1.47× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,670.1 | 12,565.1 | 1.45× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,624.1 | 9,583.6 | 1.45× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,150.0 | 1.44× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,680.1 | 18,050.2 | 1.42× slower |
| normalize **NumPy wins** | 3 elements | 2,389.1 | 3,395.8 | 1.42× slower |
| arctan **NumPy wins** | 1,024 elements | 6,366.6 | 8,858.6 | 1.39× slower |
| Output reuse: logical xor **NumPy wins** | 8 × 3, float64 | 1,750.0 | 2,420.0 | 1.38× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,675.2 | 16,140.2 | 1.38× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 21,335.2 | 29,445.3 | 1.38× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,190.0 | 5,765.1 | 1.38× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,185.0 | 5,690.1 | 1.36× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,332.8 | 4,530.7 | 1.36× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,000.0 | 23,100.5 | 1.36× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,300.0 | 22,100.0 | 1.36× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,100.0 | 5,545.1 | 1.35× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,500.0 | 23,601.0 | 1.35× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,400.0 | 22,100.0 | 1.35× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,340.0 | 5,820.1 | 1.34× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 512 × 3, float64 | 4,790.0 | 6,380.1 | 1.33× slower |
| maximum **NumPy wins** | 3 elements | 420.4 | 555.9 | 1.32× slower |
| Output reuse: logical and **NumPy wins** | 8 × 3, float64 | 1,740.0 | 2,270.0 | 1.30× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,775.0 | 2,315.0 | 1.30× slower |
| Output reuse: logical and **NumPy wins** | 512 × 3, float64 | 3,730.0 | 4,850.0 | 1.30× slower |
| Output reuse: logical or **NumPy wins** | 8 × 3, float64 | 1,760.0 | 2,275.1 | 1.29× slower |
| vecdot **NumPy wins** | 3 elements | 737.5 | 953.0 | 1.29× slower |
| Output reuse: logical or **NumPy wins** | 512 × 3, float64 | 3,230.0 | 4,165.1 | 1.29× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,300.0 | 20,801.0 | 1.28× slower |
| arccos **NumPy wins** | 1,024 elements | 6,486.7 | 8,266.9 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,500.0 | 18,400.0 | 1.27× slower |
| minimum **NumPy wins** | 3 elements | 421.6 | 534.4 | 1.27× slower |
| Output reuse: vecdot **NumPy wins** | 512 × 3, float64 | 4,450.1 | 5,630.0 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,000.0 | 17,500.0 | 1.25× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,300.0 | 16,600.0 | 1.25× slower |
| multiply **NumPy wins** | 1,024 elements | 755.1 | 933.9 | 1.24× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 895.8 | 1,106.3 | 1.23× slower |
| Array method: min **NumPy wins** | 1,024 elements | 894.1 | 1,102.6 | 1.23× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,150.0 | 2,650.0 | 1.23× slower |
| add **NumPy wins** | 1,024 elements | 754.2 | 922.2 | 1.22× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,166.1 | 1,420.4 | 1.22× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 8 elements | 1,990.0 | 2,420.1 | 1.22× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 721.6 | 874.9 | 1.21× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 726.8 | 880.6 | 1.21× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 729.7 | 882.4 | 1.21× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,595.1 | 9,180.1 | 1.21× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,100.0 | 17,000.0 | 1.21× slower |
| log **NumPy wins** | 1,024 elements | 5,275.6 | 6,286.6 | 1.19× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,675.0 | 1,990.1 | 1.19× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 17,400.0 | 1.18× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,600.0 | 21,800.5 | 1.17× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 8 elements | 2,040.1 | 2,390.1 | 1.17× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,200.0 | 17,800.0 | 1.17× slower |
| Array method: max **NumPy wins** | 1,024 elements | 862.9 | 1,006.4 | 1.17× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,196.6 | 7,215.1 | 1.16× slower |
| log1p **NumPy wins** | 1,024 elements | 6,747.6 | 7,809.6 | 1.16× slower |
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, float64, reversed | 12,300.0 | 14,201.0 | 1.15× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,310.1 | 3,795.0 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,300.5 | 19,800.0 | 1.14× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,050.0 | 1,200.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,500.0 | 19,850.5 | 1.13× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 1,500.0 | 1,700.0 | 1.13× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 782.6 | 884.1 | 1.13× slower |
| right shift **NumPy wins** | 1,024 elements | 904.2 | 1,020.5 | 1.13× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 778.1 | 877.4 | 1.13× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 7,890.1 | 8,865.1 | 1.12× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 787.1 | 882.3 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,600.0 | 19,700.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,200.5 | 17,000.0 | 1.12× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,760.2 | 18,725.2 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,200.5 | 16,900.0 | 1.11× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,200.5 | 21,300.0 | 1.11× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 799.7 | 886.9 | 1.11× slower |
| log2 **NumPy wins** | 1,024 elements | 5,750.1 | 6,367.6 | 1.11× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,200.0 | 15,700.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,600.0 | 17,201.0 | 1.10× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,000.0 | 1,100.0 | 1.10× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 791.2 | 869.8 | 1.10× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 8 elements | 2,435.1 | 2,675.1 | 1.10× slower |
| arctan2 **NumPy wins** | 1,024 elements | 15,421.2 | 16,903.2 | 1.10× slower |
| subtract **NumPy wins** | 1,024 elements | 836.8 | 912.8 | 1.09× slower |
| sign **NumPy wins** | 1,024 elements | 1,256.9 | 1,367.1 | 1.09× slower |
| around **NumPy wins** | 1,024 elements | 1,917.0 | 2,077.5 | 1.08× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,950.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,950.5 | 17,200.0 | 1.08× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,460.1 | 11,260.2 | 1.08× slower |
| argmax **NumPy wins** | 1,024 elements | 1,667.0 | 1,789.0 | 1.07× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,800.0 | 16,900.0 | 1.07× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, reversed | 1,600.0 | 1,700.0 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,000.0 | 16,850.0 | 1.05× slower |
| sqrt out **NumPy wins** | 512 elements | 820.0 | 860.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 114.5 | 119.5 | 1.04× slower |
| argmin **NumPy wins** | 1,024 elements | 1,732.0 | 1,807.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 114.5 | 118.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 115.0 | 119.0 | 1.03× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,900.0 | 15,400.0 | 1.03× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,540.1 | 1,590.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 81.9 | 83.8 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 13,800.0 | 1.02× slower |
| expm1 **NumPy wins** | 1,024 elements | 5,365.1 | 5,453.1 | 1.02× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,619.3 | 1,629.3 | 1.01× slower |
| 2D vector component-wise division **NumPy wins** | existing row, tuple as left operand | 740.9 | 744.2 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 117.5 | 118.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 78.9 | 79.2 | 1.00× slower |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 1,500.0 | same speed |
| 2D vector component-wise division | existing row, tuple as right operand | 758.6 | 749.0 | 1.01× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,410.1 | 1,390.0 | 1.01× faster |
| bincount | 1,024 elements | 1,300.0 | 1,281.0 | 1.01× faster |
| round | 1,024 elements | 1,973.2 | 1,943.6 | 1.02× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 780.3 | 768.3 | 1.02× faster |
| 2D vector addition | existing row, tuple as left operand | 724.3 | 711.5 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,100.5 | 13,800.0 | 1.02× faster |
| Output reuse: isinf | 8 × 3, float64 | 440.0 | 430.0 | 1.02× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 420.0 | 1.02× faster |
| left shift | 1,024 elements | 748.8 | 726.8 | 1.03× faster |
| Output reuse: power | 8 × 3, float64 | 1,000.0 | 970.0 | 1.03× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 777.0 | 750.2 | 1.04× faster |
| Output reuse: arcsin | 8 × 3, float64 | 570.0 | 550.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 25,364.3 | 24,451.3 | 1.04× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 530.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 137,432.0 | 132,432.9 | 1.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 751.0 | 720.5 | 1.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 757.7 | 725.9 | 1.04× faster |
| rad2deg | 3 elements | 368.3 | 352.2 | 1.05× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.0 | 430.0 | 1.05× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.0 | 430.0 | 1.05× faster |
| integer equal | 1,024 elements, int64 | 677.4 | 645.5 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 115,792.8 | 109,796.2 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| 3D vector addition | existing row, tuple as left operand | 777.2 | 735.8 | 1.06× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,750.0 | 2,600.1 | 1.06× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 490.0 | 1.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 779.6 | 732.0 | 1.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 1,500.0 | 1.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 450.0 | 420.0 | 1.07× faster |
| divmod | 1,024 elements | 9,449.2 | 8,815.8 | 1.07× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 530.0 | 1.08× faster |
| integer not equal | 1,024 elements, int64 | 706.4 | 655.1 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,530.1 | 7,910.1 | 1.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 755.8 | 699.7 | 1.08× faster |
| determinant | 32 × 32 | 10,585.1 | 9,764.5 | 1.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 796.7 | 733.7 | 1.09× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,410.1 | 3,140.0 | 1.09× faster |
| 2D vector addition | existing row, tuple as right operand | 765.7 | 703.4 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 713.9 | 654.2 | 1.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 772.9 | 705.2 | 1.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 789.4 | 720.1 | 1.10× faster |
| random.uniform | 1,024 elements | 8,090.6 | 7,368.6 | 1.10× faster |
| degrees | 3 elements | 380.6 | 346.6 | 1.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 942.2 | 854.9 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 281.8 | 254.9 | 1.11× faster |
| exp | 1,024 elements | 5,520.6 | 4,990.1 | 1.11× faster |
| log2 | 3 elements | 400.0 | 361.0 | 1.11× faster |
| Array method: tolist | 3 elements | 221.9 | 200.2 | 1.11× faster |
| less | 1,024 elements | 634.3 | 571.0 | 1.11× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,720.2 | 17,707.2 | 1.11× faster |
| Output reuse: exp | 512 × 3, float64 | 7,455.1 | 6,680.1 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 789.0 | 705.8 | 1.12× faster |
| Array method: tobytes | 3 elements | 155.7 | 139.0 | 1.12× faster |
| logical not | 1,024 elements | 1,122.4 | 998.2 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| log1p | 3 elements | 414.0 | 368.0 | 1.12× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 470.0 | 1.13× faster |
| 3D vector addition | existing row, tuple as right operand | 801.0 | 708.9 | 1.13× faster |
| operator.left shift | 1,024 elements | 824.3 | 729.1 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 110,790.7 | 97,974.6 | 1.13× faster |
| Output reuse: log2 | 8 × 3, float64 | 545.0 | 480.0 | 1.14× faster |
| not equal | 1,024 elements | 617.1 | 542.0 | 1.14× faster |
| exp | 3 elements | 412.0 | 361.0 | 1.14× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,800.1 | 5,060.0 | 1.15× faster |
| mod | 1,024 elements | 7,713.8 | 6,716.5 | 1.15× faster |
| Array method: transpose | 1,024 elements | 339.0 | 294.5 | 1.15× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 988.9 | 858.7 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 88,402.5 | 76,696.3 | 1.15× faster |
| greater | 1,024 elements | 624.8 | 541.7 | 1.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 1,300.0 | 1.15× faster |
| greater equal | 1,024 elements | 631.2 | 544.6 | 1.16× faster |
| integer operator.not equal | 1,024 elements, int64 | 757.9 | 653.3 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 448.0 | 386.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 317.0 | 273.0 | 1.16× faster |
| linalg.det | 32 × 32 | 11,110.1 | 9,562.6 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| log | 3 elements | 451.5 | 386.0 | 1.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,804.2 | 16,878.2 | 1.17× faster |
| Output reuse: exp | 8 × 3, float64 | 540.0 | 460.0 | 1.17× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,725.0 | 2,320.0 | 1.17× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,002.4 | 850.5 | 1.18× faster |
| equal | 1,024 elements | 646.5 | 548.1 | 1.18× faster |
| integer multiply | 1,024 elements, int64 | 820.7 | 694.8 | 1.18× faster |
| Array method: transpose | 3 elements | 324.5 | 274.5 | 1.18× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,700.0 | 1.19× faster |
| 2D vector addition | indexed row, tuple as left operand | 962.5 | 810.3 | 1.19× faster |
| Output reuse: less equal | 512 × 3, float64 | 920.0 | 770.0 | 1.19× faster |
| remainder | 1,024 elements | 8,033.5 | 6,720.7 | 1.20× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,015.6 | 848.0 | 1.20× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 961.9 | 802.7 | 1.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 3,000.0 | 1.20× faster |
| integer minimum | 1,024 elements, int64 | 826.9 | 688.3 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 205.0 | 170.0 | 1.21× faster |
| Output reuse: less | 512 × 3, float64 | 930.0 | 770.0 | 1.21× faster |
| arcsin | 3 elements | 419.5 | 346.5 | 1.21× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 905.1 | 1.22× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 977.9 | 802.1 | 1.22× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 22,700.0 | 18,600.5 | 1.22× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 976.8 | 800.0 | 1.22× faster |
| Output reuse: square | 8 × 3, float64 | 440.0 | 360.0 | 1.22× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,320.0 | 1,080.0 | 1.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,915.0 | 3,200.1 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,650.0 | 3,800.5 | 1.22× faster |
| Output reuse: log10 | 8 × 3, float64 | 625.0 | 510.1 | 1.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 987.1 | 802.8 | 1.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 1,300.0 | 1.23× faster |
| interp | 1,024 elements | 6,491.6 | 5,267.6 | 1.23× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 22,200.0 | 18,000.0 | 1.23× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 770.0 | 1.23× faster |
| log10 | 3 elements | 444.5 | 360.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| arcsinh | 3 elements | 465.0 | 375.0 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 450.0 | 1.24× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,003.0 | 804.8 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 235.0 | 188.0 | 1.25× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 30,700.5 | 24,500.0 | 1.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 940.0 | 750.0 | 1.25× faster |
| floor divide | 1,024 elements | 8,578.2 | 6,836.9 | 1.25× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,024.7 | 816.6 | 1.25× faster |
| less equal | 1,024 elements | 666.8 | 531.0 | 1.26× faster |
| Output reuse: equal | 512 × 3, float64 | 955.1 | 760.0 | 1.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,700.0 | 1.26× faster |
| Output reuse: sinh | 8 × 3, float64 | 680.0 | 540.0 | 1.26× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,013.4 | 803.0 | 1.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,800.0 | 3,000.1 | 1.27× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 750.0 | 1.27× faster |
| Array method: reshape | 1,024 elements | 270.4 | 213.3 | 1.27× faster |
| integer maximum | 1,024 elements, int64 | 870.9 | 686.0 | 1.27× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,033.8 | 807.3 | 1.28× faster |
| Array method: astype | 3 elements | 386.8 | 301.7 | 1.28× faster |
| arctan | 3 elements | 462.5 | 360.5 | 1.28× faster |
| sinh | 1,024 elements | 11,632.1 | 9,061.1 | 1.28× faster |
| square | 3 elements | 438.0 | 341.0 | 1.28× faster |
| log10 | 1,024 elements | 8,402.6 | 6,535.1 | 1.29× faster |
| sinh | 3 elements | 495.0 | 384.0 | 1.29× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,024.3 | 794.5 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,800.0 | 1.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,036.6 | 802.3 | 1.29× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,020.2 | 789.2 | 1.29× faster |
| std | 3 elements | 11,789.1 | 9,101.6 | 1.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,900.5 | 24,400.0 | 1.31× faster |
| trunc | 3 elements | 446.5 | 340.5 | 1.31× faster |
| std | 1,024 elements | 13,876.7 | 10,575.6 | 1.31× faster |
| Output reuse: square | 512 × 3, float64 | 870.0 | 660.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,700.0 | 1.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,480.0 | 1,110.0 | 1.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,040.1 | 9,000.1 | 1.34× faster |
| Output reuse: floor divide | 8 × 3, float64 | 860.0 | 640.0 | 1.34× faster |
| Output reuse: arccos | 8 × 3, float64 | 565.0 | 420.0 | 1.35× faster |
| Array method: ravel | 1,024 elements | 188.3 | 139.5 | 1.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,000.0 | 740.0 | 1.35× faster |
| Array method: ravel | 3 elements | 189.6 | 139.9 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,150.0 | 3,800.0 | 1.36× faster |
| floor divide | 3 elements | 433.2 | 319.3 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 389.8 | 285.0 | 1.37× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,420.2 | 12,730.2 | 1.37× faster |
| fromiter | 1,024 elements | 20,916.2 | 15,276.2 | 1.37× faster |
| Arguments: fromiter count | 512 Python integers | 10,330.1 | 7,525.1 | 1.37× faster |
| ptp | 1,024 elements | 2,882.5 | 2,099.5 | 1.37× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 995.0 | 720.0 | 1.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,100.0 | 9,400.5 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 3,800.0 | 1.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,400.5 | 9,600.0 | 1.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 590.0 | 420.0 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,490.0 | 1,060.0 | 1.41× faster |
| nvarray | 3 elements | 203.5 | 144.2 | 1.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,800.0 | 1.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 840.0 | 590.0 | 1.42× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,325.1 | 1,630.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.5 | 3,700.0 | 1.43× faster |
| zeros | 3 elements | 204.9 | 142.9 | 1.43× faster |
| Array method: reshape | 3 elements | 270.6 | 188.1 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| expm1 | 3 elements | 510.0 | 353.0 | 1.44× faster |
| empty | 3 elements | 204.1 | 140.7 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| Array method: prod | 1,024 elements | 1,873.5 | 1,289.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,700.0 | 1.46× faster |
| unique | 1,024 elements | 12,222.6 | 8,357.6 | 1.46× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| float64 | scalar 1,024 | 195.5 | 133.0 | 1.47× faster |
| flip | 1,024 elements | 553.5 | 376.5 | 1.47× faster |
| flip | 3 elements | 554.5 | 376.5 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,500.0 | 1.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,650.0 | 7,850.5 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,700.0 | 4,500.0 | 1.49× faster |
| empty | 1,024 elements | 241.1 | 161.4 | 1.49× faster |
| random.seed | seed value | 1,662.5 | 1,110.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 345.5 | 230.5 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| in-place power | 1,024 elements | 900.0 | 600.0 | 1.50× faster |
| squeeze | 1 × 3 | 376.5 | 251.0 | 1.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,680.0 | 2,450.0 | 1.50× faster |
| atleast 1d | 3 elements | 347.0 | 231.0 | 1.50× faster |
| clip | 1,024 elements | 3,322.8 | 2,210.6 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,300.0 | 1.51× faster |
| Output reuse: invert | 512 × 3, int64 | 780.0 | 515.0 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,700.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,100.5 | 2,700.0 | 1.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,800.1 | 2,500.0 | 1.52× faster |
| square | 1,024 elements | 732.0 | 481.5 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,050.0 | 1.52× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 825.0 | 540.0 | 1.53× faster |
| iterable | 3 elements | 173.0 | 113.0 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 3,000.0 | 1.53× faster |
| zeros | 1,024 elements | 349.9 | 226.6 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 2,000.0 | 1.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,730.1 | 1,760.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| iterable | 1,024 elements | 175.5 | 113.0 | 1.55× faster |
| concatenate | 1,024 elements | 1,151.0 | 738.5 | 1.56× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,960.1 | 7,670.1 | 1.56× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,380.0 | 885.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 2,500.0 | 1.56× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,660.0 | 1,060.0 | 1.57× faster |
| take | 1,024 elements | 2,352.0 | 1,494.0 | 1.57× faster |
| float64 | scalar 3 | 209.5 | 132.5 | 1.58× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,200.0 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,160.0 | 730.0 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,160.0 | 730.0 | 1.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,900.0 | 13,750.5 | 1.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 22,000.0 | 13,800.0 | 1.59× faster |
| squared distance | 1,024 elements | 1,896.1 | 1,188.5 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 2,850.0 | 1,780.0 | 1.60× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,730.0 | 1,080.0 | 1.60× faster |
| Array method: astype | 1,024 elements | 904.6 | 564.0 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,155.0 | 720.0 | 1.60× faster |
| var | 1,024 elements | 12,885.1 | 8,026.6 | 1.61× faster |
| hypot | 1,024 elements | 9,740.1 | 6,064.4 | 1.61× faster |
| Array method: copy | 3 elements | 281.2 | 174.8 | 1.61× faster |
| radians | 3 elements | 367.5 | 228.3 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 5,900.0 | 1.61× faster |
| var | 3 elements | 10,968.6 | 6,796.6 | 1.61× faster |
| where(condition): 1d | 8 elements | 420.0 | 260.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,600.0 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,180.0 | 730.0 | 1.62× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,525.0 | 2,790.0 | 1.62× faster |
| nvarray | 1,024 elements | 327.6 | 201.7 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 5,900.0 | 1.63× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 58,910.6 | 36,110.3 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 846.9 | 519.1 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,505.1 | 920.0 | 1.64× faster |
| 2D vector squared distance | pre-existing rows | 1,149.0 | 702.2 | 1.64× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,200.5 | 12,900.0 | 1.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,700.0 | 13,800.0 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| Array method: flatten | 3 elements | 291.1 | 176.2 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 3,450.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.5 | 2,600.0 | 1.65× faster |
| 3D vector squared distance | pre-existing rows | 1,142.5 | 690.0 | 1.66× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,060.0 | 640.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.5 | 3,500.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,650.5 | 5,800.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,700.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| logical and | 3 elements | 412.1 | 246.9 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,500.0 | 12,850.5 | 1.67× faster |
| concatenate | 3 elements | 682.0 | 407.5 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 670.0 | 400.0 | 1.68× faster |
| Output reuse: add | 512 × 3, float64 | 1,090.0 | 650.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.5 | 13,400.5 | 1.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,125.0 | 670.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 3,500.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 860.0 | 510.1 | 1.69× faster |
| fmin | 3 elements | 470.5 | 279.0 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 61,900.7 | 36,680.4 | 1.69× faster |
| Arguments: take clip | 8 × 3, float64 | 1,300.0 | 770.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 2,900.0 | 1.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,340.0 | 790.0 | 1.70× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,070.0 | 630.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,180.1 | 2,455.0 | 1.70× faster |
| deg2rad | 3 elements | 379.0 | 222.4 | 1.70× faster |
| array | 3 elements | 383.5 | 225.0 | 1.70× faster |
| squared distance | 3 elements | 1,173.4 | 688.1 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 955.1 | 560.0 | 1.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,700.0 | 13,300.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,300.0 | 13,600.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,200.5 | 13,500.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,050.5 | 13,400.0 | 1.72× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.5 | 11,850.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,600.0 | 1.73× faster |
| Output reuse: sign | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 723.8 | 417.6 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.0 | 11,800.5 | 1.75× faster |
| frombuffer.writable | 3 elements | 307.5 | 176.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.5 | 3,600.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,450.0 | 12,800.0 | 1.75× faster |
| logical or | 1,024 elements | 1,618.6 | 920.8 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 850.5 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 920.0 | 520.0 | 1.77× faster |
| Output reuse: floor | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 620.0 | 350.0 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| integer add | 1,024 elements, int64 | 737.8 | 416.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,950.0 | 11,200.0 | 1.78× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,375.3 | 17,610.2 | 1.78× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,370.0 | 1,330.1 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 3,700.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| Arguments: transpose axes | 512 × 3, float64 | 680.0 | 380.0 | 1.79× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,840.1 | 6,610.1 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 2,450.5 | 1.80× faster |
| repeat | 1,024 elements | 2,775.5 | 1,544.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,000.5 | 10,000.0 | 1.80× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,358.0 | 2,975.3 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,400.0 | 10,750.5 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 420.0 | 1.81× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 420.0 | 1.81× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 66,555.7 | 36,760.4 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,700.0 | 1.81× faster |
| empty like | 3 elements | 356.0 | 196.5 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.5 | 800.0 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,400.0 | 11,800.0 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 337.0 | 185.5 | 1.82× faster |
| sqrt out | 8 elements | 400.0 | 220.0 | 1.82× faster |
| signbit | 3 elements | 402.0 | 221.0 | 1.82× faster |
| Output reuse: abs | 512 × 3, float64 | 910.0 | 500.0 | 1.82× faster |
| atleast 2d | 1,024 elements | 612.5 | 336.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,501.0 | 10,700.0 | 1.82× faster |
| fabs | 3 elements | 401.0 | 220.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,550.0 | 13,450.0 | 1.83× faster |
| Output reuse: stack | 512 × 3, float64 | 7,645.0 | 4,180.1 | 1.83× faster |
| logical xor | 3 elements | 404.4 | 221.0 | 1.83× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 67,065.7 | 36,625.4 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 360.0 | 1.83× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 420.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,950.5 | 2,700.0 | 1.83× faster |
| rint | 3 elements | 402.5 | 219.5 | 1.83× faster |
| atleast 2d | 3 elements | 618.5 | 337.0 | 1.84× faster |
| isscalar | 1,024 elements | 817.5 | 444.5 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| arcsinh | 1,024 elements | 17,966.7 | 9,750.1 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,900.0 | 3,200.0 | 1.84× faster |
| copysign | 3 elements | 503.5 | 272.5 | 1.85× faster |
| fmax | 3 elements | 489.5 | 264.5 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| integer abs | 1,024 elements, int64 | 702.0 | 377.7 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,800.0 | 10,100.0 | 1.86× faster |
| bincount | 3 elements | 421.0 | 226.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 560.0 | 300.1 | 1.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,700.0 | 12,700.0 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 230.0 | 1.87× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,200.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| integer absolute | 1,024 elements, int64 | 707.5 | 377.3 | 1.88× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,240.0 | 660.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,400.0 | 5,000.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,350.0 | 12,900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,450.5 | 5,000.0 | 1.89× faster |
| amin | 1,024 elements | 1,996.6 | 1,056.3 | 1.89× faster |
| fromiter | 3 elements | 761.0 | 402.5 | 1.89× faster |
| where(condition): 2d | 512 × 2 | 5,180.0 | 2,735.0 | 1.89× faster |
| arange | 1,024 elements | 760.3 | 401.2 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,500.0 | 10,800.5 | 1.90× faster |
| logical and | 1,024 elements | 1,630.2 | 858.6 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| isinf | 3 elements | 415.0 | 218.0 | 1.90× faster |
| logical or | 3 elements | 413.4 | 216.3 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,250.0 | 1,700.0 | 1.91× faster |
| isfinite | 3 elements | 423.5 | 221.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,700.0 | 10,300.0 | 1.91× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 3,500.0 | 1.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| arccos | 3 elements | 365.4 | 190.3 | 1.92× faster |
| bitwise or | 1,024 elements | 797.5 | 415.0 | 1.92× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 650.0 | 1.92× faster |
| bitwise and | 1,024 elements | 811.2 | 421.6 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,850.5 | 10,300.0 | 1.93× faster |
| Output reuse: cos | 8 × 3, float64 | 550.0 | 285.0 | 1.93× faster |
| Output reuse: sin | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| isnan | 3 elements | 394.0 | 203.5 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 465.1 | 240.0 | 1.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,450.5 | 12,100.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 9,800.0 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 360.1 | 1.94× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 815.6 | 418.6 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 4,921.2 | 2,522.6 | 1.95× faster |
| integer operator.absolute | 1,024 elements, int64 | 722.5 | 369.6 | 1.95× faster |
| isscalar | 3 elements | 764.5 | 391.0 | 1.96× faster |
| matmul | 1,024 elements | 923.3 | 472.0 | 1.96× faster |
| sin out | 8 elements | 450.0 | 230.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: abs | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| Output reuse: add | 8 × 3, float64 | 705.0 | 360.0 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 645.6 | 329.5 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 3,400.0 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,250.5 | 12,800.0 | 1.97× faster |
| Output reuse: positive | 8 × 3, float64 | 435.0 | 220.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,951.0 | 11,101.0 | 1.98× faster |
| ndim | 1,024 elements | 284.0 | 143.0 | 1.99× faster |
| around.decimals | 3 elements | 3,103.5 | 1,562.5 | 1.99× faster |
| frombuffer | 3 elements | 346.0 | 173.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,600.0 | 9,800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 650.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,250.0 | 12,100.0 | 2.00× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 831.7 | 414.6 | 2.01× faster |
| tan | 3 elements | 378.0 | 188.1 | 2.01× faster |
| bitwise xor | 1,024 elements | 780.0 | 387.0 | 2.02× faster |
| diagonal | 1 × 3 | 873.0 | 433.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,700.0 | 4,800.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,850.5 | 2,400.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,700.0 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 2,274.9 | 1,124.8 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 653.5 | 322.7 | 2.03× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,060.1 | 5,950.0 | 2.03× faster |
| sin | 3 elements | 380.5 | 187.3 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 610.0 | 300.1 | 2.03× faster |
| Output reuse: tan | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| integer remainder | 1,024 elements, int64 | 8,606.8 | 4,220.1 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,700.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 940.0 | 460.0 | 2.04× faster |
| integer power | 3 elements, int64 | 403.5 | 197.4 | 2.04× faster |
| arctan2 | 3 elements | 468.4 | 229.0 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| fmin.different | 3 elements | 415.5 | 203.0 | 2.05× faster |
| size | 3 elements | 323.5 | 158.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.5 | 2,100.0 | 2.05× faster |
| operator.divmod | 3 elements | 988.6 | 482.6 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,250.0 | 5,000.0 | 2.05× faster |
| operator.xor | 1,024 elements | 776.1 | 378.4 | 2.05× faster |
| size | 1,024 elements | 324.5 | 158.0 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,300.5 | 12,800.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,860.0 | 1,390.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,700.0 | 4,700.0 | 2.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,325.1 | 1,610.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 416.9 | 201.6 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,550.0 | 2,200.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,550.5 | 10,900.0 | 2.07× faster |
| frombuffer | 1,024 elements | 359.5 | 173.5 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 11,100.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,000.0 | 11,100.0 | 2.07× faster |
| integer greater | 3 elements, int64 | 395.9 | 191.0 | 2.07× faster |
| round.decimals | 3 elements | 3,155.0 | 1,521.5 | 2.07× faster |
| in-place mod | 1,024 elements | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 46,101.0 | 22,200.0 | 2.08× faster |
| right shift | 3 elements | 396.0 | 190.6 | 2.08× faster |
| cos | 3 elements | 380.9 | 183.3 | 2.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,795.4 | 13,850.1 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,450.5 | 12,700.0 | 2.08× faster |
| diagonal | 32 × 32 | 868.5 | 417.0 | 2.08× faster |
| Array method: flatten | 1,024 elements | 516.6 | 248.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 46,350.0 | 22,201.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,601.0 | 2,200.0 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,650.5 | 11,300.0 | 2.09× faster |
| less | 3 elements | 410.5 | 196.1 | 2.09× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,340.0 | 640.0 | 2.09× faster |
| amax | 1,024 elements | 1,981.5 | 946.3 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,100.0 | 2.10× faster |
| sign | 3 elements | 371.7 | 177.4 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,700.0 | 5,100.0 | 2.10× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,836.5 | 3,727.8 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,950.5 | 10,900.5 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer subtract | 3 elements, int64 | 398.3 | 188.4 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| integer less equal | 3 elements, int64 | 399.7 | 188.7 | 2.12× faster |
| Output reuse: take | 8 × 3, float64 | 1,970.0 | 930.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,350.0 | 10,550.5 | 2.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,501.0 | 10,600.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,600.0 | 7,800.0 | 2.13× faster |
| integer less | 3 elements, int64 | 400.6 | 187.7 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,501.0 | 12,400.0 | 2.14× faster |
| arange | 3 elements | 463.6 | 216.5 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,230.1 | 2,440.1 | 2.14× faster |
| squeeze | 1 × 16 × 64 | 362.5 | 169.0 | 2.14× faster |
| left shift | 3 elements | 401.8 | 187.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 415.1 | 193.1 | 2.15× faster |
| hypot | 3 elements | 423.8 | 197.1 | 2.15× faster |
| ceil | 3 elements | 397.4 | 184.7 | 2.15× faster |
| integer mod | 1,024 elements, int64 | 7,944.3 | 3,686.9 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.7 | 623.5 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,800.0 | 2.16× faster |
| Array method: copy | 1,024 elements | 523.8 | 242.4 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,700.5 | 10,500.0 | 2.16× faster |
| bitwise not | 3 elements | 350.7 | 162.0 | 2.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 360.0 | 2.17× faster |
| integer operator.subtract | 1,024 elements, int64 | 798.1 | 368.1 | 2.17× faster |
| not equal | 3 elements | 412.3 | 190.1 | 2.17× faster |
| empty like | 1,024 elements | 397.0 | 183.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 418.6 | 192.9 | 2.17× faster |
| column stack | 1,024 elements | 3,078.5 | 1,417.5 | 2.17× faster |
| integer multiply | 3 elements, int64 | 399.3 | 183.7 | 2.17× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,970.5 | 3,658.9 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,201.0 | 11,100.0 | 2.18× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 606.5 | 278.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| invert | 1,024 elements | 643.2 | 294.1 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| integer operator.add | 1,024 elements, int64 | 809.6 | 369.5 | 2.19× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,370.1 | 2,450.0 | 2.19× faster |
| integer absolute | 3 elements, int64 | 360.2 | 164.2 | 2.19× faster |
| floor | 3 elements | 403.7 | 183.9 | 2.20× faster |
| invert | 3 elements | 367.0 | 167.0 | 2.20× faster |
| dot | 1,024 elements | 770.3 | 350.5 | 2.20× faster |
| bitwise invert | 3 elements | 356.1 | 161.7 | 2.20× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,625.0 | 2,100.0 | 2.20× faster |
| integer add | 3 elements, int64 | 401.0 | 182.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 363.3 | 164.7 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| bitwise and | 3 elements | 414.5 | 187.3 | 2.21× faster |
| integer divide | 1,024 elements, int64 | 2,486.0 | 1,122.9 | 2.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 38,064.4 | 17,180.7 | 2.22× faster |
| bitwise or | 3 elements | 416.4 | 187.8 | 2.22× faster |
| logical not | 3 elements | 374.5 | 168.9 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 416.0 | 187.6 | 2.22× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,100.0 | 7,700.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 450.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 450.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| equal | 3 elements | 424.6 | 190.7 | 2.23× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 350.0 | 2.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.5 | 650.0 | 2.23× faster |
| bitwise invert | 1,024 elements | 648.2 | 290.0 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| integer pow | 3 elements, int64 | 446.0 | 199.4 | 2.24× faster |
| integer abs | 3 elements, int64 | 366.5 | 163.8 | 2.24× faster |
| operator.matmul | 1,024 elements | 881.5 | 393.5 | 2.24× faster |
| diff | 3 elements | 2,432.5 | 1,085.0 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: minimum | 8 × 3, float64 | 720.0 | 320.0 | 2.25× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,450.5 | 7,300.0 | 2.25× faster |
| greater | 3 elements | 426.8 | 188.6 | 2.26× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| integer equal | 3 elements, int64 | 431.3 | 189.9 | 2.27× faster |
| integer not equal | 3 elements, int64 | 426.9 | 187.8 | 2.27× faster |
| integer true divide | 1,024 elements, int64 | 2,537.4 | 1,115.7 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| integer divmod | 3 elements, int64 | 1,124.8 | 492.2 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,800.0 | 2,100.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| integer power | 1,024 elements, int64 | 2,173.2 | 949.1 | 2.29× faster |
| inner | 1,024 elements | 913.0 | 398.5 | 2.29× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| bitwise xor | 3 elements | 433.0 | 188.2 | 2.30× faster |
| integer operator.power | 1,024 elements, int64 | 2,057.6 | 892.2 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 650.0 | 2.31× faster |
| negative | 1,024 elements | 706.0 | 305.9 | 2.31× faster |
| bitwise not | 1,024 elements | 648.0 | 280.6 | 2.31× faster |
| integer minimum | 3 elements, int64 | 407.0 | 176.2 | 2.31× faster |
| integer negative | 3 elements, int64 | 384.9 | 166.6 | 2.31× faster |
| ndim | 3 elements | 329.5 | 142.5 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,250.0 | 4,000.0 | 2.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,330.0 | 1,440.0 | 2.31× faster |
| Output reuse: std | 512 × 3, float64 | 31,420.4 | 13,575.1 | 2.31× faster |
| abs | 1,024 elements | 659.9 | 285.1 | 2.31× faster |
| Array protocol: pickle | 3 int64 elements | 7,979.3 | 3,437.4 | 2.32× faster |
| greater equal | 3 elements | 439.2 | 189.2 | 2.32× faster |
| where(condition): 1d | 512 elements | 1,440.0 | 620.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,300.0 | 4,000.0 | 2.33× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,627.3 | 1,129.4 | 2.33× faster |
| distance | 1,024 elements | 3,057.3 | 1,314.2 | 2.33× faster |
| copy | 3 elements | 571.5 | 245.5 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 371.0 | 159.3 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| Output reuse: hypot | 8 × 3, float64 | 840.0 | 360.0 | 2.33× faster |
| integer maximum | 3 elements, int64 | 411.3 | 176.2 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 675.4 | 289.2 | 2.34× faster |
| array split | 1,024 elements | 9,318.6 | 3,975.0 | 2.34× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,610.0 | 685.0 | 2.35× faster |
| sqrt | 3 elements | 371.5 | 158.0 | 2.35× faster |
| integer operator.power | 3 elements, int64 | 445.3 | 189.2 | 2.35× faster |
| less equal | 3 elements | 454.8 | 193.2 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 373.1 | 158.3 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,500.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,800.0 | 3,300.0 | 2.36× faster |
| diff | 1,024 elements | 3,316.0 | 1,401.5 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,100.0 | 3,000.0 | 2.37× faster |
| Arguments: std correction | 512 × 3, float64 | 30,935.3 | 13,065.2 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,500.0 | 7,800.0 | 2.37× faster |
| absolute | 1,024 elements | 668.5 | 281.3 | 2.38× faster |
| squared length | 1,024 elements | 821.8 | 345.5 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,751.0 | 10,400.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,100.5 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,475.4 | 12,785.1 | 2.38× faster |
| Array method: all | 1,024 elements | 1,661.7 | 696.9 | 2.38× faster |
| divmod | 3 elements | 976.0 | 409.3 | 2.38× faster |
| abs | 3 elements | 367.8 | 154.2 | 2.39× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,950.5 | 7,100.0 | 2.39× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,630.3 | 13,240.1 | 2.39× faster |
| split | 1,024 elements | 10,122.6 | 4,227.5 | 2.39× faster |
| shape | 1,024 elements | 293.5 | 122.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,900.0 | 8,300.0 | 2.40× faster |
| absolute | 3 elements | 364.7 | 152.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,000.5 | 2.40× faster |
| in-place power | 3 elements | 600.0 | 250.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,950.5 | 8,300.0 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,285.0 | 950.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| random.randint | 1,024 elements | 13,599.7 | 5,634.6 | 2.41× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 600.0 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,450.0 | 600.0 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,800.0 | 9,800.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| operator.right shift | 3 elements | 455.6 | 186.4 | 2.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: var | 512 × 3, float64 | 29,710.3 | 12,145.2 | 2.45× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,695.3 | 12,130.1 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,100.0 | 2,900.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,200.0 | 2.45× faster |
| integer operator.less | 3 elements, int64 | 459.1 | 187.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,100.0 | 9,800.0 | 2.46× faster |
| integer operator.bitwise or | 3 elements, int64 | 456.1 | 185.2 | 2.46× faster |
| integer operator.less equal | 3 elements, int64 | 461.6 | 187.4 | 2.46× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| positive | 3 elements | 378.4 | 153.5 | 2.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,900.0 | 3,200.0 | 2.47× faster |
| operator.floordiv | 3 elements | 475.8 | 192.6 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 713.5 | 288.4 | 2.47× faster |
| integer operator.equal | 3 elements, int64 | 463.5 | 187.0 | 2.48× faster |
| result type | 3 elements | 267.8 | 107.9 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 459.4 | 185.0 | 2.48× faster |
| integer operator.bitwise and | 3 elements, int64 | 464.4 | 186.8 | 2.49× faster |
| negative | 3 elements | 405.7 | 162.7 | 2.49× faster |
| result type | 1,024 elements | 269.1 | 107.9 | 2.49× faster |
| operator.left shift | 3 elements | 460.9 | 184.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 280.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.0 | 260.0 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,650.0 | 1,060.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,000.5 | 10,400.0 | 2.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,305.0 | 520.0 | 2.51× faster |
| integer operator.greater equal | 3 elements, int64 | 475.6 | 189.4 | 2.51× faster |
| shape | 3 elements | 293.0 | 116.5 | 2.52× faster |
| Arguments: var correction | 512 × 3, float64 | 29,885.3 | 11,865.1 | 2.52× faster |
| Output reuse: cos | 512 × 3, float64 | 9,345.1 | 3,710.1 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,400.0 | 7,700.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,500.0 | 2.52× faster |
| cumprod | 1,024 elements | 5,586.1 | 2,216.5 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,550.5 | 2,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,000.5 | 9,900.0 | 2.53× faster |
| integer operator.remainder | 3 elements, int64 | 471.8 | 186.8 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.greater | 3 elements, int64 | 478.1 | 188.1 | 2.54× faster |
| 3D vector negation | pre-existing rows | 420.7 | 165.4 | 2.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.1 | 270.0 | 2.56× faster |
| integer operator.subtract | 3 elements, int64 | 453.1 | 177.2 | 2.56× faster |
| bool | scalar 1,024 | 300.5 | 117.5 | 2.56× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,825.3 | 11,645.1 | 2.56× faster |
| 2D vector negation | pre-existing rows | 420.8 | 164.1 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 415.9 | 162.1 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 3,000.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.0 | 3,000.0 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 417.4 | 162.6 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,400.0 | 2.57× faster |
| array equiv | 1,024 elements | 2,566.0 | 997.5 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 456.5 | 177.4 | 2.57× faster |
| integer operator.add | 3 elements, int64 | 455.3 | 176.7 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,400.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,400.0 | 9,800.0 | 2.59× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 675.0 | 260.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| nanmax | 1,024 elements, finite/NaN | 3,638.0 | 1,388.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,650.5 | 3,300.0 | 2.62× faster |
| sin out | 512 elements | 3,645.0 | 1,390.0 | 2.62× faster |
| unravel index | 3 elements | 902.5 | 344.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 418.3 | 159.3 | 2.63× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 2,700.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,450.5 | 3,200.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 3,900.0 | 2.64× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| copy | 1,024 elements | 877.5 | 332.0 | 2.64× faster |
| operator.xor | 3 elements | 488.6 | 184.7 | 2.65× faster |
| column stack | 3 elements | 1,980.0 | 748.0 | 2.65× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,065.0 | 400.0 | 2.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.0 | 2,700.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 2,700.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| nanmin | 1,024 elements, finite/NaN | 3,483.5 | 1,305.0 | 2.67× faster |
| array split | 3 elements | 8,226.1 | 3,079.0 | 2.67× faster |
| Array method: prod | 3 elements | 771.5 | 288.5 | 2.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,960.0 | 1,480.0 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.5 | 1,400.0 | 2.68× faster |
| integer operator.negative | 3 elements, int64 | 437.9 | 163.3 | 2.68× faster |
| where | 1,024 elements | 1,851.5 | 690.3 | 2.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,600.0 | 2.69× faster |
| array equal | 1,024 elements | 2,202.5 | 817.5 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 425.3 | 157.8 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,550.5 | 2,800.0 | 2.70× faster |
| Output reuse: tan | 512 × 3, float64 | 12,330.2 | 4,560.1 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,700.0 | 3,950.5 | 2.71× faster |
| prod | 1,024 elements | 2,984.5 | 1,100.0 | 2.71× faster |
| nonzero | 3 elements | 709.0 | 261.0 | 2.72× faster |
| operator.divmod | 1,024 elements | 9,474.2 | 3,481.7 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 550.0 | 2.73× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,020.0 | 740.0 | 2.73× faster |
| Output reuse: round | 8 × 3, float64 | 1,365.1 | 500.0 | 2.73× faster |
| random.rand | 3 elements | 743.0 | 272.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,500.5 | 2.73× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 245.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| Arguments: interp period | 512 elements | 18,165.2 | 6,600.1 | 2.75× faster |
| Array method: min | 3 elements | 641.3 | 233.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D vector unary plus | pre-existing rows | 427.3 | 154.4 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,800.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| sin | 1,024 elements | 6,562.5 | 2,354.8 | 2.79× faster |
| bool | scalar 3 | 327.5 | 117.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,400.0 | 860.0 | 2.79× faster |
| split | 3 elements | 9,076.6 | 3,245.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| transpose | 16 × 64 | 503.0 | 179.5 | 2.80× faster |
| integer floor divide | 1,024 elements, int64 | 7,989.4 | 2,848.8 | 2.80× faster |
| Output reuse: sin | 512 × 3, float64 | 10,575.2 | 3,770.0 | 2.81× faster |
| reshape | 1,024 elements | 932.5 | 331.5 | 2.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,800.0 | 1,350.5 | 2.81× faster |
| operator.floordiv | 1,024 elements | 7,995.8 | 2,839.9 | 2.82× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,905.0 | 675.1 | 2.82× faster |
| integer divmod | 1,024 elements, int64 | 10,678.1 | 3,775.1 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: less | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,070.0 | 730.0 | 2.84× faster |
| 2D vector distance | pre-existing rows | 2,086.6 | 735.7 | 2.84× faster |
| Array method: max | 3 elements | 634.9 | 223.8 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,300.5 | 10,300.0 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 235.0 | 2.85× faster |
| 3D vector distance | pre-existing rows | 2,109.1 | 738.6 | 2.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.5 | 1,400.0 | 2.86× faster |
| cos | 1,024 elements | 6,823.6 | 2,381.3 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 2,700.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 2,700.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| tan | 1,024 elements | 8,546.8 | 2,951.6 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,450.0 | 500.0 | 2.90× faster |
| vstack | 1,024 elements | 2,980.0 | 1,027.5 | 2.90× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,815.0 | 970.0 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 455.0 | 156.5 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| count nonzero | 3 elements | 401.0 | 137.5 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| distance | 3 elements | 2,155.9 | 738.4 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 650.0 | 2.92× faster |
| integer divide | 3 elements, int64 | 914.5 | 312.8 | 2.92× faster |
| integer true divide | 3 elements, int64 | 913.6 | 312.2 | 2.93× faster |
| transpose | 1 × 3 | 542.5 | 185.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| integer positive | 1,024 elements, int64 | 691.2 | 235.5 | 2.94× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,895.0 | 1,320.0 | 2.95× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| diag | 3 elements | 1,262.5 | 427.0 | 2.96× faster |
| Output reuse: greater | 8 × 3, float64 | 710.0 | 240.0 | 2.96× faster |
| nonzero | 1,024 elements | 3,168.5 | 1,070.5 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,250.0 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,350.0 | 2.96× faster |
| Array method: sum | 1,024 elements | 923.5 | 309.5 | 2.98× faster |
| degrees | 1,024 elements | 1,807.1 | 605.6 | 2.98× faster |
| rad2deg | 1,024 elements | 1,809.7 | 603.6 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,760.0 | 920.0 | 3.00× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,090.0 | 690.0 | 3.03× faster |
| vstack | 3 elements | 2,281.0 | 750.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 4,800.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 4,700.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,401.0 | 4,400.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 4,300.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 4,200.0 | 3.05× faster |
| reshape | 3 elements | 899.0 | 294.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| Arguments: index range | 512 × 3, float64 | 27,230.3 | 8,880.1 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 4,500.0 | 3.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,600.5 | 1,500.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 4,300.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 1,140.0 | 370.0 | 3.08× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,000.5 | 8,750.5 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 4,600.0 | 3.09× faster |
| eye | 2 × 2 | 1,266.5 | 410.0 | 3.09× faster |
| interp.unordered | 3 elements | 860.5 | 278.5 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,100.0 | 3,900.0 | 3.10× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,080.1 | 670.0 | 3.10× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,975.2 | 5,460.1 | 3.11× faster |
| diag | 32 elements | 1,651.0 | 531.0 | 3.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,000.5 | 9,000.0 | 3.11× faster |
| integer operator.positive | 1,024 elements, int64 | 719.5 | 231.2 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 952.8 | 304.8 | 3.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 700.0 | 3.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.5 | 3.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| fliplr | 3 elements | 449.0 | 142.0 | 3.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.0 | 4,200.0 | 3.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 4,000.0 | 3.17× faster |
| flatnonzero | 1,024 elements | 3,780.5 | 1,189.5 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,950.5 | 4,700.0 | 3.18× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,350.5 | 3.18× faster |
| int64 | scalar 1,024 | 365.0 | 114.5 | 3.19× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,340.0 | 420.0 | 3.19× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,900.1 | 595.0 | 3.19× faster |
| intp | scalar 3 | 367.5 | 115.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 1,700.0 | 3.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,500.0 | 4,200.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,550.0 | 3,900.0 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: stack | 8 × 3, float64 | 2,910.0 | 900.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,850.0 | 3.24× faster |
| trace | 32 × 32 | 1,393.0 | 429.5 | 3.24× faster |
| intp | scalar 1,024 | 373.0 | 115.0 | 3.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,203.9 | 10,538.1 | 3.25× faster |
| fliplr | 1,024 elements | 453.0 | 139.5 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| searchsorted | 1,024 elements | 13,821.2 | 4,245.5 | 3.26× faster |
| interp | 3 elements | 947.5 | 290.5 | 3.26× faster |
| eye | 32 × 32 | 1,704.0 | 521.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,410.0 | 430.0 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,250.0 | 4,650.5 | 3.28× faster |
| sort | 3 elements, non-monotonic | 1,008.0 | 307.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 4,200.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 4,500.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.5 | 1,800.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| int64 | scalar 3 | 377.5 | 114.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,300.5 | 4,600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,350.0 | 4,000.0 | 3.34× faster |
| Output reuse: clip | 8 × 3, float64 | 2,470.1 | 740.0 | 3.34× faster |
| Array protocol: iter | 1,024 int64 elements | 35,402.4 | 10,538.6 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| Array protocol: iter | 3 int64 elements | 750.7 | 223.1 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,500.0 | 4,300.0 | 3.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.5 | 1,200.0 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,300.0 | 4,800.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,700.1 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,720.0 | 500.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,450.5 | 4,200.5 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,400.0 | 3,600.0 | 3.44× faster |
| Output reuse: std | 8 × 3, float64 | 11,700.2 | 3,395.1 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 4,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 4,200.0 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| copysign | 1,024 elements | 1,644.5 | 475.0 | 3.46× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,200.5 | 4,100.0 | 3.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| count nonzero | 1,024 elements | 919.5 | 260.5 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,200.0 | 3.54× faster |
| stack | 1,024 elements | 3,413.9 | 965.4 | 3.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,850.5 | 1,650.0 | 3.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,500.0 | 3,800.0 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.5 | 3,600.0 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,890.1 | 530.0 | 3.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,650.0 | 3.58× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,600.0 | 3,800.0 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| matmul | 3 elements | 815.9 | 227.0 | 3.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| outer | 1,024 elements | 11,574.1 | 3,198.0 | 3.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,810.0 | 500.0 | 3.62× faster |
| broadcast shapes | 3 elements | 1,438.0 | 396.5 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,800.0 | 2,150.5 | 3.63× faster |
| array equal | 3 elements | 1,673.5 | 460.5 | 3.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,490.0 | 2,045.0 | 3.66× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 2,100.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| array equiv | 3 elements | 2,041.0 | 556.0 | 3.67× faster |
| Array method: any | 3 elements | 1,461.5 | 397.0 | 3.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.5 | 1,000.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,450.5 | 3,900.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,250.0 | 3,300.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 350.0 | 3.71× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,250.0 | 600.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.5 | 400.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,900.0 | 2,100.0 | 3.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,950.5 | 3,700.0 | 3.77× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,965.2 | 3,150.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,975.2 | 3,150.1 | 3.80× faster |
| frombuffer.offset | 3 elements | 687.0 | 180.5 | 3.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,100.0 | 3,700.0 | 3.81× faster |
| full | 1,024 elements | 1,143.5 | 299.5 | 3.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,300.0 | 340.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,305.0 | 340.0 | 3.84× faster |
| trace | 1 × 3 | 1,412.5 | 367.5 | 3.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,300.0 | 3.85× faster |
| cumsum | 1,024 elements | 4,377.1 | 1,138.0 | 3.85× faster |
| Arguments: std correction | 8 × 3, float64 | 11,940.1 | 3,100.1 | 3.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,900.0 | 3,600.0 | 3.86× faster |
| broadcast shapes | 1,024 elements | 1,458.5 | 377.5 | 3.86× faster |
| Output reuse: var | 8 × 3, float64 | 11,345.2 | 2,930.0 | 3.87× faster |
| Array method: sum | 3 elements | 631.9 | 162.9 | 3.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.5 | 900.0 | 3.89× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,430.0 | 880.0 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 3,300.5 | 3.91× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,720.1 | 950.0 | 3.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,300.0 | 3.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,020.0 | 260.0 | 3.92× faster |
| broadcast arrays | 3 elements | 1,592.0 | 404.5 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,300.0 | 3.94× faster |
| frombuffer.offset | 1,024 elements | 712.0 | 180.5 | 3.94× faster |
| positive | 1,024 elements | 880.1 | 223.0 | 3.95× faster |
| ravel multi index | 3 elements | 1,060.5 | 268.5 | 3.95× faster |
| flatnonzero | 3 elements | 1,470.5 | 372.0 | 3.95× faster |
| broadcast arrays | 1,024 elements | 1,600.0 | 404.0 | 3.96× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,350.0 | 340.0 | 3.97× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,365.1 | 2,355.1 | 3.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.5 | 1,300.0 | 4.00× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,530.1 | 880.0 | 4.01× faster |
| rollaxis | 16 × 64 | 847.5 | 210.5 | 4.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,050.0 | 1,000.0 | 4.05× faster |
| Output reuse: radians | 512 × 3, float64 | 2,430.0 | 600.0 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 3,700.0 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,600.0 | 3,600.0 | 4.06× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 330.0 | 4.06× faster |
| integer operator.matmul | 3 elements, int64 | 799.1 | 195.8 | 4.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,350.0 | 330.0 | 4.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,100.0 | 3,200.0 | 4.09× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,995.2 | 2,930.1 | 4.09× faster |
| moveaxis | 1 × 3 | 3,605.5 | 879.5 | 4.10× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,325.1 | 2,760.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,005.3 | 7,290.1 | 4.12× faster |
| stack | 3 elements | 2,565.2 | 622.8 | 4.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,730.0 | 420.0 | 4.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 3,250.0 | 4.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 3,600.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,480.2 | 2,770.0 | 4.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,035.1 | 2,175.1 | 4.15× faster |
| Arguments: searchsorted right | 512 elements | 1,290.0 | 310.0 | 4.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.5 | 3,500.0 | 4.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,000.0 | 4.20× faster |
| full like | 1,024 elements | 1,307.5 | 311.0 | 4.20× faster |
| Arguments: var correction | 8 × 3, float64 | 11,485.1 | 2,730.0 | 4.21× faster |
| linspace: dtype=int64 | 512 samples | 8,210.1 | 1,950.0 | 4.21× faster |
| where | 3 elements | 910.6 | 215.6 | 4.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.5 | 3,500.0 | 4.23× faster |
| interp.unordered | 1,024 elements | 55,394.6 | 13,068.1 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 2,900.0 | 4.24× faster |
| rollaxis | 1 × 3 | 879.0 | 207.0 | 4.25× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,630.1 | 2,490.1 | 4.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,150.0 | 3,050.0 | 4.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 3,150.0 | 4.32× faster |
| moveaxis | 16 × 64 | 3,582.0 | 829.0 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| hstack | 1,024 elements | 2,438.7 | 562.5 | 4.34× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| identity | 2 × 2 | 2,002.0 | 457.5 | 4.38× faster |
| ix  | 1,024 elements | 3,194.3 | 728.2 | 4.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,400.0 | 1,900.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| identity | 32 × 32 | 2,421.5 | 546.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,950.0 | 1,100.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,000.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,390.0 | 530.0 | 4.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,900.0 | 3,300.0 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,700.0 | 4.53× faster |
| full | 3 elements | 777.5 | 171.5 | 4.53× faster |
| all | 1,024 elements | 2,887.8 | 636.6 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,300.0 | 4.54× faster |
| ix  | 3 elements | 3,195.9 | 702.4 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,645.1 | 2,100.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.5 | 1,000.0 | 4.60× faster |
| Arguments: searchsorted right | 8 elements | 1,290.0 | 280.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,350.5 | 3,100.0 | 4.63× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,560.1 | 2,280.0 | 4.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.5 | 3,200.0 | 4.66× faster |
| Output reuse: sum | 512 × 3, float64 | 9,020.1 | 1,935.0 | 4.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,590.1 | 770.0 | 4.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| ones | 1,024 elements | 1,386.0 | 294.7 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,300.0 | 700.0 | 4.71× faster |
| expand dims | 1,024 elements | 2,132.0 | 452.0 | 4.72× faster |
| unique: return counts | 512 elements | 14,485.2 | 3,070.0 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 750.0 | 4.73× faster |
| Arguments: index range | 8 × 3, float64 | 2,990.1 | 630.0 | 4.75× faster |
| Arguments: unique equal nan | 512 elements | 13,665.2 | 2,870.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 650.5 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,725.1 | 570.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,350.5 | 700.0 | 4.79× faster |
| zeros like: dtype=bool | 8 elements | 1,150.0 | 240.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| indices | 32 × 32 | 3,929.0 | 818.0 | 4.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,500.0 | 5,300.5 | 4.81× faster |
| take | 3 elements | 1,268.0 | 263.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| fabs | 1,024 elements | 1,806.5 | 373.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,400.0 | 700.0 | 4.86× faster |
| broadcast to | 3 elements | 2,919.5 | 601.0 | 4.86× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,545.0 | 520.0 | 4.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 550.0 | 4.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,401.0 | 1,100.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.5 | 600.0 | 4.92× faster |
| full like | 3 elements | 987.0 | 200.5 | 4.92× faster |
| Array method: any | 1,024 elements | 1,910.0 | 387.5 | 4.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,595.2 | 2,960.0 | 4.93× faster |
| expand dims | 3 elements | 2,095.0 | 424.0 | 4.94× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,700.0 | 1,350.1 | 4.96× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,145.0 | 430.0 | 4.99× faster |
| broadcast to | 1,024 elements | 2,900.0 | 580.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,050.0 | 410.0 | 5.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,105.1 | 620.0 | 5.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,835.0 | 760.0 | 5.05× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,535.0 | 500.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.5 | 1,300.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| repeat | 3 elements | 1,184.0 | 232.5 | 5.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| radians | 1,024 elements | 1,862.2 | 365.1 | 5.10× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,000.0 | 4,900.0 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| zeros like: dtype=int | 8 elements | 1,230.0 | 240.0 | 5.12× faster |
| unique: return index | 512 elements | 14,265.2 | 2,775.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.5 | 600.0 | 5.17× faster |
| deg2rad | 1,024 elements | 1,828.2 | 353.1 | 5.18× faster |
| inner | 3 elements | 798.0 | 154.0 | 5.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,065.1 | 1,740.0 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| zeros like: dtype=float | 8 elements | 1,150.0 | 220.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,850.5 | 1,100.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| operator.matmul | 3 elements | 808.5 | 151.5 | 5.34× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,360.0 | 440.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| array | 1,024 elements | 28,392.8 | 5,247.4 | 5.41× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.5 | 1,200.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,600.0 | 4,100.0 | 5.51× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,695.1 | 850.0 | 5.52× faster |
| meshgrid | two 32-element vectors | 17,159.2 | 3,105.5 | 5.53× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 650.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,460.0 | 620.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| zeros like: dtype=bool | 512 elements | 1,340.0 | 240.0 | 5.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Array method: all | 3 elements | 1,282.6 | 229.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.5 | 500.0 | 5.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,140.1 | 1,450.0 | 5.61× faster |
| outer | 3 elements | 2,118.0 | 377.0 | 5.62× faster |
| ones like | 1,024 elements | 1,654.0 | 292.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,700.0 | 650.0 | 5.69× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.5 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 65,530.7 | 11,215.1 | 5.84× faster |
| 2D vector dot product | pre-existing rows | 637.5 | 108.6 | 5.87× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,345.1 | 1,420.0 | 5.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,540.1 | 1,280.1 | 5.89× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,000.0 | 5.90× faster |
| zeros like: dtype=float | 512 elements | 1,480.0 | 250.0 | 5.92× faster |
| zeros like: dtype=int | 512 elements | 1,485.0 | 250.0 | 5.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,350.5 | 900.0 | 5.95× faster |
| 3D vector dot product | pre-existing rows | 647.2 | 108.3 | 5.98× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 65,855.7 | 11,010.2 | 5.98× faster |
| dot | 3 elements | 650.9 | 108.6 | 5.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 700.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,900.0 | 650.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 200.0 | 6.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,500.0 | 580.0 | 6.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,355.4 | 6,005.1 | 6.05× faster |
| Array method: mean | 1,024 elements | 3,361.5 | 554.0 | 6.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,410.0 | 560.0 | 6.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,100.2 | 2,310.0 | 6.10× faster |
| ravel multi index | 1,024 elements | 5,002.6 | 819.0 | 6.11× faster |
| Output reuse: mean | 512 × 3, float64 | 12,445.2 | 2,025.0 | 6.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,600.5 | 3,500.0 | 6.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 57,260.6 | 9,225.1 | 6.21× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.5 | 500.0 | 6.30× faster |
| linspace: dtype=float64 | 512 samples | 6,810.0 | 1,080.0 | 6.31× faster |
| argwhere | 1,024 elements | 6,855.3 | 1,083.1 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 900.0 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.5 | 900.0 | 6.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,935.0 | 770.0 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.5 | 900.0 | 6.45× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,870.1 | 1,220.0 | 6.45× faster |
| ones | 3 elements | 956.5 | 148.2 | 6.45× faster |
| sum | 1,024 elements | 2,089.9 | 323.6 | 6.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 200.0 | 6.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,300.0 | 200.0 | 6.50× faster |
| ptp | 3 elements | 2,267.5 | 348.5 | 6.51× faster |
| Array protocol: contains | 1,024 int64 elements | 2,366.8 | 363.5 | 6.51× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,590.1 | 1,010.0 | 6.52× faster |
| random.uniform | 3 elements | 2,069.0 | 317.0 | 6.53× faster |
| Output reuse: prod | 512 × 3, float64 | 8,770.1 | 1,335.1 | 6.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| isneginf | 3 elements | 1,459.5 | 221.0 | 6.60× faster |
| around | 3 elements | 1,359.5 | 205.0 | 6.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 60,455.6 | 9,100.1 | 6.64× faster |
| meshgrid | two 3-element vectors | 15,595.2 | 2,339.5 | 6.67× faster |
| ones like | 3 elements | 1,308.0 | 194.0 | 6.74× faster |
| argsort | 3 elements, non-monotonic | 1,524.5 | 224.0 | 6.81× faster |
| Arguments: interp period | 8 elements | 11,035.2 | 1,620.0 | 6.81× faster |
| 3D vector squared length | pre-existing rows | 720.4 | 105.5 | 6.83× faster |
| squared length | 3 elements | 723.7 | 105.9 | 6.83× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,970.2 | 1,600.0 | 6.86× faster |
| 2D vector squared length | pre-existing rows | 719.4 | 104.6 | 6.88× faster |
| Output reuse: amax | 512 × 3, float64 | 18,065.2 | 2,615.0 | 6.91× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,480.2 | 2,815.0 | 6.92× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,010.1 | 720.1 | 6.96× faster |
| hstack | 3 elements | 1,674.5 | 238.9 | 7.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,160.1 | 730.0 | 7.07× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,405.0 | 340.0 | 7.07× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,095.1 | 720.0 | 7.08× faster |
| Output reuse: sum | 8 × 3, float64 | 2,350.0 | 330.0 | 7.12× faster |
| linspace: dtype=bool | 512 samples | 7,650.1 | 1,060.0 | 7.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,960.1 | 410.0 | 7.22× faster |
| Output reuse: prod | 8 × 3, float64 | 2,240.0 | 310.0 | 7.23× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,990.3 | 2,760.0 | 7.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,560.1 | 900.0 | 7.29× faster |
| argmin | 3 elements | 1,480.5 | 202.0 | 7.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 450.0 | 7.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.5 | 400.0 | 7.38× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,925.6 | 7,570.1 | 7.39× faster |
| zeros like | 1,024 elements | 1,520.4 | 205.5 | 7.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: amax | 8 × 3, float64 | 2,465.0 | 330.0 | 7.47× faster |
| zeros like | 3 elements | 1,136.7 | 151.6 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,000.0 | 400.0 | 7.50× faster |
| interp.periodic | 3 elements | 10,977.6 | 1,461.0 | 7.51× faster |
| searchsorted | 3 elements | 1,233.5 | 164.0 | 7.52× faster |
| Array method: mean | 3 elements | 2,932.5 | 388.5 | 7.55× faster |
| argmax | 3 elements | 1,494.0 | 196.0 | 7.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.5 | 400.0 | 7.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,045.3 | 3,530.0 | 7.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,390.1 | 950.0 | 7.78× faster |
| diagflat | 32 elements | 4,925.6 | 632.5 | 7.79× faster |
| Output reuse: amin | 8 × 3, float64 | 2,520.0 | 320.0 | 7.88× faster |
| linspace: endpoint=False | 512 samples | 5,570.1 | 700.0 | 7.96× faster |
| Output reuse: all | 8 × 3, float64 | 2,400.0 | 300.0 | 8.00× faster |
| isposinf | 3 elements | 1,773.5 | 219.0 | 8.10× faster |
| Array protocol: repr | 1,024 int64 elements | 44,298.3 | 5,448.8 | 8.13× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,870.1 | 720.0 | 8.15× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,265.1 | 1,135.0 | 8.16× faster |
| linspace: retstep=True | 512 samples | 6,135.1 | 745.0 | 8.24× faster |
| cumsum | 3 elements | 1,783.5 | 216.5 | 8.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| linspace: dtype=int64 | 8 samples | 6,640.1 | 800.0 | 8.30× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,675.6 | 7,040.1 | 8.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,401.0 | 1,600.5 | 8.37× faster |
| prod | 3 elements | 1,692.0 | 202.0 | 8.38× faster |
| indices | 2 × 2 | 2,848.5 | 338.0 | 8.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,500.0 | 1,600.0 | 8.44× faster |
| Output reuse: any | 8 × 3, float64 | 2,450.1 | 290.0 | 8.45× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,720.0 | 440.1 | 8.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,630.1 | 660.0 | 8.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,390.0 | 280.0 | 8.54× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,640.1 | 660.0 | 8.55× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,925.6 | 6,870.1 | 8.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,435.5 | 6,220.1 | 8.59× faster |
| diagflat | 3 elements | 4,520.5 | 523.5 | 8.64× faster |
| linspace | 1,024 elements | 6,855.7 | 791.8 | 8.66× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,195.6 | 6,945.0 | 8.67× faster |
| Output reuse: all | 512 × 3, float64 | 8,700.1 | 1,000.0 | 8.70× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,700.6 | 6,515.1 | 8.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,030.6 | 6,495.1 | 8.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,050.5 | 1,600.0 | 8.78× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,915.6 | 6,800.1 | 8.81× faster |
| Arguments: unique options | 512 elements | 34,785.3 | 3,930.1 | 8.85× faster |
| Output reuse: amin | 512 × 3, float64 | 18,590.2 | 2,100.0 | 8.85× faster |
| isclose | 1,024 elements | 21,146.2 | 2,385.5 | 8.86× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,575.5 | 6,125.0 | 8.91× faster |
| round | 3 elements | 1,462.1 | 163.7 | 8.93× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,000.7 | 7,385.1 | 8.94× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,225.6 | 6,730.0 | 8.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,015.1 | 665.0 | 9.05× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,075.7 | 6,635.0 | 9.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,115.7 | 6,630.1 | 9.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,430.6 | 6,090.1 | 9.27× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,665.3 | 3,610.0 | 9.33× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,695.7 | 6,490.1 | 9.51× faster |
| tile | 1,024 elements | 4,360.5 | 457.5 | 9.53× faster |
| unique: return index | 8 elements | 5,735.0 | 590.0 | 9.72× faster |
| mean | 1,024 elements | 3,841.0 | 391.0 | 9.82× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,365.0 | 240.0 | 9.85× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,800.0 | 2,700.0 | 9.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,130.6 | 6,460.1 | 9.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,100.0 | 1,400.0 | 10.07× faster |
| cumprod | 3 elements | 1,875.3 | 185.2 | 10.13× faster |
| linspace: dtype=bool | 8 samples | 6,200.0 | 610.1 | 10.16× faster |
| amin | 3 elements | 1,716.4 | 166.8 | 10.29× faster |
| clip | 3 elements | 2,553.6 | 247.6 | 10.31× faster |
| determinant | 3 × 3 | 3,129.6 | 303.0 | 10.33× faster |
| any | 3 elements | 2,472.5 | 239.0 | 10.35× faster |
| sum | 3 elements | 1,733.1 | 166.2 | 10.43× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,560.0 | 340.0 | 10.47× faster |
| amax | 3 elements | 1,709.5 | 162.3 | 10.53× faster |
| linspace: dtype=float64 | 8 samples | 5,910.1 | 560.0 | 10.55× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,500.0 | 2,700.0 | 10.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.5 | 1,300.0 | 10.62× faster |
| linspace: retstep=True | 8 samples | 5,265.1 | 495.0 | 10.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| linalg.det | 3 × 3 | 3,406.3 | 319.2 | 10.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,050.0 | 190.0 | 10.79× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,730.0 | 340.0 | 10.97× faster |
| linspace: endpoint=False | 8 samples | 4,965.0 | 450.0 | 11.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,700.0 | 1,200.0 | 11.42× faster |
| allclose | 1,024 elements | 23,936.8 | 2,075.5 | 11.53× faster |
| any | 1,024 elements | 2,972.0 | 238.5 | 12.46× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,740.0 | 300.0 | 12.47× faster |
| nansum | 1,024 elements, finite/NaN | 8,421.6 | 657.5 | 12.81× faster |
| mean | 3 elements | 3,287.0 | 243.5 | 13.50× faster |
| unravel index | 1,024 elements | 14,706.7 | 1,074.5 | 13.69× faster |
| all | 3 elements | 2,437.9 | 170.4 | 14.31× faster |
| Output reuse: any | 512 × 3, float64 | 8,035.1 | 545.0 | 14.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,080.2 | 1,420.0 | 14.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| nansum | 3 elements, finite/NaN | 4,877.1 | 318.5 | 15.31× faster |
| Output reuse: mean | 8 × 3, float64 | 5,045.0 | 320.0 | 15.77× faster |
| argwhere | 3 elements | 3,028.4 | 191.0 | 15.86× faster |
| tile | 3 elements | 3,792.5 | 228.5 | 16.60× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 345,793.7 | 20,760.2 | 16.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.5 | 350.0 | 16.86× faster |
| roll | 1,024 elements | 9,784.6 | 574.0 | 17.05× faster |
| nanmin | 3 elements, finite/NaN | 3,282.0 | 190.0 | 17.27× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,920.0 | 330.0 | 17.94× faster |
| nanmax | 3 elements, finite/NaN | 3,327.0 | 181.0 | 18.38× faster |
| linspace | 3 elements | 5,651.9 | 307.0 | 18.41× faster |
| Array protocol: contains | 3 int64 elements | 1,846.2 | 97.8 | 18.88× faster |
| roll | 3 elements | 9,173.1 | 444.0 | 20.66× faster |
| random.randint | 3 elements | 6,406.6 | 307.0 | 20.87× faster |
| Arguments: unique equal nan | 8 elements | 10,915.2 | 520.0 | 20.99× faster |
| unique: axis=0, return counts | 512 × 2 | 232,717.4 | 10,830.1 | 21.49× faster |
| unique: return counts | 8 elements | 11,140.2 | 500.0 | 22.28× faster |
| unique: axis=0, return index | 512 × 2 | 244,982.6 | 10,780.1 | 22.73× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,200.2 | 830.0 | 23.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 269,067.9 | 11,160.2 | 24.11× faster |
| unique | 3 elements | 9,000.0 | 339.6 | 26.50× faster |
| Arguments: unique options | 8 elements | 21,790.2 | 810.0 | 26.90× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,660.3 | 800.0 | 27.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,200.0 | 500.0 | 28.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,300.0 | 500.0 | 28.60× faster |
| isclose | 3 elements | 16,669.2 | 544.0 | 30.64× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,300.0 | 500.0 | 32.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,450.0 | 500.0 | 32.90× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,355.6 | 1,100.0 | 49.41× faster |
| allclose | 3 elements | 19,640.7 | 362.0 | 54.26× faster |
| unique: axis=0, return index | 8 × 2 | 43,855.5 | 685.0 | 64.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 62,950.7 | 870.0 | 72.36× faster |
| unique: axis=0, return counts | 8 × 2 | 51,205.6 | 680.0 | 75.30× faster |
| Array protocol: repr | 3 int64 elements | 31,048.3 | 161.7 | 192.01× faster |
| coplanar | 4 points | 28,231.8 | 73.5 | 384.11× faster |
| coplanar | 1,024 points | 1,338,540.3 | 1,554.0 | 861.35× faster |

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
