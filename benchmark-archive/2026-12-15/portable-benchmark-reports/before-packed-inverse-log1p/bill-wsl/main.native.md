# nvarray full benchmark (x86_64, linux)

**2026-12-15 13:24 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1811/1997**
Median nvarray vs NumPy: **2.29× faster** · Average nvarray vs NumPy: **4.08× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| vector norm: ord=-1, axis=0 **NumPy wins** | 512 elements | 4,730.1 | 1,904,850.5 | 402.71× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 512 elements | 12,030.1 | 1,944,796.1 | 161.66× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 512 elements | 12,145.2 | 1,938,351.1 | 159.60× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 512 elements | 2,500.0 | 97,351.3 | 38.94× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 512 elements | 2,490.0 | 90,556.2 | 36.37× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 512 elements | 3,060.1 | 101,696.3 | 33.23× slower |
| vector norm: ord=inf, axis=0 **NumPy wins** | 512 elements | 3,180.1 | 97,311.3 | 30.60× slower |
| 2D vector cross product **NumPy wins** | pre-existing rows | 490.2 | 14,795.7 | 30.18× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 31,320.4 | 833,551.2 | 26.61× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 31,390.4 | 830,991.2 | 26.47× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 36,885.5 | 828,386.1 | 22.46× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 770.0 | 14,255.2 | 18.51× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 670.1 | 12,180.1 | 18.18× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 725.0 | 13,005.2 | 17.94× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 750.0 | 12,380.1 | 16.51× slower |
| vector norm: ord=0, axis=0 **NumPy wins** | 512 elements | 4,185.1 | 62,320.8 | 14.89× slower |
| vector norm: ord=-1, axis=0 **NumPy wins** | 8 elements | 3,780.1 | 35,540.5 | 9.40× slower |
| isnan **NumPy wins** | 1,024 elements | 819.5 | 7,222.1 | 8.81× slower |
| signbit **NumPy wins** | 1,024 elements | 765.5 | 6,564.1 | 8.57× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 8 elements | 4,380.0 | 36,380.5 | 8.31× slower |
| isfinite **NumPy wins** | 1,024 elements | 1,005.0 | 7,725.1 | 7.69× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 8 elements | 4,610.1 | 35,140.5 | 7.62× slower |
| maximum **NumPy wins** | 1,024 elements | 742.6 | 5,396.7 | 7.27× slower |
| minimum **NumPy wins** | 1,024 elements | 748.0 | 5,041.2 | 6.74× slower |
| isinf **NumPy wins** | 1,024 elements | 954.0 | 5,902.1 | 6.19× slower |
| Output reuse: isneginf **NumPy wins** | 512 × 3, float64 | 2,340.1 | 13,150.2 | 5.62× slower |
| true divide **NumPy wins** | 1,024 elements | 936.6 | 5,225.7 | 5.58× slower |
| divide **NumPy wins** | 1,024 elements | 931.7 | 5,191.5 | 5.57× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,210.0 | 20,805.3 | 4.94× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,290.1 | 20,915.3 | 4.88× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,355.1 | 21,130.3 | 4.85× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,365.0 | 21,105.3 | 4.84× slower |
| Output reuse: isposinf **NumPy wins** | 512 × 3, float64 | 2,720.1 | 12,890.2 | 4.74× slower |
| Output reuse: vecdot **NumPy wins** | 8 × 3, float64 | 920.0 | 3,360.0 | 3.65× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 8 × 3, float64 | 1,080.1 | 3,920.1 | 3.63× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 28,875.4 | 94,681.3 | 3.28× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 26,295.4 | 86,051.1 | 3.27× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 26,380.4 | 84,931.2 | 3.22× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 3,700.0 | 11,900.5 | 3.22× slower |
| matrix norm: ord=None, axis=(2,0) **NumPy wins** | 2 × 8 × 8, float64 | 3,720.1 | 11,855.2 | 3.19× slower |
| isneginf **NumPy wins** | 1,024 elements | 2,702.5 | 8,367.1 | 3.10× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 4,500.0 | 13,700.0 | 3.04× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 880.0 | 2,480.1 | 2.82× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 860.0 | 2,380.0 | 2.77× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 880.0 | 2,420.0 | 2.75× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 4,300.0 | 11,800.0 | 2.74× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,360.0 | 6,380.1 | 2.70× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 4,600.0 | 12,400.5 | 2.70× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 890.0 | 2,320.0 | 2.61× slower |
| ceil **NumPy wins** | 1,024 elements | 629.5 | 1,593.2 | 2.53× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,410.0 | 3,520.0 | 2.50× slower |
| floor **NumPy wins** | 1,024 elements | 652.8 | 1,598.5 | 2.45× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,420.0 | 3,400.0 | 2.39× slower |
| trunc **NumPy wins** | 1,024 elements | 839.0 | 2,005.0 | 2.39× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,350.0 | 3,180.0 | 2.36× slower |
| cross **NumPy wins** | 3 elements | 21,565.3 | 50,596.1 | 2.35× slower |
| rint **NumPy wins** | 1,024 elements | 708.0 | 1,657.5 | 2.34× slower |
| normalize **NumPy wins** | 1,024 elements | 3,257.7 | 7,535.8 | 2.31× slower |
| 3D vector cross product **NumPy wins** | pre-existing rows | 20,507.3 | 46,163.6 | 2.25× slower |
| matrix norm: ord=fro, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 3,565.0 | 7,890.1 | 2.21× slower |
| isposinf **NumPy wins** | 1,024 elements | 3,047.5 | 6,717.6 | 2.20× slower |
| matrix norm: ord=None, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 3,540.1 | 7,800.1 | 2.20× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,610.3 | 3,433.8 | 2.13× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,315.0 | 8,960.1 | 2.08× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 3,250.0 | 6,700.0 | 2.06× slower |
| fmin.different **NumPy wins** | 1,024 elements | 736.0 | 1,482.0 | 2.01× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 3,400.0 | 6,700.0 | 1.97× slower |
| 3D vector length (norm) **NumPy wins** | pre-existing rows | 1,406.6 | 2,755.7 | 1.96× slower |
| linalg.norm **NumPy wins** | 3 elements | 1,489.4 | 2,893.4 | 1.94× slower |
| 2D vector length (norm) **NumPy wins** | pre-existing rows | 1,397.5 | 2,693.1 | 1.93× slower |
| fmin **NumPy wins** | 1,024 elements | 887.0 | 1,638.0 | 1.85× slower |
| divide **NumPy wins** | 3 elements | 379.4 | 698.5 | 1.84× slower |
| 3D vector addition **NumPy wins** | pre-existing rows | 398.1 | 728.2 | 1.83× slower |
| 2D vector addition **NumPy wins** | pre-existing rows | 396.4 | 719.9 | 1.82× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,460.0 | 2,630.1 | 1.80× slower |
| true divide **NumPy wins** | 3 elements | 392.4 | 704.5 | 1.80× slower |
| fmax **NumPy wins** | 1,024 elements | 836.0 | 1,486.0 | 1.78× slower |
| add **NumPy wins** | 3 elements | 390.1 | 664.1 | 1.70× slower |
| subtract **NumPy wins** | 3 elements | 389.1 | 660.8 | 1.70× slower |
| multiply **NumPy wins** | 3 elements | 397.0 | 673.2 | 1.70× slower |
| 3D vector component-wise division **NumPy wins** | pre-existing rows | 388.0 | 657.5 | 1.69× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,460.6 | 4,153.6 | 1.69× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,350.0 | 2,270.0 | 1.68× slower |
| 2D vector component-wise division **NumPy wins** | pre-existing rows | 402.7 | 654.7 | 1.63× slower |
| around.decimals **NumPy wins** | 1,024 elements | 4,484.6 | 7,254.1 | 1.62× slower |
| round.decimals **NumPy wins** | 1,024 elements | 4,501.1 | 7,236.1 | 1.61× slower |
| 2D vector component-wise multiplication **NumPy wins** | pre-existing rows | 397.5 | 629.3 | 1.58× slower |
| 3D vector component-wise multiplication **NumPy wins** | pre-existing rows | 398.7 | 629.2 | 1.58× slower |
| remainder **NumPy wins** | 3 elements | 409.5 | 640.9 | 1.57× slower |
| 2D vector subtraction **NumPy wins** | pre-existing rows | 398.6 | 621.9 | 1.56× slower |
| power **NumPy wins** | 3 elements | 433.9 | 672.9 | 1.55× slower |
| 3D vector subtraction **NumPy wins** | pre-existing rows | 401.7 | 621.8 | 1.55× slower |
| mod **NumPy wins** | 3 elements | 417.5 | 645.3 | 1.55× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,850.0 | 2,850.0 | 1.54× slower |
| pow **NumPy wins** | 3 elements | 433.1 | 664.0 | 1.53× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,395.1 | 18,535.2 | 1.50× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,420.1 | 19,625.3 | 1.46× slower |
| vecdot **NumPy wins** | 1,024 elements | 913.5 | 1,328.5 | 1.45× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 2,883.1 | 4,160.4 | 1.44× slower |
| normalize **NumPy wins** | 3 elements | 2,359.5 | 3,396.2 | 1.44× slower |
| Output reuse: logical xor **NumPy wins** | 8 × 3, float64 | 1,770.0 | 2,545.0 | 1.44× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,088.3 | 1,534.4 | 1.41× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,110.2 | 15,640.2 | 1.41× slower |
| cross **NumPy wins** | 1,024 × 3 | 29,326.4 | 41,134.5 | 1.40× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,690.0 | 2,370.0 | 1.40× slower |
| vecdot **NumPy wins** | 3 elements | 714.0 | 992.5 | 1.39× slower |
| Output reuse: logical and **NumPy wins** | 8 × 3, float64 | 1,720.0 | 2,390.0 | 1.39× slower |
| 3D vector normalization **NumPy wins** | pre-existing rows | 2,362.8 | 3,209.9 | 1.36× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,120.0 | 5,550.1 | 1.35× slower |
| maximum **NumPy wins** | 3 elements | 407.8 | 542.5 | 1.33× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,535.1 | 2,040.0 | 1.33× slower |
| 2D vector normalization **NumPy wins** | pre-existing rows | 2,369.6 | 3,141.7 | 1.33× slower |
| Output reuse: logical or **NumPy wins** | 8 × 3, float64 | 1,800.0 | 2,370.0 | 1.32× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,210.1 | 5,510.1 | 1.31× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 512 × 3, float64 | 4,635.1 | 6,020.1 | 1.30× slower |
| subtract **NumPy wins** | 1,024 elements | 731.7 | 937.9 | 1.28× slower |
| Output reuse: logical or **NumPy wins** | 512 × 3, float64 | 3,130.0 | 4,005.1 | 1.28× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,310.1 | 5,515.1 | 1.28× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,370.1 | 5,580.1 | 1.28× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 714.5 | 910.5 | 1.27× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 707.8 | 900.5 | 1.27× slower |
| add **NumPy wins** | 1,024 elements | 745.6 | 947.7 | 1.27× slower |
| minimum **NumPy wins** | 3 elements | 410.4 | 520.9 | 1.27× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 710.1 | 899.0 | 1.27× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 715.1 | 903.8 | 1.26× slower |
| Output reuse: vecdot **NumPy wins** | 512 × 3, float64 | 4,425.0 | 5,540.1 | 1.25× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 8 elements | 1,930.0 | 2,415.1 | 1.25× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 817.4 | 1,007.9 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,300.0 | 19,900.0 | 1.22× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 759.1 | 915.4 | 1.21× slower |
| Output reuse: logical and **NumPy wins** | 512 × 3, float64 | 3,675.0 | 4,430.0 | 1.21× slower |
| Array method: min **NumPy wins** | 1,024 elements | 860.9 | 1,030.5 | 1.20× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 8 elements | 1,975.0 | 2,360.0 | 1.19× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 756.7 | 903.7 | 1.19× slower |
| right shift **NumPy wins** | 1,024 elements | 843.9 | 999.9 | 1.18× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 761.1 | 899.4 | 1.18× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 8 elements | 2,280.1 | 2,690.0 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,150.1 | 7,240.1 | 1.18× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,800.0 | 17,400.5 | 1.18× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 760.4 | 890.7 | 1.17× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,800.0 | 17,301.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,200.0 | 20,100.0 | 1.17× slower |
| multiply **NumPy wins** | 1,024 elements | 832.0 | 972.1 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,950.5 | 19,700.0 | 1.16× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,400.0 | 25,901.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,200.0 | 19,800.0 | 1.15× slower |
| log10 **NumPy wins** | 1,024 elements | 9,886.1 | 11,303.6 | 1.14× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 2,500.0 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 21,650.5 | 24,401.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,000.0 | 24,700.5 | 1.12× slower |
| argmin **NumPy wins** | 1,024 elements | 1,615.0 | 1,812.5 | 1.12× slower |
| Array method: max **NumPy wins** | 1,024 elements | 872.5 | 976.8 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,200.0 | 17,000.0 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,601.0 | 17,350.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,200.0 | 16,900.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,800.0 | 17,350.5 | 1.10× slower |
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, float64, reversed | 12,400.0 | 13,600.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,800.0 | 24,801.0 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,600.0 | 16,800.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,600.0 | 16,800.0 | 1.08× slower |
| argmax **NumPy wins** | 1,024 elements | 1,604.5 | 1,696.0 | 1.06× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,900.0 | 1.06× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,410.2 | 17,290.3 | 1.05× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,390.1 | 3,560.1 | 1.05× slower |
| 2D vector component-wise division **NumPy wins** | existing row, tuple as left operand | 722.3 | 754.5 | 1.04× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,520.0 | 1,580.0 | 1.04× slower |
| sqrt out **NumPy wins** | 512 elements | 840.0 | 870.0 | 1.04× slower |
| 2D vector component-wise division **NumPy wins** | existing row, tuple as right operand | 724.2 | 749.3 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 124.0 | 1.03× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,563.3 | 1,615.4 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 124.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.5 | 124.0 | 1.03× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 635.1 | 651.7 | 1.03× slower |
| left shift **NumPy wins** | 1,024 elements | 704.7 | 719.7 | 1.02× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,630.1 | 2,680.0 | 1.02× slower |
| 3D vector component-wise division **NumPy wins** | existing row, tuple as left operand | 749.9 | 762.6 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,300.0 | 22,500.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 14,191.2 | 14,287.7 | 1.01× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,670.0 | 1,680.0 | 1.01× slower |
| 3D vector component-wise division **NumPy wins** | existing row, tuple as right operand | 756.7 | 760.6 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 14,232.2 | 14,301.2 | 1.00× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,500.0 | 22,600.0 | 1.00× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 618.3 | 619.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 77.9 | 78.0 | 1.00× slower |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| Array protocol: len | 3 int64 elements | 77.9 | 77.7 | 1.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 46,001.0 | 45,400.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 16,645.2 | 16,385.2 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 115,386.5 | 113,150.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 30,800.0 | 30,100.5 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,615.4 | 27,945.4 | 1.02× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 410.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,810.2 | 11,495.1 | 1.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 723.2 | 703.4 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 266.6 | 259.3 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 21,400.3 | 20,760.3 | 1.03× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,450.0 | 1,405.0 | 1.03× faster |
| arcsinh | 1,024 elements | 20,373.3 | 19,739.8 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 15,801.0 | 15,300.0 | 1.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,550.0 | 1,500.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,300.0 | 30,200.0 | 1.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 724.0 | 697.4 | 1.04× faster |
| Array method: tolist | 1,024 elements | 24,719.4 | 23,795.3 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 7,250.1 | 6,975.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,450.0 | 17,700.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,830.3 | 19,975.3 | 1.04× faster |
| operator.left shift | 1,024 elements | 749.0 | 717.0 | 1.04× faster |
| linalg.det | 32 × 32 | 10,285.6 | 9,840.0 | 1.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 723.8 | 691.3 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,401.0 | 16,600.0 | 1.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 47,501.0 | 45,250.5 | 1.05× faster |
| Array method: tolist | 3 elements | 203.7 | 194.0 | 1.05× faster |
| sinh | 1,024 elements | 13,022.2 | 12,388.2 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 9,035.2 | 8,585.1 | 1.05× faster |
| integer operator.equal | 1,024 elements, int64 | 698.9 | 662.9 | 1.05× faster |
| 2D vector addition | existing row, tuple as right operand | 730.8 | 693.1 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,200.2 | 9,670.2 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 12,700.5 | 1.06× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,490.0 | 2,360.0 | 1.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 3,600.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,000.0 | 16,100.0 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 18,800.5 | 17,800.5 | 1.06× faster |
| 3D vector addition | existing row, tuple as right operand | 749.0 | 708.4 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 141,940.8 | 134,160.7 | 1.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,655.1 | 8,180.1 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,090.1 | 8,580.1 | 1.06× faster |
| Output reuse: isinf | 8 × 3, float64 | 445.0 | 420.0 | 1.06× faster |
| log1p | 1,024 elements | 7,901.1 | 7,454.6 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,301.0 | 15,350.5 | 1.06× faster |
| determinant | 32 × 32 | 10,302.6 | 9,701.6 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 15,900.0 | 1.06× faster |
| less equal | 1,024 elements | 582.9 | 548.4 | 1.06× faster |
| greater | 1,024 elements | 596.7 | 560.3 | 1.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 1,500.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,200.0 | 16,100.5 | 1.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 749.3 | 700.9 | 1.07× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 890.5 | 832.4 | 1.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.0 | 420.0 | 1.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 753.2 | 702.0 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,101.0 | 15,900.0 | 1.08× faster |
| arcsin | 1,024 elements | 7,001.6 | 6,507.6 | 1.08× faster |
| integer operator.not equal | 1,024 elements, int64 | 726.8 | 675.0 | 1.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 733.4 | 681.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,400.2 | 8,715.1 | 1.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,050.0 | 13,000.0 | 1.08× faster |
| arcsin | 3 elements | 465.5 | 430.0 | 1.08× faster |
| Array method: transpose | 3 elements | 346.5 | 320.0 | 1.08× faster |
| arctan2 | 1,024 elements | 15,083.7 | 13,893.2 | 1.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 914.3 | 842.0 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 13,900.0 | 12,800.0 | 1.09× faster |
| arctan | 1,024 elements | 6,960.1 | 6,399.6 | 1.09× faster |
| degrees | 3 elements | 345.1 | 316.6 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 109,931.9 | 100,820.8 | 1.09× faster |
| less | 1,024 elements | 582.5 | 534.1 | 1.09× faster |
| rad2deg | 3 elements | 351.6 | 322.0 | 1.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 762.4 | 697.5 | 1.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.1 | 740.0 | 1.09× faster |
| sign | 1,024 elements | 1,197.8 | 1,091.7 | 1.10× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 15,201.0 | 1.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,290.2 | 7,540.1 | 1.10× faster |
| integer minimum | 1,024 elements, int64 | 777.1 | 706.1 | 1.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 759.4 | 689.1 | 1.10× faster |
| exp | 1,024 elements | 6,039.1 | 5,478.6 | 1.10× faster |
| equal | 1,024 elements | 593.1 | 538.0 | 1.10× faster |
| random.uniform | 1,024 elements | 8,173.6 | 7,403.6 | 1.10× faster |
| not equal | 1,024 elements | 602.6 | 544.1 | 1.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 14,401.0 | 13,000.0 | 1.11× faster |
| divmod | 1,024 elements | 9,134.0 | 8,240.3 | 1.11× faster |
| logical not | 1,024 elements | 1,085.3 | 979.1 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: transpose | 1,024 elements | 352.0 | 316.0 | 1.11× faster |
| sinh | 3 elements | 475.0 | 426.0 | 1.12× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 20,900.0 | 18,700.0 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 11,335.1 | 10,130.1 | 1.12× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 898.9 | 801.9 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,501.0 | 14,701.0 | 1.12× faster |
| expm1 | 1,024 elements | 6,229.6 | 5,544.6 | 1.12× faster |
| arccos | 1,024 elements | 6,506.6 | 5,789.7 | 1.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 1,600.5 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 1,600.0 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 1,600.0 | 1.12× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| expm1 | 3 elements | 454.0 | 403.0 | 1.13× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,200.0 | 11,700.0 | 1.13× faster |
| sin | 1,024 elements | 6,359.0 | 5,634.9 | 1.13× faster |
| Output reuse: log | 512 × 3, float64 | 7,480.1 | 6,620.1 | 1.13× faster |
| bincount | 1,024 elements | 1,257.0 | 1,112.0 | 1.13× faster |
| Output reuse: square | 512 × 3, float64 | 850.0 | 750.0 | 1.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 901.0 | 793.3 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 88,284.1 | 77,685.0 | 1.14× faster |
| greater equal | 1,024 elements | 613.4 | 539.0 | 1.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 13,700.0 | 12,000.0 | 1.14× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 14,100.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 490.0 | 1.14× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 18,100.0 | 1.14× faster |
| log10 | 3 elements | 464.5 | 406.0 | 1.14× faster |
| mod | 1,024 elements | 7,464.9 | 6,522.7 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 406.0 | 354.5 | 1.15× faster |
| Output reuse: exp | 8 × 3, float64 | 530.0 | 460.0 | 1.15× faster |
| 2D vector addition | indexed row, tuple as right operand | 908.6 | 788.4 | 1.15× faster |
| Output reuse: cos | 512 × 3, float64 | 8,590.1 | 7,450.1 | 1.15× faster |
| integer maximum | 1,024 elements, int64 | 803.7 | 696.3 | 1.15× faster |
| Output reuse: sinh | 8 × 3, float64 | 670.0 | 580.0 | 1.16× faster |
| log | 3 elements | 454.0 | 392.5 | 1.16× faster |
| tan | 1,024 elements | 8,970.9 | 7,755.1 | 1.16× faster |
| sin out | 512 elements | 3,390.1 | 2,930.1 | 1.16× faster |
| around | 1,024 elements | 1,914.0 | 1,653.0 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 12,000.5 | 1.16× faster |
| Output reuse: arctan | 8 × 3, float64 | 545.0 | 470.0 | 1.16× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,415.0 | 2,945.0 | 1.16× faster |
| 3D vector addition | indexed row, tuple as left operand | 922.5 | 795.4 | 1.16× faster |
| 2D vector addition | indexed row, tuple as left operand | 925.9 | 797.6 | 1.16× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 927.3 | 798.7 | 1.16× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 465.0 | 1.16× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 919.9 | 791.1 | 1.16× faster |
| 2D vector addition | existing row, tuple as left operand | 813.4 | 699.0 | 1.16× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,700.2 | 6,615.1 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.5 | 1.17× faster |
| arcsinh | 3 elements | 507.0 | 433.5 | 1.17× faster |
| Array method: tobytes | 3 elements | 148.8 | 127.1 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 850.0 | 1.18× faster |
| interp | 1,024 elements | 6,280.6 | 5,335.1 | 1.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 943.2 | 797.6 | 1.18× faster |
| 3D vector addition | existing row, tuple as left operand | 833.3 | 704.0 | 1.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 931.0 | 786.3 | 1.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,700.0 | 1.19× faster |
| log2 | 3 elements | 465.5 | 392.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 437.1 | 367.9 | 1.19× faster |
| cos | 1,024 elements | 6,535.5 | 5,500.5 | 1.19× faster |
| Output reuse: log10 | 8 × 3, float64 | 620.0 | 520.0 | 1.19× faster |
| exp | 3 elements | 474.0 | 397.5 | 1.19× faster |
| Output reuse: square | 8 × 3, float64 | 430.0 | 360.0 | 1.19× faster |
| remainder | 1,024 elements | 7,833.7 | 6,547.5 | 1.20× faster |
| log | 1,024 elements | 6,816.6 | 5,685.6 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,400.0 | 12,000.0 | 1.20× faster |
| Output reuse: log2 | 8 × 3, float64 | 540.0 | 450.0 | 1.20× faster |
| Array method: ravel | 3 elements | 166.4 | 138.6 | 1.20× faster |
| arctan | 3 elements | 488.5 | 406.5 | 1.20× faster |
| round | 1,024 elements | 1,924.6 | 1,600.4 | 1.20× faster |
| Array method: reshape | 1,024 elements | 242.6 | 201.7 | 1.20× faster |
| Output reuse: log1p | 8 × 3, float64 | 590.0 | 490.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,800.0 | 1.21× faster |
| 3D vector addition | indexed row, tuple as right operand | 964.5 | 792.1 | 1.22× faster |
| log2 | 1,024 elements | 7,140.1 | 5,863.1 | 1.22× faster |
| Output reuse: log | 8 × 3, float64 | 550.0 | 450.0 | 1.22× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,041.8 | 848.1 | 1.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 1,300.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 172.4 | 139.8 | 1.23× faster |
| unique | 1,024 elements | 11,950.2 | 9,688.1 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| floor divide | 1,024 elements | 8,381.2 | 6,777.7 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 232.5 | 188.0 | 1.24× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,040.0 | 839.8 | 1.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 750.0 | 1.24× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Output reuse: greater | 512 × 3, float64 | 920.0 | 740.0 | 1.24× faster |
| trunc | 3 elements | 496.0 | 397.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 200.0 | 160.0 | 1.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,000.3 | 798.4 | 1.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,022.5 | 814.1 | 1.26× faster |
| Array method: astype | 3 elements | 366.9 | 291.8 | 1.26× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,695.1 | 4,510.1 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 3,800.5 | 1.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,710.1 | 2,930.0 | 1.27× faster |
| Output reuse: less | 512 × 3, float64 | 955.0 | 750.0 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,900.0 | 1.28× faster |
| Output reuse: equal | 512 × 3, float64 | 970.0 | 760.0 | 1.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| zeros | 1,024 elements | 300.0 | 232.7 | 1.29× faster |
| Output reuse: less equal | 512 × 3, float64 | 955.1 | 740.0 | 1.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,825.1 | 2,960.0 | 1.29× faster |
| Output reuse: floor divide | 8 × 3, float64 | 840.0 | 650.0 | 1.29× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,410.0 | 1,090.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 1,700.0 | 1.29× faster |
| std | 3 elements | 11,513.1 | 8,881.6 | 1.30× faster |
| squeeze | 1 × 3 | 393.5 | 303.5 | 1.30× faster |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 725.0 | 1.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.1 | 740.0 | 1.30× faster |
| floor divide | 3 elements | 412.1 | 316.6 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,600.0 | 1.31× faster |
| Arguments: bincount weights | 512 elements | 1,045.1 | 800.0 | 1.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 1,300.0 | 1.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,365.2 | 14,774.2 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 3,700.0 | 1.32× faster |
| nvarray | 3 elements | 201.7 | 151.9 | 1.33× faster |
| flip | 3 elements | 610.0 | 456.5 | 1.34× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Array method: reshape | 3 elements | 241.4 | 177.4 | 1.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,200.0 | 9,700.0 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: remainder | 8 × 3, float64 | 820.0 | 600.0 | 1.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,150.0 | 9,600.0 | 1.37× faster |
| log1p | 3 elements | 555.5 | 405.0 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 440.0 | 320.0 | 1.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,300.0 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,470.0 | 1,060.0 | 1.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 381.4 | 274.3 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,490.0 | 1,070.1 | 1.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,455.1 | 2,480.0 | 1.39× faster |
| std | 1,024 elements | 14,113.2 | 10,124.6 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 3,800.0 | 1.39× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,790.8 | 14,165.7 | 1.40× faster |
| squared distance | 1,024 elements | 1,650.7 | 1,178.9 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 620.0 | 440.0 | 1.41× faster |
| fromiter | 1,024 elements | 21,077.8 | 14,952.7 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 3,900.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| ptp | 1,024 elements | 3,501.0 | 2,451.5 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,230.0 | 1,560.0 | 1.43× faster |
| isinf | 3 elements | 677.0 | 473.5 | 1.43× faster |
| empty | 1,024 elements | 225.7 | 157.8 | 1.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,300.0 | 7,900.0 | 1.43× faster |
| zeros | 3 elements | 199.1 | 139.1 | 1.43× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,260.1 | 880.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.5 | 3,700.0 | 1.43× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,020.0 | 710.0 | 1.44× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,045.1 | 2,810.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 10,430.1 | 7,190.1 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,550.0 | 1.45× faster |
| empty | 3 elements | 199.6 | 137.3 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: power | 8 × 3, float64 | 990.0 | 680.0 | 1.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 3,700.0 | 1.46× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| float64 | scalar 3 | 191.5 | 130.0 | 1.47× faster |
| concatenate | 1,024 elements | 1,211.5 | 821.5 | 1.47× faster |
| float64 | scalar 1,024 | 191.5 | 129.5 | 1.48× faster |
| concatenate | 3 elements | 720.0 | 486.5 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 3,100.0 | 1.48× faster |
| Array method: copy | 3 elements | 275.1 | 185.3 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,400.0 | 4,300.0 | 1.49× faster |
| logical and | 3 elements | 396.9 | 266.5 | 1.49× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,550.1 | 1,040.0 | 1.49× faster |
| flip | 1,024 elements | 637.5 | 426.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 450.0 | 300.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,655.0 | 2,430.0 | 1.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,600.0 | 1,060.0 | 1.51× faster |
| square | 1,024 elements | 821.0 | 543.0 | 1.51× faster |
| integer multiply | 1,024 elements, int64 | 869.0 | 572.6 | 1.52× faster |
| Array method: prod | 1,024 elements | 2,030.0 | 1,337.0 | 1.52× faster |
| integer operator.multiply | 1,024 elements, int64 | 801.9 | 527.9 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,500.0 | 1.52× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,600.0 | 1,710.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 1,900.0 | 1.53× faster |
| Output reuse: arccos | 8 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 3,000.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 2,670.0 | 1,740.0 | 1.53× faster |
| square | 3 elements | 582.5 | 378.0 | 1.54× faster |
| iterable | 3 elements | 202.0 | 131.0 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,420.0 | 920.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| Array method: flatten | 3 elements | 277.8 | 179.6 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,350.5 | 4,100.0 | 1.55× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| iterable | 1,024 elements | 203.5 | 131.0 | 1.55× faster |
| Array method: astype | 1,024 elements | 859.0 | 552.3 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| where(condition): 1d | 8 elements | 420.0 | 270.0 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 780.0 | 500.0 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| Output reuse: floor | 8 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| clip | 1,024 elements | 3,200.8 | 2,035.8 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,675.2 | 7,420.1 | 1.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,600.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| atleast 1d | 1,024 elements | 381.5 | 240.5 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 1,100.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,700.0 | 1.59× faster |
| atleast 1d | 3 elements | 384.0 | 240.5 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| random.seed | seed value | 1,704.0 | 1,062.5 | 1.60× faster |
| Arguments: astype dtype | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: invert | 512 × 3, int64 | 820.0 | 510.1 | 1.61× faster |
| array | 3 elements | 357.6 | 222.3 | 1.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 885.0 | 550.0 | 1.61× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,280.0 | 795.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,800.5 | 3,600.0 | 1.61× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 6,000.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,701.0 | 6,000.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 650.0 | 400.0 | 1.62× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,425.1 | 2,720.0 | 1.63× faster |
| squared distance | 3 elements | 1,127.2 | 692.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 6,000.0 | 1.63× faster |
| Output reuse: cos | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| take | 1,024 elements | 2,413.0 | 1,473.0 | 1.64× faster |
| copysign | 3 elements | 426.0 | 260.0 | 1.64× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 59,340.8 | 36,200.5 | 1.64× faster |
| 3D vector squared distance | pre-existing rows | 1,084.6 | 661.6 | 1.64× faster |
| var | 1,024 elements | 12,665.2 | 7,722.6 | 1.64× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,165.0 | 710.0 | 1.64× faster |
| 2D vector squared distance | pre-existing rows | 1,078.2 | 657.1 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 5,850.0 | 1.64× faster |
| hypot | 1,024 elements | 9,724.7 | 5,924.9 | 1.64× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,040.0 | 630.0 | 1.65× faster |
| deg2rad | 3 elements | 374.1 | 226.1 | 1.65× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 60,410.8 | 36,500.5 | 1.66× faster |
| isnan | 3 elements | 458.5 | 277.0 | 1.66× faster |
| radians | 3 elements | 354.9 | 214.3 | 1.66× faster |
| bincount | 3 elements | 410.5 | 247.5 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,150.5 | 2,500.5 | 1.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,180.1 | 710.0 | 1.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place power | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,150.0 | 690.0 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,150.0 | 690.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,800.0 | 13,050.5 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,900.0 | 13,100.0 | 1.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,360.0 | 1,410.0 | 1.67× faster |
| fabs | 3 elements | 457.5 | 273.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 3,400.0 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,123.6 | 3,054.9 | 1.68× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,040.0 | 620.0 | 1.68× faster |
| logical or | 1,024 elements | 1,560.9 | 930.4 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,700.0 | 13,501.0 | 1.68× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,050.0 | 2,400.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,000.0 | 13,600.0 | 1.69× faster |
| var | 3 elements | 11,099.1 | 6,560.1 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,200.5 | 13,700.5 | 1.69× faster |
| bitwise xor | 1,024 elements | 688.8 | 406.6 | 1.69× faster |
| frombuffer.writable | 3 elements | 295.5 | 173.5 | 1.70× faster |
| fmin | 3 elements | 446.5 | 262.0 | 1.70× faster |
| integer subtract | 1,024 elements, int64 | 724.2 | 424.8 | 1.70× faster |
| nvarray | 1,024 elements | 331.8 | 194.3 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 693.3 | 404.8 | 1.71× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,450.5 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,655.1 | 6,790.1 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,350.5 | 13,600.0 | 1.72× faster |
| Arguments: transpose axes | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 1,100.0 | 640.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,650.5 | 12,000.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,650.0 | 2,700.0 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 8,800.5 | 5,100.0 | 1.73× faster |
| frombuffer.writable | 1,024 elements | 297.0 | 172.0 | 1.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,650.5 | 13,100.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,800.5 | 11,450.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.0 | 11,850.5 | 1.73× faster |
| integer abs | 1,024 elements, int64 | 669.0 | 386.2 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| rint | 3 elements | 392.5 | 225.5 | 1.74× faster |
| empty like | 3 elements | 375.5 | 215.5 | 1.74× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 3,900.5 | 1.74× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,701.0 | 13,000.0 | 1.75× faster |
| signbit | 3 elements | 441.0 | 252.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| where(condition): 1d | 512 elements | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,000.0 | 11,400.0 | 1.75× faster |
| logical and | 1,024 elements | 1,572.2 | 896.1 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,300.0 | 5,300.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,300.0 | 10,400.0 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 755.1 | 428.4 | 1.76× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| logical xor | 3 elements | 405.8 | 229.9 | 1.77× faster |
| integer operator.absolute | 1,024 elements, int64 | 698.7 | 395.4 | 1.77× faster |
| sin out | 8 elements | 460.0 | 260.0 | 1.77× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 785.6 | 443.0 | 1.77× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 1,800.0 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 890.0 | 500.1 | 1.78× faster |
| bitwise or | 1,024 elements | 690.5 | 387.1 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| cos | 3 elements | 361.8 | 202.3 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,300.0 | 5,200.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,600.5 | 10,950.5 | 1.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 72,131.0 | 40,195.5 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 768.2 | 428.0 | 1.79× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 65,580.9 | 36,525.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| Arguments: fromiter count | 8 Python integers | 900.0 | 500.0 | 1.80× faster |
| atleast 2d | 3 elements | 719.5 | 399.5 | 1.80× faster |
| column stack | 1,024 elements | 3,352.5 | 1,859.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,600.0 | 10,300.0 | 1.81× faster |
| isfinite | 3 elements | 464.0 | 256.5 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,900.0 | 2,700.0 | 1.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,180.0 | 650.0 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 330.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,550.5 | 11,300.0 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 4,654.9 | 2,554.6 | 1.82× faster |
| bitwise and | 1,024 elements | 697.9 | 382.5 | 1.82× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,680.2 | 6,400.1 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 230.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 3,600.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 3,600.0 | 1.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,220.5 | 16,980.3 | 1.84× faster |
| fmax | 3 elements | 485.0 | 263.5 | 1.84× faster |
| integer negative | 1,024 elements, int64 | 612.6 | 332.1 | 1.84× faster |
| atleast 2d | 1,024 elements | 715.0 | 387.5 | 1.85× faster |
| Output reuse: stack | 512 × 3, float64 | 7,560.1 | 4,080.1 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,600.0 | 4,100.0 | 1.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 985.0 | 530.0 | 1.86× faster |
| integer operator.add | 1,024 elements, int64 | 776.6 | 417.4 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,350.5 | 1,800.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 3,700.0 | 1.86× faster |
| prod | 1,024 elements | 3,276.5 | 1,756.0 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 750.0 | 1.87× faster |
| logical or | 3 elements | 396.0 | 212.0 | 1.87× faster |
| fromiter | 3 elements | 759.5 | 406.5 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,300.0 | 2,300.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 2,100.5 | 1.90× faster |
| sqrt out | 8 elements | 420.0 | 220.0 | 1.91× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| where(condition): 2d | 512 × 2 | 5,010.1 | 2,620.1 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 765.1 | 400.0 | 1.91× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| negative | 1,024 elements | 592.9 | 309.9 | 1.91× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,330.4 | 694.3 | 1.92× faster |
| amin | 1,024 elements | 2,052.3 | 1,070.1 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,500.0 | 1.92× faster |
| empty like | 1,024 elements | 393.0 | 204.0 | 1.93× faster |
| integer add | 1,024 elements, int64 | 716.7 | 371.8 | 1.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,900.5 | 12,900.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,100.5 | 10,400.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,050.5 | 10,350.5 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| around.decimals | 3 elements | 3,159.5 | 1,630.0 | 1.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,050.5 | 12,900.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,050.0 | 2,600.0 | 1.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 350.0 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 700.0 | 360.0 | 1.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 360.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| isscalar | 1,024 elements | 778.5 | 399.5 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 390.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,500.0 | 10,000.0 | 1.95× faster |
| integer operator.negative | 1,024 elements, int64 | 628.0 | 321.9 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.5 | 2,200.0 | 1.95× faster |
| Output reuse: concatenate | 8 × 3, float64 | 880.0 | 450.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: abs | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| frombuffer | 3 elements | 342.5 | 175.0 | 1.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,300.0 | 12,400.0 | 1.96× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,771.2 | 3,956.3 | 1.96× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,295.0 | 1,675.0 | 1.97× faster |
| round.decimals | 3 elements | 3,132.0 | 1,590.5 | 1.97× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 770.0 | 390.0 | 1.97× faster |
| ndim | 3 elements | 313.5 | 158.5 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,600.5 | 9,900.0 | 1.98× faster |
| matmul | 1,024 elements | 914.6 | 461.9 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 5,200.0 | 1.98× faster |
| ndim | 1,024 elements | 314.0 | 158.5 | 1.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,600.0 | 12,400.0 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,910.1 | 961.1 | 1.99× faster |
| bitwise not | 1,024 elements | 569.9 | 286.1 | 1.99× faster |
| amax | 1,024 elements | 1,925.5 | 963.7 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 450.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 580.0 | 290.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.5 | 4,900.0 | 2.00× faster |
| frombuffer | 1,024 elements | 344.5 | 171.5 | 2.01× faster |
| Array method: copy | 1,024 elements | 480.9 | 239.0 | 2.01× faster |
| invert | 1,024 elements | 663.4 | 329.4 | 2.01× faster |
| arctan2 | 3 elements | 436.4 | 216.4 | 2.02× faster |
| size | 3 elements | 359.0 | 178.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,700.0 | 5,300.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.0 | 2,600.0 | 2.02× faster |
| in-place mod | 1,024 elements | 9,100.0 | 4,500.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,450.0 | 2,200.0 | 2.02× faster |
| integer power | 1,024 elements, int64 | 1,923.1 | 950.3 | 2.02× faster |
| fmin.different | 3 elements | 382.0 | 188.5 | 2.03× faster |
| Arguments: transpose axes | 8 × 3, float64 | 750.0 | 370.0 | 2.03× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| bitwise invert | 1,024 elements | 574.5 | 283.1 | 2.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,950.5 | 4,900.0 | 2.03× faster |
| size | 1,024 elements | 359.5 | 177.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,800.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,750.5 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,550.0 | 13,000.0 | 2.04× faster |
| integer greater | 3 elements, int64 | 420.7 | 205.9 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| greater | 3 elements | 405.3 | 198.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,780.1 | 1,355.0 | 2.05× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 370.0 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 395.5 | 192.5 | 2.05× faster |
| arange | 3 elements | 442.4 | 215.0 | 2.06× faster |
| dot | 1,024 elements | 724.8 | 351.5 | 2.06× faster |
| diagonal | 1 × 3 | 1,006.5 | 487.5 | 2.06× faster |
| Output reuse: take | 8 × 3, float64 | 1,880.0 | 910.0 | 2.07× faster |
| repeat | 1,024 elements | 3,187.0 | 1,542.5 | 2.07× faster |
| sin | 3 elements | 364.6 | 176.4 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,900.5 | 13,000.0 | 2.07× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| Array method: flatten | 1,024 elements | 495.2 | 239.0 | 2.07× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.5 | 700.0 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,950.5 | 12,500.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,400.0 | 2.08× faster |
| tan | 3 elements | 386.8 | 185.3 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 11,100.0 | 5,300.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.5 | 2,100.0 | 2.10× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 860.0 | 410.0 | 2.10× faster |
| right shift | 3 elements | 385.8 | 183.9 | 2.10× faster |
| isscalar | 3 elements | 836.5 | 398.5 | 2.10× faster |
| diagonal | 32 × 32 | 1,025.5 | 488.5 | 2.10× faster |
| integer divide | 1,024 elements, int64 | 2,349.3 | 1,113.3 | 2.11× faster |
| bitwise or | 3 elements | 383.3 | 181.5 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,400.5 | 10,600.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,600.0 | 2.12× faster |
| Arguments: take clip | 8 × 3, float64 | 1,460.0 | 690.0 | 2.12× faster |
| 2D vector absolute value | pre-existing rows | 343.4 | 162.2 | 2.12× faster |
| integer true divide | 1,024 elements, int64 | 2,348.6 | 1,108.4 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.5 | 12,300.5 | 2.12× faster |
| integer multiply | 3 elements, int64 | 397.7 | 187.2 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 320.0 | 2.12× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 320.0 | 2.12× faster |
| random.randint | 1,024 elements | 13,584.7 | 6,392.1 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.0 | 11,100.0 | 2.13× faster |
| bitwise and | 3 elements | 387.3 | 181.9 | 2.13× faster |
| 3D vector absolute value | pre-existing rows | 346.1 | 162.4 | 2.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,445.1 | 2,085.1 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 750.0 | 2.13× faster |
| absolute | 1,024 elements | 638.6 | 299.2 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.0 | 2.14× faster |
| integer subtract | 3 elements, int64 | 395.1 | 184.9 | 2.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 360.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,750.5 | 11,100.0 | 2.14× faster |
| integer remainder | 1,024 elements, int64 | 7,322.7 | 3,419.5 | 2.14× faster |
| integer pow | 3 elements, int64 | 388.8 | 181.5 | 2.14× faster |
| sign | 3 elements | 370.2 | 172.8 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| interp.periodic | 1,024 elements | 37,483.5 | 17,490.7 | 2.14× faster |
| operator.xor | 1,024 elements | 801.6 | 373.9 | 2.14× faster |
| equal | 3 elements | 400.5 | 186.5 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,650.0 | 11,000.0 | 2.15× faster |
| Arguments: tobytes order | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,800.0 | 10,600.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,801.0 | 10,600.0 | 2.15× faster |
| ceil | 3 elements | 383.6 | 178.3 | 2.15× faster |
| operator.divmod | 3 elements | 1,005.6 | 466.6 | 2.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| integer power | 3 elements, int64 | 390.6 | 180.9 | 2.16× faster |
| integer abs | 3 elements, int64 | 363.7 | 168.4 | 2.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 2,500.0 | 2.16× faster |
| integer equal | 3 elements, int64 | 394.6 | 182.4 | 2.16× faster |
| not equal | 3 elements | 404.5 | 186.9 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,950.5 | 10,600.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| less equal | 3 elements | 424.5 | 195.8 | 2.17× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,841.0 | 3,616.2 | 2.17× faster |
| less | 3 elements | 397.5 | 183.1 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,060.1 | 2,330.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 366.0 | 168.4 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 5,000.0 | 2,300.0 | 2.17× faster |
| integer add | 3 elements, int64 | 386.9 | 177.8 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,950.0 | 11,000.0 | 2.18× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 610.0 | 280.1 | 2.18× faster |
| logical not | 3 elements | 351.6 | 161.2 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.5 | 2,200.0 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| integer mod | 1,024 elements, int64 | 7,442.9 | 3,401.0 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,600.0 | 2,100.0 | 2.19× faster |
| integer less equal | 3 elements, int64 | 418.2 | 190.9 | 2.19× faster |
| bitwise invert | 3 elements | 348.1 | 158.8 | 2.19× faster |
| hypot | 3 elements | 411.4 | 187.4 | 2.20× faster |
| arange | 1,024 elements | 736.2 | 335.2 | 2.20× faster |
| integer negative | 3 elements, int64 | 368.4 | 167.7 | 2.20× faster |
| integer greater equal | 3 elements, int64 | 423.8 | 192.8 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,473.5 | 1,123.9 | 2.20× faster |
| invert | 3 elements | 377.1 | 171.3 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 646.0 | 293.0 | 2.20× faster |
| positive | 3 elements | 354.2 | 160.6 | 2.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,145.0 | 2,330.1 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| integer operator.power | 1,024 elements, int64 | 2,032.6 | 918.4 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| abs | 1,024 elements | 627.6 | 283.4 | 2.21× faster |
| integer divmod | 3 elements, int64 | 943.9 | 426.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,200.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 450.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,490.0 | 670.0 | 2.22× faster |
| copy | 3 elements | 630.5 | 283.5 | 2.22× faster |
| bitwise not | 3 elements | 354.3 | 159.3 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 2,200.0 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 2,150.0 | 2.23× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,300.0 | 1,030.0 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 7,128.1 | 3,192.1 | 2.23× faster |
| integer less | 3 elements, int64 | 421.7 | 188.6 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| integer floor divide | 3 elements, int64 | 424.9 | 189.6 | 2.24× faster |
| greater equal | 3 elements | 423.9 | 188.9 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,400.0 | 2.25× faster |
| bitwise xor | 3 elements | 407.8 | 181.2 | 2.25× faster |
| left shift | 3 elements | 410.4 | 182.0 | 2.25× faster |
| integer not equal | 3 elements, int64 | 419.1 | 185.7 | 2.26× faster |
| integer operator.invert | 1,024 elements, int64 | 678.2 | 300.3 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 16,500.0 | 7,300.0 | 2.26× faster |
| arccos | 3 elements | 383.6 | 169.5 | 2.26× faster |
| integer operator.bitwise or | 3 elements, int64 | 455.3 | 200.9 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.5 | 2,200.0 | 2.27× faster |
| integer remainder | 3 elements, int64 | 406.4 | 178.6 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| nonzero | 1,024 elements | 3,262.5 | 1,432.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,750.5 | 3,400.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,350.5 | 4,100.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,250.5 | 2,300.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,600.0 | 4,200.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| vstack | 1,024 elements | 3,094.0 | 1,352.5 | 2.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,550.5 | 3,300.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 412.3 | 179.8 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| integer absolute | 3 elements, int64 | 393.1 | 170.9 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 459.7 | 199.4 | 2.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,360.0 | 1,455.0 | 2.31× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,865.5 | 12,910.2 | 2.31× faster |
| diff | 1,024 elements | 3,789.0 | 1,635.5 | 2.32× faster |
| array equiv | 1,024 elements | 2,886.0 | 1,244.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,200.5 | 3,100.0 | 2.32× faster |
| Output reuse: std | 512 × 3, float64 | 30,645.5 | 13,180.1 | 2.33× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,490.0 | 640.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,250.0 | 2,250.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| in-place power | 3 elements | 700.0 | 300.0 | 2.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 300.0 | 2.33× faster |
| inner | 1,024 elements | 940.5 | 403.0 | 2.33× faster |
| vstack | 3 elements | 2,459.5 | 1,053.0 | 2.34× faster |
| squared length | 1,024 elements | 807.6 | 345.7 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 447.1 | 191.2 | 2.34× faster |
| Array method: all | 1,024 elements | 1,589.5 | 679.6 | 2.34× faster |
| Arguments: std correction | 512 × 3, float64 | 29,930.4 | 12,780.2 | 2.34× faster |
| sqrt | 3 elements | 355.1 | 151.5 | 2.34× faster |
| Output reuse: fmin | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| distance | 1,024 elements | 3,030.9 | 1,291.2 | 2.35× faster |
| operator.matmul | 1,024 elements | 865.5 | 368.5 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,650.5 | 700.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,850.0 | 8,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,700.0 | 8,300.5 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 460.8 | 193.5 | 2.38× faster |
| operator.right shift | 3 elements | 437.3 | 183.3 | 2.39× faster |
| integer minimum | 3 elements, int64 | 425.7 | 178.4 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,100.0 | 10,500.0 | 2.39× faster |
| abs | 3 elements | 367.3 | 153.6 | 2.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 1,000.0 | 2.40× faster |
| in-place mod | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: var | 512 × 3, float64 | 28,795.4 | 11,980.2 | 2.40× faster |
| divmod | 3 elements | 983.7 | 408.9 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 465.1 | 193.2 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,200.0 | 2.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.greater equal | 3 elements, int64 | 462.8 | 191.8 | 2.41× faster |
| absolute | 3 elements | 367.5 | 152.3 | 2.41× faster |
| diff | 3 elements | 2,990.0 | 1,238.0 | 2.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,455.4 | 12,195.1 | 2.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,600.0 | 1,900.0 | 2.42× faster |
| array split | 1,024 elements | 10,511.1 | 4,338.6 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 7,800.0 | 2.42× faster |
| operator.left shift | 3 elements | 441.6 | 182.2 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 850.1 | 350.0 | 2.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 671.5 | 276.2 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,300.0 | 10,400.0 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 467.7 | 192.0 | 2.44× faster |
| integer operator.equal | 3 elements, int64 | 459.5 | 188.6 | 2.44× faster |
| 3D vector unary plus | pre-existing rows | 366.6 | 150.4 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,100.4 | 12,755.2 | 2.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 453.6 | 186.0 | 2.44× faster |
| 2D vector unary plus | pre-existing rows | 363.7 | 149.0 | 2.44× faster |
| copysign | 1,024 elements | 1,295.5 | 530.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,160.4 | 11,925.1 | 2.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,600.0 | 3,100.0 | 2.45× faster |
| negative | 3 elements | 376.4 | 153.3 | 2.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 650.5 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,401.0 | 9,901.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| result type | 1,024 elements | 262.8 | 106.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,501.0 | 7,900.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,750.0 | 4,350.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,900.0 | 2.47× faster |
| copy | 1,024 elements | 935.0 | 377.5 | 2.48× faster |
| result type | 3 elements | 263.6 | 106.4 | 2.48× faster |
| cumprod | 1,024 elements | 5,472.5 | 2,206.5 | 2.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,910.1 | 770.0 | 2.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 290.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 475.8 | 189.9 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,600.0 | 9,800.5 | 2.51× faster |
| where | 1,024 elements | 1,763.9 | 702.4 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 419.2 | 166.9 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,590.1 | 1,030.0 | 2.51× faster |
| integer operator.positive | 3 elements, int64 | 410.9 | 163.3 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,350.0 | 2.52× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,100.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.5 | 2,100.0 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,580.0 | 1,020.1 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,400.0 | 4,100.0 | 2.54× faster |
| Output reuse: copysign | 8 × 3, float64 | 660.0 | 260.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.0 | 2,100.0 | 2.55× faster |
| shape | 3 elements | 335.5 | 131.5 | 2.55× faster |
| bool | scalar 3 | 293.5 | 115.0 | 2.55× faster |
| bool | scalar 1,024 | 293.5 | 115.0 | 2.55× faster |
| integer mod | 3 elements, int64 | 444.2 | 173.8 | 2.56× faster |
| column stack | 3 elements | 2,290.5 | 896.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,450.0 | 3,300.0 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 419.2 | 163.7 | 2.56× faster |
| integer operator.subtract | 3 elements, int64 | 466.6 | 182.1 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,150.5 | 2,400.0 | 2.56× faster |
| Arguments: var correction | 512 × 3, float64 | 29,575.5 | 11,530.1 | 2.57× faster |
| shape | 1,024 elements | 338.0 | 131.5 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 700.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,750.0 | 3,400.0 | 2.57× faster |
| Array method: prod | 3 elements | 796.5 | 309.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,315.0 | 510.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,000.0 | 3,100.0 | 2.58× faster |
| nanmin | 1,024 elements, finite/NaN | 3,516.5 | 1,361.5 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,000.5 | 10,450.0 | 2.58× faster |
| operator.floordiv | 3 elements | 483.0 | 186.8 | 2.59× faster |
| integer operator.add | 3 elements, int64 | 460.1 | 177.8 | 2.59× faster |
| operator.xor | 3 elements | 489.8 | 188.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: take | 512 × 3, float64 | 4,005.0 | 1,540.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,350.5 | 900.0 | 2.61× faster |
| integer divmod | 1,024 elements, int64 | 8,971.8 | 3,433.0 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 680.1 | 260.0 | 2.62× faster |
| operator.divmod | 1,024 elements | 9,265.1 | 3,541.7 | 2.62× faster |
| integer operator.multiply | 3 elements, int64 | 466.6 | 178.3 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 426.9 | 163.1 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,250.0 | 10,400.0 | 2.62× faster |
| array equal | 1,024 elements | 2,548.5 | 972.0 | 2.62× faster |
| Arguments: interp period | 512 elements | 17,280.3 | 6,570.1 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,100.0 | 1,550.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,501.0 | 10,000.0 | 2.65× faster |
| flatnonzero | 1,024 elements | 4,149.6 | 1,560.5 | 2.66× faster |
| nonzero | 3 elements | 779.5 | 293.0 | 2.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.0 | 390.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,750.5 | 10,000.5 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,060.0 | 770.0 | 2.68× faster |
| nanmax | 1,024 elements, finite/NaN | 3,623.5 | 1,353.5 | 2.68× faster |
| split | 1,024 elements | 12,082.2 | 4,511.1 | 2.68× faster |
| Output reuse: round | 8 × 3, float64 | 1,340.0 | 500.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.5 | 1,900.0 | 2.68× faster |
| reshape | 1,024 elements | 987.0 | 367.5 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| random.rand | 3 elements | 731.5 | 272.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.0 | 1,800.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,500.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| array split | 3 elements | 9,456.6 | 3,459.0 | 2.73× faster |
| operator.floordiv | 1,024 elements | 7,709.1 | 2,817.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,450.0 | 1,600.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| Array method: min | 3 elements | 607.0 | 217.6 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| distance | 3 elements | 2,078.0 | 744.1 | 2.79× faster |
| 2D vector distance | pre-existing rows | 1,969.9 | 703.7 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,300.0 | 2.81× faster |
| Array method: max | 3 elements | 621.1 | 221.2 | 2.81× faster |
| 3D vector negation | pre-existing rows | 397.1 | 141.4 | 2.81× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,910.0 | 680.0 | 2.81× faster |
| 3D vector distance | pre-existing rows | 1,988.8 | 707.6 | 2.81× faster |
| transpose | 1 × 3 | 565.0 | 201.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| integer positive | 1,024 elements, int64 | 664.1 | 234.6 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| in-place right shift | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| 2D vector negation | pre-existing rows | 400.5 | 141.2 | 2.84× faster |
| Output reuse: less | 8 × 3, float64 | 695.0 | 245.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| Array method: sum | 1,024 elements | 845.1 | 297.0 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.5 | 1,300.0 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,701.0 | 1,300.0 | 2.85× faster |
| integer true divide | 3 elements, int64 | 872.6 | 305.7 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| unravel index | 3 elements | 969.5 | 337.5 | 2.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,825.1 | 1,320.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.5 | 1,500.0 | 2.90× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,035.0 | 700.0 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 650.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| diag | 3 elements | 1,469.5 | 500.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| integer operator.positive | 1,024 elements, int64 | 692.8 | 234.5 | 2.95× faster |
| eye | 2 × 2 | 1,364.0 | 461.5 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 4,800.0 | 2.96× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.5 | 1,400.0 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,650.0 | 2.97× faster |
| count nonzero | 3 elements | 413.0 | 139.0 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.0 | 4,400.5 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,740.0 | 920.0 | 2.98× faster |
| integer floor divide | 1,024 elements, int64 | 7,724.2 | 2,591.4 | 2.98× faster |
| split | 3 elements | 10,616.1 | 3,560.0 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,450.5 | 4,500.0 | 2.99× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,450.5 | 4,500.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,340.0 | 780.0 | 3.00× faster |
| interp.unordered | 3 elements | 1,000.0 | 332.5 | 3.01× faster |
| transpose | 16 × 64 | 604.5 | 200.5 | 3.01× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 4,700.5 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,300.0 | 4,400.0 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,450.0 | 3.03× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 494.5 | 162.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,201.0 | 1,700.0 | 3.06× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,020.1 | 660.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 4,700.0 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.5 | 1,400.0 | 3.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,690.2 | 5,415.0 | 3.08× faster |
| rad2deg | 1,024 elements | 1,752.6 | 566.8 | 3.09× faster |
| integer divide | 3 elements, int64 | 933.2 | 301.3 | 3.10× faster |
| degrees | 1,024 elements | 1,726.5 | 557.3 | 3.10× faster |
| integer operator.true divide | 3 elements, int64 | 938.8 | 302.4 | 3.10× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,941.2 | 10,925.4 | 3.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 1,090.0 | 350.0 | 3.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,300.0 | 3.12× faster |
| array equiv | 3 elements | 2,480.5 | 796.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.5 | 4,000.0 | 3.13× faster |
| diag | 32 elements | 1,895.5 | 604.5 | 3.14× faster |
| array equal | 3 elements | 1,796.5 | 572.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.5 | 4,000.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,250.0 | 4,200.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,360.0 | 430.0 | 3.16× faster |
| trace | 32 × 32 | 1,559.5 | 492.5 | 3.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,330.0 | 420.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,050.5 | 4,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,700.0 | 4,300.0 | 3.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.5 | 1,300.0 | 3.19× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| outer | 1,024 elements | 12,555.7 | 3,920.1 | 3.20× faster |
| int64 | scalar 3 | 359.0 | 112.0 | 3.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,300.0 | 3.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,830.0 | 570.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,850.0 | 4,000.0 | 3.21× faster |
| int64 | scalar 1,024 | 368.0 | 114.5 | 3.21× faster |
| intp | scalar 1,024 | 360.0 | 112.0 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,501.0 | 1,400.0 | 3.21× faster |
| interp | 3 elements | 945.5 | 294.0 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 2,450.1 | 760.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 4,000.0 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.5 | 4,300.0 | 3.23× faster |
| Arguments: index range | 512 × 3, float64 | 26,975.4 | 8,330.1 | 3.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,550.0 | 4,800.0 | 3.24× faster |
| Output reuse: stack | 8 × 3, float64 | 2,890.0 | 885.1 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| fliplr | 3 elements | 509.5 | 155.0 | 3.29× faster |
| fliplr | 1,024 elements | 510.5 | 155.0 | 3.29× faster |
| intp | scalar 3 | 369.0 | 112.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.5 | 4,700.0 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,300.0 | 3.31× faster |
| Array protocol: iter | 3 int64 elements | 720.2 | 217.6 | 3.31× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,625.0 | 490.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,600.5 | 4,700.0 | 3.32× faster |
| sort | 3 elements, non-monotonic | 1,058.5 | 318.5 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,650.5 | 1,700.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,000.0 | 4,200.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Array method: any | 3 elements | 1,397.0 | 419.0 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| stack | 1,024 elements | 3,301.0 | 975.8 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,600.0 | 4,300.0 | 3.40× faster |
| eye | 32 × 32 | 1,893.0 | 557.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,550.5 | 8,100.5 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,800.5 | 4,350.0 | 3.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| Output reuse: std | 8 × 3, float64 | 12,010.2 | 3,520.1 | 3.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 1,800.0 | 3.42× faster |
| Array protocol: iter | 1,024 int64 elements | 35,480.8 | 10,382.9 | 3.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,880.0 | 550.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,700.0 | 4,300.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.5 | 4,300.0 | 3.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,600.0 | 3.44× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,520.1 | 2,475.1 | 3.44× faster |
| cumsum | 1,024 elements | 5,227.6 | 1,516.5 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.0 | 3,700.0 | 3.46× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,700.0 | 490.0 | 3.47× faster |
| count nonzero | 1,024 elements | 948.5 | 271.5 | 3.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,950.0 | 3,700.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| broadcast arrays | 3 elements | 1,731.5 | 494.0 | 3.51× faster |
| reshape | 3 elements | 1,108.5 | 315.5 | 3.51× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| broadcast arrays | 1,024 elements | 1,737.5 | 492.0 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,800.0 | 2,200.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,550.5 | 1,000.0 | 3.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,710.0 | 480.0 | 3.56× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,900.0 | 8,100.0 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| positive | 1,024 elements | 825.2 | 229.7 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 3,550.0 | 3.63× faster |
| fabs | 1,024 elements | 2,014.0 | 553.5 | 3.64× faster |
| matmul | 3 elements | 785.8 | 215.5 | 3.65× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,760.1 | 3,210.0 | 3.66× faster |
| searchsorted | 1,024 elements | 13,538.7 | 3,694.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,150.5 | 1,400.0 | 3.68× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,460.1 | 940.0 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 3,800.0 | 3.68× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,240.1 | 1,960.0 | 3.69× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,865.2 | 3,210.0 | 3.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,001.0 | 3,500.5 | 3.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| frombuffer.offset | 1,024 elements | 685.0 | 184.0 | 3.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.5 | 3,800.0 | 3.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| frombuffer.offset | 3 elements | 686.5 | 183.0 | 3.75× faster |
| stack | 3 elements | 2,400.5 | 639.9 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,240.0 | 330.0 | 3.76× faster |
| full | 1,024 elements | 1,196.0 | 318.0 | 3.76× faster |
| Arguments: std correction | 8 × 3, float64 | 11,790.2 | 3,130.1 | 3.77× faster |
| Output reuse: var | 8 × 3, float64 | 11,155.2 | 2,955.0 | 3.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: radians | 512 × 3, float64 | 2,310.0 | 610.0 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,205.2 | 2,685.1 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,550.5 | 3,800.0 | 3.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,550.5 | 3,800.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| flatnonzero | 3 elements | 1,494.5 | 389.0 | 3.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,300.0 | 3.85× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,520.1 | 915.0 | 3.85× faster |
| trace | 1 × 3 | 1,623.5 | 422.0 | 3.85× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,250.5 | 3,700.0 | 3.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,700.5 | 700.0 | 3.86× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,300.0 | 3,700.0 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,280.0 | 330.0 | 3.88× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,280.1 | 330.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| integer operator.matmul | 3 elements, int64 | 794.1 | 203.5 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,100.5 | 3.91× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,290.0 | 330.0 | 3.91× faster |
| moveaxis | 1 × 3 | 4,038.6 | 1,032.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 1,400.0 | 3.93× faster |
| ravel multi index | 3 elements | 1,002.0 | 255.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,150.0 | 3,850.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,000.0 | 3,800.0 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.5 | 3,800.0 | 3.95× faster |
| Array method: sum | 3 elements | 599.4 | 151.5 | 3.96× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.0 | 250.0 | 3.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 300.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 300.0 | 4.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,320.0 | 330.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.5 | 3,400.0 | 4.00× faster |
| floor | 3 elements | 726.8 | 181.5 | 4.00× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,135.2 | 2,270.1 | 4.02× faster |
| broadcast shapes | 3 elements | 1,590.5 | 394.0 | 4.04× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 1,300.0 | 4.04× faster |
| Array method: any | 1,024 elements | 1,724.5 | 426.5 | 4.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,950.0 | 3,450.0 | 4.04× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,175.1 | 2,760.1 | 4.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,600.0 | 3,600.0 | 4.06× faster |
| moveaxis | 16 × 64 | 3,961.1 | 976.0 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,800.0 | 3,400.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,200.0 | 3,000.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 3,000.0 | 4.07× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,670.0 | 410.0 | 4.07× faster |
| Arguments: var correction | 8 × 3, float64 | 11,450.1 | 2,810.1 | 4.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| where | 3 elements | 849.9 | 206.7 | 4.11× faster |
| full like | 1,024 elements | 1,449.0 | 352.0 | 4.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,300.0 | 800.0 | 4.12× faster |
| ix  | 1,024 elements | 2,985.6 | 722.8 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| rollaxis | 1 × 3 | 948.5 | 228.5 | 4.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| Arguments: searchsorted right | 512 elements | 1,290.0 | 310.0 | 4.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,200.5 | 4.16× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,750.1 | 2,820.0 | 4.17× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,230.1 | 2,435.0 | 4.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.0 | 3,300.0 | 4.21× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,990.0 | 470.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| full like | 3 elements | 1,101.5 | 258.5 | 4.26× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,575.1 | 2,010.0 | 4.27× faster |
| rollaxis | 16 × 64 | 976.0 | 228.5 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| interp.unordered | 1,024 elements | 53,798.2 | 12,584.2 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.5 | 700.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,700.0 | 4.29× faster |
| identity | 2 × 2 | 2,116.5 | 491.5 | 4.31× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,800.1 | 880.0 | 4.32× faster |
| broadcast shapes | 1,024 elements | 1,688.5 | 391.0 | 4.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 3,400.0 | 4.32× faster |
| ix  | 3 elements | 2,991.4 | 691.8 | 4.32× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| all | 1,024 elements | 2,710.6 | 624.8 | 4.34× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.5 | 700.0 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,250.5 | 1,200.0 | 4.38× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,585.1 | 590.0 | 4.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 3,300.0 | 4.39× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 3,300.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,285.1 | 2,320.0 | 4.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,650.0 | 3,300.0 | 4.44× faster |
| full | 3 elements | 864.5 | 194.0 | 4.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 1,200.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.5 | 1,300.0 | 4.46× faster |
| hstack | 1,024 elements | 2,387.4 | 531.2 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,050.5 | 4.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 1,300.0 | 4.54× faster |
| linspace: dtype=int64 | 512 samples | 8,500.1 | 1,870.0 | 4.55× faster |
| take | 3 elements | 1,187.5 | 260.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,315.1 | 1,600.0 | 4.57× faster |
| Arguments: index range | 8 × 3, float64 | 2,840.1 | 620.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,300.1 | 500.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: unique equal nan | 512 elements | 13,320.2 | 2,870.0 | 4.64× faster |
| radians | 1,024 elements | 1,738.1 | 373.6 | 4.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.5 | 1,300.0 | 4.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,585.0 | 770.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| ones like | 1,024 elements | 1,794.5 | 384.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.5 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.5 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.5 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.5 | 300.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.5 | 700.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| Arguments: searchsorted right | 8 elements | 1,280.0 | 270.0 | 4.74× faster |
| repeat | 3 elements | 1,345.5 | 283.0 | 4.75× faster |
| unique: return counts | 512 elements | 15,065.2 | 3,160.1 | 4.77× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,150.1 | 450.0 | 4.78× faster |
| expand dims | 1,024 elements | 2,341.0 | 488.5 | 4.79× faster |
| in-place left shift | 3 elements | 1,200.0 | 250.0 | 4.80× faster |
| unique: return index | 512 elements | 14,225.1 | 2,960.0 | 4.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,135.4 | 6,270.1 | 4.81× faster |
| array | 1,024 elements | 27,765.4 | 5,752.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.5 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,050.0 | 4.86× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,090.1 | 430.0 | 4.86× faster |
| deg2rad | 1,024 elements | 1,828.8 | 376.2 | 4.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,070.1 | 630.0 | 4.87× faster |
| zeros like: dtype=bool | 8 elements | 1,170.0 | 240.0 | 4.88× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,900.0 | 5,100.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 1,350.5 | 4.89× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.5 | 1,400.0 | 4.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,030.2 | 2,840.1 | 4.94× faster |
| ones | 1,024 elements | 1,365.1 | 275.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.5 | 1,400.0 | 4.96× faster |
| expand dims | 3 elements | 2,392.0 | 481.5 | 4.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.5 | 600.0 | 5.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,810.1 | 760.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,350.0 | 5.04× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,550.0 | 900.0 | 5.06× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,530.0 | 500.0 | 5.06× faster |
| inner | 3 elements | 775.0 | 153.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| identity | 32 × 32 | 2,975.5 | 586.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.5 | 600.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.5 | 600.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.5 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.5 | 600.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 550.0 | 5.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| Output reuse: sum | 512 × 3, float64 | 8,935.2 | 1,750.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,700.1 | 1,700.0 | 5.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 600.0 | 5.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,550.5 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,350.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,500.0 | 480.0 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| zeros like: dtype=int | 8 elements | 1,150.0 | 220.0 | 5.23× faster |
| Array method: all | 3 elements | 1,181.0 | 225.8 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.5 | 1,300.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| zeros like: dtype=float | 8 elements | 1,160.0 | 220.0 | 5.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.5 | 1,250.5 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 240.0 | 5.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| broadcast to | 1,024 elements | 3,560.5 | 658.5 | 5.41× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,300.1 | 610.0 | 5.41× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,900.0 | 4,600.0 | 5.41× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,200.0 | 4,100.0 | 5.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.5 | 1,100.0 | 5.46× faster |
| indices | 32 × 32 | 3,896.1 | 710.5 | 5.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.5 | 600.0 | 5.50× faster |
| operator.matmul | 3 elements | 798.0 | 144.5 | 5.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.5 | 600.0 | 5.58× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,875.1 | 1,410.0 | 5.59× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,295.1 | 1,305.0 | 5.59× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,005.1 | 1,430.0 | 5.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| meshgrid | two 32-element vectors | 17,345.2 | 3,073.0 | 5.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D vector dot product | pre-existing rows | 574.3 | 101.1 | 5.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,886.0 | 12,540.2 | 5.73× faster |
| dot | 3 elements | 610.6 | 106.1 | 5.75× faster |
| zeros like: dtype=float | 512 elements | 1,440.1 | 250.0 | 5.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 65,040.8 | 11,270.1 | 5.77× faster |
| 3D vector dot product | pre-existing rows | 579.2 | 100.3 | 5.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| outer | 3 elements | 2,471.5 | 427.0 | 5.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 500.0 | 5.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,320.1 | 570.0 | 5.82× faster |
| broadcast to | 3 elements | 3,783.6 | 645.0 | 5.87× faster |
| ravel multi index | 1,024 elements | 4,874.6 | 828.0 | 5.89× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 55,755.7 | 9,430.1 | 5.91× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,330.0 | 560.0 | 5.95× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,225.1 | 1,210.0 | 5.97× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| zeros like: dtype=int | 512 elements | 1,510.0 | 250.0 | 6.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.5 | 1,000.0 | 6.05× faster |
| Array method: mean | 1,024 elements | 3,328.5 | 549.5 | 6.06× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,285.1 | 1,200.0 | 6.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 21,500.0 | 3,500.0 | 6.14× faster |
| Output reuse: ptp | 512 × 3, float64 | 34,780.5 | 5,640.1 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| Output reuse: prod | 512 × 3, float64 | 8,860.1 | 1,405.0 | 6.31× faster |
| Array protocol: contains | 1,024 int64 elements | 2,207.2 | 348.8 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 58,775.7 | 9,280.2 | 6.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,280.0 | 830.0 | 6.36× faster |
| linspace: dtype=float64 | 512 samples | 6,910.1 | 1,080.0 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,890.1 | 760.0 | 6.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 450.0 | 6.44× faster |
| sum | 1,024 elements | 2,033.1 | 314.0 | 6.47× faster |
| isposinf | 3 elements | 2,263.5 | 349.0 | 6.49× faster |
| around | 3 elements | 1,398.5 | 215.5 | 6.49× faster |
| random.uniform | 3 elements | 2,133.5 | 328.0 | 6.50× faster |
| argsort | 3 elements, non-monotonic | 1,536.5 | 234.5 | 6.55× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,020.0 | 760.0 | 6.61× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,115.0 | 770.0 | 6.64× faster |
| ones like | 3 elements | 1,448.0 | 217.5 | 6.66× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,620.1 | 840.0 | 6.69× faster |
| meshgrid | two 3-element vectors | 15,297.7 | 2,275.0 | 6.72× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,330.1 | 940.0 | 6.73× faster |
| 3D vector squared length | pre-existing rows | 662.2 | 98.2 | 6.74× faster |
| linspace: endpoint=False | 512 samples | 5,725.1 | 845.0 | 6.78× faster |
| Arguments: interp period | 8 elements | 10,660.2 | 1,570.0 | 6.79× faster |
| squared length | 3 elements | 700.6 | 102.6 | 6.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,025.3 | 2,770.0 | 6.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| 2D vector squared length | pre-existing rows | 674.7 | 97.6 | 6.91× faster |
| round | 3 elements | 1,306.3 | 188.7 | 6.92× faster |
| Output reuse: mean | 512 × 3, float64 | 12,160.2 | 1,750.0 | 6.95× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,840.2 | 1,990.1 | 6.95× faster |
| ones | 3 elements | 1,002.0 | 144.0 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,875.1 | 410.0 | 7.01× faster |
| argwhere | 1,024 elements | 6,192.1 | 880.6 | 7.03× faster |
| Array method: mean | 3 elements | 2,804.0 | 397.0 | 7.06× faster |
| argmax | 3 elements | 1,318.5 | 186.5 | 7.07× faster |
| Output reuse: sum | 8 × 3, float64 | 2,275.0 | 320.0 | 7.11× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,075.3 | 2,680.1 | 7.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| linspace: dtype=bool | 512 samples | 7,485.1 | 1,050.0 | 7.13× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,130.1 | 1,000.0 | 7.13× faster |
| Output reuse: amin | 8 × 3, float64 | 2,425.0 | 340.0 | 7.13× faster |
| zeros like | 1,024 elements | 1,453.5 | 202.8 | 7.17× faster |
| searchsorted | 3 elements | 1,158.0 | 161.5 | 7.17× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,130.7 | 7,675.2 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| hstack | 3 elements | 1,686.5 | 233.8 | 7.21× faster |
| argmin | 3 elements | 1,384.5 | 191.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,400.1 | 330.0 | 7.27× faster |
| isneginf | 3 elements | 1,812.5 | 249.0 | 7.28× faster |
| Output reuse: prod | 8 × 3, float64 | 2,160.0 | 290.0 | 7.45× faster |
| zeros like | 3 elements | 1,086.9 | 145.5 | 7.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: amax | 512 × 3, float64 | 18,230.3 | 2,425.1 | 7.52× faster |
| interp.periodic | 3 elements | 10,873.6 | 1,415.5 | 7.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,850.5 | 1,800.0 | 7.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| mean method: out | 512 × 4 × 3, float64 | 55,690.7 | 7,125.1 | 7.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,400.0 | 1,700.0 | 7.88× faster |
| ptp | 3 elements | 3,458.0 | 438.0 | 7.89× faster |
| diagflat | 32 elements | 5,590.6 | 708.0 | 7.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,500.0 | 1,700.0 | 7.94× faster |
| Array protocol: repr | 1,024 int64 elements | 43,618.3 | 5,490.7 | 7.94× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,580.1 | 450.0 | 7.96× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 65,245.9 | 8,140.2 | 8.02× faster |
| Output reuse: any | 8 × 3, float64 | 2,330.1 | 290.0 | 8.03× faster |
| Output reuse: amax | 8 × 3, float64 | 2,510.1 | 310.0 | 8.10× faster |
| Output reuse: all | 8 × 3, float64 | 2,270.0 | 280.0 | 8.11× faster |
| Output reuse: all | 512 × 3, float64 | 8,110.1 | 990.0 | 8.19× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,175.7 | 6,430.1 | 8.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,610.7 | 6,480.1 | 8.27× faster |
| isclose | 1,024 elements | 23,567.8 | 2,825.0 | 8.34× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,235.8 | 7,070.1 | 8.38× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,115.8 | 7,045.1 | 8.39× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,880.0 | 700.0 | 8.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,905.1 | 700.0 | 8.44× faster |
| cumsum | 3 elements | 2,224.5 | 263.5 | 8.44× faster |
| indices | 2 × 2 | 2,674.0 | 316.5 | 8.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| diagflat | 3 elements | 5,093.1 | 595.5 | 8.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,480.7 | 6,470.1 | 8.57× faster |
| linspace: dtype=int64 | 8 samples | 6,895.1 | 800.0 | 8.62× faster |
| linspace | 1,024 elements | 6,746.3 | 779.7 | 8.65× faster |
| linspace: retstep=True | 512 samples | 6,345.1 | 720.1 | 8.81× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,955.1 | 670.0 | 8.89× faster |
| Output reuse: amin | 512 × 3, float64 | 18,225.3 | 2,040.1 | 8.93× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,415.0 | 270.0 | 8.94× faster |
| prod | 3 elements | 2,057.0 | 227.0 | 9.06× faster |
| tile | 1,024 elements | 5,150.6 | 564.5 | 9.12× faster |
| Arguments: unique options | 512 elements | 33,915.5 | 3,710.1 | 9.14× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,920.2 | 970.0 | 9.20× faster |
| unique: return index | 8 elements | 5,705.1 | 620.1 | 9.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,215.1 | 670.0 | 9.28× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,330.1 | 250.0 | 9.32× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,960.4 | 3,580.0 | 9.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,700.0 | 2,800.0 | 9.54× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,635.3 | 2,870.1 | 9.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,400.0 | 9.86× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,795.1 | 1,090.0 | 9.90× faster |
| any | 3 elements | 2,636.0 | 265.0 | 9.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,170.8 | 5,540.1 | 10.14× faster |
| cumprod | 3 elements | 1,841.9 | 178.3 | 10.33× faster |
| amax | 3 elements | 1,646.6 | 159.2 | 10.34× faster |
| clip | 3 elements | 2,519.7 | 241.9 | 10.42× faster |
| amin | 3 elements | 1,757.9 | 166.7 | 10.55× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,685.7 | 5,375.0 | 10.55× faster |
| sum | 3 elements | 1,728.5 | 163.5 | 10.57× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,050.9 | 6,240.0 | 10.59× faster |
| linalg.det | 3 × 3 | 3,095.1 | 292.3 | 10.59× faster |
| determinant | 3 × 3 | 3,106.0 | 292.7 | 10.61× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 57,980.8 | 5,460.1 | 10.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,080.8 | 6,160.1 | 10.73× faster |
| any | 1,024 elements | 4,112.1 | 383.0 | 10.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,460.1 | 320.0 | 10.81× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,470.1 | 320.0 | 10.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,800.8 | 5,415.1 | 10.86× faster |
| linspace: dtype=bool | 8 samples | 6,515.1 | 590.0 | 11.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,400.0 | 1,200.0 | 11.17× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,051.0 | 2,600.0 | 11.17× faster |
| mean | 1,024 elements | 4,883.6 | 437.0 | 11.18× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,020.0 | 180.0 | 11.22× faster |
| linspace: dtype=float64 | 8 samples | 6,220.1 | 550.0 | 11.31× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,555.8 | 5,350.1 | 11.32× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,190.8 | 5,560.1 | 11.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,200.0 | 11.50× faster |
| linspace: endpoint=False | 8 samples | 5,075.0 | 430.0 | 11.80× faster |
| linspace: retstep=True | 8 samples | 5,560.1 | 465.0 | 11.96× faster |
| allclose | 1,024 elements | 24,152.8 | 1,926.0 | 12.54× faster |
| nansum | 1,024 elements, finite/NaN | 10,297.6 | 783.0 | 13.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,820.1 | 280.0 | 13.64× faster |
| unravel index | 1,024 elements | 14,415.7 | 1,029.0 | 14.01× faster |
| all | 3 elements | 2,317.0 | 164.5 | 14.09× faster |
| Output reuse: any | 512 × 3, float64 | 7,955.1 | 540.0 | 14.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,135.3 | 1,400.0 | 15.10× faster |
| Output reuse: mean | 8 × 3, float64 | 4,980.1 | 320.0 | 15.56× faster |
| argwhere | 3 elements | 2,918.8 | 182.8 | 15.97× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 340,669.9 | 20,530.3 | 16.59× faster |
| mean | 3 elements | 4,475.6 | 269.5 | 16.61× faster |
| roll | 1,024 elements | 11,784.6 | 705.0 | 16.72× faster |
| tile | 3 elements | 5,205.6 | 303.5 | 17.15× faster |
| linspace | 3 elements | 5,367.1 | 301.1 | 17.82× faster |
| nanmax | 3 elements, finite/NaN | 3,117.5 | 174.0 | 17.92× faster |
| nanmin | 3 elements, finite/NaN | 3,090.0 | 172.0 | 17.97× faster |
| nansum | 3 elements, finite/NaN | 7,023.6 | 389.5 | 18.03× faster |
| Array protocol: contains | 3 int64 elements | 1,742.7 | 96.1 | 18.13× faster |
| random.randint | 3 elements | 6,427.1 | 351.5 | 18.28× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,920.1 | 310.0 | 19.10× faster |
| roll | 3 elements | 10,636.6 | 539.0 | 19.73× faster |
| unique: axis=0, return counts | 512 × 2 | 229,578.1 | 11,280.1 | 20.35× faster |
| Arguments: unique equal nan | 8 elements | 10,695.1 | 500.0 | 21.39× faster |
| unique: return counts | 8 elements | 11,720.2 | 520.0 | 22.54× faster |
| unique: axis=0, return index | 512 × 2 | 241,573.3 | 10,685.1 | 22.61× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,725.2 | 860.0 | 22.94× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 265,968.6 | 11,420.2 | 23.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,801.0 | 600.0 | 24.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,950.5 | 600.0 | 24.92× faster |
| unique: return index, return counts, return inverse | 8 elements | 21,760.3 | 830.0 | 26.22× faster |
| Arguments: unique options | 8 elements | 22,440.3 | 835.0 | 26.87× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,300.5 | 600.0 | 27.17× faster |
| unique | 3 elements | 9,000.0 | 308.7 | 29.15× faster |
| isclose | 3 elements | 19,309.7 | 633.0 | 30.51× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,750.0 | 500.0 | 33.50× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 55,195.8 | 980.1 | 56.32× faster |
| allclose | 3 elements | 21,909.8 | 383.5 | 57.13× faster |
| unique: axis=0, return index | 8 × 2 | 44,945.6 | 700.0 | 64.21× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 64,985.9 | 900.0 | 72.21× faster |
| unique: axis=0, return counts | 8 × 2 | 52,320.7 | 720.0 | 72.67× faster |
| Array protocol: repr | 3 int64 elements | 30,547.1 | 161.1 | 189.62× faster |
| coplanar | 4 points | 29,499.9 | 76.0 | 388.16× faster |
| coplanar | 1,024 points | 1,333,896.7 | 1,553.0 | 858.92× faster |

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
