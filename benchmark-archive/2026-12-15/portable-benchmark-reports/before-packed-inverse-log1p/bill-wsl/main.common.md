# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 13:25 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1804/1997**
Median nvarray vs NumPy: **2.31× faster** · Average nvarray vs NumPy: **4.15× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| vector norm: ord=-1, axis=0 **NumPy wins** | 512 elements | 5,240.1 | 2,000,266.1 | 381.72× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 512 elements | 12,385.1 | 2,007,811.1 | 162.12× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 512 elements | 12,625.2 | 2,003,361.1 | 158.68× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 512 elements | 2,500.1 | 100,356.3 | 40.14× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 512 elements | 2,825.0 | 95,736.2 | 33.89× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 512 elements | 3,105.1 | 105,111.4 | 33.85× slower |
| vector norm: ord=inf, axis=0 **NumPy wins** | 512 elements | 3,240.1 | 100,526.3 | 31.03× slower |
| 2D vector cross product **NumPy wins** | pre-existing rows | 492.7 | 15,077.7 | 30.60× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 32,885.5 | 858,906.2 | 26.12× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 33,795.4 | 861,061.2 | 25.48× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 34,410.5 | 850,686.1 | 24.72× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 675.0 | 12,120.2 | 17.96× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 780.0 | 13,855.1 | 17.76× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 710.0 | 12,020.2 | 16.93× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 760.0 | 12,400.2 | 16.32× slower |
| vector norm: ord=0, axis=0 **NumPy wins** | 512 elements | 4,610.1 | 66,005.9 | 14.32× slower |
| isinf **NumPy wins** | 1,024 elements | 655.0 | 6,942.6 | 10.60× slower |
| signbit **NumPy wins** | 1,024 elements | 623.0 | 6,535.6 | 10.49× slower |
| isfinite **NumPy wins** | 1,024 elements | 678.5 | 6,876.6 | 10.14× slower |
| vector norm: ord=-1, axis=0 **NumPy wins** | 8 elements | 4,165.0 | 39,565.5 | 9.50× slower |
| vector norm: ord=3, axis=0 **NumPy wins** | 8 elements | 4,540.0 | 37,545.5 | 8.27× slower |
| isnan **NumPy wins** | 1,024 elements | 808.5 | 6,347.6 | 7.85× slower |
| vector norm: ord=-2, axis=0 **NumPy wins** | 8 elements | 4,980.1 | 38,080.5 | 7.65× slower |
| maximum **NumPy wins** | 1,024 elements | 757.1 | 5,087.0 | 6.72× slower |
| minimum **NumPy wins** | 1,024 elements | 765.1 | 4,637.7 | 6.06× slower |
| Output reuse: isneginf **NumPy wins** | 512 × 3, float64 | 2,170.1 | 12,830.1 | 5.91× slower |
| true divide **NumPy wins** | 1,024 elements | 903.0 | 5,122.5 | 5.67× slower |
| divide **NumPy wins** | 1,024 elements | 907.1 | 5,126.3 | 5.65× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,460.0 | 21,940.3 | 4.92× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,400.1 | 21,065.3 | 4.79× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,575.1 | 21,850.3 | 4.78× slower |
| Output reuse: isposinf **NumPy wins** | 512 × 3, float64 | 2,680.0 | 12,685.2 | 4.73× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 4,665.0 | 21,195.3 | 4.54× slower |
| Output reuse: vecdot **NumPy wins** | 8 × 3, float64 | 870.0 | 3,390.0 | 3.90× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 8 × 3, float64 | 1,055.0 | 3,870.1 | 3.67× slower |
| matrix norm: ord=None, axis=(2,0) **NumPy wins** | 2 × 8 × 8, float64 | 3,750.0 | 12,555.2 | 3.35× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 4,050.0 | 13,550.5 | 3.35× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 4,050.0 | 13,400.0 | 3.31× slower |
| isneginf **NumPy wins** | 1,024 elements | 2,093.5 | 6,781.6 | 3.24× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 27,465.3 | 87,591.2 | 3.19× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 27,640.4 | 87,101.2 | 3.15× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 28,150.3 | 88,581.1 | 3.15× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 4,500.0 | 13,401.0 | 2.98× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 4,600.0 | 13,400.0 | 2.91× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 850.0 | 2,430.0 | 2.86× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 840.0 | 2,370.1 | 2.82× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,450.1 | 6,840.1 | 2.79× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 850.0 | 2,330.0 | 2.74× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 855.0 | 2,320.0 | 2.71× slower |
| trunc **NumPy wins** | 1,024 elements | 744.5 | 1,904.5 | 2.56× slower |
| isposinf **NumPy wins** | 1,024 elements | 2,533.0 | 6,321.6 | 2.50× slower |
| ceil **NumPy wins** | 1,024 elements | 666.0 | 1,658.9 | 2.49× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,390.0 | 3,460.1 | 2.49× slower |
| normalize **NumPy wins** | 1,024 elements | 3,147.4 | 7,802.3 | 2.48× slower |
| floor **NumPy wins** | 1,024 elements | 663.8 | 1,622.5 | 2.44× slower |
| rint **NumPy wins** | 1,024 elements | 726.0 | 1,739.5 | 2.40× slower |
| 3D vector cross product **NumPy wins** | pre-existing rows | 20,392.8 | 47,214.6 | 2.32× slower |
| cross **NumPy wins** | 3 elements | 23,117.8 | 52,430.7 | 2.27× slower |
| matrix norm: ord=None, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 3,620.1 | 8,055.1 | 2.23× slower |
| matrix norm: ord=fro, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 3,640.1 | 8,070.1 | 2.22× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 3,300.5 | 7,300.0 | 2.21× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,605.6 | 3,468.9 | 2.16× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,305.0 | 9,255.1 | 2.15× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 3,500.0 | 7,500.0 | 2.14× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,600.0 | 3,375.0 | 2.11× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,590.0 | 3,320.1 | 2.09× slower |
| 2D vector length (norm) **NumPy wins** | pre-existing rows | 1,447.6 | 2,861.2 | 1.98× slower |
| fmax **NumPy wins** | 1,024 elements | 865.0 | 1,702.0 | 1.97× slower |
| linalg.norm **NumPy wins** | 3 elements | 1,479.5 | 2,910.9 | 1.97× slower |
| 3D vector length (norm) **NumPy wins** | pre-existing rows | 1,456.1 | 2,852.4 | 1.96× slower |
| fmin.different **NumPy wins** | 1,024 elements | 789.0 | 1,536.0 | 1.95× slower |
| divide **NumPy wins** | 3 elements | 372.0 | 714.7 | 1.92× slower |
| true divide **NumPy wins** | 3 elements | 377.7 | 720.7 | 1.91× slower |
| fmin **NumPy wins** | 1,024 elements | 932.0 | 1,718.0 | 1.84× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,380.0 | 2,530.0 | 1.83× slower |
| 2D vector addition **NumPy wins** | pre-existing rows | 409.4 | 731.0 | 1.79× slower |
| 3D vector component-wise division **NumPy wins** | pre-existing rows | 399.0 | 699.4 | 1.75× slower |
| multiply **NumPy wins** | 3 elements | 387.5 | 677.2 | 1.75× slower |
| 2D vector component-wise division **NumPy wins** | pre-existing rows | 397.8 | 687.4 | 1.73× slower |
| power **NumPy wins** | 3 elements | 430.2 | 731.4 | 1.70× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,457.8 | 4,168.9 | 1.70× slower |
| pow **NumPy wins** | 3 elements | 429.5 | 724.9 | 1.69× slower |
| add **NumPy wins** | 3 elements | 419.0 | 703.3 | 1.68× slower |
| mod **NumPy wins** | 3 elements | 405.9 | 680.3 | 1.68× slower |
| vecdot **NumPy wins** | 1,024 elements | 829.5 | 1,363.5 | 1.64× slower |
| remainder **NumPy wins** | 3 elements | 406.5 | 664.8 | 1.64× slower |
| subtract **NumPy wins** | 3 elements | 407.4 | 657.9 | 1.61× slower |
| round.decimals **NumPy wins** | 1,024 elements | 4,721.6 | 7,622.6 | 1.61× slower |
| 3D vector subtraction **NumPy wins** | pre-existing rows | 406.2 | 652.6 | 1.61× slower |
| 3D vector component-wise multiplication **NumPy wins** | pre-existing rows | 409.2 | 656.9 | 1.61× slower |
| around.decimals **NumPy wins** | 1,024 elements | 4,712.6 | 7,557.6 | 1.60× slower |
| 2D vector subtraction **NumPy wins** | pre-existing rows | 408.1 | 650.7 | 1.59× slower |
| 3D vector addition **NumPy wins** | pre-existing rows | 409.7 | 647.3 | 1.58× slower |
| 2D vector component-wise multiplication **NumPy wins** | pre-existing rows | 409.5 | 641.6 | 1.57× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,800.0 | 2,780.0 | 1.54× slower |
| Output reuse: logical or **NumPy wins** | 8 × 3, float64 | 1,620.0 | 2,500.0 | 1.54× slower |
| Output reuse: logical xor **NumPy wins** | 8 × 3, float64 | 1,640.0 | 2,500.1 | 1.52× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,270.0 | 1.52× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,200.2 | 20,030.2 | 1.52× slower |
| normalize **NumPy wins** | 3 elements | 2,227.9 | 3,324.7 | 1.49× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 2,872.8 | 4,285.0 | 1.49× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 512 × 3, float64 | 4,510.1 | 6,560.1 | 1.45× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,580.0 | 2,280.1 | 1.44× slower |
| Output reuse: logical and **NumPy wins** | 8 × 3, float64 | 1,680.1 | 2,410.0 | 1.43× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,660.1 | 2,360.0 | 1.42× slower |
| matrix norm: ord=inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,155.0 | 5,880.0 | 1.42× slower |
| cross **NumPy wins** | 1,024 × 3 | 32,319.4 | 45,178.6 | 1.40× slower |
| Output reuse: vecdot **NumPy wins** | 512 × 3, float64 | 4,295.1 | 5,875.1 | 1.37× slower |
| 3D vector normalization **NumPy wins** | pre-existing rows | 2,345.8 | 3,176.5 | 1.35× slower |
| 2D vector normalization **NumPy wins** | pre-existing rows | 2,377.0 | 3,186.7 | 1.34× slower |
| vector norm: ord=1, axis=0 **NumPy wins** | 8 elements | 2,090.0 | 2,790.0 | 1.33× slower |
| multiply **NumPy wins** | 1,024 elements | 746.8 | 996.7 | 1.33× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 655.1 | 865.3 | 1.32× slower |
| matrix norm: ord=1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,240.0 | 5,580.1 | 1.32× slower |
| matrix norm: ord=-inf, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,515.1 | 5,915.1 | 1.31× slower |
| matrix norm: ord=-1, axis=(1,2) **NumPy wins** | 2 × 3 × 3, float64 | 4,400.1 | 5,750.1 | 1.31× slower |
| maximum **NumPy wins** | 3 elements | 399.1 | 521.3 | 1.31× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,780.2 | 17,670.3 | 1.28× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,114.0 | 1,423.7 | 1.28× slower |
| minimum **NumPy wins** | 3 elements | 410.2 | 522.6 | 1.27× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,000.0 | 21,500.0 | 1.26× slower |
| subtract **NumPy wins** | 1,024 elements | 769.5 | 968.7 | 1.26× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,600.0 | 2,010.0 | 1.26× slower |
| right shift **NumPy wins** | 1,024 elements | 879.1 | 1,102.1 | 1.25× slower |
| vecdot **NumPy wins** | 3 elements | 737.5 | 923.0 | 1.25× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,210.2 | 15,250.2 | 1.25× slower |
| Array method: min **NumPy wins** | 1,024 elements | 995.0 | 1,220.2 | 1.23× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,300.0 | 18,701.0 | 1.22× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 725.7 | 886.7 | 1.22× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 705.0 | 860.8 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,300.0 | 18,650.5 | 1.22× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,750.5 | 21,601.0 | 1.22× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 712.7 | 864.1 | 1.21× slower |
| vector norm: ord=2, axis=0 **NumPy wins** | 8 elements | 2,310.0 | 2,780.0 | 1.20× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,400.0 | 18,500.0 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,400.0 | 20,900.0 | 1.20× slower |
| Output reuse: logical or **NumPy wins** | 512 × 3, float64 | 3,400.1 | 4,065.0 | 1.20× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 757.9 | 897.9 | 1.18× slower |
| Array method: max **NumPy wins** | 1,024 elements | 992.2 | 1,175.4 | 1.18× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 2,600.0 | 1.18× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,700.0 | 18,500.0 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,354.6 | 7,478.1 | 1.18× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 848.0 | 992.2 | 1.17× slower |
| vector norm: ord=-inf, axis=0 **NumPy wins** | 8 elements | 2,130.0 | 2,490.0 | 1.17× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 757.4 | 883.7 | 1.17× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 3,120.0 | 3,630.1 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,900.5 | 18,500.0 | 1.16× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 762.6 | 884.6 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,000.0 | 18,500.0 | 1.16× slower |
| Output reuse: logical and **NumPy wins** | 512 × 3, float64 | 4,070.1 | 4,705.1 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,000.5 | 20,800.0 | 1.16× slower |
| add **NumPy wins** | 1,024 elements | 861.3 | 990.2 | 1.15× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 769.3 | 883.4 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,900.0 | 18,200.0 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,900.0 | 25,900.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,100.0 | 26,000.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,000.0 | 25,800.0 | 1.12× slower |
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, float64, reversed | 12,800.0 | 14,300.5 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,300.0 | 18,101.0 | 1.11× slower |
| sign **NumPy wins** | 1,024 elements | 1,226.8 | 1,360.1 | 1.11× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,145.2 | 17,690.2 | 1.10× slower |
| argmax **NumPy wins** | 1,024 elements | 1,640.5 | 1,793.0 | 1.09× slower |
| argmin **NumPy wins** | 1,024 elements | 1,681.0 | 1,834.5 | 1.09× slower |
| 2D vector component-wise division **NumPy wins** | existing row, tuple as left operand | 750.8 | 819.1 | 1.09× slower |
| 2D vector component-wise division **NumPy wins** | existing row, tuple as right operand | 751.2 | 807.3 | 1.07× slower |
| 3D vector component-wise division **NumPy wins** | existing row, tuple as left operand | 776.2 | 832.5 | 1.07× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 1,600.0 | 1,700.0 | 1.06× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 22,700.0 | 23,800.0 | 1.05× slower |
| 2D vector component-wise multiplication **NumPy wins** | existing row, tuple as left operand | 739.1 | 773.2 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,400.0 | 25,500.0 | 1.05× slower |
| 3D vector component-wise division **NumPy wins** | existing row, tuple as right operand | 778.1 | 810.7 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 111.5 | 116.0 | 1.04× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,490.0 | 1,550.1 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 114.5 | 118.5 | 1.03× slower |
| pow **NumPy wins** | 1,024 elements | 13,837.2 | 14,296.2 | 1.03× slower |
| 3D vector subtraction **NumPy wins** | existing row, tuple as right operand | 763.0 | 785.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 112.0 | 115.0 | 1.03× slower |
| power **NumPy wins** | 1,024 elements | 13,896.2 | 14,236.7 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 47,450.5 | 48,500.5 | 1.02× slower |
| 2D vector subtraction **NumPy wins** | existing row, tuple as left operand | 741.5 | 754.5 | 1.02× slower |
| 2D vector subtraction **NumPy wins** | existing row, tuple as right operand | 741.7 | 753.5 | 1.02× slower |
| 2D vector addition **NumPy wins** | existing row, tuple as left operand | 750.1 | 761.7 | 1.02× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,635.0 | 2,665.1 | 1.01× slower |
| sqrt out **NumPy wins** | 512 elements | 880.0 | 890.0 | 1.01× slower |
| 2D vector addition **NumPy wins** | existing row, tuple as right operand | 739.8 | 746.5 | 1.01× slower |
| linalg.det **NumPy wins** | 32 × 32 | 10,155.1 | 10,237.5 | 1.01× slower |
| Arguments: add casting unsafe **NumPy wins** | 8 × 3, float64 | 1,380.0 | 1,390.0 | 1.01× slower |
| 2D vector component-wise multiplication **NumPy wins** | existing row, tuple as right operand | 740.6 | 745.4 | 1.01× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 31,300.0 | 31,401.0 | 1.00× slower |
| 3D vector addition **NumPy wins** | existing row, tuple as left operand | 774.3 | 774.8 | 1.00× slower |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,900.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 180.0 | same speed |
| ascontiguousarray | 3 elements | 115.0 | 115.0 | same speed |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 761.0 | 760.1 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 82.9 | 82.7 | 1.00× faster |
| logical xor | 1,024 elements | 1,560.0 | 1,556.0 | 1.00× faster |
| Array method: transpose | 3 elements | 308.5 | 307.5 | 1.00× faster |
| integer equal | 1,024 elements, int64 | 655.2 | 653.0 | 1.00× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,520.1 | 11,475.1 | 1.00× faster |
| exp | 1,024 elements | 5,190.1 | 5,158.1 | 1.01× faster |
| Array method: tolist | 3 elements | 234.4 | 232.9 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,110.3 | 27,930.4 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 82.4 | 81.6 | 1.01× faster |
| log10 | 1,024 elements | 8,772.6 | 8,683.1 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 47,951.0 | 47,400.0 | 1.01× faster |
| 3D vector subtraction | existing row, tuple as left operand | 773.7 | 763.1 | 1.01× faster |
| Array method: transpose | 1,024 elements | 309.0 | 304.5 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 23,600.5 | 23,200.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 16,995.3 | 16,630.2 | 1.02× faster |
| 3D vector addition | existing row, tuple as right operand | 771.1 | 752.7 | 1.02× faster |
| left shift | 1,024 elements | 717.9 | 699.0 | 1.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 773.7 | 753.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 16,800.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 318.6 | 309.2 | 1.03× faster |
| sinh | 1,024 elements | 11,590.2 | 11,210.2 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 138,703.8 | 134,092.3 | 1.03× faster |
| bincount | 1,024 elements | 1,349.5 | 1,304.5 | 1.03× faster |
| Output reuse: isfinite | 8 × 3, float64 | 435.0 | 420.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 27,099.9 | 26,140.8 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 7,110.1 | 6,840.1 | 1.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 8,885.1 | 8,540.1 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,900.0 | 18,150.5 | 1.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,210.0 | 3,080.1 | 1.04× faster |
| degrees | 3 elements | 374.8 | 357.8 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,601.0 | 18,700.0 | 1.05× faster |
| arcsinh | 1,024 elements | 18,638.7 | 17,772.7 | 1.05× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 932.8 | 888.8 | 1.05× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 400.0 | 1.05× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 400.0 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,055.2 | 9,560.1 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,850.5 | 16,000.0 | 1.05× faster |
| integer not equal | 1,024 elements, int64 | 686.4 | 651.7 | 1.05× faster |
| sin out | 512 elements | 3,380.1 | 3,200.1 | 1.06× faster |
| log1p | 1,024 elements | 7,189.6 | 6,800.6 | 1.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 33,200.0 | 31,401.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 956.5 | 902.8 | 1.06× faster |
| arcsin | 1,024 elements | 6,474.6 | 6,105.1 | 1.06× faster |
| determinant | 32 × 32 | 10,984.1 | 10,355.1 | 1.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 1,600.0 | 1.06× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 395.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,200.5 | 17,100.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 15,950.5 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,500.0 | 13,600.0 | 1.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,530.1 | 8,000.1 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,200.0 | 17,000.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,100.0 | 16,900.0 | 1.07× faster |
| divmod | 1,024 elements | 9,956.7 | 9,289.1 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,050.5 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,215.2 | 8,580.1 | 1.07× faster |
| Output reuse: sin | 512 × 3, float64 | 8,990.1 | 8,370.2 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,300.0 | 1.08× faster |
| integer operator.equal | 1,024 elements, int64 | 711.6 | 659.7 | 1.08× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 18,100.0 | 16,700.0 | 1.08× faster |
| arctan | 1,024 elements | 6,448.1 | 5,943.1 | 1.08× faster |
| arctan2 | 1,024 elements | 15,375.2 | 14,145.2 | 1.09× faster |
| expm1 | 1,024 elements | 5,403.1 | 4,962.1 | 1.09× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 914.6 | 839.3 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| arccos | 1,024 elements | 6,657.5 | 6,102.2 | 1.09× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,777.3 | 18,072.2 | 1.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 730.0 | 1.10× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,000.6 | 911.6 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 11,235.2 | 10,225.1 | 1.10× faster |
| random.uniform | 1,024 elements | 8,483.1 | 7,688.6 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 13,300.5 | 1.11× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 13,600.0 | 12,300.0 | 1.11× faster |
| logical not | 1,024 elements | 1,120.3 | 1,011.2 | 1.11× faster |
| operator.left shift | 1,024 elements | 776.4 | 700.7 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 86,934.7 | 78,321.0 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,200.5 | 20,000.0 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,050.5 | 18,950.5 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,500.5 | 15,700.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 14,700.0 | 1.12× faster |
| Output reuse: cos | 512 × 3, float64 | 8,380.1 | 7,510.1 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,700.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| integer operator.not equal | 1,024 elements, int64 | 739.1 | 660.2 | 1.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 933.6 | 833.3 | 1.12× faster |
| Output reuse: sinh | 8 × 3, float64 | 650.0 | 580.0 | 1.12× faster |
| rad2deg | 3 elements | 374.1 | 333.1 | 1.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,340.1 | 7,420.1 | 1.12× faster |
| greater | 1,024 elements | 583.7 | 519.3 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,200.5 | 15,300.0 | 1.12× faster |
| mod | 1,024 elements | 7,314.5 | 6,502.3 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 123,807.1 | 109,913.0 | 1.13× faster |
| sin | 1,024 elements | 6,597.0 | 5,852.8 | 1.13× faster |
| not equal | 1,024 elements | 586.9 | 520.5 | 1.13× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 390.0 | 1.13× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 936.3 | 828.2 | 1.13× faster |
| Array method: tobytes | 3 elements | 168.2 | 148.6 | 1.13× faster |
| Output reuse: power | 512 × 3, float64 | 23,080.3 | 20,365.2 | 1.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 1,500.0 | 1.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 1,500.0 | 1.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 590.0 | 520.0 | 1.13× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,750.0 | 3,300.0 | 1.14× faster |
| greater equal | 1,024 elements | 594.8 | 521.8 | 1.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 967.1 | 847.1 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 350.5 | 307.0 | 1.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,800.0 | 1.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 1,400.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 444.3 | 388.5 | 1.14× faster |
| less | 1,024 elements | 603.1 | 526.9 | 1.14× faster |
| 3D vector addition | indexed row, tuple as right operand | 970.2 | 846.0 | 1.15× faster |
| Output reuse: log | 8 × 3, float64 | 505.0 | 440.0 | 1.15× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,770.0 | 2,410.0 | 1.15× faster |
| Output reuse: arctan | 8 × 3, float64 | 530.0 | 460.0 | 1.15× faster |
| Output reuse: log | 512 × 3, float64 | 7,325.1 | 6,350.1 | 1.15× faster |
| Array method: reshape | 3 elements | 270.8 | 234.7 | 1.15× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 450.0 | 1.16× faster |
| tan | 1,024 elements | 8,547.2 | 7,393.4 | 1.16× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,770.0 | 4,980.1 | 1.16× faster |
| 2D vector addition | indexed row, tuple as right operand | 957.9 | 825.3 | 1.16× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 925.4 | 795.8 | 1.16× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,700.1 | 6,620.1 | 1.16× faster |
| equal | 1,024 elements | 595.9 | 511.1 | 1.17× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 480.0 | 1.17× faster |
| round | 1,024 elements | 1,896.3 | 1,623.0 | 1.17× faster |
| less equal | 1,024 elements | 609.3 | 521.0 | 1.17× faster |
| log | 1,024 elements | 5,552.6 | 4,747.1 | 1.17× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 944.0 | 805.5 | 1.17× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,445.2 | 19,105.3 | 1.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,700.5 | 12,500.0 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 960.7 | 816.1 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 465.0 | 1.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,700.0 | 1.19× faster |
| Output reuse: arcsin | 8 × 3, float64 | 570.0 | 480.0 | 1.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,820.0 | 3,210.0 | 1.19× faster |
| remainder | 1,024 elements | 7,752.4 | 6,509.8 | 1.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,004.7 | 843.1 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 14,900.0 | 12,501.0 | 1.19× faster |
| Output reuse: trunc | 8 × 3, float64 | 430.0 | 360.0 | 1.19× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,350.0 | 1,130.1 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,100.0 | 1.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,332.3 | 17,004.2 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 111,502.0 | 93,207.2 | 1.20× faster |
| 2D vector addition | indexed row, tuple as left operand | 952.8 | 796.3 | 1.20× faster |
| log2 | 1,024 elements | 5,826.1 | 4,864.1 | 1.20× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 960.8 | 802.0 | 1.20× faster |
| interp | 1,024 elements | 6,415.1 | 5,347.1 | 1.20× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 11,700.0 | 1.21× faster |
| arcsinh | 3 elements | 469.0 | 389.0 | 1.21× faster |
| Arguments: bincount weights | 512 elements | 1,050.0 | 870.0 | 1.21× faster |
| 3D vector addition | indexed row, tuple as left operand | 974.3 | 806.6 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 200.0 | 165.0 | 1.21× faster |
| cos | 1,024 elements | 6,835.4 | 5,637.0 | 1.21× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 13,900.5 | 1.22× faster |
| Output reuse: exp | 8 × 3, float64 | 550.0 | 450.0 | 1.22× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,030.0 | 840.0 | 1.23× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,450.1 | 1,180.0 | 1.23× faster |
| repeat | 1,024 elements | 2,797.0 | 2,275.5 | 1.23× faster |
| Output reuse: log2 | 8 × 3, float64 | 530.0 | 430.0 | 1.23× faster |
| floor divide | 1,024 elements | 8,230.2 | 6,673.1 | 1.23× faster |
| around | 1,024 elements | 2,071.5 | 1,678.0 | 1.23× faster |
| log10 | 3 elements | 465.0 | 374.5 | 1.24× faster |
| Array method: reshape | 1,024 elements | 282.9 | 227.2 | 1.25× faster |
| Array method: astype | 3 elements | 376.2 | 302.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 1,200.0 | 1.25× faster |
| arcsin | 3 elements | 447.0 | 357.5 | 1.25× faster |
| log1p | 3 elements | 471.5 | 376.0 | 1.25× faster |
| sinh | 3 elements | 482.5 | 383.5 | 1.26× faster |
| log2 | 3 elements | 463.0 | 365.0 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 240.5 | 189.5 | 1.27× faster |
| integer minimum | 1,024 elements, int64 | 704.9 | 554.4 | 1.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,300.0 | 10,350.5 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: floor divide | 8 × 3, float64 | 810.0 | 630.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,800.0 | 1.29× faster |
| floor divide | 3 elements | 405.8 | 314.7 | 1.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,865.1 | 2,995.1 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 840.0 | 650.0 | 1.29× faster |
| arctan | 3 elements | 447.5 | 346.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.5 | 1.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 1,300.0 | 1.31× faster |
| log | 3 elements | 474.5 | 361.5 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 3,800.0 | 1.32× faster |
| empty | 1,024 elements | 219.5 | 166.5 | 1.32× faster |
| Output reuse: less | 512 × 3, float64 | 990.1 | 750.0 | 1.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,350.5 | 10,101.0 | 1.32× faster |
| exp | 3 elements | 478.5 | 362.0 | 1.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 940.0 | 710.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 193.4 | 146.0 | 1.32× faster |
| Array method: ravel | 3 elements | 194.9 | 147.0 | 1.33× faster |
| trunc | 3 elements | 447.5 | 337.5 | 1.33× faster |
| integer maximum | 1,024 elements, int64 | 735.0 | 554.1 | 1.33× faster |
| expm1 | 3 elements | 477.5 | 359.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,800.0 | 1.33× faster |
| square | 3 elements | 450.5 | 336.0 | 1.34× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 320.0 | 1.34× faster |
| Output reuse: equal | 512 × 3, float64 | 1,000.0 | 740.0 | 1.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,400.0 | 1.36× faster |
| ptp | 1,024 elements | 3,004.0 | 2,187.5 | 1.37× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,030.0 | 750.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.5 | 7,200.5 | 1.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 4,800.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| Output reuse: remainder | 8 × 3, float64 | 800.0 | 580.0 | 1.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 402.3 | 291.5 | 1.38× faster |
| Output reuse: greater | 512 × 3, float64 | 1,050.0 | 760.0 | 1.38× faster |
| std | 1,024 elements | 14,349.2 | 10,310.6 | 1.39× faster |
| nvarray | 3 elements | 209.3 | 150.1 | 1.39× faster |
| Output reuse: power | 8 × 3, float64 | 950.0 | 680.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,000.0 | 7,150.5 | 1.40× faster |
| unique | 1,024 elements | 11,928.2 | 8,518.1 | 1.40× faster |
| fromiter | 1,024 elements | 21,701.3 | 15,429.2 | 1.41× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 410.0 | 1.41× faster |
| std | 3 elements | 12,872.2 | 9,074.1 | 1.42× faster |
| squeeze | 1 × 3 | 353.5 | 249.0 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 4,000.0 | 1.43× faster |
| integer abs | 1,024 elements, int64 | 684.0 | 480.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 10,145.2 | 7,115.1 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| squared distance | 1,024 elements | 1,747.5 | 1,222.7 | 1.43× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,030.0 | 720.0 | 1.43× faster |
| concatenate | 3 elements | 709.0 | 494.0 | 1.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,400.0 | 7,901.0 | 1.44× faster |
| integer absolute | 1,024 elements, int64 | 690.3 | 477.9 | 1.44× faster |
| random.seed | seed value | 1,674.5 | 1,158.5 | 1.45× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 3,800.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 3,800.0 | 1.45× faster |
| clip | 1,024 elements | 3,116.8 | 2,151.0 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,210.0 | 1,525.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| float64 | scalar 1,024 | 199.0 | 136.5 | 1.46× faster |
| zeros | 3 elements | 201.2 | 138.0 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 1,200.0 | 1.46× faster |
| empty | 3 elements | 196.3 | 134.6 | 1.46× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,600.0 | 1.46× faster |
| float64 | scalar 3 | 200.0 | 136.5 | 1.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.5 | 3,700.0 | 1.47× faster |
| concatenate | 1,024 elements | 1,086.0 | 736.5 | 1.47× faster |
| flip | 1,024 elements | 561.0 | 379.0 | 1.48× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,740.1 | 2,520.0 | 1.48× faster |
| flip | 3 elements | 561.5 | 376.5 | 1.49× faster |
| 3D vector squared distance | pre-existing rows | 1,096.7 | 732.2 | 1.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,745.1 | 2,500.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,530.0 | 1,020.0 | 1.50× faster |
| Output reuse: invert | 512 × 3, int64 | 750.0 | 500.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,285.0 | 855.0 | 1.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 673.2 | 446.9 | 1.51× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 345.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,800.0 | 4,500.0 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,100.0 | 1.52× faster |
| 2D vector squared distance | pre-existing rows | 1,113.3 | 733.0 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,050.0 | 1.52× faster |
| zeros | 1,024 elements | 325.7 | 213.5 | 1.53× faster |
| squared distance | 3 elements | 1,096.1 | 718.4 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,700.0 | 15,500.0 | 1.53× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,080.0 | 705.0 | 1.53× faster |
| logical and | 3 elements | 398.3 | 259.5 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 2,600.0 | 1.54× faster |
| fabs | 3 elements | 394.5 | 256.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 14,600.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 1,200.0 | 1.54× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,635.1 | 1,060.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| square | 1,024 elements | 728.5 | 471.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,150.5 | 14,300.0 | 1.55× faster |
| iterable | 3 elements | 183.0 | 118.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,500.5 | 14,501.0 | 1.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,120.0 | 720.1 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Array method: astype | 1,024 elements | 876.3 | 563.0 | 1.56× faster |
| iterable | 1,024 elements | 184.5 | 118.5 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,600.0 | 15,101.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: divide | 512 × 3, float64 | 1,630.0 | 1,040.0 | 1.57× faster |
| Array method: prod | 1,024 elements | 1,933.0 | 1,229.5 | 1.57× faster |
| deg2rad | 3 elements | 365.0 | 231.6 | 1.58× faster |
| nvarray | 1,024 elements | 322.3 | 204.5 | 1.58× faster |
| bincount | 3 elements | 423.0 | 268.0 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.0 | 2,500.0 | 1.58× faster |
| hypot | 1,024 elements | 9,252.4 | 5,832.4 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 900.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 6,100.0 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,230.0 | 770.0 | 1.60× faster |
| array | 3 elements | 347.6 | 217.6 | 1.60× faster |
| atleast 1d | 1,024 elements | 356.0 | 222.5 | 1.60× faster |
| integer multiply | 1,024 elements, int64 | 815.2 | 508.9 | 1.60× faster |
| bitwise and | 1,024 elements | 735.6 | 457.5 | 1.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 900.0 | 1.61× faster |
| Output reuse: tan | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| Array method: flatten | 3 elements | 306.6 | 190.1 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,100.0 | 13,701.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,650.0 | 3,500.0 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 630.0 | 390.0 | 1.62× faster |
| logical and | 1,024 elements | 1,571.9 | 970.7 | 1.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 3,700.0 | 1.62× faster |
| Array method: copy | 3 elements | 286.0 | 176.2 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,000.0 | 14,100.0 | 1.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,110.0 | 680.1 | 1.63× faster |
| where(condition): 1d | 8 elements | 490.0 | 300.0 | 1.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,080.0 | 660.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,150.5 | 6,200.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 3,600.0 | 1.64× faster |
| integer operator.multiply | 1,024 elements, int64 | 857.8 | 523.2 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 870.0 | 530.0 | 1.64× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,140.0 | 690.1 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,600.0 | 1.65× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,855.1 | 1,725.0 | 1.66× faster |
| atleast 1d | 3 elements | 371.0 | 223.5 | 1.66× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,220.8 | 38,055.5 | 1.66× faster |
| Output reuse: arccos | 8 × 3, float64 | 565.0 | 340.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 6,000.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,100.0 | 6,050.0 | 1.67× faster |
| var | 3 elements | 11,390.6 | 6,817.1 | 1.67× faster |
| var | 1,024 elements | 13,308.7 | 7,944.6 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 620.0 | 370.0 | 1.68× faster |
| radians | 3 elements | 370.0 | 220.8 | 1.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,685.8 | 38,000.4 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,576.8 | 3,327.4 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,800.5 | 14,200.0 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| take | 1,024 elements | 2,504.5 | 1,483.5 | 1.69× faster |
| Arguments: take clip | 512 × 3, float64 | 2,915.0 | 1,725.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 2,600.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 880.0 | 520.0 | 1.69× faster |
| Output reuse: sign | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 815.0 | 480.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,800.0 | 4,000.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,750.0 | 2,200.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 850.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 850.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 771.4 | 449.5 | 1.72× faster |
| Array method: copy | 1,024 elements | 600.4 | 349.5 | 1.72× faster |
| frombuffer.writable | 3 elements | 302.5 | 175.5 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Arguments: bincount weights | 8 elements | 570.0 | 330.0 | 1.73× faster |
| bitwise or | 1,024 elements | 684.9 | 396.1 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,400.0 | 10,601.0 | 1.74× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 730.0 | 420.0 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 299.0 | 172.0 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,700.0 | 2,700.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 3,500.0 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,750.5 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 480.0 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,145.1 | 650.0 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 740.0 | 420.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 3,800.0 | 1.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,490.0 | 1,410.0 | 1.77× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,095.2 | 7,410.1 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,700.0 | 11,700.0 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 550.1 | 310.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,700.0 | 11,100.0 | 1.77× faster |
| Output reuse: divide | 8 × 3, float64 | 640.0 | 360.0 | 1.78× faster |
| logical or | 1,024 elements | 1,564.2 | 878.1 | 1.78× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,275.9 | 38,850.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,001.0 | 5,600.0 | 1.79× faster |
| copysign | 3 elements | 480.5 | 269.0 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.5 | 700.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,400.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,400.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,300.0 | 2,400.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,250.5 | 11,800.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,300.0 | 10,700.0 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,145.4 | 17,240.2 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,601.0 | 11,400.0 | 1.81× faster |
| frombuffer | 3 elements | 372.5 | 206.0 | 1.81× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,305.9 | 38,240.5 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,800.0 | 3,750.5 | 1.81× faster |
| fmin | 3 elements | 484.5 | 266.5 | 1.82× faster |
| isnan | 3 elements | 384.0 | 210.5 | 1.82× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 730.0 | 400.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 2,300.0 | 1.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,170.0 | 640.0 | 1.83× faster |
| Output reuse: add | 512 × 3, float64 | 1,190.1 | 650.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,650.0 | 900.0 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 550.0 | 300.0 | 1.83× faster |
| Output reuse: floor | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,460.1 | 2,430.0 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 5,025.3 | 2,736.1 | 1.84× faster |
| atleast 2d | 1,024 elements | 628.5 | 342.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,850.0 | 1.84× faster |
| isscalar | 3 elements | 823.0 | 447.5 | 1.84× faster |
| atleast 2d | 3 elements | 603.5 | 328.0 | 1.84× faster |
| sin out | 8 elements | 460.0 | 250.0 | 1.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,405.1 | 4,020.1 | 1.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 3,850.0 | 1.84× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 775.1 | 419.9 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| fmax | 3 elements | 488.5 | 264.5 | 1.85× faster |
| integer pow | 1,024 elements, int64 | 1,992.7 | 1,077.8 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,750.0 | 11,200.0 | 1.85× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 350.1 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| cos | 3 elements | 373.3 | 200.7 | 1.86× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 360.0 | 1.86× faster |
| logical xor | 3 elements | 392.1 | 210.3 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.0 | 520.0 | 1.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,790.1 | 6,320.1 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,550.5 | 11,000.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,100.0 | 3,800.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,801.0 | 12,200.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 710.6 | 379.7 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.5 | 800.0 | 1.88× faster |
| integer power | 1,024 elements, int64 | 2,007.1 | 1,069.7 | 1.88× faster |
| isfinite | 3 elements | 418.0 | 221.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 2,068.5 | 1,095.0 | 1.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,950.1 | 2,620.1 | 1.89× faster |
| amax | 1,024 elements | 1,893.4 | 1,001.2 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,700.5 | 12,500.5 | 1.90× faster |
| logical or | 3 elements | 393.5 | 207.5 | 1.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,450.5 | 13,400.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,500.0 | 5,000.0 | 1.90× faster |
| empty like | 3 elements | 355.5 | 187.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,350.5 | 12,800.0 | 1.90× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 210.0 | 1.90× faster |
| amin | 1,024 elements | 1,916.8 | 1,004.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,100.0 | 12,600.0 | 1.91× faster |
| sqrt out | 8 elements | 440.0 | 230.0 | 1.91× faster |
| bitwise xor | 1,024 elements | 708.8 | 370.4 | 1.91× faster |
| isscalar | 1,024 elements | 809.5 | 422.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,400.0 | 4,900.0 | 1.92× faster |
| copy | 3 elements | 548.5 | 285.5 | 1.92× faster |
| arange | 1,024 elements | 740.3 | 384.9 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,251.0 | 13,100.0 | 1.93× faster |
| arctan2 | 3 elements | 437.0 | 226.3 | 1.93× faster |
| where(condition): 2d | 512 × 2 | 5,660.0 | 2,930.0 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 2,378.9 | 1,230.3 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,600.0 | 12,200.0 | 1.93× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 800.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 3,400.0 | 1.94× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,700.0 | 1,390.0 | 1.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 350.0 | 1.94× faster |
| integer negative | 1,024 elements, int64 | 644.8 | 330.7 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,100.0 | 10,300.0 | 1.95× faster |
| Output reuse: abs | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| matmul | 1,024 elements | 876.7 | 448.3 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,850.5 | 3,500.0 | 1.96× faster |
| ndim | 1,024 elements | 283.0 | 144.5 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 2,400.6 | 1,221.5 | 1.97× faster |
| ndim | 3 elements | 283.5 | 144.0 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,500.0 | 9,900.0 | 1.97× faster |
| Arguments: take clip | 8 × 3, float64 | 1,310.1 | 665.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,700.0 | 10,500.0 | 1.97× faster |
| Array method: all | 1,024 elements | 1,531.0 | 776.5 | 1.97× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,023.1 | 4,063.4 | 1.97× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,900.0 | 5,000.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,400.5 | 11,800.0 | 1.98× faster |
| operator.xor | 1,024 elements | 735.2 | 370.7 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 9,800.0 | 1.99× faster |
| fromiter | 3 elements | 843.5 | 423.5 | 1.99× faster |
| integer operator.negative | 1,024 elements, int64 | 615.1 | 308.6 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,750.0 | 11,400.0 | 2.00× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,405.2 | 5,710.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 450.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 820.0 | 410.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 900.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.5 | 700.0 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,515.3 | 1,255.7 | 2.00× faster |
| signbit | 3 elements | 457.0 | 228.0 | 2.00× faster |
| round.decimals | 3 elements | 3,122.5 | 1,557.0 | 2.01× faster |
| right shift | 3 elements | 390.7 | 194.6 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,600.5 | 12,700.0 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,601.0 | 12,700.0 | 2.02× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,735.1 | 1,850.0 | 2.02× faster |
| around.decimals | 3 elements | 3,213.0 | 1,585.0 | 2.03× faster |
| fmin.different | 3 elements | 418.0 | 206.0 | 2.03× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,955.4 | 14,250.2 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 403.4 | 198.4 | 2.03× faster |
| integer operator.subtract | 1,024 elements, int64 | 767.9 | 377.5 | 2.03× faster |
| sin | 3 elements | 378.9 | 186.1 | 2.04× faster |
| squeeze | 1 × 16 × 64 | 355.5 | 174.5 | 2.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.5 | 2,500.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,450.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,400.0 | 2.04× faster |
| rint | 3 elements | 459.5 | 225.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,500.0 | 2,200.0 | 2.05× faster |
| Output reuse: negative | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| integer operator.invert | 1,024 elements, int64 | 616.2 | 301.1 | 2.05× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,290.0 | 630.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,000.5 | 11,700.0 | 2.05× faster |
| bitwise invert | 1,024 elements | 610.1 | 296.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 2,600.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,250.5 | 2,550.0 | 2.06× faster |
| isinf | 3 elements | 462.5 | 224.5 | 2.06× faster |
| diagonal | 1 × 3 | 918.5 | 444.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,550.5 | 5,100.0 | 2.07× faster |
| operator.divmod | 3 elements | 976.0 | 471.6 | 2.07× faster |
| size | 1,024 elements | 324.0 | 156.5 | 2.07× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,600.0 | 13,300.0 | 2.08× faster |
| integer power | 3 elements, int64 | 399.9 | 192.2 | 2.08× faster |
| size | 3 elements | 325.5 | 156.0 | 2.09× faster |
| integer pow | 3 elements, int64 | 401.8 | 192.5 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 786.1 | 376.1 | 2.09× faster |
| invert | 1,024 elements | 621.5 | 297.3 | 2.09× faster |
| integer greater equal | 3 elements, int64 | 396.0 | 189.4 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| bitwise invert | 3 elements | 365.1 | 174.4 | 2.09× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,320.0 | 630.0 | 2.10× faster |
| arange | 3 elements | 442.9 | 211.0 | 2.10× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| integer add | 1,024 elements, int64 | 760.0 | 361.9 | 2.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,327.6 | 631.9 | 2.10× faster |
| integer greater | 3 elements, int64 | 393.8 | 187.0 | 2.11× faster |
| bitwise not | 1,024 elements | 627.1 | 297.4 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,850.0 | 2,300.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| equal | 3 elements | 421.3 | 199.1 | 2.12× faster |
| dot | 1,024 elements | 713.3 | 336.8 | 2.12× faster |
| distance | 1,024 elements | 2,826.7 | 1,333.6 | 2.12× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 619.0 | 292.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,350.5 | 12,900.0 | 2.12× faster |
| bitwise or | 3 elements | 360.3 | 169.9 | 2.12× faster |
| sign | 3 elements | 374.4 | 176.5 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 4,970.1 | 2,340.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 850.0 | 400.0 | 2.12× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 320.0 | 2.12× faster |
| integer mod | 3 elements, int64 | 392.4 | 184.5 | 2.13× faster |
| integer remainder | 3 elements, int64 | 405.4 | 190.5 | 2.13× faster |
| frombuffer | 1,024 elements | 370.5 | 174.0 | 2.13× faster |
| left shift | 3 elements | 386.3 | 181.2 | 2.13× faster |
| integer less equal | 3 elements, int64 | 400.5 | 187.6 | 2.13× faster |
| arccos | 3 elements | 376.1 | 176.1 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.0 | 11,000.5 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,200.0 | 2.14× faster |
| integer equal | 3 elements, int64 | 399.8 | 186.7 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: left shift | 8 × 3, int64 | 750.0 | 350.0 | 2.14× faster |
| diagonal | 32 × 32 | 930.5 | 434.0 | 2.14× faster |
| ceil | 3 elements | 400.7 | 186.8 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,000.0 | 2.15× faster |
| integer less | 3 elements, int64 | 401.9 | 186.6 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 2,600.0 | 2.15× faster |
| floor | 3 elements | 396.3 | 183.9 | 2.15× faster |
| bitwise and | 3 elements | 399.8 | 185.5 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,380.1 | 2,030.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,800.0 | 5,000.0 | 2.16× faster |
| Arguments: std correction | 512 × 3, float64 | 29,485.4 | 13,615.2 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| less | 3 elements | 395.2 | 182.3 | 2.17× faster |
| integer divmod | 3 elements, int64 | 966.6 | 445.7 | 2.17× faster |
| Output reuse: std | 512 × 3, float64 | 30,395.4 | 14,000.2 | 2.17× faster |
| tan | 3 elements | 391.3 | 180.2 | 2.17× faster |
| invert | 3 elements | 362.6 | 166.8 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,000.0 | 2,300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| Output reuse: var | 512 × 3, float64 | 28,215.3 | 12,945.2 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,600.0 | 12,200.5 | 2.18× faster |
| hypot | 3 elements | 406.0 | 185.7 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,100.0 | 2.19× faster |
| negative | 1,024 elements | 645.4 | 294.5 | 2.19× faster |
| 2D vector absolute value | pre-existing rows | 355.6 | 162.1 | 2.19× faster |
| not equal | 3 elements | 402.4 | 183.4 | 2.19× faster |
| integer add | 3 elements, int64 | 407.6 | 185.7 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,500.0 | 2.20× faster |
| integer absolute | 3 elements, int64 | 370.7 | 168.3 | 2.20× faster |
| positive | 3 elements | 369.1 | 167.5 | 2.20× faster |
| 3D vector absolute value | pre-existing rows | 357.2 | 162.0 | 2.20× faster |
| abs | 1,024 elements | 660.2 | 299.2 | 2.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,335.4 | 13,745.1 | 2.21× faster |
| integer multiply | 3 elements, int64 | 398.9 | 180.6 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| integer subtract | 3 elements, int64 | 394.3 | 178.3 | 2.21× faster |
| greater | 3 elements | 403.9 | 182.4 | 2.21× faster |
| bitwise not | 3 elements | 370.5 | 167.2 | 2.22× faster |
| integer positive | 3 elements, int64 | 370.1 | 167.0 | 2.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,530.0 | 690.0 | 2.22× faster |
| interp.periodic | 1,024 elements | 38,488.0 | 17,349.2 | 2.22× faster |
| Output reuse: concatenate | 8 × 3, float64 | 955.0 | 430.0 | 2.22× faster |
| integer not equal | 3 elements, int64 | 427.6 | 192.5 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,225.0 | 1,450.1 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| Output reuse: take | 8 × 3, float64 | 1,870.1 | 840.1 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| Arguments: var dtype | 512 × 3, float64 | 27,930.4 | 12,525.2 | 2.23× faster |
| empty like | 1,024 elements | 390.5 | 175.0 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 8,016.0 | 3,581.3 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,590.0 | 710.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| Arguments: var correction | 512 × 3, float64 | 28,560.3 | 12,735.2 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,300.0 | 3,700.0 | 2.24× faster |
| bitwise xor | 3 elements | 397.1 | 176.9 | 2.24× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,780.3 | 12,805.1 | 2.25× faster |
| logical not | 3 elements | 378.9 | 168.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| column stack | 1,024 elements | 3,021.5 | 1,339.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,350.5 | 9,000.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 372.6 | 164.7 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 3,400.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| squared length | 1,024 elements | 768.4 | 338.5 | 2.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,400.0 | 3,700.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,200.0 | 2.27× faster |
| greater equal | 3 elements | 423.6 | 186.1 | 2.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 660.1 | 290.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| absolute | 1,024 elements | 689.3 | 301.5 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,350.0 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 463.3 | 201.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| sqrt | 3 elements | 368.8 | 160.3 | 2.30× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,370.1 | 2,330.0 | 2.30× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 680.0 | 295.0 | 2.31× faster |
| integer minimum | 3 elements, int64 | 410.3 | 177.9 | 2.31× faster |
| integer maximum | 3 elements, int64 | 412.4 | 178.8 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,151.0 | 8,300.5 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 670.0 | 290.0 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,100.0 | 3,500.0 | 2.31× faster |
| less equal | 3 elements | 423.1 | 182.8 | 2.31× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,340.0 | 1,010.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,200.0 | 2.32× faster |
| operator.matmul | 1,024 elements | 932.5 | 401.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,350.5 | 2,300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| Output reuse: right shift | 8 × 3, int64 | 840.0 | 360.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.5 | 600.0 | 2.33× faster |
| integer operator.less | 3 elements, int64 | 467.3 | 199.9 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 465.5 | 198.5 | 2.35× faster |
| Array method: flatten | 1,024 elements | 529.4 | 225.3 | 2.35× faster |
| abs | 3 elements | 380.3 | 161.4 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,500.0 | 8,700.0 | 2.36× faster |
| inner | 1,024 elements | 963.0 | 408.5 | 2.36× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| integer negative | 3 elements, int64 | 399.6 | 168.5 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,520.0 | 1,060.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,850.5 | 3,300.0 | 2.38× faster |
| copysign | 1,024 elements | 1,326.5 | 557.0 | 2.38× faster |
| integer operator.power | 3 elements, int64 | 453.4 | 190.1 | 2.39× faster |
| absolute | 3 elements | 382.2 | 160.1 | 2.39× faster |
| copy | 1,024 elements | 843.5 | 353.0 | 2.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| divmod | 3 elements | 939.5 | 392.0 | 2.40× faster |
| random.rand | 3 elements | 744.0 | 310.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,851.0 | 10,750.5 | 2.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,200.0 | 2.41× faster |
| integer operator.not equal | 3 elements, int64 | 470.4 | 194.4 | 2.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D vector unary plus | pre-existing rows | 373.6 | 154.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| random.randint | 1,024 elements | 15,047.2 | 6,191.1 | 2.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 725.6 | 298.3 | 2.43× faster |
| integer operator.less equal | 3 elements, int64 | 470.0 | 193.1 | 2.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: hypot | 8 × 3, float64 | 830.0 | 340.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,800.0 | 2.44× faster |
| result type | 3 elements | 254.3 | 103.8 | 2.45× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| cumprod | 1,024 elements | 5,414.8 | 2,210.1 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| array split | 1,024 elements | 9,574.6 | 3,890.5 | 2.46× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 640.0 | 260.0 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.equal | 3 elements, int64 | 467.6 | 189.5 | 2.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,400.0 | 3,800.0 | 2.47× faster |
| operator.floordiv | 3 elements | 454.8 | 183.8 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,750.5 | 10,000.0 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| integer operator.bitwise or | 3 elements, int64 | 460.0 | 185.4 | 2.48× faster |
| 2D vector distance | pre-existing rows | 1,956.0 | 786.9 | 2.49× faster |
| diff | 3 elements | 2,740.0 | 1,102.0 | 2.49× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,245.0 | 500.0 | 2.49× faster |
| 3D vector unary plus | pre-existing rows | 384.0 | 154.1 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,750.0 | 700.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 1,024 elements | 8,000.0 | 3,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,501.0 | 7,800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.5 | 2,200.0 | 2.50× faster |
| result type | 1,024 elements | 257.3 | 102.9 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 474.5 | 189.6 | 2.50× faster |
| operator.right shift | 3 elements | 441.5 | 175.9 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 462.8 | 183.6 | 2.52× faster |
| negative | 3 elements | 403.3 | 159.9 | 2.52× faster |
| diff | 1,024 elements | 3,434.5 | 1,360.5 | 2.52× faster |
| 3D vector distance | pre-existing rows | 1,977.4 | 782.3 | 2.53× faster |
| shape | 3 elements | 301.0 | 119.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,800.5 | 9,800.0 | 2.53× faster |
| distance | 3 elements | 2,003.8 | 791.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.5 | 1,500.0 | 2.53× faster |
| shape | 1,024 elements | 300.5 | 118.5 | 2.54× faster |
| operator.left shift | 3 elements | 441.3 | 173.9 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 550.0 | 2.55× faster |
| integer remainder | 1,024 elements, int64 | 7,607.0 | 2,985.2 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,001.0 | 10,201.0 | 2.55× faster |
| bool | scalar 3 | 306.0 | 120.0 | 2.55× faster |
| bool | scalar 1,024 | 307.5 | 120.5 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,450.0 | 1,350.0 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,700.0 | 3,400.0 | 2.56× faster |
| operator.xor | 3 elements | 451.0 | 175.6 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,100.0 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 395.5 | 153.6 | 2.57× faster |
| where | 1,024 elements | 1,704.5 | 661.1 | 2.58× faster |
| integer mod | 1,024 elements, int64 | 7,651.9 | 2,955.1 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,950.5 | 10,400.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,700.0 | 10,650.5 | 2.60× faster |
| integer operator.add | 3 elements, int64 | 458.2 | 176.1 | 2.60× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,875.7 | 3,025.8 | 2.60× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,070.0 | 795.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 400.9 | 153.8 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,750.0 | 2,200.0 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| Array method: prod | 3 elements | 751.0 | 286.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,150.5 | 3,100.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,150.5 | 3,100.0 | 2.63× faster |
| integer operator.invert | 3 elements, int64 | 407.7 | 154.9 | 2.63× faster |
| integer operator.subtract | 3 elements, int64 | 463.6 | 175.8 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,350.0 | 2.64× faster |
| Output reuse: copysign | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| unravel index | 3 elements | 908.5 | 344.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| column stack | 3 elements | 1,929.0 | 727.5 | 2.65× faster |
| nonzero | 3 elements | 705.5 | 266.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 1,900.0 | 2.66× faster |
| integer operator.multiply | 3 elements, int64 | 470.7 | 177.0 | 2.66× faster |
| prod | 1,024 elements | 2,952.5 | 1,108.5 | 2.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.5 | 1,500.0 | 2.67× faster |
| array equiv | 1,024 elements | 2,809.0 | 1,052.5 | 2.67× faster |
| transpose | 16 × 64 | 511.5 | 191.5 | 2.67× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,950.0 | 730.0 | 2.67× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,600.1 | 970.0 | 2.68× faster |
| split | 1,024 elements | 10,743.1 | 4,007.1 | 2.68× faster |
| Arguments: interp period | 512 elements | 17,255.2 | 6,405.1 | 2.69× faster |
| array equal | 1,024 elements | 2,442.0 | 906.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| nanmax | 1,024 elements, finite/NaN | 3,674.0 | 1,357.5 | 2.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,550.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 3,800.0 | 2.71× faster |
| nanmin | 1,024 elements, finite/NaN | 3,663.1 | 1,351.0 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| vstack | 1,024 elements | 2,989.5 | 1,098.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,500.0 | 10,100.0 | 2.72× faster |
| 2D vector negation | pre-existing rows | 403.0 | 147.6 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,050.1 | 750.0 | 2.73× faster |
| transpose | 1 × 3 | 525.0 | 192.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,200.0 | 3,350.0 | 2.75× faster |
| array split | 3 elements | 8,470.6 | 3,074.0 | 2.76× faster |
| operator.divmod | 1,024 elements | 9,196.1 | 3,335.4 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,450.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 2,300.0 | 2.76× faster |
| integer divmod | 1,024 elements, int64 | 9,251.9 | 3,349.2 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,300.0 | 1,550.0 | 2.77× faster |
| integer floor divide | 1,024 elements, int64 | 7,731.4 | 2,784.0 | 2.78× faster |
| Output reuse: equal | 8 × 3, float64 | 640.0 | 230.0 | 2.78× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,035.2 | 5,760.1 | 2.78× faster |
| 3D vector negation | pre-existing rows | 409.6 | 147.1 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 2,400.0 | 2.79× faster |
| Output reuse: take | 512 × 3, float64 | 4,030.0 | 1,440.0 | 2.80× faster |
| operator.floordiv | 1,024 elements | 7,682.7 | 2,740.8 | 2.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: round | 8 × 3, float64 | 1,270.0 | 450.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,800.0 | 1,700.0 | 2.82× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,065.0 | 730.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 5,100.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| Array method: min | 3 elements | 726.2 | 254.2 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 5,000.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 1,900.0 | 2.87× faster |
| Output reuse: not equal | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: less | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: less equal | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.5 | 1,550.5 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 5,000.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| reshape | 1,024 elements | 888.0 | 308.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 665.1 | 230.0 | 2.89× faster |
| integer divide | 3 elements, int64 | 885.6 | 305.5 | 2.90× faster |
| integer true divide | 3 elements, int64 | 889.9 | 306.2 | 2.91× faster |
| vstack | 3 elements | 2,346.5 | 807.0 | 2.91× faster |
| nonzero | 1,024 elements | 3,203.5 | 1,100.5 | 2.91× faster |
| count nonzero | 3 elements | 408.0 | 140.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,315.1 | 450.0 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,300.0 | 4,550.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 650.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| Array method: max | 3 elements | 727.4 | 248.2 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,850.0 | 3,700.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,500.0 | 4,600.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,800.0 | 4,700.0 | 2.94× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,940.1 | 1,340.0 | 2.94× faster |
| integer positive | 1,024 elements, int64 | 680.2 | 230.8 | 2.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,901.0 | 9,100.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 1,035.1 | 350.0 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,825.0 | 950.0 | 2.97× faster |
| int64 | scalar 3 | 351.0 | 117.5 | 2.99× faster |
| diag | 32 elements | 1,629.0 | 545.0 | 2.99× faster |
| degrees | 1,024 elements | 1,829.6 | 611.7 | 2.99× faster |
| integer operator.negative | 3 elements, int64 | 435.0 | 145.2 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 700.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| integer operator.positive | 1,024 elements, int64 | 657.4 | 218.3 | 3.01× faster |
| split | 3 elements | 9,670.1 | 3,199.0 | 3.02× faster |
| Array method: any | 3 elements | 1,378.0 | 455.0 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,950.5 | 1,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 4,600.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.5 | 4,200.0 | 3.05× faster |
| Output reuse: clip | 8 × 3, float64 | 2,410.0 | 790.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,951.0 | 4,900.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,450.5 | 4,400.0 | 3.06× faster |
| Arguments: index range | 512 × 3, float64 | 26,540.3 | 8,680.2 | 3.06× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,360.1 | 770.0 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| interp.unordered | 3 elements | 908.0 | 294.5 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,650.5 | 9,600.0 | 3.09× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 479.0 | 155.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,350.5 | 4,300.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,700.5 | 4,400.5 | 3.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 4,550.0 | 3.12× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,155.0 | 690.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,200.0 | 4,200.0 | 3.14× faster |
| integer operator.true divide | 3 elements, int64 | 953.7 | 302.7 | 3.15× faster |
| eye | 2 × 2 | 1,354.5 | 429.5 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| rad2deg | 1,024 elements | 1,792.6 | 568.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| interp | 3 elements | 976.5 | 308.5 | 3.17× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 300.0 | 3.17× faster |
| reshape | 3 elements | 896.5 | 282.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.5 | 4,800.0 | 3.19× faster |
| intp | scalar 3 | 377.5 | 118.0 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,300.0 | 9,150.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,700.0 | 4,900.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,150.5 | 4,100.0 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| trace | 32 × 32 | 1,428.0 | 442.5 | 3.23× faster |
| flatnonzero | 1,024 elements | 3,895.6 | 1,207.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 650.0 | 3.23× faster |
| fliplr | 3 elements | 454.5 | 140.5 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 4,100.5 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 4,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,800.0 | 3.25× faster |
| int64 | scalar 1,024 | 382.0 | 117.5 | 3.25× faster |
| diag | 3 elements | 1,395.0 | 429.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,700.5 | 4,200.5 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| sort | 3 elements, non-monotonic | 1,024.5 | 313.0 | 3.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,900.1 | 580.0 | 3.28× faster |
| fliplr | 1,024 elements | 462.0 | 141.0 | 3.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| searchsorted | 1,024 elements | 14,023.2 | 4,276.1 | 3.28× faster |
| Output reuse: std | 8 × 3, float64 | 11,265.1 | 3,430.1 | 3.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,900.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| Output reuse: stack | 8 × 3, float64 | 2,880.0 | 870.0 | 3.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.5 | 1,600.0 | 3.31× faster |
| Array protocol: reversed | 1,024 int64 elements | 35,623.0 | 10,735.1 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,950.5 | 4,500.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,001.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.5 | 600.0 | 3.33× faster |
| stack | 1,024 elements | 3,272.8 | 980.5 | 3.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,700.0 | 1,700.0 | 3.35× faster |
| eye | 32 × 32 | 1,702.0 | 507.0 | 3.36× faster |
| Array protocol: iter | 3 int64 elements | 759.7 | 226.1 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 4,400.0 | 3.36× faster |
| array equiv | 3 elements | 2,251.0 | 668.5 | 3.37× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,115.1 | 2,990.0 | 3.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| intp | scalar 1,024 | 396.5 | 117.0 | 3.39× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,630.0 | 480.0 | 3.40× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,100.0 | 4,150.5 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,250.5 | 3,900.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,000.5 | 4,400.0 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,640.0 | 480.0 | 3.42× faster |
| count nonzero | 1,024 elements | 897.5 | 262.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,680.0 | 490.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 2,300.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 4,600.0 | 3.43× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,950.0 | 4,350.5 | 3.44× faster |
| trace | 1 × 3 | 1,425.5 | 414.0 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,900.0 | 4,000.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Array protocol: iter | 1,024 int64 elements | 36,262.0 | 10,282.1 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,100.0 | 3,700.0 | 3.54× faster |
| array equal | 3 elements | 1,827.5 | 516.0 | 3.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,250.0 | 4,300.5 | 3.55× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 450.0 | 3.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,400.0 | 3.57× faster |
| outer | 1,024 elements | 11,852.7 | 3,315.0 | 3.58× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,250.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,050.5 | 3,900.0 | 3.60× faster |
| Array method: sum | 1,024 elements | 1,350.5 | 373.5 | 3.62× faster |
| Output reuse: var | 8 × 3, float64 | 10,830.1 | 2,990.1 | 3.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,655.1 | 3,210.1 | 3.63× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,230.1 | 1,990.0 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,550.5 | 4,000.0 | 3.64× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,305.2 | 3,105.1 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.5 | 3,800.0 | 3.66× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 450.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,570.0 | 970.0 | 3.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| broadcast arrays | 3 elements | 1,608.5 | 436.5 | 3.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,950.5 | 3,500.0 | 3.70× faster |
| flatnonzero | 3 elements | 1,423.0 | 382.5 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,500.0 | 3,600.0 | 3.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| matmul | 3 elements | 782.1 | 208.4 | 3.75× faster |
| Arguments: std correction | 8 × 3, float64 | 11,715.2 | 3,120.0 | 3.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,650.5 | 3,900.0 | 3.76× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,445.0 | 910.1 | 3.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,400.0 | 3,800.0 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 950.0 | 250.0 | 3.80× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,615.1 | 950.0 | 3.81× faster |
| frombuffer.offset | 1,024 elements | 698.5 | 183.5 | 3.81× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,775.2 | 2,830.0 | 3.81× faster |
| positive | 1,024 elements | 881.5 | 231.4 | 3.81× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,220.0 | 320.0 | 3.81× faster |
| stack | 3 elements | 2,449.0 | 641.7 | 3.82× faster |
| full | 1,024 elements | 1,066.5 | 277.5 | 3.84× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,230.0 | 320.0 | 3.84× faster |
| Output reuse: radians | 512 × 3, float64 | 2,310.0 | 600.0 | 3.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,400.0 | 3.86× faster |
| frombuffer.offset | 3 elements | 691.0 | 179.0 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 3,600.0 | 3.86× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,130.2 | 2,870.1 | 3.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,050.0 | 3.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| rollaxis | 1 × 3 | 855.0 | 218.0 | 3.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,300.0 | 3.92× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,080.1 | 530.1 | 3.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| ravel multi index | 3 elements | 1,060.0 | 269.5 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 3,500.0 | 3.94× faster |
| all | 1,024 elements | 2,757.4 | 697.5 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,650.5 | 3,200.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,650.5 | 3,200.0 | 3.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,850.0 | 3,500.0 | 3.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,550.1 | 2,160.0 | 3.96× faster |
| broadcast arrays | 1,024 elements | 1,610.5 | 405.0 | 3.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,830.1 | 2,220.1 | 3.98× faster |
| Arguments: var correction | 8 × 3, float64 | 11,150.1 | 2,800.1 | 3.98× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 3,700.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| Array method: sum | 3 elements | 706.5 | 175.6 | 4.02× faster |
| identity | 2 × 2 | 1,928.0 | 477.5 | 4.04× faster |
| broadcast shapes | 3 elements | 1,441.0 | 356.5 | 4.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 3,900.0 | 4.05× faster |
| integer operator.matmul | 3 elements, int64 | 791.6 | 195.2 | 4.06× faster |
| Arguments: searchsorted right | 512 elements | 1,220.0 | 300.0 | 4.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,150.0 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,310.0 | 320.0 | 4.09× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,310.0 | 320.0 | 4.09× faster |
| rollaxis | 16 × 64 | 893.5 | 218.0 | 4.10× faster |
| broadcast shapes | 1,024 elements | 1,459.5 | 356.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.5 | 1,000.0 | 4.10× faster |
| full like | 1,024 elements | 1,365.5 | 333.0 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| moveaxis | 1 × 3 | 3,605.5 | 872.5 | 4.13× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,395.1 | 2,505.0 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,310.0 | 315.0 | 4.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,350.0 | 3,450.0 | 4.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,600.0 | 3,750.0 | 4.16× faster |
| where | 3 elements | 838.5 | 200.6 | 4.18× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,050.0 | 250.0 | 4.20× faster |
| ix  | 1,024 elements | 2,934.3 | 697.8 | 4.21× faster |
| moveaxis | 16 × 64 | 3,601.0 | 855.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,400.0 | 4.21× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,210.1 | 2,180.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 3,500.0 | 4.23× faster |
| linspace: dtype=int64 | 512 samples | 8,515.1 | 2,010.1 | 4.24× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 35,000.5 | 8,250.1 | 4.24× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,700.0 | 400.0 | 4.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 3,400.0 | 4.29× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,450.5 | 800.0 | 4.31× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| in-place bitwise and | 1,024 elements | 1,300.0 | 300.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,750.5 | 3,400.0 | 4.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| Output reuse: sum | 512 × 3, float64 | 9,925.2 | 2,265.0 | 4.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,300.0 | 4.38× faster |
| interp.unordered | 1,024 elements | 56,951.3 | 12,939.7 | 4.40× faster |
| ix  | 3 elements | 2,968.2 | 674.3 | 4.40× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,565.0 | 580.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: index range | 8 × 3, float64 | 2,855.1 | 640.0 | 4.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 3,400.0 | 4.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,050.0 | 4.48× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,000.5 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,560.0 | 790.0 | 4.51× faster |
| deg2rad | 1,024 elements | 1,807.0 | 398.6 | 4.53× faster |
| full | 3 elements | 780.5 | 172.0 | 4.54× faster |
| Array method: any | 1,024 elements | 1,799.0 | 395.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,600.0 | 4.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,600.0 | 4.56× faster |
| ones | 1,024 elements | 1,267.1 | 277.7 | 4.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| cumsum | 1,024 elements | 4,853.1 | 1,060.5 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,980.0 | 430.0 | 4.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 5,500.5 | 4.62× faster |
| repeat | 3 elements | 1,170.0 | 252.0 | 4.64× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,465.2 | 2,250.0 | 4.65× faster |
| hstack | 1,024 elements | 2,420.4 | 520.2 | 4.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| fabs | 1,024 elements | 1,942.0 | 415.0 | 4.68× faster |
| Arguments: searchsorted right | 8 elements | 1,220.0 | 260.0 | 4.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,650.5 | 1,200.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,030.0 | 430.1 | 4.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,320.0 | 490.0 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 1,000.0 | 4.75× faster |
| identity | 32 × 32 | 2,505.5 | 526.0 | 4.76× faster |
| Arguments: unique equal nan | 512 elements | 12,940.2 | 2,710.0 | 4.77× faster |
| broadcast to | 1,024 elements | 2,989.5 | 625.5 | 4.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,390.1 | 500.0 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| radians | 1,024 elements | 1,800.7 | 374.9 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.5 | 1,150.0 | 4.83× faster |
| take | 3 elements | 1,337.5 | 277.0 | 4.83× faster |
| unique: return counts | 512 elements | 15,505.2 | 3,210.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.5 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,450.5 | 300.0 | 4.83× faster |
| unique: return index | 512 elements | 14,900.2 | 3,070.1 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,870.0 | 790.0 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,000.0 | 4.90× faster |
| zeros like: dtype=bool | 8 elements | 1,330.0 | 270.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,960.1 | 1,410.0 | 4.94× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,280.1 | 660.1 | 4.97× faster |
| expand dims | 3 elements | 2,104.0 | 421.5 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.5 | 600.0 | 5.00× faster |
| expand dims | 1,024 elements | 2,102.5 | 420.0 | 5.01× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,770.1 | 1,750.0 | 5.01× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,001.0 | 5,150.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.5 | 1,400.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.5 | 600.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.5 | 600.0 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,100.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,150.5 | 1,400.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| full like | 3 elements | 1,033.5 | 202.0 | 5.12× faster |
| indices | 32 × 32 | 4,073.1 | 794.0 | 5.13× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,525.0 | 490.0 | 5.15× faster |
| inner | 3 elements | 834.0 | 161.5 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,200.5 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| Array method: all | 3 elements | 1,184.0 | 226.1 | 5.24× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,210.0 | 420.0 | 5.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,500.0 | 660.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| broadcast to | 3 elements | 2,983.0 | 562.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.5 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.5 | 1,300.0 | 5.31× faster |
| operator.matmul | 3 elements | 815.0 | 153.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=int | 8 elements | 1,340.0 | 250.0 | 5.36× faster |
| zeros like: dtype=float | 8 elements | 1,340.0 | 250.0 | 5.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| zeros like: dtype=bool | 512 elements | 1,450.0 | 270.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.5 | 1,300.0 | 5.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,850.0 | 900.0 | 5.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.5 | 1,000.0 | 5.40× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,620.1 | 1,410.0 | 5.40× faster |
| ones like | 1,024 elements | 1,602.0 | 296.0 | 5.41× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,250.0 | 600.0 | 5.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.5 | 600.0 | 5.42× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,100.1 | 2,600.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 7,835.1 | 1,440.0 | 5.44× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,590.1 | 1,380.0 | 5.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,101.0 | 4,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.5 | 1,100.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.5 | 1,100.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,300.0 | 5.54× faster |
| array | 1,024 elements | 27,238.4 | 4,895.4 | 5.56× faster |
| random.uniform | 3 elements | 2,179.5 | 389.5 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.5 | 1,100.0 | 5.64× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,680.0 | 830.0 | 5.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 1,000.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,190.1 | 1,265.0 | 5.68× faster |
| meshgrid | two 32-element vectors | 18,095.7 | 3,178.5 | 5.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.5 | 950.0 | 5.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.5 | 1,100.0 | 5.77× faster |
| Array method: mean | 1,024 elements | 3,258.0 | 562.5 | 5.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.5 | 1,100.0 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,100.0 | 5.91× faster |
| zeros like: dtype=int | 512 elements | 1,655.0 | 280.0 | 5.91× faster |
| 3D vector dot product | pre-existing rows | 603.9 | 102.0 | 5.92× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,380.1 | 570.0 | 5.93× faster |
| dot | 3 elements | 617.2 | 103.9 | 5.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 900.0 | 5.94× faster |
| Output reuse: mean | 512 × 3, float64 | 13,255.1 | 2,220.0 | 5.97× faster |
| isneginf | 3 elements | 1,441.0 | 241.0 | 5.98× faster |
| outer | 3 elements | 2,357.5 | 394.0 | 5.98× faster |
| 2D vector dot product | pre-existing rows | 616.8 | 102.8 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| ravel multi index | 1,024 elements | 5,058.1 | 839.0 | 6.03× faster |
| argwhere | 1,024 elements | 6,163.0 | 1,020.4 | 6.04× faster |
| zeros like: dtype=float | 512 elements | 1,700.0 | 280.1 | 6.07× faster |
| linspace: dtype=float64 | 512 samples | 6,990.1 | 1,150.1 | 6.08× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,501.0 | 3,700.0 | 6.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,050.1 | 830.0 | 6.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,810.9 | 11,285.1 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,501.0 | 900.0 | 6.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,435.1 | 560.0 | 6.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| sum | 1,024 elements | 2,002.1 | 324.3 | 6.17× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,285.9 | 11,115.2 | 6.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 60,355.8 | 9,635.2 | 6.26× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.5 | 6.39× faster |
| Array protocol: contains | 1,024 int64 elements | 2,306.7 | 360.6 | 6.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,845.1 | 1,070.0 | 6.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: ptp | 512 × 3, float64 | 38,225.5 | 5,955.1 | 6.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,850.0 | 900.0 | 6.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| ptp | 3 elements | 2,301.0 | 351.5 | 6.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,010.8 | 9,620.1 | 6.55× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| ones | 3 elements | 936.3 | 140.6 | 6.66× faster |
| 2D vector squared length | pre-existing rows | 672.1 | 100.1 | 6.71× faster |
| around | 3 elements | 1,407.0 | 209.5 | 6.72× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,250.1 | 930.0 | 6.72× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,800.1 | 415.0 | 6.75× faster |
| squared length | 3 elements | 682.0 | 99.6 | 6.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 15,375.2 | 2,245.0 | 6.85× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,540.3 | 2,705.0 | 6.85× faster |
| linspace: dtype=bool | 512 samples | 7,710.1 | 1,120.1 | 6.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,455.1 | 790.0 | 6.91× faster |
| Arguments: interp period | 8 elements | 10,370.1 | 1,500.1 | 6.91× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,440.0 | 780.0 | 6.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| meshgrid | two 3-element vectors | 16,180.2 | 2,304.0 | 7.02× faster |
| argmax | 3 elements | 1,408.5 | 200.5 | 7.02× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,820.1 | 1,540.0 | 7.03× faster |
| Output reuse: sum | 8 × 3, float64 | 2,250.1 | 320.0 | 7.03× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,580.2 | 2,630.1 | 7.06× faster |
| ones like | 3 elements | 1,317.5 | 185.5 | 7.10× faster |
| argsort | 3 elements, non-monotonic | 1,626.5 | 228.0 | 7.13× faster |
| 3D vector squared length | pre-existing rows | 715.5 | 99.8 | 7.17× faster |
| searchsorted | 3 elements | 1,212.0 | 168.5 | 7.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| hstack | 3 elements | 1,671.6 | 230.4 | 7.26× faster |
| argmin | 3 elements | 1,493.5 | 205.5 | 7.27× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,330.1 | 320.0 | 7.28× faster |
| zeros like | 1,024 elements | 1,449.9 | 198.0 | 7.32× faster |
| sum function: out | 512 × 4 × 3, float64 | 56,980.7 | 7,765.1 | 7.34× faster |
| Array method: mean | 3 elements | 2,902.0 | 391.0 | 7.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,550.0 | 740.0 | 7.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,960.1 | 1,185.1 | 7.56× faster |
| zeros like | 3 elements | 1,091.8 | 144.0 | 7.58× faster |
| Output reuse: prod | 8 × 3, float64 | 2,200.0 | 290.0 | 7.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,050.0 | 400.0 | 7.62× faster |
| Output reuse: prod | 512 × 3, float64 | 9,465.1 | 1,240.0 | 7.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,270.4 | 3,690.1 | 7.66× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,905.1 | 760.0 | 7.77× faster |
| round | 3 elements | 1,333.8 | 168.9 | 7.90× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,755.1 | 980.0 | 7.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,300.0 | 1,800.0 | 7.94× faster |
| interp.periodic | 3 elements | 11,536.2 | 1,450.0 | 7.96× faster |
| Output reuse: amax | 8 × 3, float64 | 2,470.1 | 310.0 | 7.97× faster |
| Output reuse: amin | 8 × 3, float64 | 2,475.0 | 310.0 | 7.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,635.8 | 7,695.1 | 8.01× faster |
| linspace: endpoint=False | 512 samples | 5,535.0 | 690.0 | 8.02× faster |
| linspace: retstep=True | 512 samples | 6,040.0 | 750.1 | 8.05× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,265.0 | 280.0 | 8.09× faster |
| Output reuse: any | 8 × 3, float64 | 2,265.0 | 280.0 | 8.09× faster |
| linspace | 1,024 elements | 6,348.8 | 779.0 | 8.15× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,745.8 | 7,525.1 | 8.21× faster |
| Output reuse: all | 8 × 3, float64 | 2,300.1 | 280.0 | 8.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Output reuse: amin | 512 × 3, float64 | 20,150.3 | 2,440.0 | 8.26× faster |
| indices | 2 × 2 | 2,741.5 | 330.5 | 8.30× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,635.9 | 7,550.1 | 8.30× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,195.7 | 6,890.0 | 8.30× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,575.0 | 430.0 | 8.31× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,285.8 | 7,340.1 | 8.35× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,180.1 | 740.0 | 8.35× faster |
| linspace: dtype=int64 | 8 samples | 6,960.1 | 830.0 | 8.39× faster |
| diagflat | 32 elements | 5,146.1 | 611.5 | 8.42× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,865.0 | 695.0 | 8.44× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,430.7 | 6,800.1 | 8.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,025.8 | 6,865.1 | 8.45× faster |
| isposinf | 3 elements | 1,840.5 | 216.5 | 8.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,700.0 | 1,600.0 | 8.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,700.0 | 1,600.0 | 8.56× faster |
| diagflat | 3 elements | 4,719.1 | 533.0 | 8.85× faster |
| Output reuse: amax | 512 × 3, float64 | 20,135.3 | 2,265.0 | 8.89× faster |
| prod | 3 elements | 1,780.5 | 200.0 | 8.90× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,160.1 | 690.0 | 8.93× faster |
| Arguments: unique options | 512 elements | 33,790.5 | 3,780.0 | 8.94× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 66,330.9 | 7,330.1 | 9.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 59,900.8 | 6,610.1 | 9.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,095.8 | 6,630.1 | 9.06× faster |
| isclose | 1,024 elements | 22,153.8 | 2,381.0 | 9.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 35,400.0 | 3,800.0 | 9.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,295.9 | 6,780.1 | 9.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,855.8 | 6,720.0 | 9.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,400.8 | 6,675.1 | 9.50× faster |
| unique: return index | 8 elements | 6,035.0 | 630.0 | 9.58× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,850.9 | 6,760.1 | 9.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,400.0 | 1,500.0 | 9.60× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,295.5 | 3,665.1 | 9.63× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,315.1 | 240.0 | 9.65× faster |
| clip | 3 elements | 2,318.4 | 238.3 | 9.73× faster |
| Output reuse: all | 512 × 3, float64 | 9,360.1 | 960.0 | 9.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,830.8 | 6,495.1 | 9.83× faster |
| tile | 1,024 elements | 4,630.1 | 467.5 | 9.90× faster |
| mean | 1,024 elements | 3,970.5 | 398.0 | 9.98× faster |
| any | 3 elements | 2,454.0 | 245.5 | 10.00× faster |
| cumprod | 3 elements | 1,803.7 | 176.4 | 10.23× faster |
| Array protocol: repr | 1,024 int64 elements | 45,398.3 | 4,433.7 | 10.24× faster |
| linspace: dtype=float64 | 8 samples | 6,050.0 | 590.0 | 10.25× faster |
| sum | 3 elements | 1,674.1 | 162.6 | 10.30× faster |
| linspace: dtype=bool | 8 samples | 6,535.1 | 630.0 | 10.37× faster |
| amin | 3 elements | 1,610.8 | 155.0 | 10.39× faster |
| amax | 3 elements | 1,610.9 | 154.6 | 10.42× faster |
| determinant | 3 × 3 | 3,380.5 | 323.0 | 10.47× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,600.5 | 2,700.0 | 10.59× faster |
| linalg.det | 3 × 3 | 3,063.7 | 287.3 | 10.66× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,440.1 | 320.0 | 10.75× faster |
| any | 1,024 elements | 2,937.5 | 273.0 | 10.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,000.0 | 1,300.0 | 10.77× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,060.0 | 190.0 | 10.84× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,550.0 | 320.0 | 11.09× faster |
| linspace: retstep=True | 8 samples | 5,455.0 | 485.0 | 11.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 1,300.0 | 11.31× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,700.0 | 2,700.0 | 11.37× faster |
| cumsum | 3 elements | 2,784.5 | 242.0 | 11.51× faster |
| linspace: endpoint=False | 8 samples | 5,180.1 | 440.0 | 11.77× faster |
| allclose | 1,024 elements | 25,421.8 | 2,124.0 | 11.97× faster |
| nansum | 1,024 elements, finite/NaN | 8,594.6 | 667.5 | 12.88× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,910.1 | 290.0 | 13.48× faster |
| all | 3 elements | 2,223.6 | 162.6 | 13.68× faster |
| unravel index | 1,024 elements | 14,960.7 | 1,079.5 | 13.86× faster |
| mean | 3 elements | 3,403.5 | 239.0 | 14.24× faster |
| Output reuse: mean | 8 × 3, float64 | 4,975.1 | 330.0 | 15.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.5 | 400.0 | 15.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,365.3 | 1,470.0 | 15.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| roll | 1,024 elements | 10,649.1 | 670.0 | 15.89× faster |
| nansum | 3 elements, finite/NaN | 5,262.6 | 327.0 | 16.09× faster |
| argwhere | 3 elements | 2,911.0 | 179.2 | 16.24× faster |
| Output reuse: any | 512 × 3, float64 | 8,735.1 | 520.0 | 16.80× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 333,624.3 | 19,805.2 | 16.85× faster |
| linspace | 3 elements | 5,213.8 | 302.9 | 17.21× faster |
| tile | 3 elements | 4,008.1 | 229.5 | 17.46× faster |
| Array protocol: contains | 3 int64 elements | 1,830.3 | 101.5 | 18.03× faster |
| nanmax | 3 elements, finite/NaN | 3,365.5 | 181.0 | 18.59× faster |
| nanmin | 3 elements, finite/NaN | 3,387.5 | 176.0 | 19.25× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,975.1 | 310.0 | 19.27× faster |
| roll | 3 elements | 9,131.1 | 463.5 | 19.70× faster |
| Arguments: unique equal nan | 8 elements | 10,745.2 | 525.0 | 20.47× faster |
| unique: axis=0, return counts | 512 × 2 | 239,748.1 | 11,380.1 | 21.07× faster |
| random.randint | 3 elements | 7,593.6 | 356.0 | 21.33× faster |
| unique: axis=0, return index | 512 × 2 | 252,873.3 | 11,515.2 | 21.96× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,160.2 | 890.0 | 22.65× faster |
| unique: return counts | 8 elements | 11,740.1 | 500.0 | 23.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 275,908.6 | 11,685.2 | 23.61× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,535.3 | 830.0 | 27.15× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,350.0 | 600.0 | 27.25× faster |
| Arguments: unique options | 8 elements | 21,805.3 | 790.0 | 27.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,900.0 | 600.0 | 28.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,650.5 | 550.5 | 28.43× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,000.0 | 500.0 | 30.00× faster |
| unique | 3 elements | 9,800.0 | 322.4 | 30.40× faster |
| isclose | 3 elements | 17,823.2 | 553.5 | 32.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,275.7 | 940.0 | 57.74× faster |
| allclose | 3 elements | 20,781.8 | 347.5 | 59.80× faster |
| unique: axis=0, return index | 8 × 2 | 46,520.6 | 710.0 | 65.52× faster |
| unique: axis=0, return counts | 8 × 2 | 53,925.7 | 740.0 | 72.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 64,925.8 | 890.0 | 72.95× faster |
| Array protocol: repr | 3 int64 elements | 32,405.4 | 168.8 | 191.98× faster |
| coplanar | 4 points | 31,493.9 | 70.5 | 446.72× faster |
| coplanar | 1,024 points | 1,314,096.4 | 1,584.0 | 829.61× faster |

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
