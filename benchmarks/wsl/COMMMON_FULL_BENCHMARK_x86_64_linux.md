# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 19:44 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1931/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.75× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| floor **NumPy wins** | 1,024 elements | 664.5 | 1,944.4 | 2.93× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 880.0 | 2,440.1 | 2.77× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 920.0 | 2,530.1 | 2.75× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 910.0 | 2,440.1 | 2.68× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 900.0 | 2,410.1 | 2.68× slower |
| ceil **NumPy wins** | 1,024 elements | 669.6 | 1,633.7 | 2.44× slower |
| trunc **NumPy wins** | 1,024 elements | 762.0 | 1,769.6 | 2.32× slower |
| rint **NumPy wins** | 1,024 elements | 719.0 | 1,624.1 | 2.26× slower |
| fmin.different **NumPy wins** | 1,024 elements | 737.5 | 1,190.5 | 1.61× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,505.4 | 20,720.7 | 1.53× slower |
| isnan **NumPy wins** | 1,024 elements | 599.0 | 895.5 | 1.49× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,825.4 | 18,350.6 | 1.43× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,990.1 | 2,840.1 | 1.43× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,380.4 | 16,080.6 | 1.41× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 777.0 | 1,086.1 | 1.40× slower |
| fmin **NumPy wins** | 1,024 elements | 856.0 | 1,196.0 | 1.40× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,540.0 | 2,080.1 | 1.35× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,670.1 | 2,190.1 | 1.31× slower |
| fmax **NumPy wins** | 1,024 elements | 889.0 | 1,151.0 | 1.29× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 801.0 | 1,007.1 | 1.26× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 3,000.0 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 19,601.0 | 24,101.0 | 1.23× slower |
| maximum **NumPy wins** | 1,024 elements | 781.1 | 960.1 | 1.23× slower |
| minimum **NumPy wins** | 1,024 elements | 792.7 | 964.7 | 1.22× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,701.0 | 21,500.5 | 1.21× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,901.0 | 20,450.5 | 1.21× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 737.3 | 890.2 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 20,600.0 | 24,101.0 | 1.17× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,044.2 | 7,021.2 | 1.16× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 947.5 | 1,098.9 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,600.5 | 23,801.0 | 1.16× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,201.0 | 20,950.5 | 1.15× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,401.0 | 20,000.5 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 20,801.0 | 23,901.0 | 1.15× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 25,101.0 | 28,801.0 | 1.15× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 772.1 | 880.5 | 1.14× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 782.6 | 892.0 | 1.14× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 786.3 | 895.0 | 1.14× slower |
| right shift **NumPy wins** | 1,024 elements | 882.0 | 1,003.3 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,001.0 | 20,401.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,201.0 | 28,551.0 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,901.0 | 21,400.0 | 1.13× slower |
| argmax **NumPy wins** | 1,024 elements | 1,567.5 | 1,774.6 | 1.13× slower |
| vecdot **NumPy wins** | 1,024 elements | 845.5 | 952.5 | 1.13× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 778.7 | 872.6 | 1.12× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 932.5 | 1,041.6 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,901.0 | 19,901.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 26,001.0 | 28,901.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,900.5 | 21,001.0 | 1.11× slower |
| argmin **NumPy wins** | 1,024 elements | 1,626.6 | 1,804.6 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,000.5 | 28,501.0 | 1.10× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,805.6 | 18,345.7 | 1.09× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,690.1 | 1,790.1 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.5 | 125.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,540.1 | 1,585.1 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 120.5 | 124.0 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 28,706.0 | 29,206.0 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 54,952.0 | 55,852.0 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,621.9 | 1,639.9 | 1.01× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 55,452.0 | 55,902.0 | 1.01× slower |
| bincount **NumPy wins** | 1,024 elements | 1,309.0 | 1,315.0 | 1.00× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 26,701.0 | 26,801.0 | 1.00× slower |
| isinf **NumPy wins** | 1,024 elements | 683.5 | 686.0 | 1.00× slower |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,900.0 | same speed |
| Array protocol: len | 3 int64 elements | 80.8 | 80.7 | 1.00× faster |
| logical xor | 1,024 elements | 1,612.4 | 1,602.9 | 1.01× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,075.4 | 11,980.4 | 1.01× faster |
| arcsinh | 1,024 elements | 18,148.1 | 17,964.6 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 81.4 | 80.2 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 36,901.5 | 36,301.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 27,251.0 | 26,801.0 | 1.02× faster |
| isfinite | 1,024 elements | 684.0 | 671.5 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 21,810.8 | 21,265.7 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,001.0 | 18,501.0 | 1.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,565.6 | 17,035.6 | 1.03× faster |
| integer equal | 1,024 elements, int64 | 662.3 | 639.9 | 1.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,205.3 | 8,880.3 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,201.0 | 21,400.5 | 1.04× faster |
| true divide | 1,024 elements | 972.1 | 936.9 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 129,580.0 | 124,779.3 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 37,601.0 | 36,202.0 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 9,210.3 | 8,855.3 | 1.04× faster |
| integer not equal | 1,024 elements, int64 | 691.3 | 663.4 | 1.04× faster |
| sinh | 1,024 elements | 11,614.9 | 11,130.4 | 1.04× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.5 | 3,450.0 | 1.04× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,390.1 | 2,290.1 | 1.04× faster |
| exp | 1,024 elements | 5,548.7 | 5,316.2 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 430.3 | 412.0 | 1.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.5 | 4,500.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,001.0 | 20,101.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,501.0 | 19,601.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 24,496.8 | 23,393.8 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,000.0 | 1.05× faster |
| Array method: tolist | 3 elements | 203.3 | 193.5 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,460.7 | 20,420.7 | 1.05× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,059.9 | 2,903.8 | 1.05× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,985.2 | 4,730.2 | 1.05× faster |
| divide | 1,024 elements | 1,145.5 | 1,086.7 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,701.0 | 21,501.0 | 1.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,875.3 | 8,380.3 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,701.0 | 18,600.0 | 1.06× faster |
| arctan | 1,024 elements | 6,376.2 | 6,002.2 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,700.5 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 4,600.0 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,500.0 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,501.0 | 19,201.0 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 109,897.8 | 102,926.6 | 1.07× faster |
| Array method: tobytes | 3 elements | 159.3 | 149.1 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,100.5 | 16,000.5 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,550.5 | 19,201.0 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,595.3 | 8,940.3 | 1.07× faster |
| Array method: transpose | 3 elements | 319.0 | 296.0 | 1.08× faster |
| divmod | 1,024 elements | 10,556.4 | 9,768.8 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,590.2 | 7,015.2 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| power | 1,024 elements | 14,472.5 | 13,356.5 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,800.0 | 15,501.0 | 1.08× faster |
| log1p | 1,024 elements | 7,055.7 | 6,504.7 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,495.3 | 7,830.3 | 1.08× faster |
| operator.left shift | 1,024 elements | 825.8 | 760.4 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 16,001.0 | 1.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 21,000.0 | 19,301.0 | 1.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 610.0 | 560.0 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| arcsin | 1,024 elements | 6,637.7 | 6,083.7 | 1.09× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,460.3 | 9,585.3 | 1.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 760.0 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,001.0 | 18,300.5 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 716.0 | 654.6 | 1.09× faster |
| pow | 1,024 elements | 14,634.0 | 13,354.4 | 1.10× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.0 | 410.0 | 1.10× faster |
| log10 | 1,024 elements | 9,075.3 | 8,266.3 | 1.10× faster |
| arctan2 | 1,024 elements | 16,704.6 | 15,196.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 25,101.0 | 22,801.0 | 1.10× faster |
| expm1 | 1,024 elements | 5,653.7 | 5,116.7 | 1.10× faster |
| left shift | 1,024 elements | 798.6 | 721.1 | 1.11× faster |
| random.uniform | 1,024 elements | 7,988.8 | 7,213.2 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 19,901.0 | 17,950.5 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| logical not | 1,024 elements | 1,119.8 | 1,004.3 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 11,435.4 | 10,240.3 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| sin | 1,024 elements | 6,952.6 | 6,203.0 | 1.12× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.1 | 490.0 | 1.12× faster |
| Output reuse: log | 512 × 3, float64 | 7,480.3 | 6,655.2 | 1.12× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 14,200.0 | 1.13× faster |
| Output reuse: sinh | 8 × 3, float64 | 680.0 | 600.1 | 1.13× faster |
| Output reuse: cos | 512 × 3, float64 | 8,750.3 | 7,715.2 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.5 | 4,401.0 | 1.14× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 24,801.0 | 21,801.0 | 1.14× faster |
| greater | 1,024 elements | 631.4 | 554.9 | 1.14× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.1 | 605.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 4,900.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 200.0 | 175.0 | 1.14× faster |
| sin out | 512 elements | 4,040.2 | 3,530.1 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,700.5 | 15,450.5 | 1.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 19,400.0 | 16,900.0 | 1.15× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 1,000.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 108,161.2 | 94,006.2 | 1.15× faster |
| Output reuse: less | 512 × 3, float64 | 900.0 | 780.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 325.0 | 281.5 | 1.15× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,760.1 | 1,520.1 | 1.16× faster |
| log | 1,024 elements | 5,385.7 | 4,651.2 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 16,701.0 | 14,400.5 | 1.16× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,501.0 | 14,201.0 | 1.16× faster |
| Output reuse: less equal | 512 × 3, float64 | 910.0 | 780.1 | 1.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 758.2 | 648.9 | 1.17× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.1 | 470.0 | 1.17× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,870.3 | 6,720.2 | 1.17× faster |
| around.decimals | 1,024 elements | 4,544.2 | 3,879.6 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 86,115.0 | 73,446.5 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 880.0 | 750.0 | 1.17× faster |
| not equal | 1,024 elements | 677.1 | 576.8 | 1.17× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 460.0 | 1.17× faster |
| pow | 3 elements | 435.5 | 369.7 | 1.18× faster |
| less equal | 1,024 elements | 658.1 | 558.6 | 1.18× faster |
| around | 1,024 elements | 1,889.1 | 1,603.1 | 1.18× faster |
| Array method: tobytes | 1,024 elements | 280.9 | 237.6 | 1.18× faster |
| Output reuse: equal | 512 × 3, float64 | 900.0 | 760.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 313.0 | 264.0 | 1.19× faster |
| tan | 1,024 elements | 8,838.0 | 7,443.7 | 1.19× faster |
| Output reuse: log | 8 × 3, float64 | 535.0 | 450.0 | 1.19× faster |
| remainder | 1,024 elements | 7,694.3 | 6,414.7 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 17,300.5 | 14,400.0 | 1.20× faster |
| power | 3 elements | 439.9 | 366.1 | 1.20× faster |
| cos | 1,024 elements | 6,722.2 | 5,578.8 | 1.20× faster |
| equal | 1,024 elements | 651.0 | 540.1 | 1.21× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,565.2 | 4,615.2 | 1.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,305.1 | 3,570.1 | 1.21× faster |
| Output reuse: exp | 8 × 3, float64 | 555.1 | 460.0 | 1.21× faster |
| Output reuse: not equal | 512 × 3, float64 | 930.0 | 770.1 | 1.21× faster |
| interp | 1,024 elements | 6,269.2 | 5,181.7 | 1.21× faster |
| less | 1,024 elements | 649.7 | 536.8 | 1.21× faster |
| unique | 1,024 elements | 12,347.9 | 10,169.4 | 1.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,800.0 | 1.21× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| greater equal | 1,024 elements | 696.4 | 571.1 | 1.22× faster |
| log2 | 1,024 elements | 5,869.2 | 4,810.2 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,700.0 | 1.22× faster |
| round.decimals | 1,024 elements | 4,686.7 | 3,832.6 | 1.22× faster |
| Output reuse: greater | 512 × 3, float64 | 930.0 | 760.0 | 1.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.1 | 760.0 | 1.22× faster |
| integer minimum | 1,024 elements, int64 | 937.0 | 764.0 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 430.1 | 350.0 | 1.23× faster |
| Output reuse: arcsin | 8 × 3, float64 | 590.0 | 480.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 267.4 | 217.1 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,130.4 | 9,800.3 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 4,600.0 | 1.24× faster |
| Output reuse: log2 | 8 × 3, float64 | 535.0 | 430.1 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 4,500.5 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 450.0 | 1.24× faster |
| mod | 1,024 elements | 8,016.4 | 6,415.3 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| integer maximum | 1,024 elements, int64 | 909.1 | 724.1 | 1.26× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 227.0 | 180.0 | 1.26× faster |
| Array method: max | 1,024 elements | 925.6 | 733.8 | 1.26× faster |
| remainder | 3 elements | 427.5 | 337.9 | 1.27× faster |
| square | 3 elements | 428.0 | 336.5 | 1.27× faster |
| Output reuse: clip | 512 × 3, float64 | 3,270.2 | 2,560.1 | 1.28× faster |
| floor divide | 1,024 elements | 8,596.5 | 6,725.7 | 1.28× faster |
| mod | 3 elements | 431.4 | 336.2 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,557.9 | 2,765.3 | 1.29× faster |
| Array method: min | 1,024 elements | 913.7 | 708.3 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 4,800.0 | 1.29× faster |
| trunc | 3 elements | 462.0 | 357.5 | 1.29× faster |
| subtract | 1,024 elements | 815.2 | 630.8 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 1,170.1 | 905.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| nvarray | 1,024 elements | 323.9 | 248.6 | 1.30× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,160.2 | 3,940.1 | 1.31× faster |
| Output reuse: floor divide | 8 × 3, float64 | 870.1 | 660.1 | 1.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,101.0 | 7,650.5 | 1.32× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,450.1 | 1,095.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 7,600.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,510.1 | 1,130.0 | 1.34× faster |
| sign | 1,024 elements | 1,746.9 | 1,306.5 | 1.34× faster |
| floor divide | 3 elements | 419.2 | 311.1 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 11,795.4 | 8,740.3 | 1.35× faster |
| Array method: ravel | 3 elements | 188.0 | 138.7 | 1.36× faster |
| Array method: ravel | 1,024 elements | 189.5 | 139.1 | 1.36× faster |
| Output reuse: remainder | 8 × 3, float64 | 820.1 | 600.0 | 1.37× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,700.0 | 1.37× faster |
| signbit | 1,024 elements | 608.0 | 442.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| zeros | 1,024 elements | 311.8 | 226.5 | 1.38× faster |
| sqrt out | 512 elements | 1,020.0 | 740.1 | 1.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 290.0 | 1.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 458.0 | 331.8 | 1.38× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,525.1 | 1,100.0 | 1.39× faster |
| squeeze | 1 × 3 | 359.5 | 259.0 | 1.39× faster |
| arccos | 1,024 elements | 8,153.3 | 5,869.7 | 1.39× faster |
| multiply | 1,024 elements | 792.7 | 570.4 | 1.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 585.1 | 420.0 | 1.39× faster |
| round | 1,024 elements | 2,629.5 | 1,883.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 4,200.0 | 1.40× faster |
| Output reuse: power | 8 × 3, float64 | 1,000.1 | 710.0 | 1.41× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,440.1 | 1,020.0 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,351.0 | 5,200.0 | 1.41× faster |
| empty | 1,024 elements | 230.0 | 161.9 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,540.1 | 1,080.1 | 1.43× faster |
| Array method: reshape | 3 elements | 271.4 | 190.2 | 1.43× faster |
| fromiter | 1,024 elements | 20,759.7 | 14,532.5 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,570.1 | 1,090.0 | 1.44× faster |
| zeros | 3 elements | 204.6 | 141.6 | 1.44× faster |
| concatenate | 3 elements | 665.5 | 460.5 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,565.0 | 1,080.1 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| fromiter | 3 elements | 769.0 | 529.0 | 1.45× faster |
| empty | 3 elements | 202.8 | 139.5 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,330.0 | 1,600.1 | 1.46× faster |
| flip | 1,024 elements | 547.5 | 375.5 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| float64 | scalar 1,024 | 194.5 | 133.0 | 1.46× faster |
| integer abs | 1,024 elements, int64 | 699.6 | 477.5 | 1.47× faster |
| float64 | scalar 3 | 195.0 | 133.0 | 1.47× faster |
| integer absolute | 1,024 elements, int64 | 698.6 | 476.4 | 1.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 4,000.0 | 1.48× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,490.0 | 1,010.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 3,100.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 4,100.0 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,090.1 | 730.0 | 1.49× faster |
| Array method: prod | 1,024 elements | 1,878.6 | 1,257.0 | 1.49× faster |
| concatenate | 1,024 elements | 1,081.5 | 722.5 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,200.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,950.5 | 6,600.0 | 1.51× faster |
| flip | 3 elements | 615.5 | 407.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,090.0 | 720.1 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,100.0 | 2,700.0 | 1.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,250.0 | 1.52× faster |
| random.seed | seed value | 1,659.1 | 1,091.5 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,370.0 | 900.1 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 3,000.0 | 1.53× faster |
| hypot | 1,024 elements | 9,512.8 | 6,199.0 | 1.53× faster |
| nvarray | 3 elements | 227.2 | 148.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| where(condition): 1d | 8 elements | 400.0 | 260.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,000.5 | 6,500.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,300.5 | 16,401.0 | 1.54× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,850.0 | 1.54× faster |
| integer multiply | 1,024 elements, int64 | 799.6 | 517.4 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.1 | 1,790.1 | 1.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 4,000.5 | 1.55× faster |
| Arguments: fromiter count | 512 Python integers | 11,275.3 | 7,270.2 | 1.55× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,770.0 | 1,140.1 | 1.55× faster |
| Output reuse: tan | 8 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| rad2deg | 3 elements | 383.9 | 247.2 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,350.5 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,700.0 | 1.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 732.4 | 470.1 | 1.56× faster |
| Output reuse: invert | 512 × 3, int64 | 780.1 | 500.0 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,820.2 | 2,440.1 | 1.57× faster |
| add | 1,024 elements | 852.0 | 543.1 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,165.5 | 7,750.3 | 1.57× faster |
| iterable | 3 elements | 182.5 | 116.0 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 930.0 | 590.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,900.0 | 1.58× faster |
| iterable | 1,024 elements | 183.5 | 116.0 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,060.1 | 670.0 | 1.58× faster |
| integer subtract | 1,024 elements, int64 | 710.9 | 449.1 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,600.0 | 4,800.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,001.0 | 15,750.5 | 1.59× faster |
| square | 1,024 elements | 754.0 | 475.0 | 1.59× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 1,100.0 | 1.59× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 1,100.0 | 1.59× faster |
| take | 1,024 elements | 2,407.6 | 1,512.6 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 27,701.0 | 17,400.5 | 1.59× faster |
| Array method: astype | 1,024 elements | 900.2 | 565.4 | 1.59× faster |
| Output reuse: sqrt | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| sqrt | 1,024 elements | 1,340.3 | 840.3 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 870.0 | 545.0 | 1.60× faster |
| atleast 1d | 3 elements | 353.0 | 221.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,401.0 | 15,900.0 | 1.60× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,510.0 | 945.1 | 1.60× faster |
| Output reuse: sin | 8 × 3, float64 | 560.1 | 350.0 | 1.60× faster |
| atleast 1d | 1,024 elements | 354.5 | 221.5 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.5 | 1,000.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,800.0 | 1.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,190.1 | 740.0 | 1.61× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,180.2 | 2,590.1 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,200.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,050.0 | 1.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,280.1 | 790.0 | 1.62× faster |
| integer operator.multiply | 1,024 elements, int64 | 842.4 | 519.3 | 1.62× faster |
| Arguments: take clip | 512 × 3, float64 | 2,890.1 | 1,780.0 | 1.62× faster |
| degrees | 3 elements | 369.1 | 227.3 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.5 | 2,400.0 | 1.63× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 69,307.4 | 42,451.5 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 4,100.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,750.5 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: cos | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 360.1 | 1.64× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,085.0 | 660.0 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,650.5 | 1,000.0 | 1.65× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 70,927.4 | 42,866.4 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 845.0 | 510.0 | 1.66× faster |
| subtract | 3 elements | 406.4 | 245.0 | 1.66× faster |
| size | 3 elements | 329.0 | 198.0 | 1.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,760.1 | 1,660.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 4,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.5 | 900.0 | 1.67× faster |
| Output reuse: add | 512 × 3, float64 | 1,110.0 | 665.0 | 1.67× faster |
| copysign | 3 elements | 419.0 | 251.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 288.5 | 172.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.5 | 5,900.0 | 1.68× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 250.1 | 1.68× faster |
| frombuffer.writable | 3 elements | 287.5 | 171.0 | 1.68× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.5 | 2,200.0 | 1.68× faster |
| divide | 3 elements | 476.2 | 282.9 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,900.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,955.4 | 7,080.3 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,250.0 | 740.0 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| Array method: flatten | 3 elements | 302.5 | 178.9 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 2,600.0 | 1.69× faster |
| radians | 3 elements | 381.7 | 225.5 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,220.0 | 720.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,750.0 | 2,800.0 | 1.70× faster |
| integer add | 1,024 elements, int64 | 723.9 | 426.7 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,000.0 | 5,300.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.5 | 1,000.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| deg2rad | 3 elements | 366.1 | 215.2 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,750.0 | 2,200.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,001.0 | 4,100.0 | 1.71× faster |
| array | 3 elements | 388.8 | 227.4 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 855.0 | 500.0 | 1.71× faster |
| fmax | 3 elements | 447.5 | 261.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 5,900.0 | 1.71× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 350.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,600.0 | 1.73× faster |
| Output reuse: sign | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,401.2 | 3,105.3 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,100.0 | 3,500.0 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,500.0 | 1.74× faster |
| Arguments: transpose axes | 512 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| bitwise and | 1,024 elements | 811.4 | 464.3 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,351.0 | 14,500.5 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| bincount | 3 elements | 404.0 | 230.0 | 1.76× faster |
| sqrt out | 8 elements | 510.0 | 290.1 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 2,500.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,500.0 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,600.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,200.5 | 3,500.0 | 1.77× faster |
| sin out | 8 elements | 550.0 | 310.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,870.4 | 6,690.3 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| atleast 2d | 3 elements | 600.0 | 337.5 | 1.78× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,210.0 | 680.1 | 1.78× faster |
| Arguments: transpose axes | 8 × 3, float64 | 650.0 | 365.1 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,750.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,651.0 | 13,801.0 | 1.79× faster |
| logical or | 1,024 elements | 1,627.7 | 911.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 985.1 | 550.0 | 1.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 76,427.6 | 42,526.5 | 1.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 755.1 | 420.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,211.1 | 17,865.6 | 1.80× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 77,177.6 | 42,686.5 | 1.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.5 | 2,650.5 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 580.0 | 320.1 | 1.81× faster |
| Arguments: take clip | 8 × 3, float64 | 1,305.0 | 720.0 | 1.81× faster |
| var | 1,024 elements | 13,339.5 | 7,354.2 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,700.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,700.0 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 390.0 | 1.82× faster |
| add | 3 elements | 421.5 | 231.1 | 1.82× faster |
| var | 3 elements | 11,538.9 | 6,323.2 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,500.0 | 5,200.0 | 1.83× faster |
| fabs | 3 elements | 434.0 | 237.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 27,851.0 | 15,201.0 | 1.83× faster |
| Array method: flatten | 1,024 elements | 464.5 | 253.4 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 300.0 | 1.83× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,650.5 | 900.0 | 1.83× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 370.0 | 1.84× faster |
| Output reuse: add | 8 × 3, float64 | 680.1 | 370.0 | 1.84× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,770.1 | 2,050.1 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 4,914.3 | 2,671.5 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,600.5 | 2,500.0 | 1.84× faster |
| Output reuse: stack | 512 × 3, float64 | 7,920.2 | 4,300.1 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,850.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,201.0 | 13,650.5 | 1.85× faster |
| logical xor | 3 elements | 403.4 | 218.4 | 1.85× faster |
| 2D vector component-wise multiplication | pre-existing rows | 436.9 | 235.4 | 1.86× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,660.2 | 2,510.1 | 1.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,245.0 | 670.0 | 1.86× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 220.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 750.5 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,850.5 | 2,600.0 | 1.87× faster |
| multiply | 3 elements | 429.5 | 230.2 | 1.87× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,500.0 | 800.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.5 | 800.0 | 1.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 405.1 | 1.88× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,575.2 | 1,905.1 | 1.88× faster |
| true divide | 3 elements | 390.6 | 207.9 | 1.88× faster |
| 3D vector addition | pre-existing rows | 440.2 | 233.7 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 438.6 | 232.4 | 1.89× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 355.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,101.0 | 2,700.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,201.0 | 11,201.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,951.0 | 13,701.0 | 1.89× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 790.5 | 417.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 437.2 | 230.6 | 1.90× faster |
| logical or | 3 elements | 405.2 | 213.5 | 1.90× faster |
| sign | 3 elements | 449.6 | 236.8 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 400.0 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 806.4 | 423.8 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,301.0 | 14,301.0 | 1.91× faster |
| rint | 3 elements | 416.5 | 218.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,400.0 | 2,300.0 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| frombuffer | 3 elements | 343.5 | 179.0 | 1.92× faster |
| Output reuse: isnan | 512 × 3, float64 | 730.0 | 380.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,400.5 | 10,600.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 31,231.1 | 16,170.6 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.5 | 1,500.0 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 445.0 | 230.0 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 445.0 | 230.0 | 1.93× faster |
| log1p | 3 elements | 453.0 | 234.0 | 1.94× faster |
| normalize | 1,024 elements | 3,624.7 | 1,871.4 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,550.5 | 800.0 | 1.94× faster |
| arctan2 | 3 elements | 441.8 | 227.8 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| where(condition): 2d | 512 × 2 | 5,220.2 | 2,680.1 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 23,201.0 | 11,900.0 | 1.95× faster |
| atleast 2d | 1,024 elements | 634.0 | 324.5 | 1.95× faster |
| Output reuse: positive | 8 × 3, float64 | 440.0 | 225.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.1 | 230.0 | 1.96× faster |
| matmul | 1,024 elements | 906.7 | 463.3 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 627.6 | 320.1 | 1.96× faster |
| bitwise xor | 3 elements | 428.8 | 218.7 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,451.0 | 14,000.0 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 31,701.1 | 16,160.6 | 1.96× faster |
| Array method: copy | 3 elements | 369.0 | 188.1 | 1.96× faster |
| Array method: astype | 3 elements | 381.8 | 194.3 | 1.97× faster |
| fmin | 3 elements | 509.0 | 258.5 | 1.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,354.3 | 686.1 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 24,701.0 | 12,501.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,550.5 | 2,300.0 | 1.98× faster |
| isscalar | 3 elements | 857.0 | 433.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,951.0 | 2,500.5 | 1.98× faster |
| Array method: copy | 1,024 elements | 549.3 | 277.3 | 1.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.5 | 2,600.0 | 1.98× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,048.7 | 4,055.7 | 1.98× faster |
| sinh | 3 elements | 492.5 | 248.0 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,901.0 | 13,000.0 | 1.99× faster |
| log | 3 elements | 451.5 | 226.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,801.0 | 11,401.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| ndim | 1,024 elements | 288.0 | 144.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.5 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,201.0 | 1,600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.5 | 700.0 | 2.00× faster |
| ndim | 3 elements | 288.5 | 144.0 | 2.00× faster |
| operator.xor | 1,024 elements | 777.3 | 387.5 | 2.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 824.7 | 410.9 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,900.5 | 11,901.0 | 2.01× faster |
| arcsinh | 3 elements | 496.5 | 247.0 | 2.01× faster |
| Array method: all | 1,024 elements | 1,617.3 | 803.6 | 2.01× faster |
| empty like | 3 elements | 411.0 | 204.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,601.0 | 11,201.0 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,450.0 | 2,700.0 | 2.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,271.2 | 15,980.5 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,050.5 | 2,500.0 | 2.02× faster |
| isscalar | 1,024 elements | 793.0 | 392.5 | 2.02× faster |
| diagonal | 1 × 3 | 832.5 | 412.0 | 2.02× faster |
| operator.divmod | 3 elements | 1,046.1 | 516.8 | 2.02× faster |
| arctan | 3 elements | 436.5 | 215.5 | 2.03× faster |
| Output reuse: isinf | 512 × 3, float64 | 750.0 | 370.1 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 468.4 | 230.9 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,701.0 | 2,800.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.5 | 2,600.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,400.0 | 2.04× faster |
| Output reuse: negative | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.5 | 2,300.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.5 | 2,200.0 | 2.05× faster |
| bitwise xor | 1,024 elements | 981.6 | 479.4 | 2.05× faster |
| integer power | 3 elements, int64 | 389.2 | 190.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,250.5 | 5,001.0 | 2.05× faster |
| integer pow | 3 elements, int64 | 385.7 | 188.1 | 2.05× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,830.1 | 1,380.1 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,301.0 | 13,800.5 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 466.4 | 227.4 | 2.05× faster |
| diagonal | 32 × 32 | 859.5 | 419.0 | 2.05× faster |
| bitwise invert | 3 elements | 367.1 | 178.8 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,000.0 | 10,700.0 | 2.06× faster |
| squeeze | 1 × 16 × 64 | 364.0 | 176.5 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 463.8 | 224.8 | 2.06× faster |
| log10 | 3 elements | 489.0 | 237.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.5 | 4,700.0 | 2.06× faster |
| linalg.norm | 1,024 elements | 1,790.6 | 866.2 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 654.8 | 316.7 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,601.0 | 14,300.0 | 2.07× faster |
| expm1 | 3 elements | 461.0 | 222.5 | 2.07× faster |
| fmin.different | 3 elements | 414.5 | 200.0 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,500.0 | 2.08× faster |
| integer operator.add | 1,024 elements, int64 | 789.7 | 379.6 | 2.08× faster |
| exp | 3 elements | 459.0 | 220.5 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,500.1 | 2,155.1 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 415.5 | 198.9 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,200.5 | 2.09× faster |
| integer subtract | 3 elements, int64 | 398.1 | 190.4 | 2.09× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 880.0 | 420.0 | 2.10× faster |
| squared distance | 1,024 elements | 2,090.1 | 997.4 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,830.1 | 1,350.1 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,450.5 | 2,600.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,600.0 | 5,050.5 | 2.10× faster |
| maximum | 3 elements | 409.9 | 195.3 | 2.10× faster |
| size | 1,024 elements | 326.5 | 155.5 | 2.10× faster |
| in-place mod | 1,024 elements | 8,400.0 | 4,000.0 | 2.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,101.0 | 12,900.0 | 2.10× faster |
| bitwise or | 3 elements | 429.7 | 204.4 | 2.10× faster |
| integer greater | 3 elements, int64 | 410.4 | 194.4 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.1 | 360.0 | 2.11× faster |
| right shift | 3 elements | 395.1 | 187.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,650.5 | 2,200.5 | 2.11× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 643.5 | 304.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,201.0 | 3,400.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.5 | 2,500.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,601.0 | 13,000.0 | 2.12× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,380.1 | 650.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.5 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: isfinite | 512 × 3, float64 | 790.0 | 370.0 | 2.14× faster |
| arccos | 3 elements | 382.0 | 178.8 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.5 | 2,200.0 | 2.14× faster |
| arange | 3 elements | 461.4 | 215.9 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 2,900.0 | 2.14× faster |
| dot | 1,024 elements | 748.5 | 350.0 | 2.14× faster |
| integer equal | 3 elements, int64 | 397.4 | 185.6 | 2.14× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,961.5 | 3,716.8 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| log2 | 3 elements | 480.0 | 224.0 | 2.14× faster |
| integer mod | 1,024 elements, int64 | 7,795.9 | 3,636.0 | 2.14× faster |
| repeat | 1,024 elements | 2,886.1 | 1,345.0 | 2.15× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,080.1 | 1,435.1 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,300.0 | 3,400.0 | 2.15× faster |
| isinf | 3 elements | 430.5 | 200.5 | 2.15× faster |
| integer remainder | 1,024 elements, int64 | 7,783.1 | 3,624.4 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| random.randint | 1,024 elements | 13,683.0 | 6,366.2 | 2.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| squared length | 1,024 elements | 749.7 | 348.6 | 2.15× faster |
| integer less equal | 3 elements, int64 | 434.8 | 202.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 407.6 | 189.1 | 2.16× faster |
| integer divmod | 3 elements, int64 | 969.6 | 449.8 | 2.16× faster |
| isnan | 3 elements | 404.5 | 187.5 | 2.16× faster |
| logical and | 3 elements | 411.1 | 190.5 | 2.16× faster |
| tan | 3 elements | 383.3 | 177.5 | 2.16× faster |
| Array protocol: pickle | 3 int64 elements | 7,282.5 | 3,371.9 | 2.16× faster |
| frombuffer | 1,024 elements | 371.5 | 171.5 | 2.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 650.0 | 300.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,950.5 | 900.0 | 2.17× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,590.1 | 1,195.0 | 2.17× faster |
| integer true divide | 1,024 elements, int64 | 2,508.2 | 1,155.4 | 2.17× faster |
| empty like | 1,024 elements | 429.0 | 197.5 | 2.17× faster |
| sin | 3 elements | 413.4 | 190.3 | 2.17× faster |
| cos | 3 elements | 377.8 | 173.9 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,650.5 | 2,600.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,850.5 | 2.18× faster |
| abs | 1,024 elements | 691.5 | 317.7 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,425.2 | 2,490.1 | 2.18× faster |
| integer less | 3 elements, int64 | 419.2 | 192.2 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,800.0 | 2,200.0 | 2.18× faster |
| signbit | 3 elements | 444.5 | 203.5 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 424.9 | 194.4 | 2.19× faster |
| floor | 3 elements | 398.3 | 182.2 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,001.0 | 13,701.0 | 2.19× faster |
| isfinite | 3 elements | 461.0 | 210.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| not equal | 3 elements | 428.1 | 195.4 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 2,600.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,701.0 | 2,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,701.0 | 10,350.5 | 2.19× faster |
| Output reuse: take | 8 × 3, float64 | 2,030.1 | 925.0 | 2.19× faster |
| less | 3 elements | 412.8 | 187.7 | 2.20× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 350.1 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.5 | 500.0 | 2.20× faster |
| where(condition): 1d | 512 elements | 1,410.0 | 640.0 | 2.20× faster |
| left shift | 3 elements | 407.8 | 185.1 | 2.20× faster |
| bitwise not | 1,024 elements | 634.0 | 287.6 | 2.20× faster |
| ptp | 1,024 elements | 2,937.6 | 1,331.5 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 31,351.0 | 14,201.0 | 2.21× faster |
| integer multiply | 3 elements, int64 | 388.4 | 175.8 | 2.21× faster |
| ceil | 3 elements | 405.7 | 183.4 | 2.21× faster |
| bitwise and | 3 elements | 445.9 | 201.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,701.0 | 9,800.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,251.0 | 11,400.0 | 2.21× faster |
| arange | 1,024 elements | 759.0 | 342.3 | 2.22× faster |
| integer divide | 1,024 elements, int64 | 2,473.8 | 1,115.5 | 2.22× faster |
| invert | 1,024 elements | 635.9 | 286.7 | 2.22× faster |
| 2D vector component-wise division | pre-existing rows | 424.1 | 191.1 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 910.0 | 410.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,800.5 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| integer negative | 3 elements, int64 | 368.4 | 165.7 | 2.22× faster |
| minimum | 3 elements | 432.8 | 194.6 | 2.22× faster |
| bitwise or | 1,024 elements | 857.3 | 385.3 | 2.23× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.5 | 2,200.0 | 2.23× faster |
| integer add | 3 elements, int64 | 391.4 | 175.5 | 2.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,540.1 | 690.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,051.0 | 11,650.5 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,951.0 | 10,700.5 | 2.24× faster |
| integer positive | 3 elements, int64 | 372.7 | 166.4 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,350.5 | 12,200.0 | 2.24× faster |
| bitwise invert | 1,024 elements | 705.6 | 314.6 | 2.24× faster |
| invert | 3 elements | 367.6 | 163.6 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,451.0 | 4,200.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,150.5 | 1,400.0 | 2.25× faster |
| column stack | 1,024 elements | 3,134.1 | 1,392.6 | 2.25× faster |
| greater | 3 elements | 420.2 | 186.6 | 2.25× faster |
| integer not equal | 3 elements, int64 | 415.7 | 183.9 | 2.26× faster |
| negative | 1,024 elements | 656.4 | 289.6 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,600.0 | 2.27× faster |
| hypot | 3 elements | 427.8 | 188.4 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 2,200.0 | 2.27× faster |
| integer pow | 1,024 elements, int64 | 2,046.4 | 900.4 | 2.27× faster |
| integer absolute | 3 elements, int64 | 372.5 | 163.8 | 2.27× faster |
| integer operator.power | 1,024 elements, int64 | 2,067.9 | 907.9 | 2.28× faster |
| logical not | 3 elements | 378.2 | 165.9 | 2.28× faster |
| integer power | 1,024 elements, int64 | 2,040.5 | 894.7 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,050.5 | 10,101.0 | 2.28× faster |
| interp.periodic | 1,024 elements | 37,996.3 | 16,627.1 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.5 | 1,400.0 | 2.29× faster |
| integer mod | 3 elements, int64 | 423.5 | 185.2 | 2.29× faster |
| integer abs | 3 elements, int64 | 372.7 | 162.8 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 31,151.5 | 13,600.5 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,801.0 | 13,000.5 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 462.3 | 201.6 | 2.29× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,562.1 | 1,116.2 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 850.0 | 370.1 | 2.30× faster |
| copy | 3 elements | 548.0 | 238.5 | 2.30× faster |
| integer minimum | 3 elements, int64 | 437.1 | 190.0 | 2.30× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,705.1 | 1,175.0 | 2.30× faster |
| less equal | 3 elements | 434.0 | 188.2 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,500.0 | 3,250.5 | 2.31× faster |
| inner | 1,024 elements | 912.5 | 395.0 | 2.31× faster |
| positive | 3 elements | 374.5 | 162.1 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| greater equal | 3 elements | 453.1 | 195.5 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,201.0 | 11,700.0 | 2.32× faster |
| operator.matmul | 1,024 elements | 921.0 | 395.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.5 | 600.0 | 2.33× faster |
| sqrt | 3 elements | 394.3 | 168.9 | 2.33× faster |
| integer maximum | 3 elements, int64 | 420.4 | 179.5 | 2.34× faster |
| absolute | 1,024 elements | 691.5 | 295.2 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 448.5 | 191.1 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.invert | 1,024 elements, int64 | 684.3 | 288.9 | 2.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,655.1 | 1,120.1 | 2.37× faster |
| arcsin | 3 elements | 509.0 | 214.5 | 2.37× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,850.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,101.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,300.0 | 2,200.0 | 2.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,025.3 | 2,490.1 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 391.3 | 161.6 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,350.5 | 5,100.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 387.7 | 159.8 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,401.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| divmod | 3 elements | 1,083.7 | 445.8 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,350.0 | 2,200.0 | 2.43× faster |
| result type | 1,024 elements | 336.9 | 138.4 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.5 | 2,300.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,750.5 | 4,000.0 | 2.44× faster |
| shape | 1,024 elements | 299.5 | 122.5 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 685.0 | 280.0 | 2.45× faster |
| absolute | 3 elements | 384.4 | 156.9 | 2.45× faster |
| array equiv | 1,024 elements | 2,515.1 | 1,026.0 | 2.45× faster |
| equal | 3 elements | 450.6 | 183.6 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 459.2 | 187.0 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 458.5 | 186.6 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 650.0 | 2.46× faster |
| integer operator.bitwise and | 3 elements, int64 | 454.1 | 184.3 | 2.46× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 280.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.5 | 1,500.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| nonzero | 3 elements | 656.0 | 265.0 | 2.48× faster |
| abs | 3 elements | 387.3 | 156.4 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| integer operator.less | 3 elements, int64 | 458.3 | 184.6 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,700.0 | 3,100.0 | 2.48× faster |
| prod | 1,024 elements | 2,920.6 | 1,173.5 | 2.49× faster |
| integer operator.bitwise or | 3 elements, int64 | 457.5 | 183.7 | 2.49× faster |
| clip | 1,024 elements | 3,155.9 | 1,266.9 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,250.5 | 3,300.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.1 | 260.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.5 | 700.0 | 2.50× faster |
| integer operator.greater | 3 elements, int64 | 461.8 | 184.5 | 2.50× faster |
| cumprod | 1,024 elements | 5,590.7 | 2,233.4 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 474.2 | 188.3 | 2.52× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,010.0 | 400.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,550.5 | 1,800.0 | 2.53× faster |
| integer operator.subtract | 3 elements, int64 | 466.0 | 184.3 | 2.53× faster |
| isneginf | 1,024 elements | 2,034.6 | 804.5 | 2.53× faster |
| copysign | 1,024 elements | 1,305.0 | 516.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,501.0 | 8,500.0 | 2.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 837.8 | 330.7 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.5 | 1,500.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 414.7 | 163.6 | 2.53× faster |
| operator.left shift | 3 elements | 463.2 | 182.6 | 2.54× faster |
| operator.floordiv | 3 elements | 481.4 | 189.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 2,000.0 | 2.55× faster |
| bitwise not | 3 elements | 404.5 | 158.6 | 2.55× faster |
| operator.right shift | 3 elements | 471.9 | 184.9 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,601.0 | 8,450.5 | 2.56× faster |
| Output reuse: take | 512 × 3, float64 | 4,015.1 | 1,570.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,050.5 | 800.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 3,000.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.5 | 2,201.0 | 2.57× faster |
| integer operator.not equal | 3 elements, int64 | 475.0 | 185.0 | 2.57× faster |
| bool | scalar 3 | 303.0 | 118.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.5 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| operator.xor | 3 elements | 474.4 | 184.4 | 2.57× faster |
| bool | scalar 1,024 | 303.0 | 117.5 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,400.5 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,400.0 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| copy | 1,024 elements | 871.0 | 337.0 | 2.58× faster |
| shape | 3 elements | 315.5 | 122.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| integer operator.multiply | 3 elements, int64 | 469.8 | 181.1 | 2.59× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,350.0 | 520.0 | 2.60× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,260.1 | 870.1 | 2.60× faster |
| where | 1,024 elements | 1,810.3 | 696.6 | 2.60× faster |
| integer operator.add | 3 elements, int64 | 462.5 | 177.9 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,210.1 | 850.0 | 2.60× faster |
| column stack | 3 elements | 1,891.6 | 726.5 | 2.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,710.1 | 1,040.1 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,601.0 | 3,300.0 | 2.61× faster |
| result type | 3 elements | 332.4 | 127.1 | 2.62× faster |
| negative | 3 elements | 404.5 | 154.6 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,900.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,001.0 | 11,400.0 | 2.63× faster |
| integer operator.positive | 3 elements, int64 | 423.4 | 160.6 | 2.64× faster |
| random.rand | 3 elements | 710.0 | 269.0 | 2.64× faster |
| integer operator.invert | 3 elements, int64 | 428.1 | 162.1 | 2.64× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.1 | 280.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,901.0 | 1,850.5 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| integer operator.negative | 3 elements, int64 | 431.8 | 162.9 | 2.65× faster |
| Array method: min | 3 elements | 675.1 | 254.0 | 2.66× faster |
| array equal | 1,024 elements | 2,153.1 | 808.0 | 2.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,601.0 | 2,100.0 | 2.67× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,050.5 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 427.1 | 159.1 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,600.0 | 3,200.0 | 2.69× faster |
| nanmax | 1,024 elements, finite/NaN | 3,539.1 | 1,316.5 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,701.5 | 11,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,801.0 | 4,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,850.5 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,325.2 | 1,600.0 | 2.70× faster |
| Arguments: interp period | 512 elements | 18,655.7 | 6,880.3 | 2.71× faster |
| unravel index | 3 elements | 924.0 | 340.0 | 2.72× faster |
| fliplr | 1,024 elements | 452.5 | 166.5 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,600.0 | 3,900.0 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 3,607.6 | 1,324.5 | 2.72× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 750.0 | 275.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,501.0 | 10,801.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,350.0 | 7,801.0 | 2.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| operator.divmod | 1,024 elements | 9,553.1 | 3,476.5 | 2.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,310.1 | 840.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,501.0 | 2,000.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,650.5 | 600.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 28,251.0 | 10,250.5 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,290.1 | 1,550.1 | 2.77× faster |
| 3D vector unary plus | pre-existing rows | 413.4 | 149.0 | 2.77× faster |
| transpose | 1 × 3 | 522.5 | 188.0 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| Output reuse: less | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| Output reuse: greater | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 23,501.0 | 8,400.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 700.0 | 250.0 | 2.80× faster |
| vstack | 1,024 elements | 3,013.6 | 1,074.0 | 2.81× faster |
| integer divmod | 1,024 elements, int64 | 9,486.2 | 3,374.9 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 32,401.0 | 11,500.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,450.5 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,700.0 | 600.5 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.5 | 2.83× faster |
| reshape | 1,024 elements | 872.5 | 308.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.5 | 1,300.0 | 2.85× faster |
| nonzero | 1,024 elements | 3,003.1 | 1,053.5 | 2.85× faster |
| 2D vector negation | pre-existing rows | 445.2 | 156.1 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,901.0 | 1,700.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,451.0 | 10,901.0 | 2.89× faster |
| 3D vector negation | pre-existing rows | 447.1 | 154.9 | 2.89× faster |
| integer positive | 1,024 elements, int64 | 680.3 | 235.5 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,370.1 | 820.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| diag | 3 elements | 1,157.5 | 399.5 | 2.90× faster |
| diag | 32 elements | 1,452.0 | 500.5 | 2.90× faster |
| Array method: sum | 1,024 elements | 906.8 | 312.3 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 550.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 31,751.0 | 10,800.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| count nonzero | 3 elements | 379.5 | 129.0 | 2.94× faster |
| integer true divide | 3 elements, int64 | 896.3 | 303.6 | 2.95× faster |
| Array method: max | 3 elements | 735.6 | 249.0 | 2.95× faster |
| integer divide | 3 elements, int64 | 905.2 | 306.2 | 2.96× faster |
| Output reuse: round | 8 × 3, float64 | 1,390.1 | 470.0 | 2.96× faster |
| around.decimals | 3 elements | 3,075.6 | 1,038.5 | 2.96× faster |
| round.decimals | 3 elements | 3,140.6 | 1,052.0 | 2.99× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,420.1 | 810.0 | 2.99× faster |
| operator.floordiv | 1,024 elements | 8,034.5 | 2,683.4 | 2.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.5 | 1,500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.5 | 600.0 | 3.00× faster |
| vstack | 3 elements | 2,322.1 | 772.0 | 3.01× faster |
| int64 | scalar 1,024 | 346.5 | 115.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 31,101.0 | 10,300.5 | 3.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.0 | 2,000.0 | 3.02× faster |
| amin | 1,024 elements | 1,956.0 | 646.4 | 3.03× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,830.1 | 935.1 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,850.5 | 1,600.0 | 3.03× faster |
| Array method: prod | 3 elements | 834.0 | 275.0 | 3.03× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,190.1 | 720.0 | 3.04× faster |
| rad2deg | 1,024 elements | 1,864.7 | 612.1 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.5 | 1,900.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,801.0 | 1,900.0 | 3.05× faster |
| integer floor divide | 1,024 elements, int64 | 8,567.5 | 2,799.6 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,901.0 | 1,600.0 | 3.06× faster |
| eye | 2 × 2 | 1,227.0 | 399.5 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.5 | 1,900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,137.2 | 10,961.9 | 3.11× faster |
| degrees | 1,024 elements | 1,783.0 | 570.8 | 3.12× faster |
| Output reuse: positive | 512 × 3, float64 | 1,110.0 | 355.0 | 3.13× faster |
| distance | 1,024 elements | 2,978.7 | 951.7 | 3.13× faster |
| int64 | scalar 3 | 360.0 | 115.0 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 1,850.0 | 3.14× faster |
| integer operator.true divide | 3 elements, int64 | 937.6 | 298.8 | 3.14× faster |
| array equiv | 3 elements | 1,933.1 | 616.0 | 3.14× faster |
| interp.unordered | 3 elements | 898.5 | 286.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,200.0 | 700.0 | 3.14× faster |
| integer operator.positive | 1,024 elements, int64 | 712.2 | 226.3 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.5 | 2,000.0 | 3.15× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,085.6 | 5,420.2 | 3.15× faster |
| interp | 3 elements | 939.0 | 297.5 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,901.0 | 1,550.5 | 3.16× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,360.1 | 430.1 | 3.16× faster |
| amax | 1,024 elements | 1,983.2 | 626.6 | 3.17× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,900.0 | 600.0 | 3.17× faster |
| reshape | 3 elements | 892.5 | 281.5 | 3.17× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 493.0 | 155.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.5 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| transpose | 16 × 64 | 595.0 | 185.5 | 3.21× faster |
| Arguments: index range | 512 × 3, float64 | 27,781.0 | 8,650.3 | 3.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,360.2 | 1,045.1 | 3.22× faster |
| isposinf | 1,024 elements | 2,577.6 | 801.5 | 3.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,200.0 | 4,100.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| intp | scalar 3 | 374.0 | 115.0 | 3.25× faster |
| fliplr | 3 elements | 470.5 | 144.5 | 3.26× faster |
| Array protocol: iter | 3 int64 elements | 775.5 | 237.9 | 3.26× faster |
| searchsorted | 1,024 elements | 13,639.5 | 4,182.1 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.5 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,650.5 | 500.0 | 3.30× faster |
| eye | 32 × 32 | 1,674.1 | 507.0 | 3.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,845.2 | 1,460.1 | 3.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,490.2 | 1,350.1 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| trace | 1 × 3 | 1,306.0 | 390.5 | 3.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,250.0 | 3.36× faster |
| Array protocol: iter | 1,024 int64 elements | 35,414.2 | 10,532.4 | 3.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,600.0 | 3.38× faster |
| sort | 3 elements, non-monotonic | 1,049.0 | 310.5 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,200.0 | 650.0 | 3.38× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| in-place right shift | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| intp | scalar 1,024 | 389.5 | 114.5 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 1,850.5 | 3.40× faster |
| Output reuse: stack | 8 × 3, float64 | 3,030.1 | 890.0 | 3.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,740.1 | 510.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.5 | 1,700.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,800.5 | 4,300.0 | 3.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as left operand | 924.5 | 267.7 | 3.45× faster |
| Output reuse: clip | 8 × 3, float64 | 2,435.1 | 705.1 | 3.45× faster |
| Array method: any | 3 elements | 1,395.1 | 403.5 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,700.5 | 3.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.5 | 1,700.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,250.5 | 1,800.0 | 3.47× faster |
| flatnonzero | 1,024 elements | 3,770.6 | 1,084.5 | 3.48× faster |
| stack | 1,024 elements | 3,593.4 | 1,028.5 | 3.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 600.0 | 3.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,101.0 | 4,600.0 | 3.50× faster |
| count nonzero | 1,024 elements | 870.0 | 248.5 | 3.50× faster |
| array equal | 3 elements | 1,765.1 | 503.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,151.0 | 4,600.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,501.0 | 4,400.0 | 3.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,270.1 | 360.0 | 3.53× faster |
| frombuffer.offset | 3 elements | 675.5 | 191.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 17,000.0 | 4,800.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,800.0 | 2,200.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,901.0 | 1,100.0 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,900.5 | 3,900.0 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,400.5 | 3.57× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,145.4 | 2,840.1 | 3.57× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,200.3 | 2,015.1 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 16,851.0 | 4,700.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,550.5 | 2,100.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,850.5 | 4,400.0 | 3.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,235.2 | 1,175.0 | 3.60× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,950.1 | 540.0 | 3.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 907.6 | 250.3 | 3.63× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,470.0 | 680.1 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 944.0 | 259.7 | 3.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,785.1 | 490.0 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 966.9 | 265.2 | 3.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| in-place mod | 3 elements | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 955.0 | 259.2 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,001.0 | 3,800.0 | 3.68× faster |
| matmul | 3 elements | 793.4 | 214.9 | 3.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,600.1 | 975.1 | 3.69× faster |
| diff | 1,024 elements | 3,520.6 | 953.0 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 937.3 | 253.1 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 977.7 | 264.0 | 3.70× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,630.1 | 980.1 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,400.0 | 3.71× faster |
| broadcast arrays | 1,024 elements | 1,610.6 | 433.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,150.5 | 3,800.0 | 3.72× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,280.3 | 2,490.1 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 17,150.5 | 4,600.0 | 3.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,790.1 | 480.0 | 3.73× faster |
| trace | 32 × 32 | 1,393.0 | 373.5 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,301.0 | 4,100.0 | 3.73× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,600.0 | 3,900.0 | 3.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| outer | 1,024 elements | 11,907.4 | 3,171.1 | 3.75× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,680.1 | 980.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,401.0 | 4,100.0 | 3.76× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,150.5 | 1,100.0 | 3.77× faster |
| broadcast arrays | 3 elements | 1,672.1 | 441.5 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 949.0 | 250.4 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,500.0 | 3.80× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,100.0 | 3,700.0 | 3.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,600.0 | 3.81× faster |
| positive | 1,024 elements | 892.5 | 234.0 | 3.81× faster |
| flatnonzero | 3 elements | 1,412.0 | 370.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,950.5 | 4,700.5 | 3.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,350.5 | 1,400.0 | 3.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,300.0 | 340.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,300.5 | 4,000.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,300.0 | 600.0 | 3.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,150.0 | 300.0 | 3.83× faster |
| stack | 3 elements | 2,517.6 | 656.4 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,200.0 | 3,700.5 | 3.84× faster |
| linspace: dtype=int64 | 512 samples | 8,140.3 | 2,120.1 | 3.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 960.0 | 250.0 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,050.5 | 4,700.0 | 3.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,200.0 | 1,350.0 | 3.85× faster |
| ravel multi index | 3 elements | 1,059.0 | 274.5 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 977.9 | 253.4 | 3.86× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,900.0 | 3,600.0 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,450.5 | 4,000.5 | 3.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,290.1 | 1,110.0 | 3.86× faster |
| full | 1,024 elements | 1,121.0 | 290.0 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 16,450.5 | 4,250.5 | 3.87× faster |
| Output reuse: radians | 512 × 3, float64 | 2,400.1 | 620.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,101.0 | 800.0 | 3.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 993.0 | 256.1 | 3.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,001.0 | 3,600.0 | 3.89× faster |
| full like | 1,024 elements | 1,391.5 | 357.0 | 3.90× faster |
| frombuffer.offset | 1,024 elements | 713.5 | 183.0 | 3.90× faster |
| moveaxis | 16 × 64 | 3,582.6 | 918.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,050.0 | 3.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 973.7 | 249.2 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,600.5 | 4,500.0 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,701.0 | 4,000.5 | 3.92× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,240.2 | 1,080.0 | 3.93× faster |
| all | 1,024 elements | 2,855.7 | 727.0 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 750.0 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 982.4 | 249.5 | 3.94× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 800.0 | 3.94× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,620.1 | 910.1 | 3.98× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,200.0 | 800.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,010.5 | 252.4 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,009.5 | 250.5 | 4.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.5 | 1,300.0 | 4.04× faster |
| cumsum | 1,024 elements | 4,436.1 | 1,096.5 | 4.05× faster |
| rollaxis | 1 × 3 | 864.5 | 213.5 | 4.05× faster |
| broadcast shapes | 1,024 elements | 1,457.6 | 359.5 | 4.05× faster |
| Array method: sum | 3 elements | 671.3 | 165.5 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,800.0 | 3,400.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,031.6 | 253.9 | 4.06× faster |
| diff | 3 elements | 2,345.6 | 577.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,650.5 | 3,600.0 | 4.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,400.0 | 4.07× faster |
| integer operator.matmul | 3 elements, int64 | 795.8 | 195.3 | 4.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.5 | 1,000.5 | 4.10× faster |
| broadcast shapes | 3 elements | 1,402.1 | 341.5 | 4.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,355.2 | 1,060.0 | 4.11× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,400.5 | 3,500.0 | 4.11× faster |
| linalg.det | 32 × 32 | 10,494.4 | 2,549.0 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,360.0 | 330.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,500.5 | 4,000.0 | 4.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.5 | 800.0 | 4.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.5 | 400.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,600.5 | 4,000.0 | 4.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,650.5 | 4,000.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| interp.unordered | 1,024 elements | 54,788.9 | 13,135.9 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,701.0 | 4,000.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| rollaxis | 16 × 64 | 869.0 | 207.5 | 4.19× faster |
| determinant | 32 × 32 | 10,498.9 | 2,501.4 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| ix  | 1,024 elements | 3,120.8 | 742.9 | 4.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,500.0 | 3,200.0 | 4.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,350.1 | 320.0 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,750.5 | 1,600.0 | 4.22× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,400.0 | 330.0 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 3D vector subtraction | existing row, tuple as left operand | 843.7 | 197.7 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.5 | 700.0 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,300.5 | 1,700.0 | 4.29× faster |
| full like | 3 elements | 990.0 | 230.0 | 4.30× faster |
| where | 3 elements | 903.9 | 209.5 | 4.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,250.5 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,401.0 | 1,250.0 | 4.32× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| moveaxis | 1 × 3 | 3,579.6 | 825.0 | 4.34× faster |
| identity | 32 × 32 | 2,369.6 | 545.5 | 4.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,401.0 | 1,700.0 | 4.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,250.5 | 1,200.0 | 4.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,605.3 | 2,420.1 | 4.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 812.6 | 185.2 | 4.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,150.5 | 1,400.0 | 4.39× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,095.3 | 2,070.1 | 4.39× faster |
| 2D vector addition | existing row, tuple as left operand | 812.0 | 184.7 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 1,250.0 | 4.40× faster |
| Arguments: unique equal nan | 512 elements | 13,400.5 | 3,045.1 | 4.40× faster |
| 2D vector subtraction | existing row, tuple as left operand | 859.8 | 195.3 | 4.40× faster |
| identity | 2 × 2 | 1,928.6 | 437.5 | 4.41× faster |
| vecdot | 3 elements | 732.5 | 166.0 | 4.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.5 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.5 | 650.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,701.0 | 1,500.0 | 4.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,625.1 | 810.0 | 4.48× faster |
| Array method: any | 1,024 elements | 1,792.6 | 400.5 | 4.48× faster |
| zeros like: dtype=bool | 8 elements | 1,210.1 | 270.0 | 4.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,135.2 | 920.1 | 4.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,850.0 | 1,300.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,400.5 | 1,200.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| ones | 1,024 elements | 1,352.8 | 299.8 | 4.51× faster |
| 3D vector addition | existing row, tuple as left operand | 846.8 | 187.6 | 4.51× faster |
| ix  | 3 elements | 3,126.4 | 689.2 | 4.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,300.0 | 4.54× faster |
| hstack | 1,024 elements | 2,407.6 | 528.3 | 4.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,121.0 | 6,825.3 | 4.56× faster |
| array | 1,024 elements | 28,491.0 | 6,248.1 | 4.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 350.5 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.5 | 1,500.0 | 4.57× faster |
| Arguments: index range | 8 × 3, float64 | 2,970.1 | 650.1 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,040.1 | 445.0 | 4.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,875.4 | 2,370.1 | 4.59× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,720.2 | 810.0 | 4.59× faster |
| radians | 1,024 elements | 1,844.3 | 401.1 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| unique: return counts | 512 elements | 17,570.6 | 3,815.1 | 4.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,600.2 | 1,645.1 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| Arguments: searchsorted right | 8 elements | 1,300.0 | 280.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.5 | 700.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.5 | 700.0 | 4.64× faster |
| Arguments: searchsorted right | 512 elements | 1,440.1 | 310.0 | 4.65× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,000.1 | 430.0 | 4.65× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 835.2 | 179.4 | 4.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,380.1 | 510.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.5 | 600.0 | 4.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,740.1 | 800.1 | 4.67× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,080.2 | 870.0 | 4.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,225.2 | 900.1 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.5 | 1,500.0 | 4.70× faster |
| expand dims | 1,024 elements | 2,047.1 | 435.5 | 4.70× faster |
| take | 3 elements | 1,292.0 | 274.5 | 4.71× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 887.7 | 188.6 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.5 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,301.0 | 700.0 | 4.72× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 864.6 | 183.3 | 4.72× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,170.1 | 670.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,101.0 | 1,500.0 | 4.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,800.0 | 800.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.5 | 600.0 | 4.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,214.6 | 255.0 | 4.76× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,670.1 | 560.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.5 | 1,300.0 | 4.77× faster |
| full | 3 elements | 859.5 | 179.5 | 4.79× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,685.3 | 2,020.1 | 4.79× faster |
| Output reuse: std | 512 × 3, float64 | 30,326.0 | 6,325.2 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 872.4 | 181.7 | 4.80× faster |
| 3D vector subtraction | existing row, tuple as right operand | 944.7 | 196.7 | 4.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.5 | 1,300.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,901.0 | 600.0 | 4.83× faster |
| 2D vector cross product | pre-existing rows | 528.4 | 109.0 | 4.85× faster |
| deg2rad | 1,024 elements | 1,797.7 | 370.6 | 4.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 896.4 | 184.7 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 911.2 | 187.6 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.5 | 1,400.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,801.0 | 1,400.0 | 4.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.5 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,401.0 | 700.0 | 4.86× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,130.2 | 850.0 | 4.86× faster |
| fabs | 1,024 elements | 1,825.6 | 375.5 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,850.5 | 1,200.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.5 | 1,400.0 | 4.89× faster |
| repeat | 3 elements | 1,128.5 | 230.5 | 4.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,825.1 | 780.0 | 4.90× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,200.0 | 650.0 | 4.92× faster |
| Output reuse: sum | 512 × 3, float64 | 8,960.3 | 1,820.0 | 4.92× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,101.0 | 5,300.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 1,401.0 | 4.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,390.0 | 280.1 | 4.96× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,440.1 | 290.0 | 4.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,495.5 | 2,910.1 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,500.5 | 5,100.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.5 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,001.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.5 | 1,200.0 | 5.04× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,050.0 | 5.05× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 914.1 | 181.0 | 5.05× faster |
| cross | 1,024 × 3 | 29,825.0 | 5,899.6 | 5.06× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,590.1 | 710.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,101.0 | 1,200.0 | 5.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,185.1 | 820.0 | 5.10× faster |
| expand dims | 3 elements | 2,319.1 | 454.0 | 5.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 974.7 | 190.7 | 5.11× faster |
| 2D vector addition | existing row, tuple as right operand | 928.0 | 181.4 | 5.12× faster |
| zeros like: dtype=float | 8 elements | 1,180.0 | 230.0 | 5.13× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,900.1 | 760.1 | 5.13× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.5 | 700.0 | 5.14× faster |
| broadcast to | 1,024 elements | 3,042.1 | 591.0 | 5.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 22,200.0 | 4,300.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.5 | 1,200.0 | 5.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,550.5 | 300.0 | 5.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,646.1 | 5,920.2 | 5.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| indices | 32 × 32 | 3,972.1 | 761.5 | 5.22× faster |
| Arguments: std correction | 512 × 3, float64 | 30,606.0 | 5,865.2 | 5.22× faster |
| unique: return index | 512 elements | 17,055.5 | 3,260.1 | 5.23× faster |
| broadcast to | 3 elements | 3,118.6 | 595.0 | 5.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.5 | 1,200.0 | 5.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,641.1 | 6,010.2 | 5.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,580.1 | 490.0 | 5.27× faster |
| Output reuse: var | 512 × 3, float64 | 29,376.0 | 5,560.2 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,590.1 | 490.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,701.0 | 700.0 | 5.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,550.3 | 1,425.0 | 5.30× faster |
| inner | 3 elements | 804.5 | 151.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| Array method: all | 3 elements | 1,241.7 | 232.3 | 5.35× faster |
| operator.matmul | 3 elements | 792.5 | 148.0 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,485.3 | 1,760.0 | 5.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,105.1 | 760.0 | 5.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,790.1 | 330.0 | 5.42× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,520.3 | 1,570.1 | 5.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 650.5 | 5.46× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,350.1 | 430.0 | 5.47× faster |
| zeros like: dtype=int | 8 elements | 1,260.1 | 230.0 | 5.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| meshgrid | two 32-element vectors | 17,241.6 | 3,118.1 | 5.53× faster |
| Arguments: var correction | 512 × 3, float64 | 29,496.0 | 5,330.2 | 5.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,101.0 | 1,100.0 | 5.55× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 700.0 | 5.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,200.5 | 5.58× faster |
| ones like | 1,024 elements | 1,874.6 | 335.0 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,250.5 | 5.60× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,900.2 | 870.0 | 5.63× faster |
| linspace: dtype=float64 | 512 samples | 6,675.2 | 1,180.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,085.3 | 1,420.1 | 5.69× faster |
| zeros like: dtype=float | 512 elements | 1,510.0 | 265.1 | 5.70× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 240.0 | 5.71× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,690.7 | 3,440.1 | 5.72× faster |
| outer | 3 elements | 2,078.6 | 363.0 | 5.73× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,913.7 | 3,458.6 | 5.76× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,576.0 | 5,135.2 | 5.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,422.6 | 13,025.4 | 5.79× faster |
| ravel multi index | 1,024 elements | 4,856.2 | 837.0 | 5.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.5 | 1,100.0 | 5.82× faster |
| zeros like: dtype=int | 512 elements | 1,515.1 | 260.1 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,760.0 | 300.0 | 5.87× faster |
| 3D vector addition | existing row, tuple as right operand | 1,086.1 | 185.1 | 5.87× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,805.7 | 3,375.2 | 5.87× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,142.6 | 12,525.5 | 5.92× faster |
| dot | 3 elements | 641.7 | 108.1 | 5.94× faster |
| 3D vector dot product | pre-existing rows | 635.6 | 106.4 | 5.97× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,482.4 | 11,270.4 | 5.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,600.5 | 600.0 | 6.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,495.1 | 580.0 | 6.03× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,500.1 | 580.0 | 6.03× faster |
| random.uniform | 3 elements | 1,969.1 | 326.0 | 6.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.5 | 1,100.0 | 6.05× faster |
| 2D vector dot product | pre-existing rows | 647.5 | 107.0 | 6.05× faster |
| Array method: mean | 1,024 elements | 3,250.1 | 536.0 | 6.06× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,745.3 | 1,440.0 | 6.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,501.0 | 3,700.5 | 6.08× faster |
| argwhere | 1,024 elements | 6,453.3 | 1,056.3 | 6.11× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,187.4 | 11,150.4 | 6.12× faster |
| ptp | 3 elements | 2,182.6 | 354.0 | 6.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 500.0 | 6.20× faster |
| array split | 3 elements | 8,016.8 | 1,290.5 | 6.21× faster |
| Arguments: interp period | 8 elements | 10,785.3 | 1,720.0 | 6.27× faster |
| split | 1,024 elements | 10,052.4 | 1,602.6 | 6.27× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,511.3 | 5,790.2 | 6.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,350.1 | 370.0 | 6.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,720.2 | 900.1 | 6.36× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,780.1 | 280.0 | 6.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.5 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,201.0 | 500.0 | 6.40× faster |
| ones | 3 elements | 971.1 | 149.5 | 6.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 200.0 | 6.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 34,276.1 | 5,270.1 | 6.50× faster |
| split | 3 elements | 9,175.3 | 1,406.5 | 6.52× faster |
| 3D vector squared length | pre-existing rows | 697.1 | 106.8 | 6.53× faster |
| Output reuse: mean | 512 × 3, float64 | 12,300.4 | 1,880.0 | 6.54× faster |
| 2D vector squared length | pre-existing rows | 697.7 | 106.2 | 6.57× faster |
| around | 3 elements | 1,367.0 | 207.5 | 6.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Array protocol: contains | 1,024 int64 elements | 2,356.5 | 355.0 | 6.64× faster |
| array split | 1,024 elements | 9,973.3 | 1,486.6 | 6.71× faster |
| mean method: out | 8 × 4 × 3, float64 | 6,110.3 | 910.1 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,700.0 | 700.0 | 6.71× faster |
| sum | 1,024 elements | 2,166.0 | 320.4 | 6.76× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,840.1 | 420.0 | 6.76× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,650.2 | 835.1 | 6.77× faster |
| Array method: mean | 3 elements | 2,747.6 | 404.0 | 6.80× faster |
| Output reuse: prod | 512 × 3, float64 | 8,845.3 | 1,300.0 | 6.80× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,920.2 | 870.0 | 6.80× faster |
| squared length | 3 elements | 764.7 | 112.1 | 6.82× faster |
| searchsorted | 3 elements | 1,132.0 | 164.0 | 6.90× faster |
| argmin | 3 elements | 1,393.0 | 201.0 | 6.93× faster |
| Output reuse: sum | 8 × 3, float64 | 2,360.1 | 340.0 | 6.94× faster |
| meshgrid | two 3-element vectors | 16,156.6 | 2,310.6 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 1,620.6 | 230.5 | 7.03× faster |
| Output reuse: prod | 8 × 3, float64 | 2,190.1 | 310.0 | 7.06× faster |
| hstack | 3 elements | 1,636.6 | 231.3 | 7.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 650.0 | 7.08× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,240.5 | 2,010.1 | 7.08× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,590.3 | 930.0 | 7.09× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,880.0 | 265.0 | 7.09× faster |
| ones like | 3 elements | 1,475.6 | 207.5 | 7.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,000.5 | 2,250.0 | 7.11× faster |
| linspace: dtype=bool | 512 samples | 7,500.2 | 1,050.1 | 7.14× faster |
| isneginf | 3 elements | 1,445.6 | 202.0 | 7.16× faster |
| Output reuse: amin | 8 × 3, float64 | 2,520.1 | 350.0 | 7.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,740.1 | 240.0 | 7.25× faster |
| argmax | 3 elements | 1,411.5 | 194.0 | 7.28× faster |
| Output reuse: amax | 512 × 3, float64 | 18,640.7 | 2,540.1 | 7.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,460.1 | 335.0 | 7.34× faster |
| Output reuse: amin | 512 × 3, float64 | 18,695.7 | 2,540.1 | 7.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 500.0 | 7.40× faster |
| zeros like | 1,024 elements | 1,552.5 | 209.6 | 7.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 73,997.6 | 9,960.3 | 7.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,750.5 | 500.0 | 7.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,650.3 | 1,150.1 | 7.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,400.0 | 1,500.0 | 7.60× faster |
| Output reuse: amax | 8 × 3, float64 | 2,510.1 | 330.0 | 7.61× faster |
| isposinf | 3 elements | 1,823.1 | 239.5 | 7.61× faster |
| linspace: endpoint=False | 512 samples | 5,365.1 | 700.0 | 7.66× faster |
| interp.periodic | 3 elements | 10,980.4 | 1,432.0 | 7.67× faster |
| nansum | 1,024 elements, finite/NaN | 8,419.3 | 1,089.5 | 7.73× faster |
| zeros like | 3 elements | 1,154.6 | 148.8 | 7.76× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,795.1 | 360.0 | 7.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,265.2 | 800.0 | 7.83× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 9,500.3 | 1,210.0 | 7.85× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,440.2 | 2,465.1 | 7.89× faster |
| linspace: dtype=int64 | 8 samples | 6,625.2 | 840.0 | 7.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,600.0 | 2,100.0 | 7.90× faster |
| std | 1,024 elements | 13,959.5 | 1,749.6 | 7.98× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 68,542.3 | 8,570.3 | 8.00× faster |
| Output reuse: all | 8 × 3, float64 | 2,400.0 | 300.0 | 8.00× faster |
| sum method: out | 512 × 4 × 3, float64 | 62,007.2 | 7,745.3 | 8.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 68,397.4 | 8,480.3 | 8.07× faster |
| mean method: out | 512 × 4 × 3, float64 | 69,662.4 | 8,625.2 | 8.08× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,720.2 | 830.0 | 8.10× faster |
| prod | 3 elements | 1,676.1 | 207.0 | 8.10× faster |
| indices | 2 × 2 | 2,850.6 | 351.0 | 8.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.5 | 400.0 | 8.13× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,675.1 | 450.0 | 8.17× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,960.3 | 850.0 | 8.19× faster |
| mean function: out | 512 × 4 × 3, float64 | 69,607.4 | 8,500.3 | 8.19× faster |
| diagflat | 32 elements | 4,719.2 | 575.0 | 8.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,130.4 | 1,470.1 | 8.25× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 63,747.2 | 7,695.2 | 8.28× faster |
| linspace | 1,024 elements | 6,660.1 | 801.6 | 8.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,920.1 | 230.0 | 8.35× faster |
| round | 3 elements | 1,431.9 | 170.8 | 8.38× faster |
| cumsum | 3 elements | 1,861.6 | 222.0 | 8.39× faster |
| linspace: retstep=True | 512 samples | 6,145.2 | 730.1 | 8.42× faster |
| sum function: out | 512 × 4 × 3, float64 | 64,917.2 | 7,705.3 | 8.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,940.2 | 820.0 | 8.46× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,375.1 | 280.0 | 8.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,301.0 | 1,800.0 | 8.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 350.0 | 8.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 65,687.2 | 7,660.3 | 8.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,450.5 | 1,800.0 | 8.58× faster |
| Output reuse: any | 8 × 3, float64 | 2,490.1 | 290.0 | 8.59× faster |
| diagflat | 3 elements | 4,216.1 | 484.5 | 8.70× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,240.0 | 250.0 | 8.96× faster |
| isclose | 1,024 elements | 21,298.2 | 2,371.6 | 8.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,990.1 | 220.0 | 9.05× faster |
| unique: return index | 8 elements | 6,515.2 | 700.0 | 9.31× faster |
| amin | 3 elements | 1,689.6 | 181.0 | 9.33× faster |
| unique: return index, return counts, return inverse | 512 elements | 41,491.4 | 4,430.2 | 9.37× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,626.0 | 2,930.1 | 9.43× faster |
| tile | 1,024 elements | 4,453.7 | 469.0 | 9.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,400.3 | 980.0 | 9.59× faster |
| clip | 3 elements | 2,391.1 | 247.9 | 9.65× faster |
| Arguments: unique options | 512 elements | 38,156.3 | 3,940.2 | 9.68× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,301.0 | 2,800.0 | 9.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,650.5 | 1,700.0 | 9.79× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,460.1 | 250.0 | 9.84× faster |
| 3D vector squared distance | pre-existing rows | 1,157.3 | 117.4 | 9.86× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 82,817.8 | 8,345.3 | 9.92× faster |
| linspace: dtype=float64 | 8 samples | 5,760.2 | 580.0 | 9.93× faster |
| any | 3 elements | 2,468.6 | 246.5 | 10.01× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,670.2 | 365.0 | 10.06× faster |
| 2D vector squared distance | pre-existing rows | 1,163.8 | 115.4 | 10.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,822.3 | 6,460.3 | 10.19× faster |
| amax | 3 elements | 1,699.0 | 165.7 | 10.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 66,157.3 | 6,450.2 | 10.26× faster |
| Output reuse: all | 512 × 3, float64 | 8,630.3 | 840.1 | 10.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 65,997.3 | 6,420.3 | 10.28× faster |
| Array protocol: repr | 1,024 int64 elements | 44,306.3 | 4,293.3 | 10.32× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,001.0 | 2,800.0 | 10.36× faster |
| linspace: dtype=bool | 8 samples | 6,215.2 | 600.0 | 10.36× faster |
| mean | 1,024 elements | 3,837.6 | 369.5 | 10.39× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,675.2 | 350.0 | 10.50× faster |
| cumprod | 3 elements | 1,960.0 | 185.8 | 10.55× faster |
| squared distance | 3 elements | 1,307.4 | 123.4 | 10.59× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,650.1 | 250.0 | 10.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 68,137.4 | 6,390.2 | 10.66× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,220.1 | 300.0 | 10.73× faster |
| sum | 3 elements | 1,828.0 | 169.1 | 10.81× faster |
| linalg.det | 3 × 3 | 3,227.2 | 297.9 | 10.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,300.0 | 1,500.0 | 10.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 71,602.5 | 6,535.2 | 10.96× faster |
| determinant | 3 × 3 | 3,265.6 | 297.1 | 10.99× faster |
| linspace: endpoint=False | 8 samples | 4,980.2 | 450.0 | 11.07× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 77,152.7 | 6,970.3 | 11.07× faster |
| linspace: retstep=True | 8 samples | 5,375.2 | 480.1 | 11.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,801.0 | 1,400.0 | 11.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,000.0 | 1,400.0 | 11.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 25,955.9 | 2,210.1 | 11.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 27,245.9 | 2,310.1 | 11.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,600.5 | 1,400.5 | 11.85× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,630.2 | 390.0 | 11.87× faster |
| allclose | 1,024 elements | 23,998.3 | 2,016.6 | 11.90× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,530.1 | 380.0 | 11.92× faster |
| Output reuse: any | 512 × 3, float64 | 7,910.2 | 660.0 | 11.99× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,800.5 | 1,300.0 | 12.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,055.9 | 2,225.1 | 12.16× faster |
| any | 1,024 elements | 2,946.1 | 240.5 | 12.25× faster |
| distance | 3 elements | 2,111.4 | 165.8 | 12.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 18,000.5 | 1,400.0 | 12.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,900.5 | 1,300.0 | 13.00× faster |
| 2D vector length (norm) | pre-existing rows | 1,550.0 | 119.1 | 13.01× faster |
| linalg.norm | 3 elements | 1,658.7 | 125.6 | 13.21× faster |
| mean | 3 elements | 3,245.6 | 245.0 | 13.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,850.2 | 290.0 | 13.28× faster |
| 3D vector length (norm) | pre-existing rows | 1,539.3 | 115.3 | 13.35× faster |
| 3D vector distance | pre-existing rows | 2,206.0 | 164.1 | 13.44× faster |
| unravel index | 1,024 elements | 14,507.0 | 1,074.5 | 13.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,201.0 | 2,000.0 | 13.60× faster |
| normalize | 3 elements | 2,325.8 | 170.6 | 13.63× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,701.0 | 2,100.0 | 13.67× faster |
| 2D vector distance | pre-existing rows | 2,213.3 | 161.1 | 13.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 18,001.0 | 1,300.0 | 13.85× faster |
| Output reuse: mean | 8 × 3, float64 | 4,900.1 | 350.0 | 14.00× faster |
| all | 3 elements | 2,410.9 | 168.0 | 14.35× faster |
| nansum | 3 elements, finite/NaN | 4,880.7 | 335.0 | 14.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,250.1 | 220.0 | 14.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,345.7 | 1,430.0 | 14.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 18,201.0 | 1,200.5 | 15.16× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,830.1 | 250.0 | 15.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.5 | 400.0 | 15.50× faster |
| Output reuse: std | 8 × 3, float64 | 11,510.4 | 720.1 | 15.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,001.0 | 1,000.0 | 16.00× faster |
| argwhere | 3 elements | 2,967.1 | 181.5 | 16.35× faster |
| roll | 1,024 elements | 9,971.3 | 605.0 | 16.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,500.5 | 1,000.0 | 16.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,851.0 | 900.0 | 16.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,050.5 | 900.0 | 16.72× faster |
| 3D vector normalization | pre-existing rows | 2,523.9 | 150.5 | 16.77× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 352,792.2 | 20,860.8 | 16.91× faster |
| Output reuse: var | 8 × 3, float64 | 10,830.3 | 640.0 | 16.92× faster |
| 2D vector normalization | pre-existing rows | 2,479.5 | 146.2 | 16.96× faster |
| tile | 3 elements | 3,924.1 | 228.5 | 17.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,300.5 | 1,000.0 | 17.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,300.5 | 1,000.0 | 17.30× faster |
| linspace | 3 elements | 5,310.0 | 302.6 | 17.55× faster |
| nanmax | 3 elements, finite/NaN | 3,186.1 | 177.5 | 17.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,105.2 | 340.0 | 17.96× faster |
| roll | 3 elements | 9,111.3 | 499.5 | 18.24× faster |
| nanmin | 3 elements, finite/NaN | 3,148.6 | 172.5 | 18.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,450.5 | 900.0 | 18.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,500.5 | 900.0 | 18.33× faster |
| Array protocol: contains | 3 int64 elements | 1,767.9 | 95.6 | 18.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,235.4 | 580.0 | 19.37× faster |
| Arguments: unique equal nan | 8 elements | 11,090.4 | 570.0 | 19.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,401.0 | 700.0 | 20.57× faster |
| unique: axis=0, return counts | 512 × 2 | 266,824.3 | 12,930.4 | 20.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,550.5 | 700.0 | 20.79× faster |
| unique: return counts | 8 elements | 13,440.5 | 640.0 | 21.00× faster |
| random.randint | 3 elements | 6,786.7 | 323.0 | 21.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,901.0 | 650.0 | 21.39× faster |
| Arguments: var correction | 8 × 3, float64 | 11,385.4 | 530.0 | 21.48× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,140.4 | 500.1 | 22.28× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,610.6 | 860.0 | 22.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,900.4 | 520.0 | 22.89× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 273,114.4 | 11,680.4 | 23.38× faster |
| unique: axis=0, return index | 512 × 2 | 310,180.7 | 12,765.5 | 24.30× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,715.4 | 480.0 | 24.41× faster |
| Arguments: std correction | 8 × 3, float64 | 11,905.4 | 480.0 | 24.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 15,101.0 | 600.0 | 25.17× faster |
| Arguments: unique options | 8 elements | 21,755.7 | 860.0 | 25.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 25,670.9 | 980.0 | 26.19× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,701.0 | 550.0 | 26.73× faster |
| unique | 3 elements | 9,001.0 | 333.7 | 26.97× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,200.5 | 600.0 | 27.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,600.5 | 500.0 | 31.20× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,150.5 | 500.0 | 32.30× faster |
| isclose | 3 elements | 17,206.1 | 526.5 | 32.68× faster |
| std | 3 elements | 12,074.9 | 313.5 | 38.52× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,431.9 | 1,010.1 | 53.89× faster |
| allclose | 3 elements | 19,459.2 | 344.5 | 56.49× faster |
| unique: axis=0, return index | 8 × 2 | 56,171.9 | 850.0 | 66.08× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 77,972.7 | 1,090.0 | 71.53× faster |
| unique: axis=0, return counts | 8 × 2 | 73,057.5 | 850.1 | 85.94× faster |
| cross | 3 elements | 21,705.7 | 158.6 | 136.86× faster |
| 3D vector cross product | pre-existing rows | 23,377.8 | 157.2 | 148.71× faster |
| Array protocol: repr | 3 int64 elements | 35,194.7 | 169.8 | 207.27× faster |
| coplanar | 4 points | 29,154.5 | 78.5 | 371.39× faster |
| coplanar | 1,024 points | 1,362,694.5 | 1,770.6 | 769.62× faster |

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
