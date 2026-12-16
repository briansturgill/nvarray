# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 18:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1891/1997**
Median nvarray vs NumPy: **2.52× faster** · Average nvarray vs NumPy: **4.45× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 779.2 | 3,001.0 | 3.85× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 768.4 | 2,870.6 | 3.74× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 776.6 | 2,870.7 | 3.70× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 778.8 | 2,860.9 | 3.67× slower |
| trunc **NumPy wins** | 1,024 elements | 666.0 | 2,095.3 | 3.15× slower |
| ceil **NumPy wins** | 1,024 elements | 613.2 | 1,921.7 | 3.13× slower |
| floor **NumPy wins** | 1,024 elements | 599.1 | 1,649.9 | 2.75× slower |
| rint **NumPy wins** | 1,024 elements | 669.0 | 1,715.4 | 2.56× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,362.5 | 2,982.1 | 2.19× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,422.5 | 3,003.7 | 2.11× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,414.9 | 2,935.5 | 2.07× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,222.8 | 12,585.7 | 2.02× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,771.0 | 3,324.0 | 1.88× slower |
| divide **NumPy wins** | 1,024 elements | 938.6 | 1,757.3 | 1.87× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,615.0 | 2,941.7 | 1.82× slower |
| true divide **NumPy wins** | 1,024 elements | 973.8 | 1,736.9 | 1.78× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,816.1 | 12,672.4 | 1.62× slower |
| right shift **NumPy wins** | 1,024 elements | 737.6 | 1,167.2 | 1.58× slower |
| equal **NumPy wins** | 1,024 elements | 559.1 | 883.3 | 1.58× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,508.9 | 2,288.4 | 1.52× slower |
| logical or **NumPy wins** | 1,024 elements | 1,622.2 | 2,439.5 | 1.50× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,204.5 | 6,138.5 | 1.46× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,337.5 | 6,201.5 | 1.43× slower |
| logical not **NumPy wins** | 1,024 elements | 1,089.0 | 1,550.6 | 1.42× slower |
| count nonzero **NumPy wins** | 1,024 elements | 779.1 | 1,103.5 | 1.42× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 819.9 | 1,159.4 | 1.41× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,383.0 | 6,193.0 | 1.41× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 827.5 | 1,165.9 | 1.41× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,012.2 | 5,632.9 | 1.40× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,433.0 | 6,190.5 | 1.40× slower |
| not equal **NumPy wins** | 1,024 elements | 534.2 | 745.3 | 1.40× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,067.0 | 2,865.5 | 1.39× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 846.7 | 1,163.9 | 1.37× slower |
| round **NumPy wins** | 1,024 elements | 1,214.9 | 1,641.3 | 1.35× slower |
| bincount **NumPy wins** | 1,024 elements | 1,274.2 | 1,679.8 | 1.32× slower |
| isnan **NumPy wins** | 1,024 elements | 564.5 | 732.3 | 1.30× slower |
| isfinite **NumPy wins** | 1,024 elements | 598.1 | 766.7 | 1.28× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,894.6 | 18,644.3 | 1.25× slower |
| less **NumPy wins** | 1,024 elements | 559.8 | 695.5 | 1.24× slower |
| greater **NumPy wins** | 1,024 elements | 562.4 | 696.8 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,175.0 | 7,589.0 | 1.23× slower |
| around **NumPy wins** | 1,024 elements | 1,387.0 | 1,700.4 | 1.23× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,079.5 | 6,200.0 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,034.5 | 6,145.0 | 1.22× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,137.0 | 6,225.0 | 1.21× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,234.5 | 7,550.5 | 1.21× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,114.0 | 14,668.0 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,195.5 | 6,236.5 | 1.20× slower |
| minimum **NumPy wins** | 1,024 elements | 698.8 | 838.3 | 1.20× slower |
| greater equal **NumPy wins** | 1,024 elements | 556.1 | 666.7 | 1.20× slower |
| fmin.different **NumPy wins** | 1,024 elements | 729.8 | 873.7 | 1.20× slower |
| fmax **NumPy wins** | 1,024 elements | 786.6 | 939.1 | 1.19× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,717.5 | 4,409.4 | 1.19× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,738.5 | 4,410.5 | 1.18× slower |
| left shift **NumPy wins** | 1,024 elements | 679.3 | 799.3 | 1.18× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 818.0 | 962.5 | 1.18× slower |
| less equal **NumPy wins** | 1,024 elements | 552.6 | 649.4 | 1.18× slower |
| fmin **NumPy wins** | 1,024 elements | 788.2 | 920.7 | 1.17× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,212.0 | 1,410.5 | 1.16× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 830.1 | 964.9 | 1.16× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,225.7 | 1,422.1 | 1.16× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 576.7 | 664.8 | 1.15× slower |
| vecdot **NumPy wins** | 1,024 elements | 797.4 | 911.0 | 1.14× slower |
| Arguments: ascontiguousarray dtype **NumPy wins** | 512 × 3, float64 | 1,373.5 | 1,568.2 | 1.14× slower |
| isinf **NumPy wins** | 1,024 elements | 593.0 | 675.6 | 1.14× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 821.8 | 935.8 | 1.14× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,485.9 | 2,821.8 | 1.14× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,722.1 | 1,937.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,811.0 | 18,902.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,618.5 | 20,806.5 | 1.12× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,039.2 | 1,156.7 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,130.5 | 18,931.5 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,071.5 | 18,800.5 | 1.10× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,092.8 | 2,301.6 | 1.10× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,985.0 | 69,214.1 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,025.5 | 28,581.0 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,053.0 | 18,719.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,213.5 | 21,045.0 | 1.10× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,670.8 | 14,851.5 | 1.09× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,082.4 | 69,173.9 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,266.5 | 28,340.5 | 1.08× slower |
| logical and **NumPy wins** | 1,024 elements | 1,595.8 | 1,711.7 | 1.07× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,713.5 | 2,903.7 | 1.07× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,119.0 | 28,981.0 | 1.07× slower |
| divmod **NumPy wins** | 1,024 elements | 10,239.1 | 10,933.3 | 1.07× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 627.4 | 665.0 | 1.06× slower |
| sign **NumPy wins** | 1,024 elements | 1,201.4 | 1,268.4 | 1.06× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,477.8 | 11,017.4 | 1.05× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 755.1 | 793.2 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,761.5 | 20,729.0 | 1.05× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,256.0 | 3,413.0 | 1.05× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,637.3 | 72,984.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 85.6 | 88.6 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,980.5 | 18,606.5 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,008.0 | 18,609.0 | 1.03× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,668.0 | 28,574.5 | 1.03× slower |
| remainder **NumPy wins** | 1,024 elements | 8,047.3 | 8,304.4 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 84.6 | 87.2 | 1.03× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,492.3 | 2,563.1 | 1.03× slower |
| mod **NumPy wins** | 1,024 elements | 8,080.5 | 8,287.7 | 1.03× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,851.0 | 20,278.0 | 1.02× slower |
| maximum **NumPy wins** | 1,024 elements | 704.5 | 716.4 | 1.02× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 650.6 | 658.0 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 658.1 | 665.5 | 1.01× slower |
| argmax **NumPy wins** | 1,024 elements | 1,165.1 | 1,175.7 | 1.01× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 654.1 | 658.0 | 1.01× slower |
| Output reuse: arcsin | 512 × 3, float64 | 9,242.3 | 9,224.8 | 1.00× faster |
| unique | 1,024 elements | 10,510.6 | 10,478.9 | 1.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 63,029.0 | 62,738.0 | 1.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,882.5 | 3,858.5 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.3 | 47.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,078.0 | 20,922.8 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,831.0 | 40,423.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,516.1 | 26,218.2 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,876.4 | 8,772.0 | 1.01× faster |
| Output reuse: log | 512 × 3, float64 | 8,815.5 | 8,681.6 | 1.02× faster |
| integer greater | 1,024 elements, int64 | 675.7 | 665.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,222.5 | 16,932.0 | 1.02× faster |
| sinh | 1,024 elements | 13,923.7 | 13,686.6 | 1.02× faster |
| argmin | 1,024 elements | 1,189.3 | 1,168.6 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,657.0 | 19,300.5 | 1.02× faster |
| integer less equal | 1,024 elements, int64 | 677.9 | 665.4 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,575.0 | 11,354.8 | 1.02× faster |
| arcsinh | 1,024 elements | 17,043.3 | 16,701.8 | 1.02× faster |
| integer less | 1,024 elements, int64 | 677.8 | 664.2 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,172.5 | 49,161.5 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 49,830.0 | 48,813.5 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,908.5 | 19,491.0 | 1.02× faster |
| power | 1,024 elements | 16,673.0 | 16,314.9 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,345.0 | 40,456.0 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,364.5 | 17,961.5 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,844.1 | 12,554.7 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,689.3 | 22,168.8 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 47.8 | 46.7 | 1.02× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 50,635.5 | 49,420.5 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 64,229.5 | 62,680.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,440.0 | 49,202.5 | 1.03× faster |
| pow | 1,024 elements | 16,722.4 | 16,299.1 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,802.6 | 10,520.8 | 1.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 70,981.0 | 69,101.0 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,108.9 | 24,348.5 | 1.03× faster |
| Output reuse: tan | 512 × 3, float64 | 11,047.3 | 10,707.0 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,356.5 | 17,791.0 | 1.03× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,585.4 | 1,535.3 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,543.5 | 20,840.5 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,479.5 | 68,134.3 | 1.03× faster |
| expm1 | 1,024 elements | 7,509.8 | 7,243.2 | 1.04× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,517.2 | 9,173.3 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,933.0 | 24,018.5 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,426.7 | 8,117.1 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,712.0 | 20,871.5 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,658.5 | 13,127.4 | 1.04× faster |
| arcsin | 1,024 elements | 6,274.9 | 6,026.3 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,437.0 | 8,095.8 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,764.0 | 26,606.0 | 1.04× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,229.1 | 2,133.6 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,939.5 | 17,169.5 | 1.04× faster |
| tan | 1,024 elements | 8,111.9 | 7,763.5 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,471.4 | 8,103.4 | 1.05× faster |
| log | 1,024 elements | 6,113.8 | 5,845.3 | 1.05× faster |
| sin out | 512 elements | 4,060.6 | 3,881.3 | 1.05× faster |
| log1p | 1,024 elements | 8,388.4 | 8,016.9 | 1.05× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,142.5 | 1,091.5 | 1.05× faster |
| integer operator.less equal | 1,024 elements, int64 | 695.4 | 663.8 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,747.9 | 59,890.2 | 1.05× faster |
| arctan2 | 1,024 elements | 16,662.8 | 15,900.6 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,370.0 | 24,204.5 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,843.5 | 1,757.5 | 1.05× faster |
| log10 | 1,024 elements | 9,390.9 | 8,950.1 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,782.0 | 16,927.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,049.0 | 17,146.0 | 1.05× faster |
| integer operator.greater | 1,024 elements, int64 | 693.7 | 657.7 | 1.05× faster |
| arccos | 1,024 elements | 6,386.8 | 6,048.5 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,132.5 | 18,105.0 | 1.06× faster |
| arctan | 1,024 elements | 6,253.4 | 5,909.9 | 1.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 817.5 | 770.4 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,177.0 | 18,039.5 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,243.5 | 19,979.5 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,382.5 | 26,607.5 | 1.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,618.0 | 1,510.0 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,639.0 | 1,528.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,872.5 | 12,906.5 | 1.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,269.0 | 4,893.5 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,114.0 | 1,031.5 | 1.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 786.1 | 727.3 | 1.08× faster |
| log2 | 1,024 elements | 7,570.3 | 6,993.2 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,378.0 | 4,959.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,186.3 | 2,937.6 | 1.08× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 990.5 | 913.0 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,243.5 | 1,146.0 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 8,656.0 | 7,974.3 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,379.5 | 4,951.0 | 1.09× faster |
| integer operator.less | 1,024 elements, int64 | 716.3 | 658.4 | 1.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 719.1 | 658.9 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,001.0 | 15,577.0 | 1.09× faster |
| in-place mod | 1,024 elements | 9,167.5 | 8,387.0 | 1.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,930.0 | 20,038.5 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 284.7 | 260.1 | 1.09× faster |
| pow | 3 elements | 410.3 | 373.6 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,079.5 | 19,188.0 | 1.10× faster |
| power | 3 elements | 411.0 | 374.0 | 1.10× faster |
| Array method: transpose | 3 elements | 238.2 | 215.9 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,476.0 | 4,963.0 | 1.10× faster |
| Output reuse: sinh | 8 × 3, float64 | 707.5 | 640.9 | 1.10× faster |
| Output reuse: cos | 512 × 3, float64 | 10,676.8 | 9,655.4 | 1.11× faster |
| floor divide | 1,024 elements | 9,096.7 | 8,209.5 | 1.11× faster |
| Array method: tolist | 3 elements | 125.2 | 112.9 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.0 | 127.1 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,634.2 | 15,885.2 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 905.5 | 813.0 | 1.11× faster |
| exp | 1,024 elements | 6,044.9 | 5,426.1 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 2,902.5 | 2,600.0 | 1.12× faster |
| cos | 1,024 elements | 7,634.1 | 6,818.5 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,036.5 | 921.5 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,046.0 | 8,035.0 | 1.13× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,540.5 | 15,576.5 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,612.0 | 4,974.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.5 | 156.4 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,654.5 | 19,181.0 | 1.13× faster |
| linalg.norm | 1,024 elements | 1,198.2 | 1,061.3 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.1 | 122.2 | 1.13× faster |
| Array method: tobytes | 1,024 elements | 223.8 | 198.0 | 1.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,471.0 | 4,838.0 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.7 | 121.7 | 1.13× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.8 | 486.7 | 1.13× faster |
| Output reuse: log1p | 8 × 3, float64 | 569.3 | 503.0 | 1.13× faster |
| Output reuse: square | 512 × 3, float64 | 787.9 | 693.5 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,680.0 | 3,234.5 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 978.0 | 859.5 | 1.14× faster |
| sqrt out | 512 elements | 781.8 | 685.2 | 1.14× faster |
| Output reuse: arcsin | 8 × 3, float64 | 528.6 | 463.2 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 141.4 | 123.9 | 1.14× faster |
| Array method: transpose | 1,024 elements | 239.9 | 209.9 | 1.14× faster |
| Output reuse: log10 | 8 × 3, float64 | 599.2 | 523.1 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 141.2 | 123.1 | 1.15× faster |
| Output reuse: signbit | 512 × 3, float64 | 603.5 | 525.3 | 1.15× faster |
| Output reuse: arctan | 8 × 3, float64 | 514.1 | 445.9 | 1.15× faster |
| normalize | 1,024 elements | 2,792.5 | 2,416.0 | 1.16× faster |
| remainder | 3 elements | 393.5 | 339.8 | 1.16× faster |
| Output reuse: log2 | 8 × 3, float64 | 538.5 | 464.4 | 1.16× faster |
| sqrt | 1,024 elements | 1,146.4 | 987.7 | 1.16× faster |
| Output reuse: log | 8 × 3, float64 | 508.6 | 437.6 | 1.16× faster |
| Output reuse: trunc | 8 × 3, float64 | 391.5 | 336.1 | 1.16× faster |
| mod | 3 elements | 397.3 | 339.6 | 1.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 402.6 | 343.4 | 1.17× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 928.5 | 788.0 | 1.18× faster |
| Output reuse: exp | 8 × 3, float64 | 504.0 | 427.7 | 1.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,144.0 | 3,507.5 | 1.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,633.0 | 3,052.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,878.0 | 3,254.5 | 1.19× faster |
| sin | 1,024 elements | 7,838.6 | 6,572.4 | 1.19× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,563.9 | 2,147.9 | 1.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,687.0 | 3,890.0 | 1.20× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,228.1 | 1,846.3 | 1.21× faster |
| square | 3 elements | 370.7 | 307.0 | 1.21× faster |
| subtract | 1,024 elements | 685.7 | 567.4 | 1.21× faster |
| add | 1,024 elements | 676.0 | 558.9 | 1.21× faster |
| integer maximum | 1,024 elements, int64 | 814.9 | 673.5 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 3,461.0 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,151.9 | 8,358.1 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,880.0 | 8,121.5 | 1.22× faster |
| Array method: tobytes | 3 elements | 108.0 | 88.5 | 1.22× faster |
| trunc | 3 elements | 377.7 | 308.9 | 1.22× faster |
| operator.divmod | 1,024 elements | 10,300.8 | 8,402.2 | 1.23× faster |
| integer minimum | 1,024 elements, int64 | 829.5 | 675.6 | 1.23× faster |
| Array method: astype | 1,024 elements | 790.3 | 641.6 | 1.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,011.5 | 4,877.5 | 1.23× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,055.8 | 856.3 | 1.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,019.5 | 4,877.5 | 1.23× faster |
| integer negative | 1,024 elements, int64 | 728.6 | 586.8 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,805.0 | 2,255.0 | 1.24× faster |
| bitwise and | 1,024 elements | 678.8 | 540.9 | 1.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,963.0 | 3,143.0 | 1.26× faster |
| Output reuse: square | 8 × 3, float64 | 393.0 | 311.6 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,227.5 | 1,765.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,700.1 | 9,990.0 | 1.27× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 968.5 | 761.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 3,056.5 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,572.6 | 9,847.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,386.0 | 4,993.0 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,277.0 | 51,013.0 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,973.0 | 3,104.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,461.5 | 5,045.5 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,933.5 | 3,070.5 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,315.6 | 45,516.2 | 1.28× faster |
| Array method: min | 1,024 elements | 779.9 | 606.6 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,036.0 | 3,138.0 | 1.29× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 520.3 | 404.5 | 1.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,232.6 | 957.3 | 1.29× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,349.1 | 1,819.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,616.3 | 9,723.4 | 1.30× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,406.0 | 1,083.1 | 1.30× faster |
| Array method: max | 1,024 elements | 767.2 | 590.0 | 1.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,990.4 | 2,299.2 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,423.5 | 2,631.5 | 1.30× faster |
| integer true divide | 1,024 elements, int64 | 2,342.5 | 1,798.7 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,019.0 | 1,548.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,832.0 | 2,937.5 | 1.30× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,406.2 | 1,076.7 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 5,020.5 | 1.31× faster |
| atleast 2d | 3 elements | 498.8 | 379.4 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,031.0 | 3,062.0 | 1.32× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,075.5 | 811.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,677.5 | 5,030.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,867.5 | 15,704.0 | 1.33× faster |
| integer divide | 1,024 elements, int64 | 2,394.5 | 1,796.2 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,704.0 | 6,523.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.2 | 119.3 | 1.33× faster |
| Array method: reshape | 1,024 elements | 207.6 | 155.4 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.4 | 119.0 | 1.34× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,368.4 | 1,018.7 | 1.34× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,017.5 | 756.0 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,445.9 | 1,074.0 | 1.35× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 973.5 | 723.0 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,900.5 | 2,153.0 | 1.35× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,406.3 | 1,043.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,844.0 | 2,847.0 | 1.35× faster |
| signbit | 1,024 elements | 531.7 | 393.2 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,977.0 | 2,934.5 | 1.36× faster |
| square | 1,024 elements | 660.9 | 487.6 | 1.36× faster |
| random.randint | 1,024 elements | 11,518.3 | 8,490.8 | 1.36× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,403.1 | 1,029.9 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,866.5 | 6,481.5 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,085.0 | 16,139.5 | 1.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 380.3 | 277.9 | 1.37× faster |
| squeeze | 1 × 3 | 278.8 | 202.2 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,625.5 | 2,626.5 | 1.38× faster |
| floor divide | 3 elements | 445.9 | 322.3 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,722.0 | 2,685.0 | 1.39× faster |
| Arguments: astype dtype | 8 × 3, float64 | 373.1 | 268.0 | 1.39× faster |
| hypot | 1,024 elements | 9,086.9 | 6,526.6 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,053.0 | 2,191.0 | 1.39× faster |
| integer abs | 1,024 elements, int64 | 621.2 | 445.1 | 1.40× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 745.6 | 533.4 | 1.40× faster |
| integer multiply | 1,024 elements, int64 | 746.0 | 533.0 | 1.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,494.4 | 1,780.3 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,820.0 | 15,557.5 | 1.40× faster |
| random.seed | seed value | 1,370.2 | 975.4 | 1.40× faster |
| integer absolute | 1,024 elements, int64 | 624.6 | 444.3 | 1.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,607.5 | 6,814.5 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,342.5 | 3,077.5 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 3,681.5 | 2,601.0 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,710.4 | 1,208.4 | 1.42× faster |
| Output reuse: isnan | 512 × 3, float64 | 646.5 | 454.6 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,558.5 | 6,709.5 | 1.42× faster |
| integer floor divide | 1,024 elements, int64 | 8,294.4 | 5,821.4 | 1.42× faster |
| frombuffer.writable | 1,024 elements | 238.3 | 166.9 | 1.43× faster |
| Array method: ravel | 1,024 elements | 139.1 | 97.3 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,615.5 | 15,800.0 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,016.5 | 6,297.0 | 1.43× faster |
| Array method: ravel | 3 elements | 139.2 | 97.2 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,329.9 | 5,814.3 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,470.9 | 1,026.4 | 1.43× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,940.6 | 1,353.1 | 1.43× faster |
| Output reuse: floor divide | 8 × 3, float64 | 843.5 | 584.2 | 1.44× faster |
| multiply | 1,024 elements | 823.7 | 570.1 | 1.44× faster |
| Arguments: take clip | 8 × 3, float64 | 983.5 | 679.3 | 1.45× faster |
| concatenate | 3 elements | 580.9 | 400.6 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,260.5 | 2,918.0 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,212.0 | 830.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,119.5 | 2,136.0 | 1.46× faster |
| Array method: reshape | 3 elements | 207.5 | 142.0 | 1.46× faster |
| float64 | scalar 1,024 | 134.2 | 91.7 | 1.46× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,651.0 | 1,128.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,059.5 | 4,822.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,120.5 | 2,809.0 | 1.47× faster |
| Output reuse: isinf | 512 × 3, float64 | 666.9 | 453.1 | 1.47× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 540.7 | 367.3 | 1.47× faster |
| take | 1,024 elements | 2,304.9 | 1,562.7 | 1.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 645.2 | 436.9 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,734.0 | 3,205.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,085.5 | 6,151.0 | 1.48× faster |
| float64 | scalar 3 | 135.4 | 91.5 | 1.48× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,664.0 | 2,476.0 | 1.48× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,548.5 | 1,046.0 | 1.48× faster |
| Output reuse: power | 8 × 3, float64 | 1,038.8 | 699.8 | 1.48× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,693.2 | 2,485.1 | 1.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,902.0 | 1,951.5 | 1.49× faster |
| interp | 1,024 elements | 7,401.9 | 4,974.8 | 1.49× faster |
| Output reuse: remainder | 8 × 3, float64 | 815.0 | 547.7 | 1.49× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,153.0 | 2,789.0 | 1.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,161.0 | 4,800.5 | 1.49× faster |
| atleast 1d | 1,024 elements | 243.4 | 163.1 | 1.49× faster |
| Arguments: take wrap | 8 × 3, float64 | 986.0 | 660.5 | 1.49× faster |
| atleast 1d | 3 elements | 262.5 | 175.6 | 1.49× faster |
| frombuffer.writable | 3 elements | 247.4 | 165.3 | 1.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,213.7 | 810.4 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,847.5 | 3,236.5 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,799.5 | 3,188.5 | 1.51× faster |
| iterable | 1,024 elements | 124.8 | 82.9 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,547.1 | 2,355.5 | 1.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,116.6 | 741.4 | 1.51× faster |
| frombuffer | 1,024 elements | 248.3 | 164.6 | 1.51× faster |
| zeros | 3 elements | 169.7 | 112.3 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,891.0 | 1,911.0 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,665.0 | 1,100.5 | 1.51× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,394.5 | 921.5 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,634.0 | 1,079.5 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,695.5 | 3,097.5 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,869.5 | 3,210.5 | 1.52× faster |
| iterable | 3 elements | 125.9 | 83.0 | 1.52× faster |
| negative | 1,024 elements | 582.0 | 383.5 | 1.52× faster |
| integer operator.negative | 1,024 elements, int64 | 578.9 | 381.2 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,811.0 | 14,311.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,915.5 | 11,690.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,285.9 | 3,431.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,834.5 | 3,137.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,466.0 | 951.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,217.5 | 11,166.0 | 1.54× faster |
| frombuffer | 3 elements | 250.6 | 162.5 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.4 | 302.7 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.4 | 303.3 | 1.55× faster |
| clip | 1,024 elements | 2,289.2 | 1,473.5 | 1.55× faster |
| interp.periodic | 1,024 elements | 38,308.0 | 24,615.5 | 1.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,852.2 | 17,249.8 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,866.5 | 3,121.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,833.5 | 2,457.0 | 1.56× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,877.7 | 17,207.0 | 1.56× faster |
| flip | 1,024 elements | 405.8 | 259.5 | 1.56× faster |
| Output reuse: invert | 512 × 3, int64 | 702.0 | 448.5 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,460.0 | 931.0 | 1.57× faster |
| Arguments: fromiter count | 512 Python integers | 10,281.3 | 6,551.6 | 1.57× faster |
| fromiter | 1,024 elements | 19,957.5 | 12,715.2 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,992.5 | 2,543.5 | 1.57× faster |
| flip | 3 elements | 407.4 | 259.5 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,691.0 | 13,811.5 | 1.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.2 | 261.0 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 831.9 | 529.2 | 1.57× faster |
| zeros | 1,024 elements | 286.9 | 182.0 | 1.58× faster |
| Output reuse: abs | 512 × 3, float64 | 774.5 | 491.2 | 1.58× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,344.0 | 852.0 | 1.58× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,663.0 | 1,054.0 | 1.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,494.6 | 17,418.7 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,296.0 | 14,125.0 | 1.58× faster |
| Output reuse: isfinite | 512 × 3, float64 | 716.5 | 453.9 | 1.58× faster |
| array equal | 1,024 elements | 1,587.6 | 1,004.9 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,736.0 | 1,096.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,768.0 | 11,208.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,564.5 | 12,339.5 | 1.59× faster |
| indices | 32 × 32 | 3,132.2 | 1,972.1 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,010.5 | 13,844.5 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,133.0 | 2,595.5 | 1.59× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,527.5 | 959.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,183.5 | 12,027.5 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,023.0 | 2,520.0 | 1.60× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,560.5 | 977.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,759.0 | 4,230.5 | 1.60× faster |
| concatenate | 1,024 elements | 1,083.0 | 677.8 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,752.0 | 4,225.5 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 551.0 | 344.6 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 3,118.0 | 1,948.5 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 905.5 | 1.60× faster |
| nvarray | 3 elements | 169.5 | 105.7 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,753.5 | 1,092.5 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,938.5 | 12,412.5 | 1.61× faster |
| Arguments: take clip | 512 × 3, float64 | 2,429.2 | 1,511.3 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,139.0 | 11,876.5 | 1.61× faster |
| arange | 1,024 elements | 685.6 | 424.7 | 1.61× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,424.2 | 2,117.8 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,459.0 | 902.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 391.3 | 241.9 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 680.1 | 419.8 | 1.62× faster |
| Output reuse: cos | 8 × 3, float64 | 526.1 | 323.8 | 1.62× faster |
| integer add | 1,024 elements, int64 | 683.7 | 420.1 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,302.0 | 2,638.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,286.0 | 2,627.0 | 1.63× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,341.0 | 820.5 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,694.5 | 2,871.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,106.5 | 2,504.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,490.0 | 907.5 | 1.64× faster |
| Output reuse: arccos | 8 × 3, float64 | 531.7 | 322.8 | 1.65× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,176.9 | 1,318.5 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,903.0 | 11,445.0 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,531.5 | 926.0 | 1.65× faster |
| ndim | 3 elements | 181.2 | 109.5 | 1.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,329.5 | 2,008.5 | 1.66× faster |
| integer operator.multiply | 1,024 elements, int64 | 867.4 | 522.5 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,832.5 | 2,910.5 | 1.66× faster |
| Output reuse: add | 512 × 3, float64 | 1,048.1 | 630.2 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,576.0 | 947.5 | 1.66× faster |
| where(condition): 1d | 8 elements | 372.1 | 223.4 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,820.5 | 2,892.5 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,146.0 | 687.6 | 1.67× faster |
| ndim | 1,024 elements | 181.3 | 108.5 | 1.67× faster |
| integer positive | 3 elements, int64 | 335.7 | 200.6 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,591.0 | 950.5 | 1.67× faster |
| diagonal | 1 × 3 | 601.1 | 357.3 | 1.68× faster |
| Arguments: fromiter count | 8 Python integers | 722.3 | 429.3 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,657.5 | 2,765.5 | 1.68× faster |
| empty like | 3 elements | 300.2 | 178.1 | 1.69× faster |
| fromiter | 3 elements | 529.4 | 313.5 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,108.5 | 655.8 | 1.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.5 | 740.5 | 1.69× faster |
| empty | 3 elements | 167.3 | 98.9 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.5 | 741.0 | 1.70× faster |
| var | 1,024 elements | 10,406.5 | 6,113.3 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 757.3 | 443.7 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.0 | 739.5 | 1.71× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,350.5 | 785.5 | 1.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,541.5 | 896.0 | 1.72× faster |
| Output reuse: sin | 8 × 3, float64 | 589.0 | 342.0 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,249.0 | 723.0 | 1.73× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,317.0 | 762.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,551.5 | 897.5 | 1.73× faster |
| array equiv | 1,024 elements | 1,915.0 | 1,107.7 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.5 | 715.0 | 1.74× faster |
| diagonal | 32 × 32 | 620.2 | 356.1 | 1.74× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,052.6 | 603.7 | 1.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,579.0 | 903.0 | 1.75× faster |
| array | 3 elements | 319.2 | 182.3 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,572.5 | 12,307.0 | 1.75× faster |
| Output reuse: stack | 512 × 3, float64 | 6,946.0 | 3,954.3 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,659.5 | 4,925.0 | 1.76× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 447.3 | 254.0 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.0 | 750.5 | 1.76× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,047.0 | 593.9 | 1.76× faster |
| in-place right shift | 1,024 elements | 1,410.0 | 797.0 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,295.0 | 14,832.0 | 1.77× faster |
| fabs | 3 elements | 361.6 | 203.9 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.0 | 725.0 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.5 | 714.0 | 1.77× faster |
| Output reuse: take | 8 × 3, float64 | 1,505.9 | 848.9 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,993.5 | 2,810.0 | 1.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 942.1 | 529.4 | 1.78× faster |
| atleast 2d | 1,024 elements | 476.2 | 267.5 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 2,902.7 | 1,628.6 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,384.5 | 12,540.0 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,894.0 | 2,179.5 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,301.0 | 728.0 | 1.79× faster |
| size | 1,024 elements | 217.5 | 121.6 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,543.0 | 14,269.0 | 1.79× faster |
| multiply | 3 elements | 369.3 | 206.2 | 1.79× faster |
| fmin | 3 elements | 428.7 | 239.3 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 438.2 | 244.6 | 1.79× faster |
| size | 3 elements | 218.3 | 121.8 | 1.79× faster |
| subtract | 3 elements | 368.4 | 205.1 | 1.80× faster |
| add | 3 elements | 369.9 | 205.9 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,101.5 | 613.0 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,333.5 | 14,634.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.0 | 646.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,754.5 | 3,744.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,424.0 | 789.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,286.0 | 1,819.5 | 1.81× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 432.0 | 239.0 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,305.5 | 721.5 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,940.5 | 14,335.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 438.7 | 242.3 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,934.5 | 12,667.0 | 1.81× faster |
| bincount | 3 elements | 349.2 | 192.8 | 1.81× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,393.0 | 769.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,569.5 | 5,274.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,519.0 | 5,241.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.0 | 747.0 | 1.82× faster |
| fmax | 3 elements | 427.9 | 235.3 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.0 | 722.0 | 1.82× faster |
| where | 1,024 elements | 1,675.8 | 918.5 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 976.6 | 535.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,153.0 | 631.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,203.0 | 2,847.0 | 1.83× faster |
| var | 3 elements | 8,529.2 | 4,664.8 | 1.83× faster |
| in-place power | 1,024 elements | 861.5 | 471.0 | 1.83× faster |
| abs | 1,024 elements | 611.2 | 334.1 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,616.5 | 3,616.5 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,762.0 | 4,785.0 | 1.83× faster |
| in-place floor divide | 1,024 elements | 2,088.5 | 1,140.5 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.5 | 732.5 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,304.0 | 711.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.0 | 596.0 | 1.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.5 | 735.0 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,178.0 | 641.5 | 1.84× faster |
| Output reuse: floor | 8 × 3, float64 | 389.0 | 211.7 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.5 | 707.0 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 403.3 | 218.9 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,690.5 | 12,306.5 | 1.84× faster |
| arcsinh | 3 elements | 404.1 | 219.1 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 378.9 | 205.4 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,776.0 | 4,752.0 | 1.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.5 | 715.5 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 437.5 | 236.0 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,984.5 | 2,146.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,513.5 | 10,507.5 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,130.5 | 12,993.5 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,390.0 | 748.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,815.0 | 3,663.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,288.5 | 1,767.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,327.5 | 713.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,103.5 | 2,201.5 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,331.5 | 714.0 | 1.86× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 448.5 | 240.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,965.5 | 2,120.5 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,489.5 | 795.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,148.0 | 2,210.5 | 1.88× faster |
| sinh | 3 elements | 397.8 | 211.6 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,003.0 | 2,129.0 | 1.88× faster |
| searchsorted | 1,024 elements | 13,592.2 | 7,228.0 | 1.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,181.3 | 628.1 | 1.88× faster |
| copysign | 3 elements | 438.1 | 232.8 | 1.88× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,587.5 | 2,437.1 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,757.5 | 10,471.5 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 527.3 | 279.4 | 1.89× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.3 | 206.8 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,915.0 | 10,011.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.5 | 602.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.0 | 711.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,951.5 | 2,618.5 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,002.0 | 10,048.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,912.0 | 4,709.5 | 1.89× faster |
| bitwise not | 1,024 elements | 564.6 | 297.5 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.0 | 579.5 | 1.90× faster |
| Array method: copy | 3 elements | 241.4 | 126.8 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 439.0 | 230.5 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,349.5 | 708.5 | 1.90× faster |
| squeeze | 1 × 16 × 64 | 284.4 | 149.3 | 1.90× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 429.0 | 225.0 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.0 | 593.0 | 1.91× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,396.9 | 1,775.6 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,895.0 | 2,034.5 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,568.5 | 2,908.5 | 1.91× faster |
| column stack | 1,024 elements | 2,620.7 | 1,368.5 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,325.5 | 692.0 | 1.92× faster |
| integer operator.invert | 1,024 elements, int64 | 556.9 | 290.7 | 1.92× faster |
| bitwise invert | 1,024 elements | 569.0 | 296.9 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,841.5 | 2,523.5 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,485.5 | 774.0 | 1.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,881.5 | 12,440.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,927.5 | 3,606.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,607.5 | 2,396.5 | 1.92× faster |
| operator.xor | 1,024 elements | 682.1 | 354.5 | 1.92× faster |
| Array method: flatten | 3 elements | 246.9 | 128.2 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,744.5 | 2,461.5 | 1.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,661.0 | 12,783.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,136.0 | 2,661.0 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,268.0 | 1,173.5 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,120.5 | 12,468.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,540.0 | 2,344.5 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,714.0 | 2,950.5 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,311.5 | 2,225.5 | 1.94× faster |
| Output reuse: divide | 8 × 3, float64 | 635.9 | 328.2 | 1.94× faster |
| array split | 1,024 elements | 5,479.9 | 2,827.1 | 1.94× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,424.5 | 733.5 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,267.5 | 1,167.0 | 1.94× faster |
| Array method: all | 1,024 elements | 1,329.1 | 684.0 | 1.94× faster |
| nvarray | 1,024 elements | 327.5 | 168.4 | 1.94× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,035.5 | 531.5 | 1.95× faster |
| Output reuse: concatenate | 8 × 3, float64 | 796.1 | 408.6 | 1.95× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 446.5 | 228.5 | 1.95× faster |
| invert | 1,024 elements | 581.5 | 297.2 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,878.0 | 3,514.5 | 1.96× faster |
| rint | 3 elements | 363.3 | 185.5 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,021.5 | 2,563.5 | 1.96× faster |
| integer operator.add | 1,024 elements, int64 | 782.4 | 399.4 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,806.5 | 2,453.0 | 1.96× faster |
| empty | 1,024 elements | 222.1 | 113.2 | 1.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,535.9 | 14,028.6 | 1.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,311.6 | 2,705.6 | 1.96× faster |
| fmin.different | 3 elements | 390.1 | 198.4 | 1.97× faster |
| divide | 3 elements | 357.8 | 181.9 | 1.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.0 | 574.5 | 1.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,364.5 | 693.0 | 1.97× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,863.7 | 2,469.8 | 1.97× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,375.1 | 2,725.5 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 649.9 | 329.5 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,216.5 | 2,137.5 | 1.97× faster |
| bitwise xor | 1,024 elements | 712.9 | 361.3 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,920.5 | 2,493.5 | 1.97× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,393.5 | 706.0 | 1.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.5 | 576.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,226.0 | 1,631.5 | 1.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.5 | 574.0 | 1.98× faster |
| Output reuse: sqrt | 8 × 3, float64 | 380.0 | 192.0 | 1.98× faster |
| ptp | 1,024 elements | 2,472.2 | 1,248.4 | 1.98× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,038.9 | 524.3 | 1.98× faster |
| logical xor | 3 elements | 383.4 | 192.9 | 1.99× faster |
| log10 | 3 elements | 383.1 | 192.6 | 1.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,220.0 | 612.5 | 1.99× faster |
| ascontiguousarray | 1,024 elements | 196.6 | 98.7 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,556.5 | 2,286.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,352.5 | 2,683.5 | 1.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,221.0 | 2,116.0 | 1.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,871.5 | 1,438.0 | 2.00× faster |
| bitwise or | 1,024 elements | 722.5 | 360.9 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,299.0 | 2,645.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,878.5 | 936.5 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,140.0 | 1,565.0 | 2.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,854.5 | 2,916.0 | 2.01× faster |
| expm1 | 3 elements | 380.4 | 189.3 | 2.01× faster |
| true divide | 3 elements | 357.7 | 178.0 | 2.01× faster |
| log1p | 3 elements | 385.7 | 191.2 | 2.02× faster |
| log2 | 3 elements | 380.8 | 188.3 | 2.02× faster |
| absolute | 1,024 elements | 593.3 | 293.0 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,566.5 | 2,255.0 | 2.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 545.5 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,361.5 | 670.5 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,384.5 | 681.5 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,710.0 | 3,793.0 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,888.5 | 929.0 | 2.03× faster |
| isneginf | 1,024 elements | 1,705.8 | 837.6 | 2.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.5 | 544.5 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,697.5 | 2,303.0 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,345.5 | 659.5 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 746.1 | 365.6 | 2.04× faster |
| full like | 1,024 elements | 1,448.3 | 708.1 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,097.5 | 536.5 | 2.05× faster |
| arctan2 | 3 elements | 402.6 | 196.7 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,444.0 | 1,682.5 | 2.05× faster |
| log | 3 elements | 374.3 | 182.8 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 407.4 | 198.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,045.0 | 2,937.5 | 2.06× faster |
| exp | 3 elements | 376.4 | 182.9 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,260.5 | 10,809.0 | 2.06× faster |
| Output reuse: multiply | 8 × 3, float64 | 653.5 | 317.2 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,165.5 | 1,536.0 | 2.06× faster |
| arcsin | 3 elements | 375.0 | 181.9 | 2.06× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 747.6 | 362.6 | 2.06× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 744.6 | 361.1 | 2.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.0 | 551.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,362.5 | 2,114.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,379.5 | 2,120.0 | 2.07× faster |
| 3D vector addition | pre-existing rows | 413.5 | 200.0 | 2.07× faster |
| array split | 3 elements | 4,753.2 | 2,297.3 | 2.07× faster |
| split | 1,024 elements | 6,038.6 | 2,917.5 | 2.07× faster |
| Output reuse: subtract | 8 × 3, float64 | 653.8 | 315.7 | 2.07× faster |
| prod | 1,024 elements | 2,373.6 | 1,145.3 | 2.07× faster |
| where(condition): 2d | 8 × 2 | 674.4 | 325.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,825.0 | 1,841.0 | 2.08× faster |
| arctan | 3 elements | 374.5 | 180.2 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,285.0 | 2,539.5 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 410.1 | 197.0 | 2.08× faster |
| nonzero | 1,024 elements | 2,891.8 | 1,389.0 | 2.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.5 | 545.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,556.5 | 10,343.0 | 2.08× faster |
| cumprod | 1,024 elements | 5,289.2 | 2,537.2 | 2.08× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,502.5 | 2,638.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,137.5 | 2,462.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,208.5 | 1,537.5 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,789.5 | 2,295.0 | 2.09× faster |
| 3D vector subtraction | pre-existing rows | 411.1 | 196.8 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 745.3 | 356.6 | 2.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,145.5 | 548.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,194.0 | 2,961.0 | 2.09× faster |
| 2D vector addition | pre-existing rows | 416.3 | 199.0 | 2.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,034.0 | 493.5 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,649.5 | 2,219.0 | 2.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.0 | 547.0 | 2.10× faster |
| logical or | 3 elements | 397.2 | 189.3 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,621.0 | 1,724.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,328.5 | 1,584.5 | 2.10× faster |
| 2D vector component-wise multiplication | pre-existing rows | 414.9 | 197.4 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,348.0 | 641.0 | 2.10× faster |
| 3D vector component-wise multiplication | pre-existing rows | 415.2 | 197.2 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,812.5 | 860.5 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.0 | 534.5 | 2.11× faster |
| empty like | 1,024 elements | 370.7 | 175.7 | 2.11× faster |
| Arguments: interp period | 512 elements | 16,491.0 | 7,807.5 | 2.11× faster |
| Output reuse: maximum | 8 × 3, float64 | 665.1 | 314.7 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.5 | 594.5 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,793.5 | 3,681.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.5 | 537.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,081.5 | 1,454.5 | 2.12× faster |
| operator.divmod | 3 elements | 1,040.9 | 490.7 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,273.5 | 600.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,414.5 | 666.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,143.5 | 537.5 | 2.13× faster |
| Output reuse: minimum | 8 × 3, float64 | 667.2 | 313.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,677.5 | 2,667.5 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,682.5 | 1,727.5 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 385.3 | 180.7 | 2.13× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,351.5 | 5,789.2 | 2.13× faster |
| sin out | 8 elements | 475.2 | 222.6 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,218.5 | 1,507.5 | 2.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,927.6 | 2,307.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,192.0 | 1,493.5 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 729.0 | 341.0 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 735.5 | 344.0 | 2.14× faster |
| rad2deg | 3 elements | 343.4 | 160.5 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,622.5 | 2,160.0 | 2.14× faster |
| Output reuse: isnan | 8 × 3, float64 | 397.1 | 185.3 | 2.14× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,782.5 | 2,698.1 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 719.5 | 335.5 | 2.14× faster |
| isnan | 3 elements | 378.8 | 176.6 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 398.6 | 185.7 | 2.15× faster |
| Array method: copy | 1,024 elements | 398.0 | 185.4 | 2.15× faster |
| Output reuse: isinf | 8 × 3, float64 | 398.5 | 185.6 | 2.15× faster |
| signbit | 3 elements | 364.9 | 169.9 | 2.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,109.3 | 1,447.2 | 2.15× faster |
| copy | 3 elements | 424.6 | 197.3 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,667.5 | 774.5 | 2.15× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,260.5 | 585.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,384.0 | 10,837.5 | 2.16× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,257.0 | 582.0 | 2.16× faster |
| integer mod | 3 elements, int64 | 384.7 | 178.0 | 2.16× faster |
| Output reuse: signbit | 8 × 3, float64 | 386.0 | 178.6 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,915.5 | 2,273.0 | 2.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,324.0 | 612.0 | 2.16× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,117.5 | 516.5 | 2.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 531.5 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,955.5 | 2,289.5 | 2.16× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,021.5 | 933.5 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.5 | 1,755.0 | 2.17× faster |
| Array method: astype | 3 elements | 313.8 | 144.8 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,050.0 | 484.5 | 2.17× faster |
| integer remainder | 3 elements, int64 | 385.7 | 177.8 | 2.17× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,019.9 | 1,852.2 | 2.17× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,628.6 | 5,355.9 | 2.17× faster |
| transpose | 16 × 64 | 360.9 | 166.2 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,717.5 | 10,456.0 | 2.17× faster |
| Array method: flatten | 1,024 elements | 423.8 | 194.7 | 2.18× faster |
| sqrt out | 8 elements | 373.7 | 171.6 | 2.18× faster |
| isinf | 3 elements | 377.7 | 173.4 | 2.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,337.9 | 12,085.9 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,712.0 | 2,619.0 | 2.18× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,245.5 | 571.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,624.0 | 1,658.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,544.5 | 2,076.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,190.5 | 1,456.5 | 2.19× faster |
| isfinite | 3 elements | 377.4 | 172.2 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,254.5 | 1,484.5 | 2.19× faster |
| radians | 3 elements | 348.4 | 158.9 | 2.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.5 | 511.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,305.0 | 1,507.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,190.5 | 2,821.5 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,246.0 | 1,479.0 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,930.0 | 1,335.0 | 2.19× faster |
| degrees | 3 elements | 352.1 | 160.4 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,771.5 | 2,173.5 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,247.0 | 568.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,164.5 | 1,440.5 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,255.5 | 2,391.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,284.0 | 584.0 | 2.20× faster |
| deg2rad | 3 elements | 349.1 | 158.3 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,546.0 | 5,688.5 | 2.21× faster |
| right shift | 3 elements | 363.2 | 164.5 | 2.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,104.0 | 2,764.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,382.0 | 1,981.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,665.0 | 1,655.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,604.0 | 2,077.5 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,845.0 | 1,734.5 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,885.0 | 2,203.5 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 501.5 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,327.5 | 596.5 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,328.0 | 596.5 | 2.23× faster |
| integer divmod | 3 elements, int64 | 989.7 | 443.8 | 2.23× faster |
| flatnonzero | 1,024 elements | 3,324.5 | 1,489.3 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 802.0 | 359.0 | 2.23× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 828.3 | 370.6 | 2.24× faster |
| squared distance | 1,024 elements | 1,729.3 | 773.5 | 2.24× faster |
| integer operator.subtract | 1,024 elements, int64 | 771.8 | 344.7 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.5 | 579.5 | 2.24× faster |
| bitwise xor | 3 elements | 364.0 | 162.1 | 2.25× faster |
| Output reuse: invert | 8 × 3, int64 | 378.9 | 168.6 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,954.5 | 2,204.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.0 | 565.0 | 2.25× faster |
| unique: return counts | 512 elements | 12,383.9 | 5,503.4 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 368.6 | 163.7 | 2.25× faster |
| integer pow | 3 elements, int64 | 365.8 | 162.4 | 2.25× faster |
| integer less equal | 3 elements, int64 | 366.4 | 162.6 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,245.0 | 1,440.0 | 2.25× faster |
| where(condition): 1d | 512 elements | 1,478.6 | 655.8 | 2.25× faster |
| integer equal | 3 elements, int64 | 367.4 | 162.9 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,791.0 | 2,122.5 | 2.26× faster |
| integer not equal | 3 elements, int64 | 366.4 | 162.2 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 806.5 | 357.0 | 2.26× faster |
| integer power | 3 elements, int64 | 366.8 | 162.2 | 2.26× faster |
| integer greater | 3 elements, int64 | 367.9 | 162.6 | 2.26× faster |
| integer less | 3 elements, int64 | 367.0 | 162.2 | 2.26× faster |
| diff | 1,024 elements | 2,289.0 | 1,010.9 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 392.4 | 173.2 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,759.5 | 2,099.5 | 2.27× faster |
| left shift | 3 elements | 369.2 | 162.8 | 2.27× faster |
| bitwise or | 3 elements | 369.3 | 162.5 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.5 | 562.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,976.0 | 1,749.0 | 2.27× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,339.0 | 589.0 | 2.27× faster |
| bitwise and | 3 elements | 367.4 | 161.6 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 875.0 | 384.5 | 2.28× faster |
| Output reuse: right shift | 8 × 3, int64 | 756.2 | 331.9 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,452.0 | 2,387.5 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,834.0 | 803.0 | 2.28× faster |
| split | 3 elements | 5,419.2 | 2,370.1 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 573.5 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,525.0 | 2,415.0 | 2.29× faster |
| floor | 3 elements | 339.1 | 148.2 | 2.29× faster |
| Output reuse: abs | 8 × 3, float64 | 396.1 | 173.1 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,339.5 | 584.5 | 2.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 751.0 | 327.7 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,588.0 | 8,106.0 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 651.0 | 283.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 815.5 | 355.0 | 2.30× faster |
| Output reuse: positive | 8 × 3, float64 | 389.5 | 169.4 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.0 | 590.5 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.0 | 509.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,893.0 | 2,125.5 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,409.0 | 611.5 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,356.0 | 11,003.5 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,305.5 | 566.0 | 2.31× faster |
| less equal | 3 elements | 376.8 | 163.3 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,830.5 | 1,658.0 | 2.31× faster |
| not equal | 3 elements | 376.7 | 162.9 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,278.0 | 552.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,240.5 | 535.5 | 2.32× faster |
| greater equal | 3 elements | 382.4 | 164.8 | 2.32× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,144.2 | 1,351.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 881.5 | 378.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.5 | 553.0 | 2.34× faster |
| Output reuse: fabs | 8 × 3, float64 | 400.9 | 171.6 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,209.5 | 1,372.5 | 2.34× faster |
| greater | 3 elements | 383.4 | 163.9 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,977.5 | 2,124.5 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,165.0 | 7,742.0 | 2.35× faster |
| arange | 3 elements | 392.5 | 167.2 | 2.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,299.6 | 1,405.3 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,739.0 | 1,166.5 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.5 | 575.5 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,056.0 | 2,149.0 | 2.35× faster |
| copysign | 1,024 elements | 1,291.2 | 548.6 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,383.0 | 587.5 | 2.35× faster |
| less | 3 elements | 384.0 | 163.1 | 2.35× faster |
| ceil | 3 elements | 338.8 | 143.9 | 2.35× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,046.1 | 1,718.3 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 796.5 | 338.0 | 2.36× faster |
| Output reuse: round | 8 × 3, float64 | 929.4 | 394.3 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,355.3 | 998.7 | 2.36× faster |
| vstack | 1,024 elements | 2,343.6 | 992.8 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,105.0 | 2,160.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 813.0 | 344.0 | 2.36× faster |
| integer subtract | 3 elements, int64 | 363.1 | 153.6 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,814.0 | 7,955.5 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,974.0 | 11,388.5 | 2.37× faster |
| tan | 3 elements | 343.6 | 145.0 | 2.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,425.9 | 1,023.7 | 2.37× faster |
| integer add | 3 elements, int64 | 363.4 | 153.2 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,084.0 | 2,142.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,105.5 | 1,729.5 | 2.37× faster |
| stack | 1,024 elements | 2,580.8 | 1,085.6 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,404.0 | 7,741.0 | 2.38× faster |
| maximum | 3 elements | 381.8 | 160.5 | 2.38× faster |
| integer pow | 1,024 elements, int64 | 2,378.0 | 999.5 | 2.38× faster |
| integer multiply | 3 elements, int64 | 364.4 | 153.1 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,857.0 | 1,199.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,404.5 | 589.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 888.5 | 372.0 | 2.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,070.0 | 2,121.5 | 2.39× faster |
| cos | 3 elements | 343.1 | 143.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,248.0 | 11,393.0 | 2.39× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.5 | 549.5 | 2.39× faster |
| asarray | 3 elements | 200.5 | 83.8 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,867.0 | 2,032.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 876.5 | 366.0 | 2.39× faster |
| unravel index | 3 elements | 758.5 | 316.3 | 2.40× faster |
| transpose | 1 × 3 | 358.5 | 149.3 | 2.40× faster |
| hypot | 3 elements | 399.2 | 166.1 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,270.5 | 528.5 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,325.0 | 10,943.0 | 2.41× faster |
| sin | 3 elements | 342.0 | 142.1 | 2.41× faster |
| minimum | 3 elements | 380.8 | 158.2 | 2.41× faster |
| linspace: dtype=int64 | 512 samples | 7,249.1 | 3,011.5 | 2.41× faster |
| Array protocol: pickle | 3 int64 elements | 4,303.2 | 1,787.4 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,204.0 | 2,158.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 825.0 | 342.0 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 665.0 | 275.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 898.0 | 371.0 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.5 | 563.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,303.5 | 535.0 | 2.44× faster |
| nonzero | 3 elements | 501.4 | 205.6 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 685.5 | 281.0 | 2.44× faster |
| shape | 1,024 elements | 203.0 | 83.2 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 422.2 | 172.3 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,869.0 | 1,170.5 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,260.0 | 513.5 | 2.45× faster |
| shape | 3 elements | 202.9 | 82.6 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 901.0 | 366.5 | 2.46× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,345.5 | 1,767.0 | 2.46× faster |
| operator.floordiv | 3 elements | 427.7 | 173.8 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 645.0 | 262.0 | 2.46× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.5 | 531.0 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 763.0 | 309.5 | 2.47× faster |
| arccos | 3 elements | 337.5 | 136.8 | 2.47× faster |
| isscalar | 1,024 elements | 671.2 | 272.0 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 683.5 | 276.5 | 2.47× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 909.5 | 367.2 | 2.48× faster |
| Array protocol: iter | 1,024 int64 elements | 29,447.2 | 11,879.7 | 2.48× faster |
| result type | 3 elements | 183.2 | 73.9 | 2.48× faster |
| result type | 1,024 elements | 183.3 | 73.9 | 2.48× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,422.5 | 573.0 | 2.48× faster |
| copy | 1,024 elements | 676.9 | 272.6 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,479.5 | 2,203.5 | 2.49× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.5 | 555.5 | 2.49× faster |
| isscalar | 3 elements | 676.2 | 271.6 | 2.49× faster |
| Output reuse: hypot | 8 × 3, float64 | 820.7 | 329.6 | 2.49× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,367.4 | 548.9 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,339.5 | 1,340.5 | 2.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,914.0 | 1,169.0 | 2.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,490.0 | 2,199.5 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 569.5 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,994.5 | 1,196.5 | 2.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,069.1 | 824.5 | 2.51× faster |
| bitwise invert | 3 elements | 330.4 | 131.5 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,437.5 | 2,162.0 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 399.4 | 158.8 | 2.52× faster |
| invert | 3 elements | 330.5 | 131.3 | 2.52× faster |
| bitwise not | 3 elements | 330.4 | 131.2 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,371.0 | 1,336.5 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 748.0 | 296.5 | 2.52× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 3,649.5 | 1,446.5 | 2.52× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,878.2 | 743.9 | 2.52× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,965.5 | 1,171.5 | 2.53× faster |
| reshape | 1,024 elements | 631.4 | 249.4 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,328.0 | 524.5 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 756.0 | 298.5 | 2.53× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 689.5 | 272.0 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,361.5 | 537.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,069.0 | 1,603.5 | 2.54× faster |
| integer operator.power | 1,024 elements, int64 | 2,428.6 | 957.0 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,364.0 | 537.0 | 2.54× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 717.2 | 282.3 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,326.0 | 521.5 | 2.54× faster |
| interp.unordered | 3 elements | 797.1 | 313.3 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,291.0 | 505.5 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,489.5 | 3,323.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,753.0 | 685.0 | 2.56× faster |
| squared length | 1,024 elements | 666.6 | 260.4 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,428.5 | 558.0 | 2.56× faster |
| divmod | 3 elements | 986.5 | 385.3 | 2.56× faster |
| Output reuse: vecdot | 8 × 3, float64 | 957.6 | 374.0 | 2.56× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 817.0 | 319.0 | 2.56× faster |
| positive | 3 elements | 334.7 | 130.4 | 2.57× faster |
| 3D vector component-wise division | pre-existing rows | 422.1 | 164.4 | 2.57× faster |
| full | 3 elements | 800.4 | 311.7 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,448.5 | 563.5 | 2.57× faster |
| integer operator.less equal | 3 elements, int64 | 407.6 | 158.5 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,581.5 | 1,780.5 | 2.57× faster |
| 2D vector component-wise division | pre-existing rows | 421.2 | 163.6 | 2.57× faster |
| repeat | 1,024 elements | 2,829.1 | 1,096.4 | 2.58× faster |
| Output reuse: take | 512 × 3, float64 | 3,558.5 | 1,377.8 | 2.58× faster |
| operator.right shift | 3 elements | 407.1 | 157.5 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,638.0 | 1,792.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,695.0 | 3,357.0 | 2.59× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 591.3 | 228.2 | 2.59× faster |
| random.rand | 3 elements | 519.4 | 200.3 | 2.59× faster |
| Arguments: tobytes order | 8 × 3, float64 | 395.6 | 152.5 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,346.0 | 518.5 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.6 | 153.9 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,140.0 | 1,209.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,306.0 | 502.5 | 2.60× faster |
| sign | 3 elements | 342.4 | 131.7 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,974.0 | 9,604.0 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,277.0 | 491.0 | 2.60× faster |
| operator.xor | 3 elements | 408.2 | 156.8 | 2.60× faster |
| logical and | 3 elements | 403.5 | 154.7 | 2.61× faster |
| integer operator.less | 3 elements, int64 | 409.0 | 156.8 | 2.61× faster |
| integer operator.not equal | 3 elements, int64 | 407.9 | 156.2 | 2.61× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,123.0 | 1,575.5 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,679.0 | 1,404.5 | 2.62× faster |
| integer operator.equal | 3 elements, int64 | 409.3 | 156.2 | 2.62× faster |
| integer operator.greater | 3 elements, int64 | 410.1 | 156.5 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.5 | 535.5 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,554.0 | 2,117.5 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,641.5 | 2,150.0 | 2.62× faster |
| integer operator.greater equal | 3 elements, int64 | 409.6 | 156.0 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,359.0 | 517.0 | 2.63× faster |
| matmul | 1,024 elements | 883.0 | 335.8 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,640.0 | 2,144.5 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,217.5 | 9,208.0 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,461.5 | 555.5 | 2.63× faster |
| logical not | 3 elements | 344.3 | 130.8 | 2.63× faster |
| integer minimum | 3 elements, int64 | 373.8 | 141.9 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,160.5 | 1,199.0 | 2.64× faster |
| operator.left shift | 3 elements | 411.1 | 155.9 | 2.64× faster |
| integer operator.bitwise or | 3 elements, int64 | 411.2 | 155.9 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,560.0 | 2,105.5 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,261.0 | 477.5 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,566.0 | 2,107.5 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,469.5 | 556.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,668.0 | 1,766.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,424.5 | 1,294.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,739.0 | 2,921.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,679.5 | 1,388.5 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,749.0 | 2,922.5 | 2.65× faster |
| frombuffer.offset | 1,024 elements | 473.5 | 178.4 | 2.65× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,283.5 | 483.0 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,283.5 | 483.0 | 2.66× faster |
| linspace: dtype=float64 | 512 samples | 5,868.1 | 2,206.7 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,607.0 | 2,107.5 | 2.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,063.5 | 1,525.5 | 2.66× faster |
| integer maximum | 3 elements, int64 | 380.4 | 142.8 | 2.66× faster |
| integer absolute | 3 elements, int64 | 332.5 | 124.7 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,247.5 | 9,468.0 | 2.67× faster |
| interp | 3 elements | 816.0 | 305.9 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,196.5 | 1,196.5 | 2.67× faster |
| around.decimals | 3 elements | 2,298.2 | 857.0 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.5 | 1,405.0 | 2.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,517.0 | 565.5 | 2.68× faster |
| integer operator.bitwise and | 3 elements, int64 | 422.0 | 157.3 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,846.0 | 1,433.5 | 2.68× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,443.0 | 536.5 | 2.69× faster |
| integer abs | 3 elements, int64 | 335.8 | 124.8 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,340.0 | 1,238.0 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,105.0 | 409.0 | 2.70× faster |
| count nonzero | 3 elements | 269.1 | 99.6 | 2.70× faster |
| round.decimals | 3 elements | 2,308.0 | 853.9 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,001.5 | 1,479.5 | 2.70× faster |
| frombuffer.offset | 3 elements | 482.6 | 178.2 | 2.71× faster |
| column stack | 3 elements | 1,619.9 | 597.8 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,747.5 | 1,382.0 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,225.5 | 4,871.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,057.0 | 9,207.5 | 2.72× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 721.5 | 265.0 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,398.5 | 1,614.5 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,483.5 | 542.5 | 2.73× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 737.0 | 269.5 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,901.0 | 2,152.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,283.5 | 1,197.0 | 2.74× faster |
| Arguments: unique equal nan | 512 elements | 10,926.5 | 3,983.2 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,506.0 | 1,642.0 | 2.74× faster |
| amin | 1,024 elements | 1,515.4 | 551.5 | 2.75× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,465.4 | 532.5 | 2.75× faster |
| sqrt | 3 elements | 328.9 | 119.5 | 2.75× faster |
| equal | 3 elements | 517.3 | 187.9 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,378.0 | 500.5 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,355.0 | 1,581.5 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,400.5 | 508.5 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,801.5 | 1,380.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,284.0 | 466.0 | 2.76× faster |
| diag | 3 elements | 970.8 | 351.2 | 2.76× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,480.2 | 533.4 | 2.78× faster |
| integer operator.subtract | 3 elements, int64 | 407.7 | 146.9 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,388.5 | 1,220.5 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,835.5 | 1,379.0 | 2.78× faster |
| dot | 1,024 elements | 639.7 | 229.8 | 2.78× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,046.5 | 5,400.5 | 2.79× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,765.0 | 5,658.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,911.0 | 5,348.5 | 2.79× faster |
| integer operator.add | 3 elements, int64 | 411.5 | 147.6 | 2.79× faster |
| Arguments: index range | 512 × 3, float64 | 26,752.6 | 9,589.4 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,428.0 | 1,228.5 | 2.79× faster |
| fliplr | 1,024 elements | 346.9 | 124.3 | 2.79× faster |
| integer operator.multiply | 3 elements, int64 | 409.2 | 146.6 | 2.79× faster |
| amax | 1,024 elements | 1,508.1 | 540.2 | 2.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,376.0 | 492.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,220.5 | 1,507.5 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,884.5 | 1,386.5 | 2.80× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,569.0 | 5,555.5 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,443.0 | 514.5 | 2.80× faster |
| vstack | 3 elements | 1,804.3 | 643.3 | 2.80× faster |
| fliplr | 3 elements | 343.4 | 122.2 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,384.0 | 492.5 | 2.81× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.0 | 522.0 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,223.0 | 435.0 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,443.0 | 512.5 | 2.82× faster |
| integer operator.invert | 3 elements, int64 | 350.4 | 124.4 | 2.82× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,477.0 | 524.0 | 2.82× faster |
| distance | 1,024 elements | 2,327.9 | 825.6 | 2.82× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,513.4 | 536.6 | 2.82× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,495.0 | 529.5 | 2.82× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 570.0 | 201.8 | 2.82× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,514.0 | 536.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,486.5 | 1,228.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,398.5 | 1,196.0 | 2.84× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 871.5 | 306.5 | 2.84× faster |
| reshape | 3 elements | 657.9 | 231.2 | 2.85× faster |
| integer operator.positive | 3 elements, int64 | 349.4 | 122.6 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,408.0 | 494.0 | 2.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,446.0 | 1,559.0 | 2.85× faster |
| 2D vector absolute value | pre-existing rows | 342.9 | 120.1 | 2.86× faster |
| broadcast arrays | 1,024 elements | 1,044.4 | 365.5 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,777.0 | 1,318.5 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,493.5 | 521.0 | 2.87× faster |
| in-place mod | 3 elements | 1,018.0 | 355.0 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 354.9 | 123.7 | 2.87× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,903.3 | 663.3 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,428.5 | 1,194.0 | 2.87× faster |
| linspace: dtype=bool | 512 samples | 6,422.3 | 2,233.1 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,505.5 | 1,218.5 | 2.88× faster |
| negative | 3 elements | 344.7 | 119.8 | 2.88× faster |
| 2D vector unary plus | pre-existing rows | 357.7 | 124.2 | 2.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 733.5 | 254.5 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,341.5 | 464.0 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,866.8 | 645.3 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,381.0 | 1,513.0 | 2.90× faster |
| 3D vector unary plus | pre-existing rows | 355.3 | 122.5 | 2.90× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,387.0 | 478.0 | 2.90× faster |
| integer divide | 3 elements, int64 | 858.1 | 294.5 | 2.91× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,364.7 | 1,154.7 | 2.91× faster |
| isposinf | 1,024 elements | 2,121.9 | 728.1 | 2.91× faster |
| integer true divide | 3 elements, int64 | 864.8 | 296.2 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 343.3 | 117.5 | 2.92× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,190.3 | 749.1 | 2.92× faster |
| absolute | 3 elements | 343.6 | 117.5 | 2.92× faster |
| abs | 3 elements | 343.8 | 117.5 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,317.0 | 450.0 | 2.93× faster |
| broadcast arrays | 3 elements | 1,068.6 | 365.0 | 2.93× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,815.0 | 4,367.3 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 1,502.0 | 2.94× faster |
| integer operator.absolute | 3 elements, int64 | 351.4 | 119.4 | 2.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,935.4 | 657.4 | 2.94× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,419.0 | 481.5 | 2.95× faster |
| flatnonzero | 3 elements | 881.9 | 298.8 | 2.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,333.5 | 451.5 | 2.95× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,554.4 | 526.2 | 2.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,429.0 | 483.5 | 2.96× faster |
| sort | 3 elements, non-monotonic | 822.4 | 278.1 | 2.96× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,929.4 | 652.2 | 2.96× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,458.6 | 492.4 | 2.96× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,370.5 | 459.5 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,348.0 | 450.5 | 2.99× faster |
| where(condition): 2d | 512 × 2 | 5,470.2 | 1,821.4 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,807.5 | 1,265.5 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,431.0 | 475.0 | 3.01× faster |
| diag | 32 elements | 1,346.2 | 445.3 | 3.02× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,604.5 | 2,174.0 | 3.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,069.5 | 2,654.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,737.0 | 2,213.5 | 3.04× faster |
| nanmax | 1,024 elements, finite/NaN | 2,727.8 | 895.8 | 3.05× faster |
| inner | 1,024 elements | 871.1 | 285.4 | 3.05× faster |
| Output reuse: fmax | 8 × 3, float64 | 656.0 | 213.7 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,175.5 | 1,360.0 | 3.07× faster |
| bool | scalar 1,024 | 256.0 | 83.3 | 3.07× faster |
| Output reuse: stack | 8 × 3, float64 | 2,174.8 | 705.9 | 3.08× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,805.1 | 3,179.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 664.9 | 215.2 | 3.09× faster |
| array equiv | 3 elements | 1,513.2 | 489.1 | 3.09× faster |
| integer negative | 3 elements, int64 | 411.0 | 132.6 | 3.10× faster |
| bool | scalar 3 | 256.1 | 82.5 | 3.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,414.5 | 455.5 | 3.11× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,975.3 | 635.5 | 3.11× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 664.7 | 213.6 | 3.11× faster |
| operator.matmul | 1,024 elements | 926.9 | 297.7 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,176.0 | 697.7 | 3.12× faster |
| in-place bitwise xor | 1,024 elements | 1,242.0 | 398.0 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,413.0 | 452.5 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 660.5 | 211.5 | 3.12× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,082.6 | 345.2 | 3.14× faster |
| eye | 2 × 2 | 1,128.0 | 358.5 | 3.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,368.0 | 434.0 | 3.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,351.5 | 4,234.0 | 3.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,120.5 | 1,303.5 | 3.16× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,209.2 | 696.9 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,797.0 | 1,513.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,065.0 | 1,281.5 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,461.5 | 460.5 | 3.17× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 365.2 | 115.0 | 3.18× faster |
| trace | 32 × 32 | 992.2 | 311.7 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,746.0 | 1,490.5 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,271.0 | 1,341.0 | 3.18× faster |
| Array method: prod | 3 elements | 663.1 | 207.9 | 3.19× faster |
| Arguments: searchsorted right | 512 elements | 967.3 | 303.2 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,442.0 | 451.5 | 3.19× faster |
| 2D vector negation | pre-existing rows | 366.3 | 114.3 | 3.20× faster |
| array equal | 3 elements | 1,262.8 | 394.0 | 3.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,135.1 | 974.1 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,757.0 | 1,477.0 | 3.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,348.5 | 418.0 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,044.9 | 633.4 | 3.23× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,184.0 | 365.5 | 3.24× faster |
| integer operator.true divide | 3 elements, int64 | 922.0 | 283.4 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,589.0 | 1,407.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,262.0 | 1,612.0 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,020.5 | 1,231.0 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,618.0 | 1,413.5 | 3.27× faster |
| diff | 3 elements | 1,683.4 | 514.3 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,133.5 | 1,566.5 | 3.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,413.0 | 431.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,402.0 | 427.5 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,718.5 | 1,437.5 | 3.28× faster |
| 3D vector negation | pre-existing rows | 366.4 | 111.6 | 3.28× faster |
| Array method: sum | 1,024 elements | 809.3 | 246.3 | 3.29× faster |
| moveaxis | 1 × 3 | 2,074.8 | 630.6 | 3.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,388.5 | 422.0 | 3.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,876.7 | 570.3 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,328.5 | 1,314.5 | 3.29× faster |
| all | 1,024 elements | 2,084.4 | 632.6 | 3.29× faster |
| linspace: retstep=True | 512 samples | 5,544.9 | 1,682.5 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,870.5 | 1,174.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.0 | 1,387.5 | 3.30× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,895.8 | 574.4 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,242.5 | 1,284.0 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,417.0 | 1,336.0 | 3.31× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 808.5 | 244.5 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,610.5 | 1,389.0 | 3.32× faster |
| moveaxis | 16 × 64 | 2,092.1 | 629.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,470.0 | 441.5 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,122.5 | 336.5 | 3.34× faster |
| full | 1,024 elements | 1,019.3 | 305.4 | 3.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,668.0 | 1,396.0 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,683.5 | 1,400.5 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,131.0 | 1,235.0 | 3.34× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,994.0 | 1,791.1 | 3.35× faster |
| Output reuse: greater | 8 × 3, float64 | 643.9 | 192.3 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,601.5 | 1,373.0 | 3.35× faster |
| in-place floor divide | 3 elements | 1,026.5 | 306.0 | 3.35× faster |
| Array method: any | 3 elements | 1,092.6 | 325.6 | 3.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,111.0 | 1,225.0 | 3.36× faster |
| Output reuse: not equal | 8 × 3, float64 | 647.3 | 192.8 | 3.36× faster |
| ix  | 1,024 elements | 1,861.1 | 554.0 | 3.36× faster |
| Output reuse: less equal | 8 × 3, float64 | 645.2 | 192.0 | 3.36× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,226.0 | 364.5 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,147.5 | 1,232.5 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,573.0 | 1,357.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,084.5 | 3,584.5 | 3.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 641.9 | 190.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,162.0 | 3,599.5 | 3.38× faster |
| cumsum | 1,024 elements | 3,933.9 | 1,164.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,752.0 | 3,475.5 | 3.38× faster |
| nanmin | 1,024 elements, finite/NaN | 2,707.9 | 800.7 | 3.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,209.5 | 1,240.5 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,134.5 | 1,215.5 | 3.40× faster |
| trace | 1 × 3 | 997.4 | 293.2 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,098.5 | 3,836.0 | 3.41× faster |
| Output reuse: less | 8 × 3, float64 | 645.5 | 189.0 | 3.42× faster |
| take | 3 elements | 846.9 | 247.9 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,453.0 | 425.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,282.0 | 3,299.0 | 3.42× faster |
| Output reuse: greater equal | 8 × 3, float64 | 644.1 | 187.8 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,312.0 | 1,255.5 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,569.0 | 1,330.0 | 3.44× faster |
| Output reuse: equal | 8 × 3, float64 | 655.5 | 190.6 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,657.4 | 1,062.5 | 3.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,649.0 | 1,638.0 | 3.45× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,282.0 | 2,109.9 | 3.45× faster |
| Output reuse: positive | 512 × 3, float64 | 1,020.0 | 295.4 | 3.45× faster |
| Arguments: index range | 8 × 3, float64 | 2,090.3 | 604.9 | 3.46× faster |
| Output reuse: argmax | 8 × 3, float64 | 914.3 | 264.3 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,040.7 | 878.1 | 3.46× faster |
| rollaxis | 16 × 64 | 609.9 | 175.9 | 3.47× faster |
| rollaxis | 1 × 3 | 609.0 | 175.6 | 3.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,345.0 | 1,252.0 | 3.47× faster |
| integer operator.positive | 1,024 elements, int64 | 620.2 | 178.6 | 3.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,046.2 | 876.4 | 3.48× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,476.0 | 424.0 | 3.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,408.5 | 403.5 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,224.0 | 3,784.5 | 3.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,770.9 | 1,077.7 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,501.5 | 3,850.5 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,161.0 | 3,747.0 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,372.0 | 390.5 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,571.5 | 3,281.5 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,345.5 | 3,498.0 | 3.53× faster |
| ix  | 3 elements | 1,894.6 | 536.3 | 3.53× faster |
| expand dims | 1,024 elements | 1,264.1 | 357.8 | 3.53× faster |
| Output reuse: argmin | 8 × 3, float64 | 916.0 | 259.0 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,306.0 | 3,477.5 | 3.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,466.5 | 1,825.0 | 3.54× faster |
| cross | 1,024 × 3 | 22,669.2 | 6,397.0 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,513.5 | 3,530.0 | 3.54× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,439.5 | 406.0 | 3.55× faster |
| intp | scalar 3 | 290.2 | 81.7 | 3.55× faster |
| int64 | scalar 3 | 289.7 | 81.4 | 3.56× faster |
| in-place bitwise or | 1,024 elements | 1,184.0 | 332.5 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,205.0 | 338.0 | 3.57× faster |
| int64 | scalar 1,024 | 290.2 | 81.4 | 3.57× faster |
| Array method: min | 3 elements | 588.6 | 165.1 | 3.57× faster |
| Array method: max | 3 elements | 583.5 | 163.5 | 3.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,689.0 | 3,550.5 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,756.0 | 1,609.0 | 3.58× faster |
| intp | scalar 1,024 | 289.5 | 80.7 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,660.0 | 3,249.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,723.5 | 3,265.0 | 3.59× faster |
| eye | 32 × 32 | 1,613.8 | 449.4 | 3.59× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,585.6 | 717.3 | 3.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,569.0 | 1,822.0 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,551.0 | 3,475.5 | 3.61× faster |
| 2D vector squared length | pre-existing rows | 587.1 | 162.5 | 3.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,417.8 | 942.9 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,736.0 | 1,029.8 | 3.63× faster |
| hstack | 1,024 elements | 1,889.6 | 520.3 | 3.63× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,417.7 | 665.6 | 3.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,890.0 | 1,343.5 | 3.64× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,635.7 | 1,811.4 | 3.66× faster |
| full like | 3 elements | 935.0 | 254.8 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,683.0 | 1,276.0 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,472.5 | 1,218.5 | 3.67× faster |
| in-place bitwise and | 1,024 elements | 1,228.5 | 334.5 | 3.67× faster |
| rad2deg | 1,024 elements | 1,748.7 | 476.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,532.0 | 1,233.0 | 3.68× faster |
| degrees | 1,024 elements | 1,749.9 | 473.9 | 3.69× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,380.5 | 372.5 | 3.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,688.5 | 455.5 | 3.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.5 | 1,320.5 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,871.0 | 3,190.0 | 3.72× faster |
| argwhere | 1,024 elements | 5,099.6 | 1,370.3 | 3.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,686.5 | 1,258.0 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,891.0 | 1,311.5 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,188.0 | 3,241.5 | 3.76× faster |
| identity | 2 × 2 | 1,463.1 | 387.9 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,425.0 | 3,822.0 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,473.0 | 3,827.0 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 573.9 | 151.6 | 3.79× faster |
| ravel multi index | 3 elements | 975.7 | 257.7 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,687.5 | 1,499.5 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,234.5 | 1,376.0 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 926.0 | 243.4 | 3.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,891.7 | 1,019.8 | 3.82× faster |
| nansum | 1,024 elements, finite/NaN | 6,965.7 | 1,818.8 | 3.83× faster |
| in-place power | 3 elements | 533.0 | 139.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,176.0 | 3,693.0 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,816.5 | 1,769.0 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,339.0 | 3,717.5 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,549.5 | 3,496.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,422.0 | 2,945.5 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,690.0 | 3,517.5 | 3.89× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,610.6 | 412.0 | 3.91× faster |
| expand dims | 3 elements | 1,273.3 | 325.7 | 3.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,234.5 | 571.0 | 3.91× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,808.5 | 1,226.5 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,085.0 | 1,041.0 | 3.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,558.5 | 1,415.5 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,212.5 | 1,326.5 | 3.93× faster |
| unique: return index | 512 elements | 14,506.0 | 3,691.0 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,426.0 | 1,379.0 | 3.93× faster |
| outer | 1,024 elements | 12,283.8 | 3,117.9 | 3.94× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,538.5 | 390.5 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 878.2 | 222.9 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,561.0 | 2,932.5 | 3.94× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,619.0 | 410.2 | 3.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,653.1 | 6,996.4 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,959.0 | 1,251.0 | 3.96× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,271.0 | 572.5 | 3.97× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,729.5 | 1,444.0 | 3.97× faster |
| linspace: endpoint=False | 512 samples | 4,997.4 | 1,258.4 | 3.97× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 629.5 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,713.5 | 3,451.5 | 3.97× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,139.5 | 1,038.0 | 3.99× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,376.0 | 345.0 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,197.0 | 300.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,766.0 | 3,446.0 | 3.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,171.5 | 543.5 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,996.5 | 1,497.5 | 4.00× faster |
| broadcast shapes | 3 elements | 1,117.0 | 278.2 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,554.0 | 2,374.8 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 886.0 | 219.4 | 4.04× faster |
| broadcast shapes | 1,024 elements | 1,121.3 | 277.0 | 4.05× faster |
| Output reuse: sum | 512 × 3, float64 | 8,978.5 | 2,217.9 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,136.5 | 280.5 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,879.5 | 1,451.0 | 4.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,521.0 | 1,359.5 | 4.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,244.0 | 1,045.0 | 4.06× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 902.3 | 222.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 912.8 | 224.4 | 4.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,807.0 | 1,425.0 | 4.08× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,173.2 | 287.1 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 897.1 | 219.3 | 4.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,519.5 | 615.0 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 905.1 | 220.9 | 4.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,548.0 | 621.5 | 4.10× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 897.8 | 218.8 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,714.0 | 2,365.7 | 4.11× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,156.3 | 281.2 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,346.0 | 1,056.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,444.0 | 591.5 | 4.13× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,542.5 | 611.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,295.5 | 551.5 | 4.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,498.0 | 599.5 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,288.0 | 546.0 | 4.19× faster |
| broadcast to | 3 elements | 2,011.4 | 479.1 | 4.20× faster |
| repeat | 3 elements | 838.5 | 199.1 | 4.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,488.0 | 590.5 | 4.21× faster |
| Array method: any | 1,024 elements | 1,386.8 | 329.0 | 4.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,388.5 | 566.0 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 936.6 | 221.7 | 4.22× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 928.3 | 219.7 | 4.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,342.0 | 554.0 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 938.5 | 221.8 | 4.23× faster |
| ones | 1,024 elements | 1,092.4 | 257.7 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,557.5 | 603.0 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,529.5 | 594.5 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,379.0 | 1,261.0 | 4.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,261.0 | 1,228.5 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,205.5 | 514.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,348.5 | 314.0 | 4.29× faster |
| meshgrid | two 32-element vectors | 11,517.2 | 2,680.7 | 4.30× faster |
| vecdot | 3 elements | 667.5 | 155.3 | 4.30× faster |
| positive | 1,024 elements | 824.0 | 191.7 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,436.5 | 566.5 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 967.0 | 224.6 | 4.31× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 929.2 | 215.5 | 4.31× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 923.4 | 214.0 | 4.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,907.5 | 1,367.5 | 4.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,330.0 | 539.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,663.5 | 616.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,319.5 | 536.0 | 4.33× faster |
| identity | 32 × 32 | 2,104.6 | 486.2 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,415.5 | 558.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,979.5 | 1,380.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,443.0 | 564.0 | 4.33× faster |
| 2D vector addition | indexed row, tuple as left operand | 966.9 | 223.0 | 4.34× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,321.1 | 534.8 | 4.34× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,450.0 | 564.0 | 4.34× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,990.0 | 5,739.0 | 4.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,832.5 | 1,339.0 | 4.36× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,851.9 | 424.6 | 4.36× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,050.6 | 699.3 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,335.5 | 306.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,455.0 | 562.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,553.5 | 584.0 | 4.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,340.0 | 535.0 | 4.37× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,641.2 | 1,974.4 | 4.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,427.0 | 554.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,536.0 | 578.5 | 4.38× faster |
| fabs | 1,024 elements | 1,834.6 | 418.5 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,455.0 | 560.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,469.0 | 561.5 | 4.40× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 979.7 | 222.6 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,578.0 | 585.5 | 4.40× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,274.9 | 3,014.6 | 4.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,517.5 | 571.0 | 4.41× faster |
| broadcast to | 1,024 elements | 2,052.5 | 465.3 | 4.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,460.5 | 557.5 | 4.41× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,402.5 | 1,447.5 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,453.5 | 554.0 | 4.43× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,580.0 | 1,710.8 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,559.5 | 577.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,572.5 | 578.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,457.0 | 552.5 | 4.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,779.9 | 1,966.1 | 4.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,568.5 | 573.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,677.5 | 1,266.0 | 4.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,472.5 | 773.6 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,669.5 | 594.5 | 4.49× faster |
| integer positive | 1,024 elements, int64 | 874.0 | 194.6 | 4.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,404.0 | 535.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,864.5 | 1,304.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,592.0 | 576.5 | 4.50× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,857.5 | 412.9 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,327.5 | 516.5 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,264.5 | 502.5 | 4.51× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,412.5 | 535.0 | 4.51× faster |
| determinant | 32 × 32 | 9,742.8 | 2,160.2 | 4.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,561.5 | 1,233.0 | 4.51× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,771.0 | 614.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,496.0 | 552.0 | 4.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,418.0 | 534.0 | 4.53× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,038.3 | 450.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,725.5 | 601.5 | 4.53× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,118.0 | 1,128.0 | 4.54× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,771.4 | 390.4 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,493.5 | 549.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,537.0 | 559.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,512.0 | 552.5 | 4.55× faster |
| linalg.det | 32 × 32 | 9,681.3 | 2,127.2 | 4.55× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,846.0 | 6,334.0 | 4.55× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,515.0 | 552.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,482.5 | 544.5 | 4.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,900.4 | 634.9 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,376.0 | 520.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,452.0 | 536.5 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,532.5 | 553.5 | 4.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,446.2 | 752.6 | 4.58× faster |
| std | 1,024 elements | 11,205.6 | 2,446.1 | 4.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,611.0 | 569.0 | 4.59× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,321.0 | 505.0 | 4.60× faster |
| Output reuse: std | 512 × 3, float64 | 29,221.8 | 6,355.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,877.5 | 625.5 | 4.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,667.0 | 1,231.5 | 4.60× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,678.5 | 582.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,677.5 | 1,232.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,939.0 | 1,071.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,529.5 | 548.5 | 4.61× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,253.5 | 488.5 | 4.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,890.0 | 6,243.5 | 4.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,793.0 | 603.6 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,435.5 | 526.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,789.5 | 602.0 | 4.63× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,248.5 | 485.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,619.0 | 564.5 | 4.64× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,223.7 | 1,125.3 | 4.64× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,279.5 | 275.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,117.0 | 1,317.0 | 4.64× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,406.0 | 517.5 | 4.65× faster |
| where | 3 elements | 799.1 | 171.8 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,524.0 | 542.5 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,317.5 | 497.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,407.0 | 516.5 | 4.66× faster |
| Output reuse: radians | 512 × 3, float64 | 2,418.0 | 518.8 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,071.0 | 1,301.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,380.5 | 510.0 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,426.0 | 1,375.5 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,485.5 | 532.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,668.5 | 571.0 | 4.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,068.2 | 2,153.1 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,675.5 | 1,210.5 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,133.0 | 241.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,679.0 | 1,206.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,796.5 | 1,229.0 | 4.72× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,528.5 | 536.0 | 4.72× faster |
| interp.unordered | 1,024 elements | 61,262.1 | 12,985.9 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,799.0 | 1,228.5 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,851.0 | 1,027.5 | 4.72× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,767.5 | 585.5 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,470.5 | 522.0 | 4.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,008.8 | 635.7 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,113.0 | 235.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,897.5 | 1,245.0 | 4.74× faster |
| matmul | 3 elements | 795.9 | 167.6 | 4.75× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,307.8 | 1,960.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,895.5 | 609.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,834.0 | 1,227.0 | 4.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 928.5 | 195.0 | 4.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,911.5 | 611.3 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,653.0 | 1,185.0 | 4.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,768.0 | 580.0 | 4.77× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,349.5 | 282.4 | 4.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,481.3 | 728.5 | 4.78× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,267.0 | 265.0 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,520.0 | 526.0 | 4.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,263.5 | 472.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,643.0 | 551.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,542.5 | 530.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,117.5 | 1,065.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,573.0 | 534.0 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,152.0 | 239.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,671.5 | 1,176.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,345.5 | 486.5 | 4.82× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,581.5 | 534.5 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,546.0 | 526.5 | 4.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,203.5 | 455.5 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,186.0 | 245.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,785.5 | 1,195.0 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,164.5 | 240.5 | 4.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,168.5 | 240.5 | 4.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,229.5 | 458.5 | 4.86× faster |
| Array protocol: repr | 1,024 int64 elements | 30,581.2 | 6,284.0 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,235.0 | 253.5 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,461.5 | 505.0 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,199.5 | 246.0 | 4.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,512.0 | 515.0 | 4.88× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,863.5 | 586.5 | 4.88× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 959.5 | 196.5 | 4.88× faster |
| Output reuse: var | 512 × 3, float64 | 28,210.9 | 5,775.6 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,848.0 | 1,197.0 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,175.5 | 240.0 | 4.90× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,613.5 | 6,040.3 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,787.5 | 568.5 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 971.5 | 197.5 | 4.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 999.8 | 202.8 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,472.5 | 501.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,812.5 | 570.0 | 4.93× faster |
| Arguments: std correction | 512 × 3, float64 | 29,406.6 | 5,951.9 | 4.94× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,379.0 | 481.5 | 4.94× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,608.5 | 526.5 | 4.95× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,395.5 | 483.5 | 4.95× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,306.5 | 465.5 | 4.95× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,445.5 | 492.5 | 4.97× faster |
| 2D vector subtraction | existing row, tuple as left operand | 728.2 | 146.6 | 4.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 730.3 | 147.0 | 4.97× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,225.0 | 246.5 | 4.97× faster |
| 2D vector addition | existing row, tuple as left operand | 734.5 | 147.7 | 4.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,234.5 | 1,051.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,859.0 | 574.0 | 4.98× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,494.5 | 500.5 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,176.5 | 236.0 | 4.99× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 978.0 | 196.0 | 4.99× faster |
| Output reuse: mean | 512 × 3, float64 | 11,592.5 | 2,322.3 | 4.99× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,063.2 | 5,998.9 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,616.5 | 522.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,633.0 | 525.0 | 5.02× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,508.0 | 499.5 | 5.02× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,986.0 | 993.0 | 5.02× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 899.5 | 179.0 | 5.03× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,399.0 | 476.5 | 5.03× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,958.6 | 586.7 | 5.04× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,694.1 | 534.1 | 5.04× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,489.0 | 493.0 | 5.05× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,462.0 | 487.0 | 5.06× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,708.2 | 535.4 | 5.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,507.5 | 495.5 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,385.5 | 1,063.5 | 5.06× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,669.0 | 527.0 | 5.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,446.0 | 482.0 | 5.07× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,004.1 | 591.9 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,684.0 | 528.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,698.0 | 531.0 | 5.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 727.2 | 143.1 | 5.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,595.7 | 707.0 | 5.09× faster |
| Arguments: var correction | 512 × 3, float64 | 28,457.1 | 5,591.4 | 5.09× faster |
| outer | 3 elements | 1,760.1 | 345.7 | 5.09× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 911.5 | 179.0 | 5.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,279.0 | 1,036.5 | 5.09× faster |
| 2D vector addition | existing row, tuple as right operand | 740.7 | 145.4 | 5.09× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,669.9 | 5,624.6 | 5.10× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 733.3 | 143.6 | 5.11× faster |
| 3D vector addition | existing row, tuple as left operand | 762.0 | 149.2 | 5.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,643.0 | 517.0 | 5.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 763.5 | 149.1 | 5.12× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,725.0 | 531.5 | 5.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 737.0 | 143.5 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,505.0 | 487.5 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,669.5 | 519.5 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,557.5 | 497.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,697.0 | 523.5 | 5.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,087.5 | 986.0 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 765.2 | 148.1 | 5.17× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,082.1 | 787.4 | 5.18× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,475.5 | 477.0 | 5.19× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,723.7 | 5,532.4 | 5.19× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,575.5 | 496.0 | 5.19× faster |
| meshgrid | two 3-element vectors | 10,173.1 | 1,958.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,447.5 | 471.0 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,605.0 | 500.5 | 5.20× faster |
| ones like | 1,024 elements | 1,603.5 | 308.0 | 5.21× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,595.5 | 497.5 | 5.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,598.5 | 498.0 | 5.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,525.5 | 484.0 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,698.0 | 516.5 | 5.22× faster |
| zeros like: dtype=bool | 8 elements | 1,060.5 | 203.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,715.0 | 518.5 | 5.24× faster |
| 3D vector addition | existing row, tuple as right operand | 767.4 | 146.4 | 5.24× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 766.6 | 145.9 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,126.5 | 975.0 | 5.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 758.3 | 144.2 | 5.26× faster |
| searchsorted | 3 elements | 880.4 | 167.4 | 5.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 764.7 | 145.1 | 5.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,461.5 | 464.5 | 5.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,465.5 | 464.5 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,801.0 | 527.5 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,724.5 | 513.0 | 5.31× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,607.5 | 489.0 | 5.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,453.8 | 1,583.8 | 5.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,994.0 | 934.5 | 5.34× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,625.5 | 490.5 | 5.35× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,689.5 | 502.0 | 5.36× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,340.9 | 3,421.7 | 5.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,316.0 | 4,524.5 | 5.37× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 752.3 | 139.9 | 5.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,527.5 | 469.5 | 5.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,619.5 | 486.5 | 5.38× faster |
| Array method: mean | 1,024 elements | 2,386.7 | 443.2 | 5.39× faster |
| radians | 1,024 elements | 1,744.2 | 321.2 | 5.43× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,433.3 | 448.0 | 5.43× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,672.5 | 490.5 | 5.45× faster |
| deg2rad | 1,024 elements | 1,752.0 | 321.0 | 5.46× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 783.7 | 141.2 | 5.55× faster |
| Array method: sum | 3 elements | 583.5 | 105.0 | 5.56× faster |
| zeros like: dtype=bool | 512 elements | 1,121.3 | 201.3 | 5.57× faster |
| array | 1,024 elements | 30,250.9 | 5,390.1 | 5.61× faster |
| around | 3 elements | 959.1 | 170.8 | 5.62× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,693.0 | 478.5 | 5.63× faster |
| zeros like: dtype=int | 8 elements | 1,073.2 | 190.5 | 5.63× faster |
| integer operator.matmul | 3 elements, int64 | 811.7 | 144.0 | 5.64× faster |
| argsort | 3 elements, non-monotonic | 1,144.6 | 202.9 | 5.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,542.6 | 450.7 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,548.0 | 450.5 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,677.5 | 470.5 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 1,082.4 | 189.7 | 5.71× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,255.3 | 914.5 | 5.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,696.5 | 466.5 | 5.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,579.5 | 446.0 | 5.78× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,885.9 | 1,016.8 | 5.79× faster |
| Arguments: interp period | 8 elements | 9,289.9 | 1,604.8 | 5.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,576.0 | 443.0 | 5.81× faster |
| zeros like: dtype=int | 512 elements | 1,286.8 | 220.9 | 5.83× faster |
| zeros like: dtype=float | 512 elements | 1,285.0 | 220.4 | 5.83× faster |
| isclose | 1,024 elements | 16,474.7 | 2,819.9 | 5.84× faster |
| argmax | 3 elements | 930.8 | 158.6 | 5.87× faster |
| Array method: all | 3 elements | 1,038.5 | 175.3 | 5.92× faster |
| interp.periodic | 3 elements | 8,958.2 | 1,502.9 | 5.96× faster |
| inner | 3 elements | 723.5 | 121.0 | 5.98× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,893.0 | 11,331.2 | 5.99× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,273.9 | 379.4 | 5.99× faster |
| operator.matmul | 3 elements | 789.8 | 130.7 | 6.04× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,809.0 | 3,929.9 | 6.06× faster |
| 2D vector cross product | pre-existing rows | 445.6 | 72.7 | 6.13× faster |
| argmin | 3 elements | 941.3 | 153.1 | 6.15× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,891.1 | 11,197.9 | 6.15× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,156.4 | 3,254.3 | 6.19× faster |
| sum | 1,024 elements | 1,610.9 | 256.9 | 6.27× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,764.8 | 280.3 | 6.30× faster |
| tile | 1,024 elements | 2,708.9 | 429.2 | 6.31× faster |
| hstack | 3 elements | 1,191.1 | 188.2 | 6.33× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,551.9 | 397.5 | 6.42× faster |
| stack | 3 elements | 4,441.6 | 691.3 | 6.42× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,974.3 | 2,019.2 | 6.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,250.1 | 657.3 | 6.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,491.5 | 384.5 | 6.48× faster |
| Array method: mean | 3 elements | 1,974.6 | 301.6 | 6.55× faster |
| ptp | 3 elements | 2,016.5 | 307.2 | 6.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,658.5 | 405.0 | 6.56× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,643.2 | 250.3 | 6.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,929.5 | 9,501.5 | 6.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,425.9 | 664.9 | 6.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,639.0 | 396.0 | 6.66× faster |
| in-place right shift | 3 elements | 999.0 | 149.5 | 6.68× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,841.3 | 275.5 | 6.68× faster |
| random.uniform | 3 elements | 1,640.3 | 244.0 | 6.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,051.4 | 4,749.9 | 6.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,791.5 | 561.0 | 6.76× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,504.4 | 961.2 | 6.77× faster |
| in-place bitwise and | 3 elements | 955.0 | 140.5 | 6.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,991.0 | 2,935.9 | 6.81× faster |
| in-place left shift | 3 elements | 967.5 | 142.0 | 6.81× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,233.7 | 180.8 | 6.82× faster |
| in-place bitwise or | 3 elements | 952.5 | 139.5 | 6.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,922.8 | 281.5 | 6.83× faster |
| in-place bitwise xor | 3 elements | 961.5 | 140.0 | 6.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,452.5 | 647.3 | 6.88× faster |
| 3D vector squared length | pre-existing rows | 597.9 | 86.8 | 6.89× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,527.0 | 366.5 | 6.89× faster |
| round | 3 elements | 882.1 | 127.5 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,958.5 | 572.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,686.0 | 1,688.0 | 6.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,535.5 | 366.0 | 6.93× faster |
| Arguments: unique options | 512 elements | 30,763.3 | 4,426.1 | 6.95× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,403.0 | 345.5 | 6.96× faster |
| Output reuse: all | 512 × 3, float64 | 8,622.9 | 1,238.3 | 6.96× faster |
| ravel multi index | 1,024 elements | 5,813.9 | 834.9 | 6.96× faster |
| zeros like | 1,024 elements | 1,222.6 | 175.2 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,939.0 | 564.0 | 6.98× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,685.9 | 241.0 | 7.00× faster |
| cumsum | 3 elements | 1,272.7 | 179.3 | 7.10× faster |
| indices | 2 × 2 | 2,224.8 | 311.5 | 7.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,997.1 | 2,785.1 | 7.18× faster |
| ones like | 3 elements | 1,187.6 | 164.9 | 7.20× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,876.7 | 5,097.1 | 7.23× faster |
| allclose | 1,024 elements | 18,958.3 | 2,608.0 | 7.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,450.5 | 334.0 | 7.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,518.8 | 206.4 | 7.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 70,263.6 | 9,532.7 | 7.37× faster |
| isneginf | 3 elements | 1,227.8 | 166.5 | 7.37× faster |
| linspace | 1,024 elements | 5,598.6 | 749.7 | 7.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,863.9 | 650.4 | 7.48× faster |
| linspace: dtype=int64 | 8 samples | 5,965.5 | 795.6 | 7.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,832.5 | 243.8 | 7.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,415.0 | 321.0 | 7.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,233.9 | 8,063.7 | 7.59× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,628.5 | 214.0 | 7.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,755.7 | 622.0 | 7.65× faster |
| ones | 3 elements | 819.9 | 105.5 | 7.77× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,598.5 | 331.5 | 7.84× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,463.0 | 314.0 | 7.84× faster |
| Output reuse: all | 8 × 3, float64 | 1,918.5 | 244.5 | 7.85× faster |
| clip | 3 elements | 1,728.2 | 219.6 | 7.87× faster |
| diagflat | 32 elements | 4,194.6 | 532.0 | 7.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,104.5 | 393.5 | 7.89× faster |
| Output reuse: amax | 8 × 3, float64 | 2,085.8 | 263.9 | 7.90× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,953.5 | 625.2 | 7.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,714.4 | 7,746.3 | 7.97× faster |
| Output reuse: amin | 512 × 3, float64 | 18,915.0 | 2,367.3 | 7.99× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,378.5 | 7,667.4 | 8.01× faster |
| Output reuse: amin | 8 × 3, float64 | 2,151.5 | 267.4 | 8.05× faster |
| any | 3 elements | 1,735.6 | 214.7 | 8.08× faster |
| Output reuse: any | 8 × 3, float64 | 1,911.9 | 236.2 | 8.09× faster |
| zeros like | 3 elements | 939.8 | 115.9 | 8.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,699.0 | 1,935.0 | 8.11× faster |
| prod | 3 elements | 1,264.9 | 155.8 | 8.12× faster |
| 2D vector dot product | pre-existing rows | 544.2 | 66.7 | 8.16× faster |
| dot | 3 elements | 541.9 | 66.3 | 8.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,384.0 | 291.0 | 8.19× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,200.2 | 7,589.4 | 8.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,760.8 | 7,578.0 | 8.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,471.5 | 297.5 | 8.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,476.9 | 177.2 | 8.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,036.9 | 601.4 | 8.38× faster |
| unique: return index | 8 elements | 4,696.3 | 560.2 | 8.38× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,024.8 | 598.2 | 8.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,515.0 | 1,846.0 | 8.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,974.5 | 1,781.0 | 8.41× faster |
| 3D vector dot product | pre-existing rows | 556.9 | 66.2 | 8.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,993.0 | 1,779.0 | 8.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,390.0 | 1,822.5 | 8.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,388.0 | 282.0 | 8.47× faster |
| mean | 1,024 elements | 2,768.3 | 322.9 | 8.57× faster |
| 3D vector squared distance | pre-existing rows | 1,015.2 | 117.4 | 8.65× faster |
| diagflat | 3 elements | 3,779.1 | 430.2 | 8.78× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,603.2 | 180.2 | 8.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,547.8 | 173.8 | 8.91× faster |
| isposinf | 3 elements | 1,528.7 | 170.3 | 8.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,355.5 | 1,705.5 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,724.0 | 299.5 | 9.10× faster |
| Output reuse: amax | 512 × 3, float64 | 18,897.4 | 2,075.6 | 9.10× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,817.0 | 3,046.0 | 9.13× faster |
| squared length | 3 elements | 595.9 | 64.8 | 9.20× faster |
| determinant | 3 × 3 | 2,433.1 | 264.2 | 9.21× faster |
| linalg.det | 3 × 3 | 2,439.2 | 264.3 | 9.23× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,020.6 | 6,181.0 | 9.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,572.9 | 2,289.2 | 9.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,562.5 | 271.5 | 9.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,085.5 | 2,230.7 | 9.45× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,964.2 | 2,206.6 | 9.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,514.9 | 6,145.9 | 9.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,133.0 | 3,157.5 | 9.54× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,813.8 | 189.0 | 9.60× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,941.0 | 6,111.4 | 9.64× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,553.6 | 6,160.7 | 9.67× faster |
| Output reuse: prod | 512 × 3, float64 | 8,619.9 | 881.0 | 9.78× faster |
| cumprod | 3 elements | 1,334.3 | 136.2 | 9.80× faster |
| any | 1,024 elements | 2,109.7 | 214.5 | 9.84× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,939.2 | 195.8 | 9.90× faster |
| linspace: dtype=float64 | 8 samples | 5,124.3 | 515.1 | 9.95× faster |
| 3D vector addition | indexed row, tuple as left operand | 2,256.4 | 225.2 | 10.02× faster |
| linspace: dtype=bool | 8 samples | 5,521.4 | 543.1 | 10.17× faster |
| Output reuse: any | 512 × 3, float64 | 7,563.2 | 735.0 | 10.29× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,398.0 | 899.7 | 10.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,635.9 | 5,546.7 | 10.93× faster |
| linspace: endpoint=False | 8 samples | 4,229.3 | 384.6 | 11.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,157.6 | 195.1 | 11.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,743.9 | 5,490.9 | 11.06× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,041.8 | 274.0 | 11.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,880.6 | 347.8 | 11.16× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,840.2 | 343.7 | 11.17× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,037.6 | 271.8 | 11.18× faster |
| unravel index | 1,024 elements | 15,379.0 | 1,352.7 | 11.37× faster |
| amin | 3 elements | 1,263.2 | 110.9 | 11.39× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,869.0 | 5,416.4 | 11.42× faster |
| linspace: retstep=True | 8 samples | 4,756.0 | 414.0 | 11.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,435.8 | 5,518.3 | 11.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,952.4 | 255.8 | 11.54× faster |
| amax | 3 elements | 1,302.1 | 112.6 | 11.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,722.8 | 5,503.3 | 11.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,856.6 | 5,492.5 | 11.63× faster |
| nansum | 3 elements, finite/NaN | 3,457.1 | 295.6 | 11.70× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,947.5 | 5,434.5 | 11.77× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,888.5 | 2,275.5 | 11.82× faster |
| tile | 3 elements | 2,308.7 | 194.5 | 11.87× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,176.0 | 22,489.4 | 12.06× faster |
| mean | 3 elements | 2,260.3 | 183.4 | 12.32× faster |
| roll | 1,024 elements | 6,219.6 | 499.3 | 12.46× faster |
| sum | 3 elements | 1,860.0 | 146.6 | 12.69× faster |
| 2D vector length (norm) | pre-existing rows | 1,039.2 | 80.8 | 12.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,193.0 | 1,024.0 | 12.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,872.4 | 222.7 | 12.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,256.2 | 1,333.3 | 12.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,807.0 | 2,219.0 | 12.98× faster |
| linalg.norm | 3 elements | 1,058.5 | 79.7 | 13.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,850.0 | 967.5 | 13.28× faster |
| squared distance | 3 elements | 1,015.3 | 76.2 | 13.32× faster |
| 3D vector length (norm) | pre-existing rows | 1,062.3 | 79.4 | 13.38× faster |
| argwhere | 3 elements | 1,942.0 | 144.2 | 13.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,073.0 | 968.0 | 13.51× faster |
| 2D vector squared distance | pre-existing rows | 1,022.9 | 75.1 | 13.62× faster |
| all | 3 elements | 1,727.6 | 125.9 | 13.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,940.0 | 937.0 | 13.81× faster |
| 3D vector distance | pre-existing rows | 1,650.9 | 119.2 | 13.85× faster |
| distance | 3 elements | 1,671.7 | 118.9 | 14.06× faster |
| 2D vector distance | pre-existing rows | 1,663.5 | 117.7 | 14.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,166.0 | 989.0 | 14.32× faster |
| unique: axis=0, return counts | 512 × 2 | 231,827.8 | 16,031.7 | 14.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,216.0 | 979.5 | 14.51× faster |
| random.randint | 3 elements | 4,216.3 | 284.7 | 14.81× faster |
| Output reuse: mean | 8 × 3, float64 | 3,993.8 | 268.7 | 14.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,031.5 | 932.5 | 15.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,274.5 | 942.5 | 15.15× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,605.2 | 169.9 | 15.33× faster |
| roll | 3 elements | 5,625.1 | 364.2 | 15.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,180.5 | 333.0 | 15.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 234,683.3 | 14,941.1 | 15.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,919.0 | 307.0 | 16.02× faster |
| normalize | 3 elements | 1,912.7 | 117.1 | 16.33× faster |
| 2D vector normalization | pre-existing rows | 1,976.3 | 119.1 | 16.59× faster |
| nanmax | 3 elements, finite/NaN | 2,295.2 | 137.9 | 16.64× faster |
| 3D vector normalization | pre-existing rows | 1,983.5 | 118.7 | 16.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,492.0 | 745.5 | 16.76× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,238.1 | 191.8 | 16.88× faster |
| nanmin | 3 elements, finite/NaN | 2,346.8 | 137.6 | 17.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,355.5 | 718.5 | 17.20× faster |
| linspace | 3 elements | 4,452.9 | 249.9 | 17.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,620.5 | 706.0 | 17.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,205.0 | 678.0 | 18.00× faster |
| unique: return counts | 8 elements | 9,050.6 | 496.5 | 18.23× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,805.4 | 262.1 | 18.33× faster |
| Output reuse: var | 8 × 3, float64 | 10,257.1 | 552.2 | 18.57× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,567.6 | 834.1 | 18.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,409.0 | 706.0 | 18.99× faster |
| Arguments: unique equal nan | 8 elements | 8,703.7 | 457.7 | 19.02× faster |
| Output reuse: std | 8 × 3, float64 | 10,646.8 | 559.6 | 19.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,466.5 | 705.0 | 19.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,402.5 | 691.5 | 19.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,547.0 | 671.5 | 20.17× faster |
| unique: axis=0, return index | 512 × 2 | 318,447.6 | 15,438.8 | 20.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,244.5 | 501.0 | 22.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,459.5 | 463.0 | 22.59× faster |
| Array protocol: contains | 3 int64 elements | 1,580.0 | 68.6 | 23.03× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,333.4 | 790.1 | 23.20× faster |
| Arguments: var correction | 8 × 3, float64 | 10,104.6 | 430.5 | 23.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,349.5 | 475.0 | 23.89× faster |
| Arguments: unique options | 8 elements | 18,172.4 | 752.8 | 24.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,975.0 | 494.5 | 24.22× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,024.1 | 454.8 | 24.24× faster |
| Arguments: std correction | 8 × 3, float64 | 10,369.1 | 424.7 | 24.42× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,199.5 | 407.2 | 25.05× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,657.2 | 421.4 | 25.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,804.5 | 490.0 | 26.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,939.5 | 455.0 | 26.24× faster |
| isclose | 3 elements | 13,228.6 | 499.2 | 26.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,935.5 | 481.5 | 26.87× faster |
| unique | 3 elements | 7,208.0 | 259.9 | 27.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,478.5 | 499.0 | 29.02× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,492.0 | 499.0 | 29.04× faster |
| std | 3 elements | 9,430.1 | 277.9 | 33.93× faster |
| allclose | 3 elements | 15,039.4 | 349.1 | 43.08× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,091.0 | 881.0 | 47.78× faster |
| unique: axis=0, return index | 8 × 2 | 32,301.8 | 651.3 | 49.60× faster |
| unique: axis=0, return counts | 8 × 2 | 39,613.3 | 667.6 | 59.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 61,872.3 | 932.6 | 66.34× faster |
| cross | 3 elements | 14,912.1 | 123.2 | 121.04× faster |
| 3D vector cross product | pre-existing rows | 15,081.5 | 123.9 | 121.72× faster |
| Array protocol: repr | 3 int64 elements | 20,101.5 | 99.7 | 201.62× faster |
| coplanar | 4 points | 20,208.4 | 69.7 | 289.93× faster |
| coplanar | 1,024 points | 1,117,684.1 | 1,697.6 | 658.39× faster |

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
