# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 16:56 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1877/1997**
Median nvarray vs NumPy: **2.48× faster** · Average nvarray vs NumPy: **4.31× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 767.8 | 2,879.5 | 3.75× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 769.4 | 2,645.1 | 3.44× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 766.1 | 2,514.3 | 3.28× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 770.7 | 2,514.4 | 3.26× slower |
| ceil **NumPy wins** | 1,024 elements | 647.1 | 1,909.2 | 2.95× slower |
| trunc **NumPy wins** | 1,024 elements | 669.2 | 1,850.8 | 2.77× slower |
| rint **NumPy wins** | 1,024 elements | 1,816.5 | 4,911.2 | 2.70× slower |
| floor **NumPy wins** | 1,024 elements | 645.6 | 1,652.4 | 2.56× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,361.3 | 2,913.4 | 2.14× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,196.6 | 12,305.6 | 1.99× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,643.6 | 3,186.6 | 1.94× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,042.0 | 7,519.0 | 1.86× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,826.0 | 3,307.0 | 1.81× slower |
| true divide **NumPy wins** | 1,024 elements | 990.5 | 1,741.7 | 1.76× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,399.5 | 7,619.0 | 1.73× slower |
| divide **NumPy wins** | 1,024 elements | 1,008.0 | 1,741.6 | 1.73× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,727.3 | 2,819.2 | 1.63× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,023.4 | 3,263.4 | 1.61× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,813.3 | 12,421.4 | 1.59× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,192.0 | 6,561.0 | 1.57× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,811.5 | 7,481.5 | 1.55× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,262.5 | 6,579.0 | 1.54× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 634.8 | 972.0 | 1.53× slower |
| Array method: min **NumPy wins** | 1,024 elements | 713.8 | 1,091.7 | 1.53× slower |
| Array method: max **NumPy wins** | 1,024 elements | 712.3 | 1,084.9 | 1.52× slower |
| sign **NumPy wins** | 1,024 elements | 1,220.0 | 1,854.6 | 1.52× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,042.5 | 7,563.5 | 1.50× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,758.1 | 4,014.1 | 1.46× slower |
| right shift **NumPy wins** | 1,024 elements | 824.9 | 1,167.1 | 1.41× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 840.8 | 1,183.4 | 1.41× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 693.8 | 975.4 | 1.41× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,738.0 | 6,613.5 | 1.40× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 669.0 | 931.7 | 1.39× slower |
| count nonzero **NumPy wins** | 1,024 elements | 796.5 | 1,103.4 | 1.39× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,222.5 | 1,692.0 | 1.38× slower |
| maximum **NumPy wins** | 1,024 elements | 741.7 | 1,026.0 | 1.38× slower |
| logical and **NumPy wins** | 1,024 elements | 2,036.6 | 2,813.3 | 1.38× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,046.8 | 5,583.7 | 1.38× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 840.7 | 1,155.3 | 1.37× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,080.5 | 2,847.0 | 1.37× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,882.0 | 6,630.0 | 1.36× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,442.7 | 1,949.9 | 1.35× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,444.2 | 1,946.5 | 1.35× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,414.7 | 1,898.3 | 1.34× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,454.3 | 1,901.0 | 1.31× slower |
| not equal **NumPy wins** | 1,024 elements | 577.0 | 749.1 | 1.30× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,455.4 | 3,187.3 | 1.30× slower |
| minimum **NumPy wins** | 1,024 elements | 747.0 | 969.5 | 1.30× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,152.5 | 4,072.2 | 1.29× slower |
| fmin.different **NumPy wins** | 1,024 elements | 1,002.3 | 1,293.0 | 1.29× slower |
| rint **NumPy wins** | 3 elements | 439.7 | 559.2 | 1.27× slower |
| fmax **NumPy wins** | 1,024 elements | 1,059.5 | 1,334.2 | 1.26× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,668.9 | 2,097.3 | 1.26× slower |
| round **NumPy wins** | 1,024 elements | 1,305.8 | 1,633.0 | 1.25× slower |
| equal **NumPy wins** | 1,024 elements | 597.6 | 745.7 | 1.25× slower |
| fmin **NumPy wins** | 1,024 elements | 1,069.1 | 1,328.6 | 1.24× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, contiguous | 4,342.5 | 5,345.0 | 1.23× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,129.9 | 14,650.0 | 1.21× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 62,897.2 | 75,901.1 | 1.21× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,631.4 | 4,373.5 | 1.20× slower |
| around **NumPy wins** | 1,024 elements | 1,410.1 | 1,693.0 | 1.20× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,639.4 | 4,361.2 | 1.20× slower |
| isnan **NumPy wins** | 1,024 elements | 589.0 | 704.7 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,506.2 | 1,792.3 | 1.19× slower |
| less **NumPy wins** | 1,024 elements | 582.0 | 692.0 | 1.19× slower |
| vecdot **NumPy wins** | 1,024 elements | 768.6 | 909.8 | 1.18× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,678.1 | 16,183.6 | 1.18× slower |
| unique **NumPy wins** | 1,024 elements | 10,132.2 | 11,842.1 | 1.17× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,601.5 | 5,346.5 | 1.16× slower |
| greater **NumPy wins** | 1,024 elements | 600.4 | 693.5 | 1.16× slower |
| isfinite **NumPy wins** | 1,024 elements | 602.3 | 695.5 | 1.15× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 838.9 | 966.6 | 1.15× slower |
| isinf **NumPy wins** | 1,024 elements | 582.5 | 669.4 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,378.5 | 21,095.5 | 1.15× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 1,233.7 | 1,415.6 | 1.15× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 840.1 | 963.3 | 1.15× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,723.0 | 5,360.0 | 1.13× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,737.0 | 5,361.5 | 1.13× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,203.7 | 1,359.9 | 1.13× slower |
| greater equal **NumPy wins** | 1,024 elements | 599.4 | 672.2 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,085.5 | 21,278.5 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,881.0 | 18,791.5 | 1.11× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 844.3 | 938.1 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,003.5 | 18,815.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,849.5 | 18,591.0 | 1.10× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,866.0 | 5,343.5 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,148.0 | 28,535.5 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,844.0 | 18,377.0 | 1.09× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,892.4 | 69,426.6 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,066.0 | 28,268.0 | 1.08× slower |
| logical or **NumPy wins** | 1,024 elements | 2,120.2 | 2,283.3 | 1.08× slower |
| left shift **NumPy wins** | 1,024 elements | 744.5 | 801.5 | 1.08× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, bool, reversed | 4,980.0 | 5,349.5 | 1.07× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,643.0 | 21,077.0 | 1.07× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,041.0 | 28,870.5 | 1.07× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 10,346.0 | 11,017.7 | 1.06× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,936.6 | 15,715.9 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,807.0 | 18,716.5 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,820.0 | 18,709.5 | 1.05× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 633.9 | 664.4 | 1.05× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,114.5 | 5,358.0 | 1.05× slower |
| argmax **NumPy wins** | 1,024 elements | 1,212.6 | 1,267.3 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 86.1 | 1.04× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,337.0 | 28,513.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 86.6 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,738.0 | 20,529.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 86.4 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 83.5 | 85.8 | 1.03× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,491.4 | 2,557.8 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,257.0 | 5,386.0 | 1.02× slower |
| remainder **NumPy wins** | 1,024 elements | 8,128.3 | 8,301.7 | 1.02× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,273.2 | 69,441.4 | 1.02× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 8,809.9 | 8,954.7 | 1.02× slower |
| argmin **NumPy wins** | 1,024 elements | 1,153.1 | 1,171.3 | 1.02× slower |
| logical not **NumPy wins** | 1,024 elements | 1,116.1 | 1,131.0 | 1.01× slower |
| sqrt out **NumPy wins** | 512 elements | 780.8 | 786.5 | 1.01× slower |
| mean function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 69,217.2 | 69,603.8 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,245.5 | 18,315.5 | 1.00× slower |
| less equal **NumPy wins** | 1,024 elements | 613.6 | 615.3 | 1.00× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,893.3 | 8,904.7 | 1.00× slower |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,346.0 | 5,331.0 | 1.00× faster |
| log | 1,024 elements | 6,075.2 | 6,051.9 | 1.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,074.8 | 20,926.1 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,474.3 | 26,239.3 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,819.0 | 40,405.0 | 1.01× faster |
| integer operator.equal | 1,024 elements, int64 | 665.4 | 657.1 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,186.5 | 16,945.0 | 1.01× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,281.5 | 18,023.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 48.5 | 47.8 | 1.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,467.0 | 5,375.0 | 1.02× faster |
| sinh | 1,024 elements | 13,906.1 | 13,669.8 | 1.02× faster |
| arcsinh | 1,024 elements | 17,009.0 | 16,699.3 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,820.3 | 12,585.5 | 1.02× faster |
| mod | 1,024 elements | 8,443.7 | 8,275.8 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,104.5 | 49,072.5 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,568.5 | 11,322.3 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,287.0 | 40,402.5 | 1.02× faster |
| unravel index | 3 elements | 1,046.1 | 1,023.1 | 1.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,586.7 | 2,525.9 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,850.5 | 19,365.5 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,669.2 | 22,090.8 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 25,094.1 | 24,385.7 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,470.5 | 49,038.0 | 1.03× faster |
| power | 1,024 elements | 16,802.6 | 16,323.1 | 1.03× faster |
| pow | 1,024 elements | 16,795.1 | 16,310.5 | 1.03× faster |
| expm1 | 1,024 elements | 7,468.3 | 7,252.3 | 1.03× faster |
| floor divide | 1,024 elements | 9,015.6 | 8,754.3 | 1.03× faster |
| integer operator.not equal | 1,024 elements, int64 | 677.7 | 657.1 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,545.8 | 9,247.8 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,486.0 | 20,803.5 | 1.03× faster |
| arctan | 1,024 elements | 6,222.7 | 6,022.2 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,626.0 | 20,924.5 | 1.03× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,140.1 | 1,101.3 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,928.0 | 17,280.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,613.0 | 20,826.5 | 1.04× faster |
| log1p | 1,024 elements | 8,357.4 | 8,040.7 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,968.0 | 24,010.5 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 11,132.1 | 10,688.9 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,680.0 | 16,964.5 | 1.04× faster |
| arcsin | 1,024 elements | 6,209.8 | 5,954.2 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,042.5 | 17,278.5 | 1.04× faster |
| sin out | 512 elements | 4,050.4 | 3,878.6 | 1.04× faster |
| integer not equal | 1,024 elements, int64 | 695.6 | 665.9 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,282.5 | 5,054.0 | 1.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 5,016.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 276.1 | 263.8 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,927.5 | 18,991.0 | 1.05× faster |
| integer greater | 1,024 elements, int64 | 698.4 | 664.7 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,279.5 | 24,056.0 | 1.05× faster |
| Array protocol: len | 1,024 int64 elements | 49.4 | 47.0 | 1.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,520.9 | 8,103.6 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,941.5 | 20,834.0 | 1.05× faster |
| tan | 1,024 elements | 8,138.4 | 7,723.9 | 1.05× faster |
| integer mod | 1,024 elements, int64 | 8,566.0 | 8,118.5 | 1.06× faster |
| arctan2 | 1,024 elements | 16,811.1 | 15,931.2 | 1.06× faster |
| integer remainder | 1,024 elements, int64 | 8,562.7 | 8,110.2 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,392.0 | 5,098.5 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,811.9 | 10,223.2 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,764.5 | 26,252.0 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,248.3 | 8,719.1 | 1.06× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,641.6 | 12,842.4 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,774.0 | 17,672.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,586.0 | 17,469.0 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,085.5 | 17,934.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 71,727.6 | 67,386.8 | 1.06× faster |
| sin | 1,024 elements | 6,958.6 | 6,536.5 | 1.06× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,633.0 | 1,528.0 | 1.07× faster |
| log10 | 1,024 elements | 9,364.4 | 8,759.2 | 1.07× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,878.0 | 1,751.5 | 1.07× faster |
| integer greater equal | 1,024 elements, int64 | 712.9 | 664.4 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,061.5 | 17,763.0 | 1.07× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 778.6 | 724.0 | 1.08× faster |
| integer less | 1,024 elements, int64 | 715.4 | 664.5 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,280.0 | 26,258.0 | 1.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,433.0 | 5,038.0 | 1.08× faster |
| in-place mod | 1,024 elements | 9,080.5 | 8,416.5 | 1.08× faster |
| log2 | 1,024 elements | 7,446.1 | 6,895.8 | 1.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,546.5 | 3,280.0 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,817.6 | 12,772.8 | 1.08× faster |
| integer less equal | 1,024 elements, int64 | 719.6 | 664.4 | 1.08× faster |
| Output reuse: greater equal | 512 × 3, float64 | 845.4 | 773.7 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,261.0 | 1,152.5 | 1.09× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 999.0 | 913.0 | 1.09× faster |
| Array method: tolist | 3 elements | 125.3 | 114.5 | 1.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,267.5 | 19,418.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 66,394.8 | 60,605.8 | 1.10× faster |
| Output reuse: sinh | 8 × 3, float64 | 702.0 | 639.8 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,047.0 | 19,169.5 | 1.10× faster |
| integer operator.greater | 1,024 elements, int64 | 724.1 | 659.5 | 1.10× faster |
| linalg.norm | 1,024 elements | 1,135.0 | 1,032.1 | 1.10× faster |
| integer operator.less | 1,024 elements, int64 | 724.2 | 658.5 | 1.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,462.5 | 19,455.5 | 1.10× faster |
| Output reuse: cos | 512 × 3, float64 | 10,652.9 | 9,656.4 | 1.10× faster |
| operator.right shift | 3 elements | 443.6 | 401.8 | 1.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,690.5 | 1,522.0 | 1.11× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,967.0 | 2,669.9 | 1.11× faster |
| integer operator.greater equal | 1,024 elements, int64 | 734.3 | 657.9 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 931.5 | 833.0 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 964.0 | 862.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.4 | 124.6 | 1.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 735.4 | 657.3 | 1.12× faster |
| Array method: transpose | 1,024 elements | 240.2 | 214.6 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 949.5 | 848.0 | 1.12× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.4 | 502.3 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,149.0 | 1,024.0 | 1.12× faster |
| ptp | 1,024 elements | 2,437.6 | 2,172.4 | 1.12× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,176.3 | 1,939.1 | 1.12× faster |
| Output reuse: expm1 | 8 × 3, float64 | 543.6 | 483.0 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,615.0 | 19,141.5 | 1.13× faster |
| Output reuse: log10 | 8 × 3, float64 | 588.9 | 521.2 | 1.13× faster |
| cos | 1,024 elements | 7,670.1 | 6,788.1 | 1.13× faster |
| Array method: transpose | 3 elements | 235.9 | 208.6 | 1.13× faster |
| arccos | 1,024 elements | 6,684.3 | 5,902.8 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.3 | 120.3 | 1.13× faster |
| Output reuse: exp | 512 × 3, float64 | 8,623.9 | 7,589.8 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.6 | 120.1 | 1.14× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,107.2 | 18,547.8 | 1.14× faster |
| Output reuse: log | 8 × 3, float64 | 502.2 | 441.1 | 1.14× faster |
| normalize | 1,024 elements | 2,762.1 | 2,422.5 | 1.14× faster |
| Output reuse: signbit | 512 × 3, float64 | 600.2 | 525.5 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,957.5 | 14,828.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 139.0 | 121.1 | 1.15× faster |
| Output reuse: arctan | 8 × 3, float64 | 507.8 | 441.6 | 1.15× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 905.0 | 784.0 | 1.15× faster |
| Output reuse: arcsin | 8 × 3, float64 | 522.9 | 452.7 | 1.16× faster |
| Output reuse: trunc | 8 × 3, float64 | 384.0 | 332.0 | 1.16× faster |
| Output reuse: degrees | 8 × 3, float64 | 395.7 | 342.0 | 1.16× faster |
| Output reuse: log2 | 8 × 3, float64 | 532.2 | 459.6 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 301.7 | 260.1 | 1.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,237.6 | 17,353.0 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,141.5 | 5,260.0 | 1.17× faster |
| exp | 1,024 elements | 6,045.3 | 5,172.8 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,768.5 | 3,218.5 | 1.17× faster |
| Output reuse: exp | 8 × 3, float64 | 498.3 | 424.5 | 1.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,462.0 | 14,857.0 | 1.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,219.5 | 3,588.5 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 143.0 | 121.5 | 1.18× faster |
| Arguments: bincount weights | 512 elements | 1,020.6 | 866.7 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,048.5 | 888.0 | 1.18× faster |
| divmod | 1,024 elements | 10,243.1 | 8,670.8 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.9 | 149.5 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,658.5 | 3,061.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,664.5 | 3,064.0 | 1.20× faster |
| trunc | 3 elements | 376.5 | 313.2 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,750.0 | 3,113.0 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,109.0 | 5,062.5 | 1.21× faster |
| operator.divmod | 1,024 elements | 10,203.1 | 8,452.5 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,279.5 | 3,544.0 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,748.5 | 3,082.5 | 1.22× faster |
| square | 3 elements | 369.6 | 303.7 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,406.3 | 1,155.4 | 1.22× faster |
| integer divmod | 1,024 elements, int64 | 10,221.3 | 8,397.3 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.4 | 88.2 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,571.5 | 2,920.5 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,279.5 | 5,127.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,251.5 | 6,737.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,449.0 | 6,877.0 | 1.23× faster |
| operator.right shift | 1,024 elements | 1,429.1 | 1,162.1 | 1.23× faster |
| bincount | 1,024 elements | 1,401.5 | 1,136.6 | 1.23× faster |
| Output reuse: square | 512 × 3, float64 | 761.4 | 616.6 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,843.5 | 2,298.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,243.5 | 5,044.0 | 1.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,633.5 | 2,934.0 | 1.24× faster |
| power | 3 elements | 465.1 | 375.3 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,383.5 | 5,141.0 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 382.0 | 306.7 | 1.25× faster |
| pow | 3 elements | 465.9 | 374.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,332.0 | 5,082.5 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,276.5 | 2,626.0 | 1.25× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,428.9 | 1,136.4 | 1.26× faster |
| mod | 3 elements | 426.4 | 338.6 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 509.7 | 403.6 | 1.26× faster |
| remainder | 3 elements | 431.0 | 340.1 | 1.27× faster |
| Array method: astype | 1,024 elements | 811.3 | 639.6 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,239.0 | 1,762.5 | 1.27× faster |
| Output reuse: invert | 512 × 3, int64 | 704.7 | 554.0 | 1.27× faster |
| in-place power | 1,024 elements | 828.5 | 647.0 | 1.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,324.5 | 1,814.2 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,578.2 | 9,815.3 | 1.28× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,092.5 | 851.7 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 981.5 | 765.0 | 1.28× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,317.4 | 1,022.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,725.0 | 9,861.9 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,071.5 | 820.5 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,854.5 | 2,950.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,550.8 | 45,576.0 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,753.4 | 9,756.1 | 1.31× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,011.0 | 1,538.0 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,073.7 | 50,925.6 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,274.3 | 962.9 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,911.5 | 2,194.0 | 1.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,003.6 | 13,561.6 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,033.0 | 777.5 | 1.33× faster |
| clip | 1,024 elements | 2,292.6 | 1,724.5 | 1.33× faster |
| Array method: reshape | 1,024 elements | 208.2 | 155.6 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,889.0 | 2,896.5 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.5 | 116.5 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.7 | 115.7 | 1.35× faster |
| interp | 1,024 elements | 8,446.7 | 6,236.1 | 1.35× faster |
| Output reuse: divide | 512 × 3, float64 | 1,465.8 | 1,081.5 | 1.36× faster |
| amin | 1,024 elements | 1,411.4 | 1,040.6 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,001.0 | 733.5 | 1.36× faster |
| square | 1,024 elements | 629.4 | 460.8 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,337.0 | 6,088.5 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,454.0 | 3,251.0 | 1.37× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.5 | 1,053.0 | 1.37× faster |
| amax | 1,024 elements | 1,425.4 | 1,032.9 | 1.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,266.6 | 3,809.6 | 1.38× faster |
| add | 1,024 elements | 706.5 | 510.6 | 1.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 376.0 | 271.0 | 1.39× faster |
| frombuffer.writable | 3 elements | 239.3 | 172.3 | 1.39× faster |
| squeeze | 1 × 3 | 282.9 | 202.2 | 1.40× faster |
| integer negative | 1,024 elements, int64 | 552.3 | 394.1 | 1.40× faster |
| Output reuse: floor divide | 8 × 3, float64 | 821.1 | 585.8 | 1.40× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,443.1 | 1,029.3 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,514.0 | 2,504.5 | 1.40× faster |
| signbit | 1,024 elements | 552.1 | 393.3 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,606.0 | 6,120.5 | 1.41× faster |
| Array method: prod | 1,024 elements | 1,691.7 | 1,203.1 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 240.4 | 170.9 | 1.41× faster |
| hypot | 1,024 elements | 9,172.0 | 6,519.5 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,454.3 | 1,032.4 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 738.1 | 523.7 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,579.5 | 14,594.5 | 1.41× faster |
| random.seed | seed value | 1,381.4 | 978.7 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,122.0 | 2,915.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,579.5 | 6,062.8 | 1.42× faster |
| floor divide | 3 elements | 443.3 | 313.2 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,130.5 | 14,926.0 | 1.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 989.1 | 697.8 | 1.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,667.7 | 3,292.9 | 1.42× faster |
| integer floor divide | 1,024 elements, int64 | 8,339.1 | 5,874.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,007.5 | 2,822.5 | 1.42× faster |
| random.randint | 1,024 elements | 11,600.6 | 8,169.7 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,374.5 | 966.5 | 1.42× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,528.5 | 1,070.0 | 1.43× faster |
| Output reuse: power | 8 × 3, float64 | 1,010.8 | 707.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,955.5 | 2,767.0 | 1.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,088.0 | 2,847.5 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,356.0 | 944.5 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,184.6 | 823.6 | 1.44× faster |
| Array method: ravel | 3 elements | 140.4 | 97.6 | 1.44× faster |
| integer absolute | 1,024 elements, int64 | 639.6 | 444.5 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,140.0 | 2,179.5 | 1.44× faster |
| nonzero | 1,024 elements | 2,912.3 | 2,021.4 | 1.44× faster |
| repeat | 1,024 elements | 2,888.5 | 2,002.2 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.5 | 909.5 | 1.44× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,218.7 | 3,609.1 | 1.45× faster |
| fromiter | 1,024 elements | 19,913.2 | 13,758.8 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,573.5 | 1,086.5 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,789.0 | 2,614.5 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,867.5 | 6,117.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,011.0 | 6,207.0 | 1.45× faster |
| Arguments: take clip | 8 × 3, float64 | 985.3 | 677.9 | 1.45× faster |
| atleast 1d | 3 elements | 245.6 | 168.9 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,625.0 | 2,492.5 | 1.45× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 532.4 | 365.1 | 1.46× faster |
| float64 | scalar 3 | 133.8 | 91.6 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,764.0 | 3,257.5 | 1.46× faster |
| atleast 1d | 1,024 elements | 245.7 | 168.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,137.0 | 2,144.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,503.0 | 3,075.5 | 1.46× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,536.0 | 1,048.5 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,348.0 | 919.5 | 1.47× faster |
| integer multiply | 1,024 elements, int64 | 778.8 | 530.3 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,209.4 | 823.3 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,839.0 | 2,612.5 | 1.47× faster |
| Array method: ravel | 1,024 elements | 140.5 | 95.6 | 1.47× faster |
| Output reuse: remainder | 8 × 3, float64 | 796.3 | 540.9 | 1.47× faster |
| integer abs | 1,024 elements, int64 | 654.8 | 444.4 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,946.0 | 14,891.5 | 1.47× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 407.5 | 275.9 | 1.48× faster |
| float64 | scalar 1,024 | 134.1 | 90.7 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,944.5 | 1,990.5 | 1.48× faster |
| Arguments: fromiter count | 512 Python integers | 10,443.8 | 7,053.9 | 1.48× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,668.0 | 1,126.5 | 1.48× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,362.0 | 913.0 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,534.0 | 14,408.5 | 1.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,114.0 | 3,421.0 | 1.49× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,664.5 | 2,450.5 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,203.5 | 14,172.0 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,682.5 | 11,792.5 | 1.50× faster |
| Array method: reshape | 3 elements | 209.0 | 139.3 | 1.50× faster |
| frombuffer | 3 elements | 250.3 | 166.7 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,080.5 | 719.5 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,868.0 | 11,225.0 | 1.50× faster |
| concatenate | 1,024 elements | 1,037.9 | 690.6 | 1.50× faster |
| integer operator.power | 3 elements, int64 | 440.8 | 293.3 | 1.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 993.2 | 660.8 | 1.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,723.5 | 17,099.3 | 1.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,502.9 | 16,941.8 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,606.0 | 1,064.5 | 1.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 662.4 | 437.2 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,825.5 | 13,742.5 | 1.52× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,365.5 | 901.0 | 1.52× faster |
| frombuffer | 1,024 elements | 253.1 | 166.7 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,379.5 | 5,517.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,809.0 | 2,506.5 | 1.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,172.4 | 17,219.9 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,659.5 | 3,065.5 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,890.5 | 13,737.0 | 1.52× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,288.5 | 847.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,870.0 | 3,198.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,210.0 | 3,412.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,621.0 | 2,368.7 | 1.53× faster |
| interp.periodic | 1,024 elements | 38,266.7 | 25,003.6 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,469.0 | 958.5 | 1.53× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,412.5 | 920.5 | 1.53× faster |
| subtract | 1,024 elements | 798.3 | 518.5 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,440.0 | 5,480.0 | 1.54× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,120.0 | 726.5 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,446.0 | 936.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,291.0 | 11,831.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,019.5 | 1,952.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.2 | 301.1 | 1.55× faster |
| bitwise not | 1,024 elements | 612.6 | 394.4 | 1.55× faster |
| integer operator.negative | 1,024 elements, int64 | 582.0 | 374.3 | 1.55× faster |
| integer minimum | 1,024 elements, int64 | 817.7 | 525.6 | 1.56× faster |
| concatenate | 3 elements | 583.0 | 374.0 | 1.56× faster |
| Arguments: fromiter count | 8 Python integers | 689.2 | 441.9 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,122.5 | 719.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.5 | 299.3 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 711.5 | 1.56× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,501.1 | 1,600.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,354.5 | 12,367.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.5 | 706.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,424.0 | 908.0 | 1.57× faster |
| flip | 3 elements | 410.8 | 261.8 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,142.0 | 725.5 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,116.5 | 709.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,421.5 | 14,223.5 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,427.5 | 904.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,455.0 | 12,326.5 | 1.58× faster |
| integer operator.invert | 1,024 elements, int64 | 593.4 | 375.7 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,886.5 | 3,093.5 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 542.9 | 343.4 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,781.0 | 3,024.0 | 1.58× faster |
| invert | 1,024 elements | 605.6 | 383.0 | 1.58× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,348.0 | 852.5 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,449.5 | 916.0 | 1.58× faster |
| flatnonzero | 1,024 elements | 3,365.3 | 2,118.9 | 1.59× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,425.0 | 896.5 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,004.5 | 2,516.0 | 1.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,097.5 | 689.5 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,698.0 | 11,094.5 | 1.60× faster |
| integer true divide | 1,024 elements, int64 | 2,471.3 | 1,549.1 | 1.60× faster |
| take | 1,024 elements | 3,717.8 | 2,329.9 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,112.5 | 696.5 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,189.5 | 742.0 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 405.8 | 253.0 | 1.60× faster |
| bitwise invert | 1,024 elements | 614.1 | 382.8 | 1.60× faster |
| Output reuse: sin | 8 × 3, float64 | 546.1 | 340.4 | 1.60× faster |
| integer divide | 1,024 elements, int64 | 2,484.4 | 1,548.2 | 1.60× faster |
| multiply | 1,024 elements | 816.8 | 509.0 | 1.60× faster |
| Output reuse: add | 512 × 3, float64 | 981.7 | 610.7 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,460.0 | 908.0 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,241.0 | 2,013.5 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,235.5 | 11,934.0 | 1.61× faster |
| in-place floor divide | 1,024 elements | 2,052.0 | 1,269.5 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.6 | 240.7 | 1.62× faster |
| nvarray | 3 elements | 171.1 | 105.7 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,102.0 | 11,769.0 | 1.62× faster |
| Output reuse: cos | 8 × 3, float64 | 521.8 | 321.3 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,165.0 | 717.0 | 1.62× faster |
| flip | 1,024 elements | 423.8 | 260.7 | 1.63× faster |
| iterable | 1,024 elements | 138.2 | 85.0 | 1.63× faster |
| Arguments: take clip | 512 × 3, float64 | 2,397.4 | 1,473.2 | 1.63× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 885.0 | 543.8 | 1.63× faster |
| Output reuse: arccos | 8 × 3, float64 | 524.5 | 322.1 | 1.63× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,365.5 | 838.5 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,565.5 | 2,802.0 | 1.63× faster |
| zeros | 3 elements | 171.4 | 105.1 | 1.63× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 859.0 | 526.4 | 1.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 988.7 | 605.1 | 1.63× faster |
| iterable | 3 elements | 137.8 | 84.2 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,527.0 | 2,766.0 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,160.5 | 709.0 | 1.64× faster |
| Arguments: tobytes order | 512 × 3, float64 | 902.2 | 548.7 | 1.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,675.0 | 3,433.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 372.1 | 225.0 | 1.65× faster |
| empty | 3 elements | 168.5 | 101.8 | 1.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,594.0 | 3,375.5 | 1.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,177.5 | 710.5 | 1.66× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 437.1 | 263.7 | 1.66× faster |
| integer operator.multiply | 1,024 elements, int64 | 872.0 | 524.9 | 1.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.5 | 721.0 | 1.66× faster |
| in-place right shift | 1,024 elements | 1,330.5 | 799.5 | 1.66× faster |
| diagonal | 32 × 32 | 604.2 | 363.0 | 1.66× faster |
| diagonal | 1 × 3 | 606.7 | 364.3 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.0 | 632.5 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,287.5 | 770.0 | 1.67× faster |
| bincount | 3 elements | 349.1 | 208.7 | 1.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,513.0 | 903.3 | 1.67× faster |
| integer add | 1,024 elements, int64 | 727.1 | 433.7 | 1.68× faster |
| bitwise and | 1,024 elements | 699.9 | 417.1 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.0 | 716.5 | 1.68× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,649.5 | 979.5 | 1.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,196.5 | 709.5 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,246.5 | 738.5 | 1.69× faster |
| fabs | 3 elements | 364.4 | 215.6 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,194.5 | 705.5 | 1.69× faster |
| array equal | 1,024 elements | 1,695.0 | 999.5 | 1.70× faster |
| array equiv | 1,024 elements | 1,917.6 | 1,129.1 | 1.70× faster |
| bitwise xor | 1,024 elements | 709.5 | 417.7 | 1.70× faster |
| operator.xor | 1,024 elements | 702.0 | 413.0 | 1.70× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,215.5 | 714.5 | 1.70× faster |
| ndim | 3 elements | 180.7 | 106.2 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 699.0 | 1.70× faster |
| indices | 32 × 32 | 3,136.7 | 1,838.8 | 1.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,131.9 | 663.1 | 1.71× faster |
| ndim | 1,024 elements | 180.6 | 105.8 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 702.4 | 411.4 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,486.5 | 2,040.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,225.0 | 716.5 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,489.5 | 10,766.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,218.0 | 4,782.0 | 1.72× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 437.4 | 253.9 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,003.5 | 4,644.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,603.5 | 2,090.5 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,031.0 | 2,915.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,066.5 | 2,933.5 | 1.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,199.5 | 1,852.5 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,821.0 | 2,209.3 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,264.7 | 1,308.8 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,949.0 | 1,703.9 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,028.0 | 10,415.0 | 1.73× faster |
| copysign | 3 elements | 397.3 | 229.5 | 1.73× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 418.0 | 241.0 | 1.73× faster |
| nvarray | 1,024 elements | 291.1 | 167.5 | 1.74× faster |
| fromiter | 3 elements | 551.5 | 317.3 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,247.5 | 3,594.0 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,259.5 | 724.5 | 1.74× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,012.7 | 2,304.7 | 1.74× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,071.7 | 1,763.4 | 1.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,180.5 | 676.5 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,065.5 | 610.5 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,452.5 | 830.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,676.0 | 10,652.5 | 1.75× faster |
| column stack | 1,024 elements | 2,618.1 | 1,492.9 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 762.2 | 434.5 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 423.5 | 240.8 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,021.5 | 580.5 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,021.0 | 13,648.0 | 1.76× faster |
| Output reuse: stack | 512 × 3, float64 | 7,146.9 | 4,055.4 | 1.76× faster |
| zeros | 1,024 elements | 324.2 | 183.9 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,235.0 | 2,961.0 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,233.5 | 697.5 | 1.77× faster |
| bitwise or | 1,024 elements | 736.5 | 416.3 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,003.0 | 2,827.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,590.5 | 2,592.0 | 1.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,243.5 | 702.0 | 1.77× faster |
| array | 3 elements | 328.6 | 185.3 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,250.5 | 1,831.5 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 744.1 | 418.7 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,218.5 | 10,251.0 | 1.78× faster |
| size | 1,024 elements | 218.4 | 122.8 | 1.78× faster |
| var | 1,024 elements | 10,820.5 | 6,079.9 | 1.78× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,153.4 | 646.7 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,235.5 | 692.0 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,038.5 | 581.5 | 1.79× faster |
| size | 3 elements | 218.1 | 122.1 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,799.5 | 2,127.0 | 1.79× faster |
| empty like | 3 elements | 279.9 | 156.6 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,567.0 | 3,673.5 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 965.4 | 539.9 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,821.5 | 11,627.0 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,686.0 | 14,340.0 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,819.0 | 2,129.0 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,244.5 | 692.5 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,362.0 | 4,652.5 | 1.80× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,253.0 | 1,249.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 397.0 | 220.0 | 1.80× faster |
| fmax | 3 elements | 427.9 | 237.0 | 1.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,946.5 | 13,794.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,029.5 | 2,227.0 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,639.5 | 14,160.5 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,134.4 | 626.1 | 1.81× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,375.0 | 758.5 | 1.81× faster |
| atleast 2d | 1,024 elements | 472.0 | 260.2 | 1.81× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 418.5 | 230.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,794.0 | 2,636.0 | 1.82× faster |
| atleast 2d | 3 elements | 471.4 | 258.8 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,573.5 | 2,508.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,096.5 | 2,244.5 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,427.0 | 781.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,678.0 | 11,872.0 | 1.83× faster |
| Array method: all | 1,024 elements | 1,255.4 | 687.4 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 415.5 | 227.5 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,832.5 | 1,550.0 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,842.5 | 2,102.0 | 1.83× faster |
| fmin | 3 elements | 427.7 | 233.9 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 503.8 | 275.5 | 1.83× faster |
| Output reuse: rint | 8 × 3, float64 | 371.4 | 202.8 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,542.0 | 4,653.5 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,923.5 | 13,008.0 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,977.0 | 2,161.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,316.5 | 1,801.5 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,862.5 | 2,096.0 | 1.84× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,375.5 | 746.0 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,028.5 | 556.5 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,745.5 | 2,026.0 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,011.5 | 547.0 | 1.85× faster |
| var | 3 elements | 8,586.2 | 4,633.8 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,558.5 | 2,459.5 | 1.85× faster |
| empty | 1,024 elements | 218.1 | 117.6 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,968.1 | 1,060.6 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,132.0 | 12,460.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,028.5 | 2,169.0 | 1.86× faster |
| sinh | 3 elements | 395.9 | 213.1 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,931.5 | 12,873.0 | 1.86× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,510.9 | 6,184.7 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,726.5 | 2,536.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,138.5 | 2,219.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,621.5 | 2,476.0 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,071.5 | 573.5 | 1.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 716.0 | 383.1 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,546.0 | 827.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,385.5 | 3,412.5 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 382.5 | 204.3 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 425.5 | 227.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,049.5 | 559.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,766.0 | 1,473.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,275.0 | 2,275.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,030.0 | 548.0 | 1.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,196.5 | 635.0 | 1.88× faster |
| arcsinh | 3 elements | 404.8 | 214.4 | 1.89× faster |
| Output reuse: divide | 8 × 3, float64 | 623.4 | 329.7 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,247.5 | 659.0 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,828.5 | 2,021.5 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,389.5 | 12,300.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,560.5 | 820.5 | 1.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,529.5 | 2,902.0 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,048.5 | 549.5 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,328.5 | 11,700.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,053.5 | 1,598.0 | 1.91× faster |
| Output reuse: sign | 8 × 3, float64 | 402.3 | 210.2 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,047.0 | 2,114.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,695.0 | 11,322.0 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,025.5 | 535.0 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,570.5 | 2,906.0 | 1.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,240.0 | 645.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.5 | 3,459.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,049.5 | 2,623.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,015.0 | 4,681.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,678.0 | 2,428.5 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 384.4 | 199.3 | 1.93× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,158.5 | 14,071.0 | 1.93× faster |
| Array method: copy | 3 elements | 242.7 | 125.6 | 1.93× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,033.0 | 534.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,670.5 | 11,179.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,520.0 | 2,327.5 | 1.94× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,249.0 | 642.5 | 1.94× faster |
| Array method: flatten | 3 elements | 247.9 | 127.5 | 1.94× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 437.5 | 225.0 | 1.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,321.0 | 679.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,154.5 | 4,704.0 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 719.2 | 369.4 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,589.0 | 2,351.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,921.5 | 1,496.5 | 1.95× faster |
| sin out | 8 elements | 425.2 | 217.5 | 1.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,129.0 | 2,112.0 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,304.5 | 1,178.0 | 1.96× faster |
| Output reuse: abs | 512 × 3, float64 | 982.1 | 501.8 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,677.5 | 2,389.5 | 1.96× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,137.0 | 580.5 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,506.0 | 2,300.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 286.3 | 146.1 | 1.96× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 440.5 | 224.5 | 1.96× faster |
| Output reuse: add | 8 × 3, float64 | 631.3 | 321.7 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 641.1 | 326.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,406.0 | 1,734.5 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,179.0 | 600.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,959.5 | 10,662.5 | 1.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,019.5 | 1,533.5 | 1.97× faster |
| expm1 | 3 elements | 375.9 | 190.8 | 1.97× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,035.5 | 525.5 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 717.5 | 364.0 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,239.5 | 1,642.5 | 1.97× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,548.5 | 2,812.0 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,863.0 | 942.5 | 1.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,059.5 | 536.0 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,673.0 | 2,362.0 | 1.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,054.0 | 532.0 | 1.98× faster |
| fmin.different | 3 elements | 387.8 | 195.5 | 1.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,023.5 | 515.5 | 1.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,052.0 | 529.5 | 1.99× faster |
| negative | 1,024 elements | 589.1 | 296.2 | 1.99× faster |
| arange | 1,024 elements | 660.5 | 331.8 | 1.99× faster |
| Output reuse: sqrt | 8 × 3, float64 | 374.9 | 188.3 | 1.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.5 | 527.0 | 1.99× faster |
| log10 | 3 elements | 382.8 | 192.1 | 1.99× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,136.0 | 569.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,969.0 | 2,490.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,269.0 | 1,637.5 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,834.5 | 1,419.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,858.5 | 929.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,190.0 | 594.5 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,492.0 | 11,231.5 | 2.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 635.2 | 316.3 | 2.01× faster |
| subtract | 3 elements | 412.9 | 205.6 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,406.5 | 700.0 | 2.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.5 | 526.0 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,746.5 | 868.0 | 2.01× faster |
| multiply | 3 elements | 416.6 | 206.8 | 2.01× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,090.5 | 1,533.5 | 2.02× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,496.0 | 1,734.5 | 2.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,231.0 | 1,602.0 | 2.02× faster |
| operator.divmod | 3 elements | 1,005.2 | 498.1 | 2.02× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,061.2 | 525.4 | 2.02× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,125.0 | 556.0 | 2.02× faster |
| log1p | 3 elements | 387.7 | 191.6 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,353.0 | 668.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,486.0 | 2,708.5 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,754.5 | 1,359.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,936.0 | 2,926.5 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,217.0 | 1,585.5 | 2.03× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,039.0 | 512.0 | 2.03× faster |
| array split | 1,024 elements | 5,653.1 | 2,784.8 | 2.03× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,031.0 | 2,967.0 | 2.03× faster |
| empty like | 1,024 elements | 313.6 | 154.2 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,499.0 | 2,211.5 | 2.03× faster |
| cumprod | 1,024 elements | 5,182.4 | 2,544.2 | 2.04× faster |
| Output reuse: multiply | 8 × 3, float64 | 638.9 | 313.4 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,776.0 | 10,677.0 | 2.04× faster |
| add | 3 elements | 416.6 | 204.2 | 2.04× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.5 | 643.5 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,443.0 | 2,173.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,057.0 | 2,465.0 | 2.05× faster |
| arctan | 3 elements | 375.7 | 183.1 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,031.0 | 502.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,195.0 | 1,555.5 | 2.05× faster |
| prod | 1,024 elements | 2,351.5 | 1,144.6 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,368.5 | 2,124.0 | 2.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,041.0 | 505.5 | 2.06× faster |
| Array method: copy | 1,024 elements | 384.7 | 186.7 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,806.5 | 1,844.5 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,337.9 | 1,132.7 | 2.06× faster |
| log | 3 elements | 374.8 | 181.5 | 2.07× faster |
| arcsin | 3 elements | 375.8 | 181.9 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,461.0 | 2,158.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,293.0 | 1,591.0 | 2.07× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 794.5 | 383.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,406.5 | 3,570.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,669.0 | 1,766.5 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,766.0 | 3,254.0 | 2.08× faster |
| exp | 3 elements | 374.9 | 179.8 | 2.09× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,133.5 | 543.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,816.0 | 2,788.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,712.0 | 1,779.0 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.5 | 383.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,714.5 | 3,695.5 | 2.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,041.0 | 498.5 | 2.09× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.5 | 502.5 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 795.5 | 380.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,767.0 | 2,280.0 | 2.09× faster |
| log2 | 3 elements | 380.8 | 182.1 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 808.1 | 386.3 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,781.5 | 3,241.0 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,614.0 | 1,248.5 | 2.09× faster |
| isneginf | 1,024 elements | 1,740.4 | 831.1 | 2.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,972.5 | 2,374.5 | 2.09× faster |
| operator.left shift | 3 elements | 432.4 | 206.4 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,341.5 | 1,594.5 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,146.5 | 547.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.0 | 534.5 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 708.5 | 337.5 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,849.5 | 1,833.5 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,511.5 | 2,147.5 | 2.10× faster |
| arange | 3 elements | 355.1 | 168.9 | 2.10× faster |
| Output reuse: take | 512 × 3, float64 | 3,586.7 | 1,705.7 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,555.5 | 1,690.0 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,170.5 | 556.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,092.0 | 8,111.5 | 2.11× faster |
| Output reuse: minimum | 8 × 3, float64 | 645.9 | 306.5 | 2.11× faster |
| copy | 3 elements | 428.4 | 203.1 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,525.5 | 2,142.5 | 2.11× faster |
| Arguments: interp period | 512 elements | 16,742.3 | 7,918.7 | 2.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,775.0 | 2,257.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.5 | 496.5 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 861.5 | 407.0 | 2.12× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,113.7 | 1,470.7 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,054.5 | 497.5 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,158.5 | 546.5 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 801.5 | 378.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,373.5 | 647.5 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,152.0 | 543.0 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 859.0 | 404.0 | 2.13× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,234.5 | 579.5 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,894.5 | 3,232.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,201.0 | 562.5 | 2.14× faster |
| split | 1,024 elements | 6,128.3 | 2,869.6 | 2.14× faster |
| Output reuse: maximum | 8 × 3, float64 | 651.6 | 304.9 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.0 | 567.0 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 736.4 | 343.9 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,697.5 | 1,259.0 | 2.14× faster |
| signbit | 3 elements | 363.5 | 169.6 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,203.5 | 561.5 | 2.14× faster |
| operator.left shift | 1,024 elements | 1,699.6 | 792.2 | 2.15× faster |
| Array method: flatten | 1,024 elements | 423.5 | 197.2 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,012.5 | 2,798.0 | 2.15× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,170.5 | 543.5 | 2.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,785.5 | 828.5 | 2.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,371.0 | 636.0 | 2.16× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,158.5 | 537.0 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,428.0 | 661.0 | 2.16× faster |
| integer operator.subtract | 1,024 elements, int64 | 741.2 | 343.0 | 2.16× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,139.5 | 527.0 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 697.5 | 322.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 802.0 | 370.0 | 2.17× faster |
| integer divmod | 3 elements, int64 | 1,003.6 | 463.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,170.0 | 539.5 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 377.4 | 173.9 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,151.5 | 530.5 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,369.5 | 1,552.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,692.5 | 2,156.0 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,403.5 | 644.0 | 2.18× faster |
| 3D vector subtraction | pre-existing rows | 431.1 | 197.8 | 2.18× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,074.5 | 493.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,711.5 | 8,583.5 | 2.18× faster |
| sqrt out | 8 elements | 366.9 | 168.3 | 2.18× faster |
| 2D vector subtraction | pre-existing rows | 430.2 | 197.2 | 2.18× faster |
| Output reuse: isnan | 8 × 3, float64 | 390.6 | 178.9 | 2.18× faster |
| isfinite | 3 elements | 377.8 | 172.9 | 2.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,807.5 | 826.5 | 2.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.0 | 539.5 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 724.0 | 331.0 | 2.19× faster |
| Array method: astype | 3 elements | 310.2 | 141.8 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,746.5 | 2,169.5 | 2.19× faster |
| 3D vector addition | pre-existing rows | 433.2 | 198.0 | 2.19× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,394.1 | 2,464.7 | 2.19× faster |
| degrees | 3 elements | 360.2 | 164.1 | 2.20× faster |
| abs | 1,024 elements | 647.8 | 295.1 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,186.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,049.0 | 476.5 | 2.20× faster |
| 2D vector addition | pre-existing rows | 434.6 | 197.4 | 2.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 721.5 | 327.6 | 2.20× faster |
| Output reuse: isinf | 8 × 3, float64 | 392.9 | 178.2 | 2.20× faster |
| isinf | 3 elements | 378.4 | 171.6 | 2.21× faster |
| 2D vector component-wise multiplication | pre-existing rows | 432.3 | 196.0 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 833.5 | 377.5 | 2.21× faster |
| 3D vector component-wise multiplication | pre-existing rows | 433.7 | 196.4 | 2.21× faster |
| absolute | 1,024 elements | 653.3 | 295.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,780.0 | 8,490.0 | 2.21× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,091.0 | 945.0 | 2.21× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,243.5 | 561.5 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 398.3 | 179.3 | 2.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,517.5 | 2,033.5 | 2.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,653.5 | 5,695.0 | 2.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 722.9 | 324.3 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,878.5 | 2,188.0 | 2.23× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,225.0 | 549.0 | 2.23× faster |
| deg2rad | 3 elements | 360.3 | 161.3 | 2.23× faster |
| rad2deg | 3 elements | 367.1 | 164.2 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,255.5 | 561.5 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,468.2 | 656.6 | 2.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,431.3 | 11,809.3 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 855.0 | 382.0 | 2.24× faster |
| isnan | 3 elements | 377.3 | 168.5 | 2.24× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,509.1 | 2,458.9 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,246.5 | 556.0 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,280.0 | 570.5 | 2.24× faster |
| logical xor | 3 elements | 428.1 | 190.4 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,920.5 | 1,741.5 | 2.25× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,110.4 | 936.4 | 2.25× faster |
| squared distance | 1,024 elements | 1,576.1 | 699.2 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,066.0 | 472.5 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 378.6 | 167.7 | 2.26× faster |
| radians | 3 elements | 366.2 | 162.2 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,666.5 | 1,181.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 870.5 | 385.5 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,308.5 | 1,465.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 865.5 | 383.0 | 2.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,244.5 | 550.5 | 2.26× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,582.3 | 5,563.1 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,729.0 | 1,206.0 | 2.26× faster |
| searchsorted | 1,024 elements | 13,911.0 | 6,146.2 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,847.0 | 1,698.5 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,801.0 | 1,236.5 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 388.2 | 171.2 | 2.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 816.0 | 359.5 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,225.5 | 8,027.0 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 855.0 | 376.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,933.5 | 1,729.0 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,287.5 | 1,444.5 | 2.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,815.0 | 1,675.0 | 2.28× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,183.1 | 958.3 | 2.28× faster |
| divide | 3 elements | 402.8 | 176.7 | 2.28× faster |
| true divide | 3 elements | 403.7 | 176.7 | 2.28× faster |
| Output reuse: negative | 8 × 3, float64 | 387.7 | 169.6 | 2.29× faster |
| array split | 3 elements | 4,979.8 | 2,178.0 | 2.29× faster |
| arctan2 | 3 elements | 448.5 | 195.8 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,223.5 | 534.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,228.0 | 535.5 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 386.1 | 168.0 | 2.30× faster |
| copy | 1,024 elements | 642.3 | 279.2 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,950.0 | 2,149.5 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,914.5 | 2,125.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,192.5 | 515.5 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,240.0 | 535.5 | 2.32× faster |
| Output reuse: fabs | 8 × 3, float64 | 396.0 | 170.7 | 2.32× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,103.8 | 906.8 | 2.32× faster |
| Output reuse: vecdot | 8 × 3, float64 | 872.8 | 376.2 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,253.0 | 1,828.5 | 2.33× faster |
| Array protocol: pickle | 3 int64 elements | 4,208.0 | 1,808.7 | 2.33× faster |
| linspace: dtype=int64 | 512 samples | 6,990.1 | 3,002.7 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,281.0 | 1,837.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,998.5 | 1,287.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,971.5 | 2,133.5 | 2.33× faster |
| integer remainder | 3 elements, int64 | 418.1 | 179.4 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,229.5 | 527.5 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,940.5 | 2,119.5 | 2.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,808.0 | 1,632.0 | 2.33× faster |
| vstack | 1,024 elements | 2,260.1 | 967.9 | 2.34× faster |
| logical or | 3 elements | 448.3 | 191.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,770.0 | 2,030.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,129.5 | 1,329.5 | 2.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,219.9 | 1,367.1 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,946.5 | 1,246.5 | 2.36× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,295.5 | 546.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,029.0 | 1,697.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,358.5 | 570.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,064.5 | 446.5 | 2.38× faster |
| split | 3 elements | 5,443.2 | 2,281.9 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,286.5 | 539.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 722.5 | 302.0 | 2.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,337.0 | 558.5 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,711.0 | 1,549.0 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,822.5 | 1,178.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,258.0 | 525.0 | 2.40× faster |
| Output reuse: hypot | 8 × 3, float64 | 796.6 | 332.2 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,760.0 | 11,154.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,315.0 | 548.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,402.5 | 584.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,990.5 | 1,245.0 | 2.40× faster |
| integer mod | 3 elements, int64 | 431.7 | 179.4 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 729.5 | 303.0 | 2.41× faster |
| integer floor divide | 3 elements, int64 | 433.1 | 179.7 | 2.41× faster |
| Output reuse: round | 8 × 3, float64 | 931.7 | 386.5 | 2.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,884.5 | 1,196.5 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,785.0 | 10,695.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,655.0 | 11,051.5 | 2.41× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,304.0 | 539.5 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,900.0 | 786.0 | 2.42× faster |
| nonzero | 3 elements | 504.7 | 208.4 | 2.42× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,295.3 | 534.6 | 2.42× faster |
| transpose | 1 × 3 | 359.2 | 148.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,718.0 | 10,592.5 | 2.43× faster |
| right shift | 3 elements | 399.9 | 164.7 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,286.5 | 2,177.0 | 2.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,851.5 | 1,585.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,124.0 | 1,285.5 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,331.0 | 546.5 | 2.44× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 694.5 | 285.0 | 2.44× faster |
| interp | 3 elements | 845.9 | 346.9 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 639.0 | 262.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,768.0 | 1,544.5 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,258.0 | 515.5 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 767.5 | 314.5 | 2.44× faster |
| integer greater equal | 3 elements, int64 | 401.7 | 164.5 | 2.44× faster |
| left shift | 3 elements | 404.7 | 165.7 | 2.44× faster |
| bitwise xor | 3 elements | 398.9 | 163.3 | 2.44× faster |
| transpose | 16 × 64 | 362.4 | 148.2 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,349.5 | 550.5 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,084.0 | 3,297.5 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,336.0 | 544.5 | 2.45× faster |
| integer not equal | 3 elements, int64 | 407.0 | 165.7 | 2.46× faster |
| shape | 3 elements | 204.6 | 83.2 | 2.46× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.5 | 537.0 | 2.46× faster |
| isscalar | 3 elements | 691.7 | 280.5 | 2.47× faster |
| shape | 1,024 elements | 204.5 | 82.9 | 2.47× faster |
| integer less equal | 3 elements, int64 | 406.7 | 164.6 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,166.0 | 1,281.0 | 2.47× faster |
| integer pow | 3 elements, int64 | 398.2 | 161.1 | 2.47× faster |
| isscalar | 1,024 elements | 694.5 | 280.9 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,444.6 | 988.7 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,490.5 | 602.5 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,322.5 | 2,150.0 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 662.5 | 267.5 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.5 | 262.5 | 2.48× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,860.3 | 749.7 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,242.5 | 9,768.0 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,530.0 | 1,421.5 | 2.48× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 957.3 | 385.4 | 2.48× faster |
| bitwise and | 3 elements | 406.5 | 163.6 | 2.48× faster |
| Arguments: tobytes order | 8 × 3, float64 | 372.7 | 149.9 | 2.49× faster |
| integer equal | 3 elements, int64 | 407.1 | 163.4 | 2.49× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,220.5 | 1,290.0 | 2.50× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,088.5 | 1,637.3 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,271.0 | 1,308.5 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,983.5 | 3,193.5 | 2.50× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 904.6 | 361.8 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,413.5 | 564.5 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,384.0 | 552.5 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,296.5 | 517.5 | 2.51× faster |
| where | 1,024 elements | 1,690.4 | 674.4 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,295.0 | 9,687.0 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 707.5 | 282.0 | 2.51× faster |
| integer greater | 3 elements, int64 | 414.6 | 165.1 | 2.51× faster |
| random.rand | 3 elements | 511.4 | 203.3 | 2.52× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 720.5 | 286.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,131.0 | 3,227.5 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,471.5 | 1,774.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,406.0 | 9,281.5 | 2.52× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 693.5 | 274.5 | 2.53× faster |
| less | 3 elements | 414.6 | 164.0 | 2.53× faster |
| Array protocol: iter | 1,024 int64 elements | 29,582.4 | 11,686.3 | 2.53× faster |
| hypot | 3 elements | 424.7 | 167.6 | 2.53× faster |
| result type | 1,024 elements | 183.8 | 72.5 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.5 | 517.0 | 2.54× faster |
| bitwise or | 3 elements | 414.9 | 163.4 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,322.0 | 520.0 | 2.54× faster |
| integer power | 3 elements, int64 | 410.2 | 161.2 | 2.54× faster |
| not equal | 3 elements | 423.7 | 166.5 | 2.54× faster |
| linspace: dtype=float64 | 512 samples | 5,621.9 | 2,205.2 | 2.55× faster |
| result type | 3 elements | 184.1 | 72.2 | 2.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,374.5 | 539.0 | 2.55× faster |
| 3D vector component-wise division | pre-existing rows | 420.7 | 164.7 | 2.55× faster |
| integer less | 3 elements, int64 | 417.7 | 163.4 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,247.5 | 1,270.0 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 511.5 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,615.5 | 9,213.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,528.5 | 1,766.0 | 2.56× faster |
| unique: return counts | 512 elements | 11,990.8 | 4,675.0 | 2.56× faster |
| interp.unordered | 3 elements | 799.2 | 311.5 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,406.0 | 548.0 | 2.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 730.7 | 284.2 | 2.57× faster |
| floor | 3 elements | 374.3 | 145.5 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,319.5 | 512.5 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.0 | 517.5 | 2.58× faster |
| ceil | 3 elements | 374.3 | 145.3 | 2.58× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,823.5 | 2,643.5 | 2.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,729.0 | 1,831.0 | 2.58× faster |
| 2D vector component-wise division | pre-existing rows | 419.7 | 162.2 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,447.0 | 1,717.0 | 2.59× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 829.5 | 320.0 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,383.0 | 533.5 | 2.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.5 | 501.5 | 2.59× faster |
| integer operator.remainder | 3 elements, int64 | 452.1 | 174.3 | 2.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,368.5 | 527.0 | 2.60× faster |
| greater | 3 elements | 430.5 | 165.7 | 2.60× faster |
| frombuffer.offset | 1,024 elements | 475.6 | 183.0 | 2.60× faster |
| column stack | 3 elements | 1,583.0 | 609.0 | 2.60× faster |
| invert | 3 elements | 367.2 | 141.0 | 2.60× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 589.8 | 226.3 | 2.61× faster |
| less equal | 3 elements | 424.9 | 162.9 | 2.61× faster |
| diff | 1,024 elements | 2,219.8 | 850.4 | 2.61× faster |
| in-place mod | 3 elements | 902.0 | 345.5 | 2.61× faster |
| tan | 3 elements | 380.7 | 145.8 | 2.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 734.8 | 281.4 | 2.61× faster |
| divmod | 3 elements | 999.9 | 382.0 | 2.62× faster |
| operator.floordiv | 3 elements | 450.8 | 172.2 | 2.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,955.0 | 2,655.5 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 544.0 | 2.62× faster |
| equal | 3 elements | 428.3 | 163.4 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 5,443.3 | 2,074.6 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,261.5 | 1,243.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,396.0 | 1,293.0 | 2.63× faster |
| greater equal | 3 elements | 430.3 | 163.8 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,380.5 | 524.5 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,684.0 | 1,399.0 | 2.63× faster |
| integer power | 1,024 elements, int64 | 2,592.6 | 982.6 | 2.64× faster |
| integer pow | 1,024 elements, int64 | 2,595.3 | 983.0 | 2.64× faster |
| frombuffer.offset | 3 elements | 479.8 | 181.7 | 2.64× faster |
| 3D vector addition | existing row, tuple as left operand | 767.4 | 290.6 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,594.5 | 1,361.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,166.5 | 1,198.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,626.5 | 1,372.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,238.5 | 1,603.5 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,446.5 | 547.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,570.5 | 2,105.5 | 2.65× faster |
| matmul | 1,024 elements | 889.2 | 336.0 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,516.0 | 1,706.0 | 2.65× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 823.0 | 310.5 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,320.5 | 497.5 | 2.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,441.5 | 1,671.5 | 2.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,869.0 | 2,960.5 | 2.66× faster |
| integer multiply | 3 elements, int64 | 408.5 | 153.6 | 2.66× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,342.5 | 1,632.0 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,382.5 | 518.5 | 2.67× faster |
| reshape | 1,024 elements | 661.8 | 248.1 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,638.0 | 2,111.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,653.5 | 1,367.5 | 2.67× faster |
| cos | 3 elements | 381.4 | 142.6 | 2.67× faster |
| maximum | 3 elements | 427.1 | 159.6 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,389.0 | 1,638.5 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,872.0 | 2,928.5 | 2.69× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,916.4 | 1,828.0 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 726.5 | 270.0 | 2.69× faster |
| minimum | 3 elements | 431.1 | 160.2 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,364.0 | 506.5 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,363.0 | 506.0 | 2.69× faster |
| sin | 3 elements | 380.9 | 141.3 | 2.70× faster |
| Output reuse: negative | 512 × 3, float64 | 1,222.9 | 453.1 | 2.70× faster |
| integer operator.less | 3 elements, int64 | 427.7 | 158.3 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,353.0 | 1,611.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,701.5 | 1,364.5 | 2.71× faster |
| integer operator.greater | 3 elements, int64 | 428.8 | 158.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,707.0 | 1,365.5 | 2.71× faster |
| integer add | 3 elements, int64 | 415.3 | 152.9 | 2.72× faster |
| integer subtract | 3 elements, int64 | 416.4 | 153.3 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,315.0 | 484.0 | 2.72× faster |
| diag | 3 elements | 964.2 | 353.7 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,321.5 | 484.5 | 2.73× faster |
| integer operator.greater equal | 3 elements, int64 | 429.2 | 157.3 | 2.73× faster |
| integer operator.not equal | 3 elements, int64 | 433.4 | 158.6 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,514.5 | 2,015.5 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 412.3 | 150.4 | 2.74× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,448.2 | 527.7 | 2.74× faster |
| dot | 1,024 elements | 642.3 | 234.0 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,515.5 | 2,007.5 | 2.75× faster |
| arccos | 3 elements | 376.9 | 137.0 | 2.75× faster |
| sort | 3 elements, non-monotonic | 765.2 | 277.6 | 2.76× faster |
| around.decimals | 3 elements | 2,327.9 | 844.0 | 2.76× faster |
| integer operator.less equal | 3 elements, int64 | 436.7 | 158.3 | 2.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,576.7 | 2,741.7 | 2.76× faster |
| integer operator.bitwise and | 3 elements, int64 | 493.9 | 178.4 | 2.77× faster |
| integer operator.equal | 3 elements, int64 | 437.8 | 157.7 | 2.78× faster |
| operator.xor | 3 elements | 439.0 | 157.9 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.0 | 1,368.5 | 2.79× faster |
| round.decimals | 3 elements | 2,356.0 | 844.9 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,428.5 | 512.0 | 2.79× faster |
| integer operator.bitwise or | 3 elements, int64 | 437.4 | 156.6 | 2.79× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,192.6 | 784.2 | 2.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,614.5 | 935.0 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,345.0 | 481.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,449.5 | 517.5 | 2.80× faster |
| Output reuse: clip | 8 × 3, float64 | 1,807.3 | 644.8 | 2.80× faster |
| Output reuse: stack | 8 × 3, float64 | 2,235.0 | 797.2 | 2.80× faster |
| Arguments: unique equal nan | 512 elements | 10,793.6 | 3,844.1 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,692.5 | 2,021.0 | 2.82× faster |
| integer operator.power | 1,024 elements, int64 | 2,735.1 | 971.0 | 2.82× faster |
| bitwise not | 3 elements | 368.6 | 130.7 | 2.82× faster |
| fliplr | 3 elements | 345.4 | 122.4 | 2.82× faster |
| positive | 3 elements | 373.0 | 132.1 | 2.82× faster |
| fliplr | 1,024 elements | 344.8 | 122.1 | 2.82× faster |
| vstack | 3 elements | 1,855.7 | 656.9 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,691.5 | 2,014.0 | 2.83× faster |
| bitwise invert | 3 elements | 369.6 | 130.7 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,640.0 | 1,287.0 | 2.83× faster |
| sign | 3 elements | 376.1 | 132.8 | 2.83× faster |
| integer absolute | 3 elements, int64 | 364.0 | 128.5 | 2.83× faster |
| integer abs | 3 elements, int64 | 364.1 | 128.5 | 2.83× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,483.0 | 10,045.5 | 2.84× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,537.5 | 4,399.0 | 2.85× faster |
| integer minimum | 3 elements, int64 | 408.1 | 142.7 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,168.0 | 1,455.5 | 2.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,373.5 | 4,663.5 | 2.87× faster |
| integer positive | 3 elements, int64 | 380.6 | 132.4 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,570.5 | 1,587.0 | 2.88× faster |
| broadcast arrays | 1,024 elements | 1,048.3 | 363.9 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,497.5 | 1,560.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,328.5 | 2,195.0 | 2.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 715.0 | 247.5 | 2.89× faster |
| count nonzero | 3 elements | 282.2 | 97.5 | 2.89× faster |
| broadcast arrays | 3 elements | 1,055.2 | 364.1 | 2.90× faster |
| integer divide | 3 elements, int64 | 853.4 | 294.3 | 2.90× faster |
| logical not | 3 elements | 379.2 | 130.7 | 2.90× faster |
| integer operator.invert | 3 elements, int64 | 388.3 | 133.8 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,392.0 | 479.5 | 2.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 582.2 | 200.4 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,727.0 | 1,282.5 | 2.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,214.0 | 417.7 | 2.91× faster |
| linspace: dtype=bool | 512 samples | 6,310.2 | 2,168.5 | 2.91× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,520.5 | 5,331.5 | 2.91× faster |
| Arguments: index range | 512 × 3, float64 | 27,080.2 | 9,295.5 | 2.91× faster |
| integer maximum | 3 elements, int64 | 411.1 | 140.9 | 2.92× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,944.0 | 5,113.0 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 375.7 | 128.5 | 2.92× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,790.0 | 612.0 | 2.92× faster |
| integer true divide | 3 elements, int64 | 859.9 | 293.8 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,453.0 | 495.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,413.0 | 481.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,364.0 | 463.0 | 2.95× faster |
| array equiv | 3 elements | 1,490.8 | 505.9 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,538.0 | 4,589.5 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,413.5 | 479.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,516.0 | 2,207.5 | 2.95× faster |
| in-place floor divide | 3 elements | 958.0 | 324.5 | 2.95× faster |
| eye | 2 × 2 | 988.2 | 334.6 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,957.0 | 1,678.0 | 2.95× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,164.0 | 732.5 | 2.95× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,733.5 | 5,317.0 | 2.96× faster |
| integer operator.add | 3 elements, int64 | 434.6 | 146.8 | 2.96× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,297.2 | 3,138.7 | 2.96× faster |
| distance | 1,024 elements | 2,209.9 | 744.8 | 2.97× faster |
| reshape | 3 elements | 689.4 | 232.2 | 2.97× faster |
| integer operator.subtract | 3 elements, int64 | 434.2 | 146.1 | 2.97× faster |
| integer negative | 3 elements, int64 | 388.2 | 130.6 | 2.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,947.5 | 1,663.5 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,344.0 | 1,459.0 | 2.98× faster |
| Output reuse: radians | 512 × 3, float64 | 2,398.1 | 804.0 | 2.98× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,095.0 | 10,085.5 | 2.98× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,484.5 | 1,502.0 | 2.99× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,893.5 | 1,302.5 | 2.99× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,177.8 | 727.2 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,901.5 | 1,301.5 | 3.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,492.5 | 1,828.9 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,902.0 | 1,299.0 | 3.00× faster |
| isposinf | 1,024 elements | 2,157.3 | 717.9 | 3.01× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,866.5 | 1,286.5 | 3.01× faster |
| integer operator.multiply | 3 elements, int64 | 441.7 | 146.8 | 3.01× faster |
| diag | 32 elements | 1,350.6 | 448.5 | 3.01× faster |
| Array method: prod | 3 elements | 640.4 | 212.3 | 3.02× faster |
| flatnonzero | 3 elements | 887.9 | 294.0 | 3.02× faster |
| stack | 1,024 elements | 2,624.9 | 868.8 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,467.5 | 483.5 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,409.0 | 463.0 | 3.04× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,494.7 | 490.2 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,967.5 | 1,300.5 | 3.05× faster |
| trace | 32 × 32 | 1,003.2 | 328.6 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,414.5 | 1,442.5 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,662.5 | 1,523.0 | 3.06× faster |
| integer positive | 1,024 elements, int64 | 615.2 | 200.9 | 3.06× faster |
| operator.matmul | 1,024 elements | 905.5 | 295.7 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,598.5 | 1,827.5 | 3.06× faster |
| bool | scalar 1,024 | 255.2 | 83.3 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,002.5 | 1,305.5 | 3.07× faster |
| bool | scalar 3 | 255.1 | 83.0 | 3.07× faster |
| in-place power | 3 elements | 494.5 | 160.5 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 639.5 | 207.1 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,879.0 | 1,256.0 | 3.09× faster |
| sqrt | 3 elements | 366.0 | 118.5 | 3.09× faster |
| array equal | 3 elements | 1,256.5 | 406.3 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,086.0 | 1,320.0 | 3.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,503.0 | 485.0 | 3.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,879.2 | 606.2 | 3.10× faster |
| integer operator.true divide | 3 elements, int64 | 875.9 | 282.4 | 3.10× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,066.4 | 343.7 | 3.10× faster |
| 2D vector absolute value | pre-existing rows | 377.7 | 121.7 | 3.10× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,100.9 | 998.9 | 3.10× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,996.0 | 4,815.5 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,959.5 | 1,269.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,048.5 | 1,293.0 | 3.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 644.0 | 205.4 | 3.14× faster |
| squared length | 1,024 elements | 718.3 | 229.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,374.0 | 1,391.0 | 3.14× faster |
| absolute | 3 elements | 382.2 | 121.5 | 3.15× faster |
| Arguments: searchsorted right | 512 elements | 948.5 | 301.5 | 3.15× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,990.6 | 632.3 | 3.15× faster |
| integer operator.positive | 3 elements, int64 | 388.5 | 123.3 | 3.15× faster |
| abs | 3 elements | 382.6 | 121.4 | 3.15× faster |
| 2D vector unary plus | pre-existing rows | 389.4 | 123.3 | 3.16× faster |
| linspace: retstep=True | 512 samples | 5,335.6 | 1,688.6 | 3.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,389.0 | 439.5 | 3.16× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 819.0 | 259.0 | 3.16× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.7 | 116.2 | 3.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 643.1 | 202.9 | 3.17× faster |
| trace | 1 × 3 | 990.4 | 311.6 | 3.18× faster |
| Array method: max | 3 elements | 527.9 | 166.0 | 3.18× faster |
| integer operator.absolute | 3 elements, int64 | 384.0 | 120.7 | 3.18× faster |
| all | 1,024 elements | 2,020.8 | 634.9 | 3.18× faster |
| Array method: min | 3 elements | 537.4 | 168.7 | 3.19× faster |
| 3D vector unary plus | pre-existing rows | 393.0 | 123.3 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,661.5 | 3,656.5 | 3.19× faster |
| integer operator.negative | 3 elements, int64 | 392.3 | 123.0 | 3.19× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 648.0 | 203.1 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,537.0 | 1,420.5 | 3.19× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,216.6 | 2,258.2 | 3.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,908.9 | 595.8 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,523.5 | 1,411.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,774.5 | 3,672.0 | 3.21× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,505.5 | 1,405.0 | 3.21× faster |
| negative | 3 elements | 382.3 | 119.1 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,491.0 | 1,397.5 | 3.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,425.0 | 443.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,757.5 | 3,964.5 | 3.22× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,374.5 | 427.0 | 3.22× faster |
| std | 1,024 elements | 13,392.7 | 4,151.7 | 3.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,984.5 | 1,230.5 | 3.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,916.7 | 590.7 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,642.5 | 3,586.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,737.0 | 3,916.5 | 3.25× faster |
| full | 1,024 elements | 962.3 | 295.8 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,522.5 | 1,390.0 | 3.25× faster |
| Output reuse: not equal | 8 × 3, float64 | 635.9 | 195.4 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,470.5 | 1,372.5 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,205.5 | 1,291.0 | 3.26× faster |
| moveaxis | 1 × 3 | 2,065.1 | 632.2 | 3.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,179.0 | 666.5 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,295.0 | 1,312.5 | 3.27× faster |
| Output reuse: copysign | 8 × 3, float64 | 623.7 | 189.6 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,503.5 | 1,368.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,612.0 | 3,827.5 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,835.5 | 1,164.0 | 3.30× faster |
| Output reuse: greater | 8 × 3, float64 | 628.1 | 190.6 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,825.0 | 3,584.5 | 3.30× faster |
| Output reuse: equal | 8 × 3, float64 | 630.6 | 190.6 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,755.5 | 3,848.5 | 3.31× faster |
| deg2rad | 1,024 elements | 1,784.1 | 538.2 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,442.5 | 435.0 | 3.32× faster |
| integer operator.positive | 1,024 elements, int64 | 639.8 | 192.9 | 3.32× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,474.2 | 444.1 | 3.32× faster |
| Output reuse: less | 8 × 3, float64 | 629.0 | 189.4 | 3.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,622.9 | 1,089.3 | 3.33× faster |
| diff | 3 elements | 1,739.1 | 522.2 | 3.33× faster |
| radians | 1,024 elements | 1,787.2 | 536.4 | 3.33× faster |
| cumsum | 1,024 elements | 3,890.8 | 1,167.0 | 3.33× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,515.6 | 454.5 | 3.33× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,917.9 | 575.0 | 3.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 631.2 | 189.2 | 3.34× faster |
| eye | 32 × 32 | 1,425.3 | 426.8 | 3.34× faster |
| Array protocol: contains | 1,024 int64 elements | 1,834.2 | 548.3 | 3.35× faster |
| moveaxis | 16 × 64 | 2,111.5 | 630.5 | 3.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 629.8 | 187.9 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 1,310.0 | 3.36× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,267.0 | 377.5 | 3.36× faster |
| Output reuse: argmin | 8 × 3, float64 | 892.2 | 265.0 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,976.7 | 883.0 | 3.37× faster |
| Array method: sum | 1,024 elements | 776.7 | 230.2 | 3.37× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,506.1 | 444.8 | 3.39× faster |
| nanmax | 1,024 elements, finite/NaN | 2,757.0 | 811.3 | 3.40× faster |
| full like | 1,024 elements | 1,163.8 | 342.3 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,487.0 | 3,378.0 | 3.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,598.8 | 1,057.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,116.5 | 915.3 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,019.5 | 3,522.5 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,435.0 | 420.5 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,741.5 | 3,439.5 | 3.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,132.0 | 1,208.5 | 3.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,426.0 | 415.5 | 3.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,035.7 | 884.5 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,169.5 | 3,252.5 | 3.43× faster |
| stack | 3 elements | 1,849.9 | 537.4 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,251.5 | 3,268.5 | 3.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,145.5 | 332.5 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,470.5 | 1,296.5 | 3.45× faster |
| in-place bitwise and | 1,024 elements | 1,226.5 | 354.5 | 3.46× faster |
| in-place bitwise or | 1,024 elements | 1,249.0 | 361.0 | 3.46× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,116.9 | 1,767.8 | 3.46× faster |
| nanmin | 1,024 elements, finite/NaN | 2,792.7 | 805.8 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 895.3 | 257.5 | 3.48× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,465.0 | 421.0 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,048.0 | 3,456.0 | 3.49× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,472.5 | 422.0 | 3.49× faster |
| rollaxis | 16 × 64 | 608.4 | 173.9 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,215.0 | 3,205.5 | 3.50× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,543.1 | 724.2 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,988.5 | 1,420.5 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,803.0 | 3,928.5 | 3.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,324.5 | 1,800.0 | 3.51× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,308.0 | 372.0 | 3.52× faster |
| in-place bitwise xor | 1,024 elements | 1,248.5 | 355.0 | 3.52× faster |
| rollaxis | 1 × 3 | 609.9 | 173.3 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,122.5 | 3,442.5 | 3.52× faster |
| Array method: any | 3 elements | 1,232.1 | 349.4 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,665.0 | 3,305.5 | 3.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,311.0 | 1,788.0 | 3.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,420.5 | 685.2 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,476.0 | 1,264.0 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,769.5 | 3,887.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,333.0 | 3,190.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,686.0 | 1,318.5 | 3.55× faster |
| outer | 1,024 elements | 12,324.7 | 3,467.5 | 3.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,050.5 | 576.5 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,904.0 | 3,907.0 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,981.5 | 1,118.5 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,066.5 | 1,422.5 | 3.56× faster |
| ix  | 1,024 elements | 1,903.2 | 533.9 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,016.5 | 3,931.5 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,257.5 | 1,191.0 | 3.57× faster |
| cross | 1,024 × 3 | 22,889.5 | 6,400.5 | 3.58× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,266.3 | 911.9 | 3.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,932.5 | 1,097.5 | 3.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,669.0 | 1,302.5 | 3.58× faster |
| int64 | scalar 3 | 291.8 | 81.3 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,740.0 | 1,042.0 | 3.59× faster |
| intp | scalar 3 | 291.5 | 81.2 | 3.59× faster |
| intp | scalar 1,024 | 291.6 | 81.2 | 3.59× faster |
| Output reuse: sum | 512 × 3, float64 | 8,806.7 | 2,446.7 | 3.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,078.7 | 577.5 | 3.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,752.5 | 1,319.5 | 3.60× faster |
| 3D vector negation | pre-existing rows | 403.6 | 111.9 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,191.5 | 329.5 | 3.62× faster |
| ix  | 3 elements | 1,867.6 | 516.4 | 3.62× faster |
| 2D vector negation | pre-existing rows | 403.5 | 111.5 | 3.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,486.5 | 687.0 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,325.0 | 1,194.5 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,441.5 | 674.0 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,618.9 | 997.6 | 3.63× faster |
| int64 | scalar 1,024 | 291.9 | 80.4 | 3.63× faster |
| hstack | 1,024 elements | 1,918.3 | 527.1 | 3.64× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,908.5 | 1,345.5 | 3.65× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,580.0 | 1,523.5 | 3.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,201.5 | 601.0 | 3.66× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,397.0 | 654.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,504.0 | 1,498.5 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,801.0 | 1,577.0 | 3.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,851.5 | 1,047.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,103.0 | 3,013.0 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 891.8 | 241.8 | 3.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,320.5 | 629.0 | 3.69× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,339.0 | 634.0 | 3.69× faster |
| degrees | 1,024 elements | 1,777.4 | 479.2 | 3.71× faster |
| 2D vector addition | indexed row, tuple as left operand | 906.3 | 243.9 | 3.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,383.0 | 641.0 | 3.72× faster |
| rad2deg | 1,024 elements | 1,783.1 | 478.4 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,692.0 | 1,526.5 | 3.73× faster |
| argwhere | 1,024 elements | 5,148.5 | 1,379.9 | 3.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,363.0 | 2,505.9 | 3.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,204.5 | 589.5 | 3.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,065.1 | 6,968.3 | 3.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,647.9 | 975.2 | 3.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,943.0 | 1,310.0 | 3.77× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,149.0 | 568.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,402.5 | 370.5 | 3.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,373.0 | 625.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,443.0 | 643.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,506.0 | 659.5 | 3.80× faster |
| linspace: endpoint=False | 512 samples | 4,737.4 | 1,244.2 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,571.5 | 1,463.0 | 3.81× faster |
| Arguments: index range | 8 × 3, float64 | 2,304.3 | 604.9 | 3.81× faster |
| copysign | 1,024 elements | 2,077.6 | 545.2 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 894.8 | 234.6 | 3.81× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,231.0 | 583.5 | 3.82× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,392.5 | 625.0 | 3.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,538.0 | 1,444.0 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,197.5 | 3,438.0 | 3.84× faster |
| expand dims | 3 elements | 1,259.8 | 327.8 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 918.4 | 238.5 | 3.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,429.0 | 628.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,439.0 | 630.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,323.5 | 600.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,417.5 | 624.0 | 3.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,345.0 | 1,379.5 | 3.87× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,168.0 | 558.0 | 3.89× faster |
| identity | 2 × 2 | 1,394.9 | 358.8 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,186.0 | 305.0 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,376.5 | 3,439.5 | 3.89× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,377.0 | 353.0 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,368.0 | 607.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,464.5 | 631.5 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,314.0 | 592.5 | 3.91× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,174.5 | 556.0 | 3.91× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,427.5 | 620.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,435.0 | 3,427.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 1,087.1 | 277.2 | 3.92× faster |
| expand dims | 1,024 elements | 1,284.6 | 327.4 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,639.0 | 1,690.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,298.0 | 3,384.5 | 3.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,360.5 | 600.5 | 3.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,883.0 | 1,240.5 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,303.5 | 2,871.5 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,351.0 | 1,357.5 | 3.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,467.5 | 625.5 | 3.94× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,283.5 | 578.0 | 3.95× faster |
| broadcast shapes | 3 elements | 1,096.6 | 277.2 | 3.96× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,155.0 | 544.5 | 3.96× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,334.5 | 588.5 | 3.97× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,144.5 | 1,296.5 | 3.97× faster |
| ravel multi index | 3 elements | 1,058.4 | 266.7 | 3.97× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,529.5 | 637.0 | 3.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,169.0 | 546.0 | 3.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,143.5 | 539.0 | 3.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,487.0 | 625.0 | 3.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,419.5 | 1,361.5 | 3.98× faster |
| full like | 3 elements | 858.5 | 215.3 | 3.99× faster |
| Array protocol: iter | 3 int64 elements | 615.6 | 154.2 | 3.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,077.0 | 518.0 | 4.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,415.5 | 601.5 | 4.02× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,273.0 | 565.0 | 4.02× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 920.9 | 228.8 | 4.02× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,278.5 | 565.5 | 4.03× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,250.5 | 558.0 | 4.03× faster |
| Output reuse: positive | 512 × 3, float64 | 1,231.7 | 305.3 | 4.03× faster |
| identity | 32 × 32 | 1,818.7 | 450.4 | 4.04× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,366.5 | 586.0 | 4.04× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,546.5 | 630.0 | 4.04× faster |
| logical and | 3 elements | 1,046.9 | 258.9 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 883.1 | 218.3 | 4.05× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,555.0 | 384.0 | 4.05× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,005.6 | 3,206.5 | 4.06× faster |
| 2D vector addition | indexed row, tuple as right operand | 907.5 | 223.4 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,291.0 | 317.5 | 4.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,448.0 | 602.0 | 4.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,318.0 | 569.0 | 4.07× faster |
| Output reuse: std | 512 × 3, float64 | 29,602.8 | 7,259.3 | 4.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,436.0 | 597.0 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,165.5 | 530.5 | 4.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,304.5 | 563.5 | 4.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,431.5 | 594.0 | 4.09× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,395.5 | 585.0 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,144.1 | 279.1 | 4.10× faster |
| unique: return index | 512 elements | 14,713.1 | 3,583.4 | 4.11× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,792.3 | 436.2 | 4.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,232.0 | 543.0 | 4.11× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,683.0 | 409.3 | 4.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,304.0 | 557.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,315.0 | 560.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,397.0 | 579.5 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,390.0 | 577.5 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,189.5 | 529.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,446.5 | 591.0 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 919.5 | 221.9 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,545.5 | 613.0 | 4.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,332.5 | 561.5 | 4.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,385.0 | 574.0 | 4.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,385.0 | 574.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,283.5 | 549.5 | 4.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 581.5 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,425.5 | 583.5 | 4.16× faster |
| Output reuse: var | 512 × 3, float64 | 28,702.5 | 6,900.1 | 4.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,835.0 | 1,402.5 | 4.16× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,499.0 | 600.5 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,779.0 | 667.5 | 4.16× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,361.5 | 566.5 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 897.6 | 215.2 | 4.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,361.5 | 565.5 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,203.1 | 288.1 | 4.18× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,292.0 | 548.5 | 4.18× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,602.0 | 622.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,420.5 | 578.0 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 928.3 | 221.6 | 4.19× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,174.0 | 280.1 | 4.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,193.0 | 522.0 | 4.20× faster |
| inner | 1,024 elements | 2,445.5 | 581.5 | 4.21× faster |
| 3D vector addition | indexed row, tuple as right operand | 939.6 | 223.3 | 4.21× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,307.0 | 310.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,436.5 | 577.5 | 4.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,367.0 | 560.0 | 4.23× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,323.5 | 549.5 | 4.23× faster |
| Arguments: std correction | 512 × 3, float64 | 29,624.2 | 7,005.0 | 4.23× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,196.5 | 519.0 | 4.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,100.7 | 7,104.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,328.5 | 548.5 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,595.0 | 611.0 | 4.25× faster |
| Array method: any | 1,024 elements | 1,495.0 | 352.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,083.0 | 490.0 | 4.25× faster |
| Arguments: var correction | 512 × 3, float64 | 28,669.6 | 6,734.8 | 4.26× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,451.5 | 575.5 | 4.26× faster |
| ones | 1,024 elements | 1,093.8 | 256.7 | 4.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,555.5 | 1,302.5 | 4.27× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,479.0 | 581.0 | 4.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,445.0 | 573.0 | 4.27× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,951.6 | 6,776.0 | 4.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,750.7 | 409.5 | 4.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,651.0 | 1,087.5 | 4.28× faster |
| repeat | 3 elements | 849.0 | 198.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,269.0 | 530.5 | 4.28× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,830.5 | 6,732.3 | 4.28× faster |
| 3D vector addition | indexed row, tuple as left operand | 956.4 | 222.7 | 4.29× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 953.7 | 221.8 | 4.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,059.8 | 6,988.7 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,422.5 | 1,258.0 | 4.31× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,231.0 | 285.5 | 4.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,236.0 | 286.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,285.5 | 529.5 | 4.32× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,337.5 | 541.5 | 4.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,518.5 | 583.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,387.5 | 551.5 | 4.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,448.5 | 565.5 | 4.33× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 934.6 | 215.8 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,191.0 | 505.5 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,301.5 | 530.5 | 4.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,278.5 | 1,446.5 | 4.34× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,470.5 | 568.5 | 4.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,339.0 | 537.5 | 4.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,459.5 | 565.0 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,285.0 | 523.5 | 4.36× faster |
| full | 3 elements | 724.2 | 165.5 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,363.0 | 540.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,421.5 | 553.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,574.5 | 1,044.5 | 4.38× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,803.9 | 411.8 | 4.38× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,009.1 | 686.9 | 4.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.0 | 546.5 | 4.38× faster |
| determinant | 32 × 32 | 9,544.9 | 2,176.5 | 4.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 918.7 | 209.3 | 4.39× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,837.5 | 644.5 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,226.5 | 1,186.0 | 4.41× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,537.3 | 1,709.6 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,599.0 | 1,269.5 | 4.41× faster |
| linalg.det | 32 × 32 | 9,576.3 | 2,170.6 | 4.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,392.0 | 542.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,352.0 | 532.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,217.0 | 1,179.5 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,256.0 | 510.0 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,326.5 | 523.5 | 4.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,445.0 | 550.0 | 4.45× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,327.5 | 523.0 | 4.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,293.5 | 515.0 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,334.0 | 522.5 | 4.47× faster |
| ravel multi index | 1,024 elements | 5,764.7 | 1,289.9 | 4.47× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,254.5 | 2,069.6 | 4.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.5 | 1,204.0 | 4.49× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,474.0 | 551.5 | 4.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,457.1 | 770.4 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,194.5 | 489.0 | 4.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,367.3 | 749.7 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,473.0 | 550.5 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,079.0 | 240.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,578.5 | 1,240.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,517.0 | 559.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,587.5 | 1,242.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,615.0 | 581.0 | 4.50× faster |
| positive | 1,024 elements | 857.8 | 190.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 536.5 | 4.51× faster |
| vecdot | 3 elements | 701.0 | 155.6 | 4.51× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,391.0 | 530.5 | 4.51× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,078.9 | 1,125.6 | 4.51× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,067.8 | 1,122.1 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,388.5 | 528.5 | 4.52× faster |
| meshgrid | two 32-element vectors | 12,421.7 | 2,748.5 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,515.5 | 556.5 | 4.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,348.5 | 1,402.5 | 4.53× faster |
| where | 3 elements | 781.3 | 172.2 | 4.54× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,433.0 | 536.0 | 4.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,571.5 | 566.5 | 4.54× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,427.0 | 534.5 | 4.54× faster |
| fabs | 1,024 elements | 1,770.8 | 389.8 | 4.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,209.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,280.5 | 1,157.0 | 4.56× faster |
| 2D vector addition | existing row, tuple as left operand | 731.7 | 160.3 | 4.56× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 928.7 | 202.8 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,544.5 | 555.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,490.0 | 542.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,277.0 | 1,149.5 | 4.59× faster |
| broadcast to | 3 elements | 2,169.9 | 472.5 | 4.59× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,491.5 | 542.0 | 4.60× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,200.5 | 477.5 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,387.5 | 518.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,357.0 | 1,161.5 | 4.61× faster |
| Output reuse: mean | 512 × 3, float64 | 11,304.3 | 2,447.6 | 4.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,542.5 | 550.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,446.5 | 529.5 | 4.62× faster |
| broadcast to | 1,024 elements | 2,187.3 | 473.4 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,306.5 | 497.5 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,357.0 | 508.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,419.0 | 519.5 | 4.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,924.3 | 627.9 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,604.5 | 558.5 | 4.66× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,471.2 | 529.3 | 4.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,360.6 | 719.3 | 4.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,814.0 | 6,166.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,907.0 | 1,049.0 | 4.68× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,337.0 | 499.5 | 4.68× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,449.0 | 522.0 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,115.0 | 237.5 | 4.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,953.9 | 629.1 | 4.70× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,142.6 | 2,148.9 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,221.0 | 1,104.5 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,125.0 | 237.5 | 4.74× faster |
| ones like | 1,024 elements | 1,385.5 | 292.2 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,121.5 | 236.5 | 4.74× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,828.5 | 6,078.5 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,287.0 | 482.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,346.5 | 494.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,629.0 | 554.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,299.0 | 483.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,316.0 | 1,115.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,856.0 | 1,017.5 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,527.0 | 529.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,565.5 | 1,165.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,542.0 | 1,159.0 | 4.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,635.6 | 551.0 | 4.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,856.2 | 387.9 | 4.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,528.2 | 528.0 | 4.79× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,144.5 | 239.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,982.5 | 1,039.5 | 4.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,728.6 | 569.1 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,198.0 | 1,079.5 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,152.5 | 238.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,562.0 | 529.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,476.5 | 511.5 | 4.84× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,945.2 | 813.4 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,426.5 | 500.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,499.5 | 513.5 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,443.0 | 501.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,381.0 | 1,102.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,495.5 | 1,125.5 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,119.0 | 229.0 | 4.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,261.0 | 257.5 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,141.0 | 232.5 | 4.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,451.0 | 700.1 | 4.93× faster |
| 2D vector cross product | pre-existing rows | 444.8 | 90.1 | 4.94× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,258.6 | 1,873.0 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,150.0 | 231.5 | 4.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,824.5 | 968.0 | 4.98× faster |
| Array method: mean | 1,024 elements | 2,263.1 | 454.0 | 4.98× faster |
| matmul | 3 elements | 828.8 | 166.2 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,327.0 | 1,067.5 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,536.5 | 507.5 | 5.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,764.8 | 553.0 | 5.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,514.5 | 1,700.3 | 5.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,249.5 | 249.5 | 5.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 749.0 | 149.3 | 5.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,784.0 | 952.0 | 5.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 733.3 | 145.1 | 5.05× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,229.0 | 243.0 | 5.06× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 745.0 | 147.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,577.5 | 508.5 | 5.07× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 995.5 | 195.5 | 5.09× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,494.5 | 489.5 | 5.10× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,536.5 | 496.0 | 5.11× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 921.0 | 180.0 | 5.12× faster |
| 2D vector addition | existing row, tuple as right operand | 752.1 | 146.2 | 5.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 765.5 | 148.7 | 5.15× faster |
| interp.unordered | 1,024 elements | 61,596.2 | 11,942.5 | 5.16× faster |
| Array method: sum | 3 elements | 538.6 | 104.4 | 5.16× faster |
| 2D vector subtraction | existing row, tuple as right operand | 748.7 | 144.7 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,904.0 | 947.0 | 5.18× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 733.9 | 141.4 | 5.19× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 935.5 | 180.0 | 5.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 777.8 | 148.9 | 5.22× faster |
| nansum | 1,024 elements, finite/NaN | 7,000.2 | 1,339.5 | 5.23× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,432.6 | 464.7 | 5.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,036.5 | 4,781.0 | 5.24× faster |
| outer | 3 elements | 1,817.7 | 346.5 | 5.25× faster |
| Array protocol: repr | 1,024 int64 elements | 30,289.3 | 5,749.0 | 5.27× faster |
| inner | 3 elements | 932.2 | 176.8 | 5.27× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,402.5 | 4,617.5 | 5.28× faster |
| 3D vector subtraction | existing row, tuple as right operand | 768.7 | 144.8 | 5.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 780.5 | 146.9 | 5.31× faster |
| searchsorted | 3 elements | 868.7 | 163.0 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 1,035.5 | 194.2 | 5.33× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,485.2 | 1,026.0 | 5.35× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 958.0 | 179.0 | 5.35× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,929.7 | 732.5 | 5.36× faster |
| integer operator.matmul | 3 elements, int64 | 769.9 | 143.4 | 5.37× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 765.9 | 141.5 | 5.41× faster |
| 3D vector addition | existing row, tuple as right operand | 792.3 | 146.1 | 5.42× faster |
| meshgrid | two 3-element vectors | 10,709.4 | 1,951.9 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,775.0 | 868.0 | 5.50× faster |
| argmax | 3 elements | 917.6 | 166.8 | 5.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 799.4 | 145.1 | 5.51× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,036.8 | 909.8 | 5.54× faster |
| Array method: all | 3 elements | 1,002.4 | 180.5 | 5.55× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,066.5 | 191.5 | 5.57× faster |
| zeros like: dtype=bool | 512 elements | 1,117.2 | 199.6 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 1,034.6 | 184.6 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 1,031.7 | 183.9 | 5.61× faster |
| in-place bitwise xor | 3 elements | 899.5 | 160.0 | 5.62× faster |
| Arguments: interp period | 8 elements | 9,293.9 | 1,632.2 | 5.69× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,024.0 | 179.5 | 5.70× faster |
| in-place bitwise or | 3 elements | 909.0 | 159.0 | 5.72× faster |
| array | 1,024 elements | 30,687.9 | 5,293.9 | 5.80× faster |
| zeros like: dtype=float | 512 elements | 1,260.1 | 217.1 | 5.80× faster |
| zeros like: dtype=int | 512 elements | 1,246.1 | 214.4 | 5.81× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,208.2 | 379.7 | 5.82× faster |
| around | 3 elements | 992.6 | 169.8 | 5.85× faster |
| in-place bitwise and | 3 elements | 912.0 | 156.0 | 5.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,618.8 | 3,866.1 | 5.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,472.5 | 421.5 | 5.87× faster |
| isclose | 1,024 elements | 16,584.5 | 2,816.2 | 5.89× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,448.8 | 11,389.5 | 5.92× faster |
| argmin | 3 elements | 900.8 | 151.9 | 5.93× faster |
| interp.periodic | 3 elements | 9,037.5 | 1,522.9 | 5.93× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,286.3 | 11,383.4 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,504.5 | 416.0 | 6.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,366.9 | 1,384.3 | 6.04× faster |
| operator.matmul | 3 elements | 796.6 | 130.9 | 6.09× faster |
| Array method: mean | 3 elements | 1,954.9 | 319.6 | 6.12× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,584.4 | 258.5 | 6.13× faster |
| tile | 1,024 elements | 2,759.6 | 450.2 | 6.13× faster |
| sum | 1,024 elements | 1,511.7 | 244.1 | 6.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,770.5 | 2,050.9 | 6.23× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,616.2 | 257.1 | 6.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,081.5 | 967.0 | 6.29× faster |
| hstack | 3 elements | 1,184.9 | 188.4 | 6.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,444.0 | 386.0 | 6.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,790.2 | 282.2 | 6.34× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,504.5 | 394.4 | 6.35× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,720.7 | 5,767.2 | 6.37× faster |
| in-place right shift | 3 elements | 912.0 | 143.0 | 6.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,487.8 | 9,633.2 | 6.38× faster |
| argsort | 3 elements, non-monotonic | 1,794.3 | 278.9 | 6.43× faster |
| ptp | 3 elements | 2,002.9 | 310.4 | 6.45× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,254.2 | 652.9 | 6.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,664.5 | 562.0 | 6.52× faster |
| in-place left shift | 3 elements | 941.0 | 144.0 | 6.53× faster |
| take | 3 elements | 2,856.2 | 436.4 | 6.54× faster |
| random.uniform | 3 elements | 1,615.3 | 245.5 | 6.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,530.9 | 9,481.4 | 6.60× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,754.8 | 266.0 | 6.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,205.1 | 635.0 | 6.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,209.5 | 633.8 | 6.64× faster |
| ones like | 3 elements | 1,081.3 | 162.5 | 6.65× faster |
| Output reuse: all | 512 × 3, float64 | 8,302.6 | 1,244.3 | 6.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,362.3 | 649.1 | 6.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,585.0 | 1,704.5 | 6.80× faster |
| zeros like | 1,024 elements | 1,208.3 | 177.7 | 6.80× faster |
| Output reuse: sum | 8 × 3, float64 | 1,828.8 | 268.5 | 6.81× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,235.5 | 326.5 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,924.5 | 570.5 | 6.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,410.0 | 350.0 | 6.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,840.0 | 557.5 | 6.89× faster |
| Output reuse: amin | 512 × 3, float64 | 18,760.9 | 2,643.9 | 7.10× faster |
| cumsum | 3 elements | 1,289.3 | 181.2 | 7.12× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,907.2 | 1,242.4 | 7.17× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,028.1 | 4,466.3 | 7.17× faster |
| ones | 3 elements | 781.1 | 108.5 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,380.5 | 330.5 | 7.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,479.5 | 342.5 | 7.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,436.0 | 332.5 | 7.33× faster |
| Arguments: unique options | 512 elements | 31,582.7 | 4,305.2 | 7.34× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,334.5 | 318.0 | 7.34× faster |
| Output reuse: prod | 8 × 3, float64 | 1,799.7 | 244.4 | 7.36× faster |
| linspace | 1,024 elements | 5,535.2 | 750.5 | 7.38× faster |
| round | 3 elements | 951.5 | 128.9 | 7.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,420.0 | 327.5 | 7.39× faster |
| Output reuse: all | 8 × 3, float64 | 1,828.4 | 246.6 | 7.41× faster |
| indices | 2 × 2 | 2,305.8 | 310.8 | 7.42× faster |
| isneginf | 3 elements | 1,245.4 | 167.7 | 7.43× faster |
| 2D vector dot product | pre-existing rows | 519.0 | 69.4 | 7.48× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,539.7 | 205.8 | 7.48× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,327.5 | 176.8 | 7.51× faster |
| Output reuse: amin | 8 × 3, float64 | 2,038.8 | 270.3 | 7.54× faster |
| linspace: dtype=int64 | 8 samples | 5,684.6 | 751.2 | 7.57× faster |
| Output reuse: any | 8 × 3, float64 | 1,872.8 | 246.6 | 7.59× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,628.5 | 213.4 | 7.63× faster |
| Output reuse: amax | 8 × 3, float64 | 2,008.8 | 263.2 | 7.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,320.0 | 301.5 | 7.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,347.5 | 301.0 | 7.80× faster |
| diagflat | 32 elements | 4,132.9 | 528.8 | 7.82× faster |
| clip | 3 elements | 1,725.0 | 220.7 | 7.82× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,415.8 | 7,472.4 | 7.82× faster |
| dot | 3 elements | 546.9 | 69.9 | 7.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,067.5 | 391.0 | 7.85× faster |
| 3D vector dot product | pre-existing rows | 543.1 | 69.1 | 7.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,288.5 | 290.0 | 7.89× faster |
| zeros like | 3 elements | 921.4 | 116.0 | 7.94× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,807.0 | 601.1 | 8.00× faster |
| Output reuse: amax | 512 × 3, float64 | 18,813.7 | 2,350.3 | 8.00× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,930.7 | 2,466.9 | 8.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,347.0 | 289.0 | 8.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,398.5 | 295.0 | 8.13× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,845.1 | 595.7 | 8.13× faster |
| mean | 1,024 elements | 2,593.6 | 316.0 | 8.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,894.5 | 593.6 | 8.25× faster |
| diagflat | 3 elements | 3,608.7 | 434.1 | 8.31× faster |
| determinant | 3 × 3 | 2,254.0 | 267.3 | 8.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,570.0 | 1,842.5 | 8.45× faster |
| prod | 3 elements | 1,277.3 | 151.1 | 8.45× faster |
| any | 3 elements | 1,839.6 | 215.1 | 8.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,158.0 | 1,771.5 | 8.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,508.2 | 175.5 | 8.59× faster |
| Output reuse: prod | 512 × 3, float64 | 8,550.3 | 994.6 | 8.60× faster |
| linalg.det | 3 × 3 | 2,300.9 | 267.1 | 8.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,458.2 | 978.0 | 8.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,039.5 | 1,737.5 | 8.66× faster |
| unique: return index | 8 elements | 4,772.9 | 550.6 | 8.67× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,959.3 | 566.2 | 8.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,268.5 | 1,742.0 | 8.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,219.0 | 1,735.0 | 8.77× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,256.1 | 6,886.3 | 8.90× faster |
| 2D vector squared length | pre-existing rows | 572.3 | 64.3 | 8.90× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,400.7 | 6,883.6 | 8.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,457.3 | 2,286.4 | 8.95× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,760.9 | 6,824.0 | 9.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,095.2 | 6,849.6 | 9.07× faster |
| cumprod | 3 elements | 1,243.8 | 137.2 | 9.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,069.7 | 2,205.3 | 9.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,189.6 | 2,197.3 | 9.19× faster |
| 3D vector squared length | pre-existing rows | 586.2 | 63.7 | 9.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,839.3 | 199.8 | 9.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,239.5 | 1,653.0 | 9.22× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,938.0 | 2,157.7 | 9.24× faster |
| squared length | 3 elements | 590.1 | 63.8 | 9.25× faster |
| isposinf | 3 elements | 1,571.5 | 169.9 | 9.25× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,572.9 | 169.9 | 9.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,759.0 | 3,295.0 | 9.34× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,658.8 | 175.8 | 9.44× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 29,166.0 | 3,082.5 | 9.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,137.4 | 6,476.7 | 9.75× faster |
| linspace: dtype=float64 | 8 samples | 5,009.0 | 507.5 | 9.87× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,827.0 | 183.4 | 9.96× faster |
| linspace: dtype=bool | 8 samples | 5,296.5 | 529.8 | 10.00× faster |
| allclose | 1,024 elements | 18,964.0 | 1,869.6 | 10.14× faster |
| any | 1,024 elements | 2,195.7 | 215.4 | 10.19× faster |
| amin | 3 elements | 1,225.2 | 119.4 | 10.26× faster |
| linspace: endpoint=False | 8 samples | 3,972.0 | 377.8 | 10.51× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,081.7 | 195.3 | 10.66× faster |
| sum | 3 elements | 1,241.8 | 116.4 | 10.67× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,286.7 | 5,351.6 | 10.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,894.3 | 269.3 | 10.75× faster |
| amax | 3 elements | 1,220.6 | 113.5 | 10.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,696.4 | 5,349.4 | 10.79× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,931.5 | 266.0 | 11.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,660.2 | 5,298.3 | 11.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,852.7 | 347.6 | 11.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,426.6 | 5,431.9 | 11.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,815.5 | 251.8 | 11.18× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,532.2 | 5,387.1 | 11.24× faster |
| linspace: retstep=True | 8 samples | 4,644.4 | 406.9 | 11.41× faster |
| nansum | 3 elements, finite/NaN | 3,432.6 | 299.7 | 11.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,369.8 | 5,344.2 | 11.48× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,986.8 | 343.2 | 11.62× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,382.0 | 5,433.8 | 11.66× faster |
| tile | 3 elements | 2,288.2 | 194.8 | 11.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,819.7 | 5,388.5 | 11.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,840.6 | 1,330.6 | 11.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,938.6 | 5,364.4 | 11.92× faster |
| mean | 3 elements | 2,221.4 | 185.5 | 11.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,711.5 | 1,043.0 | 12.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,504.5 | 1,012.5 | 12.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,428.5 | 1,005.0 | 12.37× faster |
| 3D vector length (norm) | pre-existing rows | 1,043.4 | 83.3 | 12.53× faster |
| roll | 1,024 elements | 6,248.1 | 496.2 | 12.59× faster |
| all | 3 elements | 1,642.8 | 129.3 | 12.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,731.5 | 996.5 | 12.78× faster |
| linalg.norm | 3 elements | 1,043.3 | 81.4 | 12.82× faster |
| Output reuse: any | 512 × 3, float64 | 7,456.3 | 574.0 | 12.99× faster |
| 2D vector length (norm) | pre-existing rows | 1,041.5 | 80.0 | 13.02× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,893.8 | 221.9 | 13.04× faster |
| argwhere | 3 elements | 1,928.4 | 146.6 | 13.15× faster |
| unique: axis=0, return counts | 512 × 2 | 196,498.5 | 14,651.6 | 13.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,750.5 | 1,025.0 | 13.42× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,083.6 | 5,346.6 | 13.48× faster |
| distance | 3 elements | 1,611.7 | 118.8 | 13.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,851.0 | 1,005.0 | 13.78× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,222.8 | 19,678.5 | 13.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,841.0 | 347.5 | 13.93× faster |
| squared distance | 3 elements | 1,052.3 | 75.0 | 14.03× faster |
| 2D vector distance | pre-existing rows | 1,643.1 | 116.7 | 14.08× faster |
| 3D vector squared distance | pre-existing rows | 1,056.8 | 74.8 | 14.13× faster |
| 3D vector distance | pre-existing rows | 1,674.3 | 118.1 | 14.18× faster |
| 2D vector squared distance | pre-existing rows | 1,060.6 | 74.5 | 14.24× faster |
| unique: axis=0, return index | 512 × 2 | 205,702.4 | 14,435.1 | 14.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,666.0 | 949.0 | 14.40× faster |
| random.randint | 3 elements | 4,198.3 | 289.9 | 14.48× faster |
| Output reuse: mean | 8 × 3, float64 | 3,915.0 | 268.0 | 14.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,913.0 | 945.5 | 14.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,670.0 | 312.5 | 14.94× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,086.9 | 15,200.4 | 15.07× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,539.1 | 166.9 | 15.21× faster |
| roll | 3 elements | 5,601.9 | 364.7 | 15.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,964.0 | 763.0 | 15.68× faster |
| normalize | 3 elements | 1,892.0 | 119.2 | 15.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,008.5 | 754.0 | 15.93× faster |
| unravel index | 1,024 elements | 18,031.8 | 1,121.9 | 16.07× faster |
| 3D vector normalization | pre-existing rows | 1,913.0 | 118.5 | 16.14× faster |
| 2D vector normalization | pre-existing rows | 1,896.0 | 116.2 | 16.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,985.5 | 732.5 | 16.36× faster |
| Output reuse: var | 8 × 3, float64 | 9,778.8 | 588.5 | 16.62× faster |
| linspace | 3 elements | 4,259.8 | 250.2 | 17.03× faster |
| nanmin | 3 elements, finite/NaN | 2,358.4 | 137.1 | 17.20× faster |
| nanmax | 3 elements, finite/NaN | 2,377.5 | 138.2 | 17.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,911.5 | 687.0 | 17.34× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,216.9 | 184.7 | 17.42× faster |
| unique: return counts | 8 elements | 8,533.6 | 489.5 | 17.43× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,649.8 | 263.8 | 17.63× faster |
| Output reuse: std | 8 × 3, float64 | 10,444.3 | 592.4 | 17.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,313.5 | 753.0 | 17.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,294.4 | 808.0 | 17.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,361.5 | 729.5 | 18.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,974.5 | 706.0 | 18.38× faster |
| Arguments: unique equal nan | 8 elements | 8,357.0 | 453.3 | 18.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,212.0 | 695.0 | 19.01× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,227.7 | 509.2 | 20.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,437.5 | 563.0 | 20.32× faster |
| Arguments: var correction | 8 × 3, float64 | 9,976.5 | 479.1 | 20.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,086.0 | 522.0 | 21.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,706.3 | 499.1 | 21.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,869.5 | 503.5 | 21.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,470.0 | 519.0 | 22.10× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,056.7 | 445.8 | 22.56× faster |
| Arguments: std correction | 8 × 3, float64 | 10,420.2 | 459.1 | 22.70× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,858.2 | 781.4 | 22.85× faster |
| Array protocol: contains | 3 int64 elements | 1,519.5 | 66.0 | 23.02× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,548.9 | 448.4 | 23.53× faster |
| Arguments: unique options | 8 elements | 17,949.1 | 752.5 | 23.85× faster |
| isclose | 3 elements | 13,156.1 | 506.4 | 25.98× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,878.5 | 491.0 | 26.23× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,804.5 | 484.0 | 26.46× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,331.5 | 516.5 | 27.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,260.0 | 509.0 | 28.02× faster |
| unique | 3 elements | 7,514.0 | 260.9 | 28.80× faster |
| std | 3 elements | 9,448.6 | 289.2 | 32.67× faster |
| allclose | 3 elements | 14,846.4 | 350.8 | 42.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,362.1 | 892.8 | 46.33× faster |
| unique: axis=0, return index | 8 × 2 | 32,175.2 | 665.2 | 48.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,752.2 | 898.7 | 56.47× faster |
| unique: axis=0, return counts | 8 × 2 | 38,140.9 | 658.2 | 57.95× faster |
| 3D vector cross product | pre-existing rows | 14,488.1 | 126.3 | 114.71× faster |
| cross | 3 elements | 14,593.2 | 125.8 | 116.00× faster |
| Array protocol: repr | 3 int64 elements | 19,585.3 | 99.1 | 197.63× faster |
| coplanar | 4 points | 20,175.9 | 69.1 | 291.98× faster |
| coplanar | 1,024 points | 1,112,542.1 | 1,703.0 | 653.28× faster |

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
