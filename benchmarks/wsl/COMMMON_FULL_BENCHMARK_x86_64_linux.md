# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 19:33 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1927/1997**
Median nvarray vs NumPy: **2.65× faster** · Average nvarray vs NumPy: **4.91× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| rint **NumPy wins** | 1,024 elements | 790.5 | 2,163.0 | 2.74× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 890.0 | 2,360.1 | 2.65× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 930.0 | 2,465.1 | 2.65× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 900.0 | 2,310.0 | 2.57× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 910.0 | 2,310.0 | 2.54× slower |
| ceil **NumPy wins** | 1,024 elements | 676.4 | 1,586.0 | 2.34× slower |
| trunc **NumPy wins** | 1,024 elements | 827.0 | 1,762.0 | 2.13× slower |
| floor **NumPy wins** | 1,024 elements | 761.1 | 1,603.6 | 2.11× slower |
| fmin.different **NumPy wins** | 1,024 elements | 727.5 | 1,186.5 | 1.63× slower |
| isnan **NumPy wins** | 1,024 elements | 577.5 | 906.0 | 1.57× slower |
| fmax **NumPy wins** | 1,024 elements | 839.5 | 1,264.0 | 1.51× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,330.2 | 19,810.3 | 1.49× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,450.0 | 2,150.1 | 1.48× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 888.2 | 1,300.5 | 1.46× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,910.0 | 2,780.0 | 1.46× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,650.1 | 18,025.3 | 1.42× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,190.1 | 15,705.2 | 1.40× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,440.0 | 1,990.0 | 1.38× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 891.1 | 1,192.6 | 1.34× slower |
| fmin **NumPy wins** | 1,024 elements | 928.5 | 1,205.0 | 1.30× slower |
| minimum **NumPy wins** | 1,024 elements | 862.5 | 1,071.3 | 1.24× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 711.2 | 866.9 | 1.22× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 2,900.0 | 1.21× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 19,901.0 | 23,900.0 | 1.20× slower |
| maximum **NumPy wins** | 1,024 elements | 840.9 | 1,005.0 | 1.20× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 727.1 | 865.3 | 1.19× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 727.4 | 858.3 | 1.18× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 732.2 | 863.8 | 1.18× slower |
| vecdot **NumPy wins** | 1,024 elements | 798.5 | 933.5 | 1.17× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,242.6 | 7,283.1 | 1.17× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,000.0 | 20,901.0 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,001.0 | 20,900.0 | 1.16× slower |
| argmin **NumPy wins** | 1,024 elements | 1,754.5 | 2,035.0 | 1.16× slower |
| right shift **NumPy wins** | 1,024 elements | 870.0 | 1,003.7 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 20,901.0 | 23,901.0 | 1.14× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 747.4 | 853.8 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,650.5 | 22,400.5 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,900.0 | 22,501.0 | 1.13× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 760.9 | 859.6 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 25,300.0 | 28,401.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,500.5 | 20,550.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,401.0 | 28,200.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,400.0 | 20,400.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 26,100.0 | 28,400.5 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 26,300.0 | 28,500.5 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,200.0 | 20,800.0 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,200.5 | 20,800.0 | 1.08× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,001.0 | 20,400.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,001.0 | 20,400.0 | 1.07× slower |
| argmax **NumPy wins** | 1,024 elements | 1,827.0 | 1,952.5 | 1.07× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 11,950.1 | 12,600.1 | 1.05× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 946.1 | 996.1 | 1.05× slower |
| pow **NumPy wins** | 1,024 elements | 13,676.2 | 14,387.2 | 1.05× slower |
| isinf **NumPy wins** | 1,024 elements | 664.5 | 698.0 | 1.05× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,200.0 | 1.05× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,530.2 | 17,240.2 | 1.04× slower |
| logical and **NumPy wins** | 1,024 elements | 1,604.7 | 1,672.2 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 114.5 | 118.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 117.5 | 121.0 | 1.03× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 9,055.1 | 9,295.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 113.5 | 116.5 | 1.03× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,716.3 | 1,755.0 | 1.02× slower |
| divide **NumPy wins** | 1,024 elements | 951.7 | 971.5 | 1.02× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,650.0 | 1,680.1 | 1.02× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 20,620.2 | 20,845.2 | 1.01× slower |
| true divide **NumPy wins** | 1,024 elements | 974.9 | 982.0 | 1.01× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,550.0 | 1,560.0 | 1.01× slower |
| isfinite **NumPy wins** | 1,024 elements | 684.5 | 688.0 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 26,800.0 | 26,900.5 | 1.00× slower |
| Arguments: asarray copy | 8 × 3, float64 | 180.0 | 180.0 | same speed |
| Arguments: round decimals | 512 × 3, float64 | 4,655.0 | 4,650.0 | 1.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,425.2 | 9,390.2 | 1.00× faster |
| ascontiguousarray | 3 elements | 116.5 | 116.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 77.4 | 77.0 | 1.01× faster |
| Array method: transpose | 1,024 elements | 305.0 | 303.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 81.3 | 80.7 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,150.5 | 54,701.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,130.4 | 27,900.4 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 27,450.5 | 26,900.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.5 | 4,700.0 | 1.02× faster |
| integer not equal | 1,024 elements, int64 | 724.0 | 706.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 37,100.0 | 36,201.0 | 1.02× faster |
| integer equal | 1,024 elements, int64 | 652.4 | 633.6 | 1.03× faster |
| log10 | 1,024 elements | 8,475.1 | 8,202.1 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,650.5 | 54,750.5 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 8,435.2 | 8,150.2 | 1.03× faster |
| Array method: transpose | 3 elements | 307.5 | 296.5 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 37,650.5 | 36,201.0 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,700.0 | 1.04× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,025.2 | 16,315.2 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,350.0 | 21,301.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 24,143.4 | 22,999.8 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,000.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 130,399.3 | 124,092.2 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,600.0 | 19,601.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 15,500.0 | 1.05× faster |
| sinh | 1,024 elements | 11,732.2 | 11,156.1 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,300.0 | 18,350.5 | 1.05× faster |
| Array method: tolist | 3 elements | 204.8 | 194.7 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 21,150.5 | 20,100.0 | 1.05× faster |
| logical not | 1,024 elements | 1,299.9 | 1,235.1 | 1.05× faster |
| log1p | 1,024 elements | 6,877.1 | 6,523.6 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,700.0 | 21,501.0 | 1.06× faster |
| exp | 1,024 elements | 5,525.1 | 5,233.1 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 110,079.5 | 104,221.4 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 265.5 | 251.3 | 1.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,675.1 | 8,200.1 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 16,150.5 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 180.0 | 170.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,800.0 | 19,550.5 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,092.9 | 2,901.8 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,500.0 | 1.07× faster |
| left shift | 1,024 elements | 784.4 | 734.0 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,935.3 | 19,560.2 | 1.07× faster |
| arctan | 1,024 elements | 6,387.6 | 5,959.6 | 1.07× faster |
| arcsinh | 1,024 elements | 19,042.3 | 17,761.7 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 539.1 | 502.0 | 1.07× faster |
| arcsin | 1,024 elements | 6,598.6 | 6,141.1 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,800.0 | 18,400.0 | 1.08× faster |
| power | 1,024 elements | 17,048.7 | 15,832.2 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,300.0 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 21,000.5 | 19,500.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,465.1 | 6,930.1 | 1.08× faster |
| arctan2 | 1,024 elements | 15,254.2 | 14,157.2 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 19,300.0 | 1.08× faster |
| tan | 1,024 elements | 7,706.1 | 7,148.4 | 1.08× faster |
| Output reuse: tan | 512 × 3, float64 | 11,550.2 | 10,710.1 | 1.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,500.0 | 16,200.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,120.1 | 8,435.2 | 1.08× faster |
| fabs | 3 elements | 383.5 | 354.5 | 1.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 5,900.0 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 9,940.2 | 9,150.1 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,900.0 | 15,500.0 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| operator.left shift | 1,024 elements | 795.7 | 727.6 | 1.09× faster |
| random.uniform | 1,024 elements | 8,090.1 | 7,394.6 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,150.0 | 18,400.0 | 1.10× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,730.1 | 7,050.1 | 1.10× faster |
| expm1 | 1,024 elements | 5,535.1 | 5,037.6 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| sign | 1,024 elements | 1,269.2 | 1,153.0 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 6,050.5 | 1.11× faster |
| not equal | 1,024 elements | 669.8 | 604.4 | 1.11× faster |
| divmod | 1,024 elements | 9,330.0 | 8,400.1 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 20,050.5 | 18,000.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 107,719.5 | 96,372.8 | 1.12× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,520.0 | 2,250.0 | 1.12× faster |
| sin | 1,024 elements | 6,474.1 | 5,769.8 | 1.12× faster |
| arccos | 1,024 elements | 6,534.0 | 5,818.3 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 337.0 | 299.5 | 1.13× faster |
| Output reuse: exp | 512 × 3, float64 | 7,640.1 | 6,780.1 | 1.13× faster |
| Output reuse: sinh | 8 × 3, float64 | 710.0 | 630.0 | 1.13× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,050.5 | 14,201.0 | 1.13× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 24,900.5 | 21,900.0 | 1.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 725.9 | 636.9 | 1.14× faster |
| bincount | 1,024 elements | 1,449.5 | 1,271.5 | 1.14× faster |
| equal | 1,024 elements | 623.7 | 545.9 | 1.14× faster |
| round.decimals | 1,024 elements | 4,449.1 | 3,877.6 | 1.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 19,500.0 | 16,900.5 | 1.15× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,890.1 | 5,100.0 | 1.15× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,750.0 | 1,510.1 | 1.16× faster |
| sin out | 512 elements | 4,120.1 | 3,550.0 | 1.16× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,600.0 | 14,300.0 | 1.16× faster |
| interp | 1,024 elements | 6,916.6 | 5,953.6 | 1.16× faster |
| Array method: tobytes | 3 elements | 158.6 | 136.3 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 16,800.0 | 14,401.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 5,100.0 | 1.17× faster |
| Output reuse: clip | 512 × 3, float64 | 3,270.0 | 2,800.1 | 1.17× faster |
| square | 3 elements | 396.5 | 339.5 | 1.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,900.0 | 1.17× faster |
| mod | 1,024 elements | 8,910.9 | 7,590.8 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 87,020.2 | 74,121.5 | 1.17× faster |
| around.decimals | 1,024 elements | 4,668.1 | 3,974.6 | 1.17× faster |
| less | 1,024 elements | 632.5 | 538.3 | 1.17× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,410.1 | 1,200.0 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| Array method: max | 1,024 elements | 985.1 | 835.2 | 1.18× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,330.1 | 7,045.1 | 1.18× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.1 | 490.0 | 1.18× faster |
| Output reuse: signbit | 512 × 3, float64 | 700.0 | 590.0 | 1.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 3,200.0 | 1.19× faster |
| greater | 1,024 elements | 677.0 | 570.1 | 1.19× faster |
| log | 1,024 elements | 5,377.1 | 4,515.1 | 1.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 870.0 | 730.0 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 860.0 | 720.0 | 1.19× faster |
| Array method: min | 1,024 elements | 890.3 | 742.8 | 1.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,750.5 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| remainder | 1,024 elements | 8,640.8 | 7,195.1 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 17,500.0 | 14,500.0 | 1.21× faster |
| log2 | 1,024 elements | 5,631.1 | 4,661.1 | 1.21× faster |
| less equal | 1,024 elements | 651.8 | 538.8 | 1.21× faster |
| greater equal | 1,024 elements | 651.6 | 538.1 | 1.21× faster |
| cos | 1,024 elements | 6,676.9 | 5,493.4 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,350.5 | 4,400.0 | 1.22× faster |
| round | 1,024 elements | 1,954.7 | 1,603.1 | 1.22× faster |
| pow | 3 elements | 522.5 | 427.5 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 237.5 | 193.0 | 1.23× faster |
| Output reuse: degrees | 8 × 3, float64 | 480.0 | 390.0 | 1.23× faster |
| fmin | 3 elements | 463.0 | 375.5 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,400.0 | 1.24× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| floor divide | 1,024 elements | 8,586.6 | 6,946.0 | 1.24× faster |
| Output reuse: expm1 | 8 × 3, float64 | 570.0 | 460.0 | 1.24× faster |
| Output reuse: exp | 8 × 3, float64 | 560.0 | 450.0 | 1.24× faster |
| Output reuse: log | 8 × 3, float64 | 550.0 | 440.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.5 | 800.0 | 1.25× faster |
| trunc | 3 elements | 442.0 | 353.0 | 1.25× faster |
| Output reuse: arctan | 8 × 3, float64 | 590.0 | 470.0 | 1.26× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,760.1 | 3,765.1 | 1.26× faster |
| Output reuse: log2 | 8 × 3, float64 | 550.0 | 435.0 | 1.26× faster |
| Output reuse: remainder | 8 × 3, float64 | 855.0 | 675.0 | 1.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| Output reuse: arcsin | 8 × 3, float64 | 600.0 | 470.0 | 1.28× faster |
| flip | 1,024 elements | 551.0 | 430.5 | 1.28× faster |
| around | 1,024 elements | 2,104.5 | 1,640.5 | 1.28× faster |
| Output reuse: greater equal | 512 × 3, float64 | 950.0 | 740.0 | 1.28× faster |
| integer operator.equal | 1,024 elements, int64 | 778.7 | 606.1 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,451.0 | 5,000.0 | 1.29× faster |
| Output reuse: less | 512 × 3, float64 | 930.0 | 720.1 | 1.29× faster |
| Array method: reshape | 1,024 elements | 280.6 | 216.3 | 1.30× faster |
| Output reuse: greater | 512 × 3, float64 | 960.0 | 740.0 | 1.30× faster |
| Output reuse: equal | 512 × 3, float64 | 955.1 | 735.0 | 1.30× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| remainder | 3 elements | 502.5 | 385.0 | 1.31× faster |
| Output reuse: square | 8 × 3, float64 | 470.0 | 360.0 | 1.31× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,410.1 | 3,370.0 | 1.31× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.0 | 740.0 | 1.31× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 440.0 | 1.32× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 720.0 | 1.32× faster |
| Output reuse: power | 8 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,706.6 | 2,785.3 | 1.33× faster |
| mod | 3 elements | 447.4 | 335.7 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,000.0 | 750.0 | 1.33× faster |
| power | 3 elements | 606.4 | 452.8 | 1.34× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,110.1 | 3,060.1 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| squeeze | 1 × 3 | 350.5 | 259.5 | 1.35× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 810.0 | 1.36× faster |
| Output reuse: log10 | 8 × 3, float64 | 710.0 | 520.0 | 1.37× faster |
| sqrt | 1,024 elements | 1,150.0 | 839.8 | 1.37× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,655.1 | 9,225.1 | 1.37× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,660.1 | 9,225.1 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: square | 512 × 3, float64 | 880.0 | 640.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,300.0 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,560.0 | 1,125.1 | 1.39× faster |
| sqrt out | 512 elements | 1,040.1 | 750.0 | 1.39× faster |
| signbit | 1,024 elements | 625.0 | 450.5 | 1.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 570.0 | 410.0 | 1.39× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,850.5 | 4,200.0 | 1.39× faster |
| flip | 3 elements | 547.0 | 391.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 5,000.0 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 765.0 | 545.2 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 5,000.0 | 1.42× faster |
| multiply | 1,024 elements | 964.7 | 676.7 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 770.9 | 539.1 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 2,900.0 | 1.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 4,400.0 | 1.43× faster |
| take | 1,024 elements | 3,730.0 | 2,591.0 | 1.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 7,000.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,800.0 | 4,700.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 4,900.0 | 1.45× faster |
| float64 | scalar 3 | 196.5 | 135.5 | 1.45× faster |
| copysign | 3 elements | 438.0 | 302.0 | 1.45× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,440.0 | 985.0 | 1.46× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| Array method: ravel | 3 elements | 202.5 | 138.0 | 1.47× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,500.0 | 1,020.0 | 1.47× faster |
| float64 | scalar 1,024 | 200.0 | 136.0 | 1.47× faster |
| fromiter | 1,024 elements | 21,133.8 | 14,321.2 | 1.48× faster |
| floor divide | 3 elements | 456.5 | 309.1 | 1.48× faster |
| Array method: reshape | 3 elements | 282.8 | 191.1 | 1.48× faster |
| random.seed | seed value | 1,642.5 | 1,108.5 | 1.48× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 482.6 | 324.1 | 1.49× faster |
| square | 1,024 elements | 719.5 | 483.0 | 1.49× faster |
| integer multiply | 1,024 elements, int64 | 773.2 | 518.2 | 1.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 3,200.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.5 | 2,200.0 | 1.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,580.1 | 1,050.0 | 1.50× faster |
| diagonal | 32 × 32 | 1,057.5 | 702.5 | 1.51× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,350.1 | 1,560.0 | 1.51× faster |
| unique | 1,024 elements | 12,507.2 | 8,296.1 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 3,500.0 | 1.51× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,365.0 | 900.0 | 1.52× faster |
| nvarray | 3 elements | 219.8 | 144.8 | 1.52× faster |
| Output reuse: negative | 512 × 3, float64 | 820.1 | 540.0 | 1.52× faster |
| zeros | 1,024 elements | 342.9 | 225.7 | 1.52× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,535.0 | 1,010.0 | 1.52× faster |
| Array method: ravel | 1,024 elements | 208.4 | 137.1 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 4,000.0 | 1.53× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.0 | 720.1 | 1.53× faster |
| fmax | 3 elements | 458.0 | 299.5 | 1.53× faster |
| Arguments: fromiter count | 512 Python integers | 10,775.2 | 7,040.1 | 1.53× faster |
| zeros | 3 elements | 219.2 | 143.2 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 3,200.0 | 1.53× faster |
| iterable | 1,024 elements | 182.5 | 118.5 | 1.54× faster |
| concatenate | 3 elements | 651.5 | 423.0 | 1.54× faster |
| subtract | 1,024 elements | 814.6 | 528.7 | 1.54× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,545.1 | 1,000.0 | 1.55× faster |
| Output reuse: hypot | 512 × 3, float64 | 11,735.2 | 7,595.1 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,350.5 | 4,100.0 | 1.55× faster |
| iterable | 3 elements | 185.5 | 119.5 | 1.55× faster |
| empty | 1,024 elements | 252.4 | 161.7 | 1.56× faster |
| Output reuse: divide | 512 × 3, float64 | 1,580.1 | 1,010.0 | 1.56× faster |
| add | 1,024 elements | 839.4 | 535.8 | 1.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,550.0 | 2,900.0 | 1.57× faster |
| empty | 3 elements | 220.9 | 140.7 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.5 | 1,400.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,050.5 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,465.1 | 930.0 | 1.58× faster |
| hypot | 1,024 elements | 9,502.9 | 6,019.8 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,300.5 | 1.58× faster |
| concatenate | 1,024 elements | 1,093.5 | 691.0 | 1.58× faster |
| Array method: prod | 1,024 elements | 1,979.5 | 1,245.5 | 1.59× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,130.1 | 710.0 | 1.59× faster |
| atleast 1d | 1,024 elements | 348.0 | 218.0 | 1.60× faster |
| frombuffer.writable | 1,024 elements | 294.0 | 184.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 13,450.0 | 8,400.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 680.0 | 1.60× faster |
| frombuffer.writable | 3 elements | 294.5 | 183.5 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,200.0 | 5,100.0 | 1.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.1 | 1,720.0 | 1.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 67,535.9 | 41,905.6 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 920.0 | 570.0 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,180.0 | 730.0 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,180.0 | 730.0 | 1.62× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,050.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,400.0 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 696.3 | 428.0 | 1.63× faster |
| Array method: copy | 3 elements | 359.7 | 220.8 | 1.63× faster |
| Array method: astype | 1,024 elements | 1,069.5 | 653.7 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,200.0 | 5,000.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,300.0 | 1,400.0 | 1.64× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 71,366.0 | 43,400.6 | 1.64× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,850.1 | 2,340.0 | 1.65× faster |
| integer operator.multiply | 1,024 elements, int64 | 854.5 | 518.8 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Output reuse: invert | 512 × 3, int64 | 815.1 | 490.0 | 1.66× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| where(condition): 1d | 8 elements | 450.0 | 270.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| in-place power | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| nvarray | 1,024 elements | 340.9 | 204.2 | 1.67× faster |
| Output reuse: arccos | 8 × 3, float64 | 585.0 | 350.0 | 1.67× faster |
| atleast 1d | 3 elements | 366.0 | 218.5 | 1.68× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 650.1 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 7,200.0 | 1.68× faster |
| atleast 2d | 3 elements | 639.0 | 380.0 | 1.68× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 775.0 | 460.0 | 1.68× faster |
| bincount | 3 elements | 450.0 | 266.5 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 1,300.0 | 1.69× faster |
| Array method: astype | 3 elements | 402.1 | 237.3 | 1.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,340.0 | 790.0 | 1.70× faster |
| Output reuse: cos | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,020.0 | 600.0 | 1.70× faster |
| Arguments: take clip | 512 × 3, float64 | 2,980.1 | 1,750.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,900.5 | 5,800.0 | 1.71× faster |
| Output reuse: add | 512 × 3, float64 | 1,110.1 | 650.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,750.5 | 1.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,220.0 | 710.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,800.0 | 1.72× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,810.0 | 1,630.0 | 1.72× faster |
| Array method: flatten | 3 elements | 293.3 | 170.1 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 746.6 | 432.5 | 1.73× faster |
| array | 3 elements | 395.1 | 228.5 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 640.0 | 370.0 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 850.0 | 490.0 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 6,067.1 | 3,496.1 | 1.74× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,350.5 | 2,500.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.5 | 2,700.0 | 1.74× faster |
| logical or | 1,024 elements | 1,603.2 | 919.9 | 1.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,615.1 | 2,070.0 | 1.75× faster |
| integer add | 1,024 elements, int64 | 710.5 | 406.3 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,190.0 | 680.0 | 1.75× faster |
| Output reuse: divide | 8 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,180.0 | 670.0 | 1.76× faster |
| absolute | 1,024 elements | 696.4 | 394.9 | 1.76× faster |
| where(condition): 1d | 512 elements | 1,500.0 | 850.0 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 600.0 | 340.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,600.0 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: transpose axes | 512 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| fromiter | 3 elements | 782.5 | 442.0 | 1.77× faster |
| multiply | 3 elements | 523.7 | 295.6 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.5 | 2,200.0 | 1.77× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| abs | 1,024 elements | 785.2 | 440.1 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,400.0 | 5,800.0 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 540.1 | 300.0 | 1.80× faster |
| arcsinh | 3 elements | 465.5 | 258.5 | 1.80× faster |
| isnan | 3 elements | 375.0 | 208.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 560.0 | 310.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,300.0 | 6,800.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: transpose axes | 8 × 3, float64 | 670.0 | 370.0 | 1.81× faster |
| operator.matmul | 1,024 elements | 943.5 | 519.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 440.0 | 1.82× faster |
| Output reuse: concatenate | 8 × 3, float64 | 910.0 | 500.1 | 1.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 74,195.9 | 40,770.6 | 1.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 75,176.0 | 41,185.5 | 1.83× faster |
| log1p | 3 elements | 429.0 | 235.0 | 1.83× faster |
| repeat | 1,024 elements | 2,906.5 | 1,590.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 300.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,995.1 | 2,170.1 | 1.84× faster |
| fmin.different | 3 elements | 389.5 | 211.5 | 1.84× faster |
| expm1 | 3 elements | 442.5 | 240.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 2,600.0 | 1.85× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.0 | 1,000.0 | 1.85× faster |
| bitwise and | 1,024 elements | 764.0 | 412.6 | 1.85× faster |
| nonzero | 3 elements | 763.5 | 412.0 | 1.85× faster |
| log2 | 3 elements | 425.0 | 228.5 | 1.86× faster |
| atleast 2d | 1,024 elements | 653.5 | 351.0 | 1.86× faster |
| log | 3 elements | 426.5 | 229.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 26,450.5 | 14,200.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,750.5 | 2,550.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 2,200.0 | 1.86× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 820.0 | 440.0 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,535.4 | 17,415.2 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| log10 | 3 elements | 449.0 | 240.0 | 1.87× faster |
| where(condition): 2d | 512 × 2 | 5,270.0 | 2,815.1 | 1.87× faster |
| Output reuse: stack | 512 × 3, float64 | 7,760.1 | 4,145.0 | 1.87× faster |
| sin out | 8 elements | 590.0 | 315.1 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,500.5 | 13,601.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 400.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| rint | 3 elements | 474.0 | 252.5 | 1.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 410.0 | 1.88× faster |
| Arguments: empty like shape | 512 × 3, float64 | 545.0 | 290.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 470.0 | 250.0 | 1.88× faster |
| degrees | 3 elements | 406.8 | 216.2 | 1.88× faster |
| integer power | 1,024 elements, int64 | 1,986.2 | 1,055.5 | 1.88× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,200.5 | 1,700.0 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,930.0 | 1,025.1 | 1.88× faster |
| isinf | 3 elements | 405.0 | 215.0 | 1.88× faster |
| subtract | 3 elements | 437.7 | 232.3 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 2,016.3 | 1,069.9 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,600.0 | 3,500.0 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,870.0 | 1,520.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| sinh | 3 elements | 477.5 | 252.5 | 1.89× faster |
| add | 3 elements | 434.3 | 229.6 | 1.89× faster |
| rad2deg | 3 elements | 454.9 | 240.3 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.5 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| frombuffer | 3 elements | 353.5 | 185.5 | 1.91× faster |
| frombuffer | 1,024 elements | 346.0 | 181.5 | 1.91× faster |
| true divide | 3 elements | 428.0 | 224.3 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,100.0 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 355.5 | 186.0 | 1.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 920.0 | 480.0 | 1.92× faster |
| arange | 1,024 elements | 771.9 | 402.6 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,500.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 26,900.0 | 14,000.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 27,600.5 | 14,350.5 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 28,701.0 | 14,900.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| empty like | 1,024 elements | 376.5 | 195.0 | 1.93× faster |
| var | 3 elements | 13,709.7 | 7,096.1 | 1.93× faster |
| integer operator.power | 1,024 elements, int64 | 2,073.2 | 1,072.6 | 1.93× faster |
| integer operator.absolute | 1,024 elements, int64 | 703.5 | 363.9 | 1.93× faster |
| radians | 3 elements | 416.8 | 215.5 | 1.93× faster |
| empty like | 3 elements | 397.5 | 205.5 | 1.93× faster |
| isfinite | 3 elements | 416.5 | 215.0 | 1.94× faster |
| var | 1,024 elements | 16,832.7 | 8,681.6 | 1.94× faster |
| exp | 3 elements | 433.5 | 223.5 | 1.94× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,350.2 | 6,360.1 | 1.94× faster |
| integer absolute | 1,024 elements, int64 | 714.8 | 368.0 | 1.94× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 900.0 | 1.94× faster |
| signbit | 3 elements | 413.5 | 212.5 | 1.95× faster |
| deg2rad | 3 elements | 417.8 | 214.5 | 1.95× faster |
| arcsin | 3 elements | 449.0 | 230.5 | 1.95× faster |
| linalg.norm | 1,024 elements | 1,771.1 | 908.5 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,250.0 | 10,900.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| integer abs | 1,024 elements, int64 | 718.6 | 367.6 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 28,550.5 | 14,600.0 | 1.96× faster |
| Output reuse: isnan | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| Output reuse: isinf | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 2,450.0 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 2,500.0 | 1.96× faster |
| Output reuse: sign | 8 × 3, float64 | 490.0 | 250.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 2,700.0 | 1.96× faster |
| matmul | 1,024 elements | 924.9 | 470.9 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 2,900.0 | 1.97× faster |
| Array protocol: unpickle | 3 int64 elements | 5,804.7 | 2,946.8 | 1.97× faster |
| normalize | 1,024 elements | 3,397.4 | 1,724.1 | 1.97× faster |
| integer operator.negative | 1,024 elements, int64 | 633.1 | 321.1 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,550.0 | 1,800.0 | 1.97× faster |
| Array protocol: pickle | 1,024 int64 elements | 9,195.2 | 4,661.8 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 730.0 | 370.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 27,850.0 | 14,100.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 438.3 | 221.8 | 1.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.5 | 2,200.0 | 1.98× faster |
| 3D vector subtraction | pre-existing rows | 437.9 | 220.7 | 1.98× faster |
| Output reuse: subtract | 8 × 3, float64 | 695.0 | 350.0 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 437.0 | 219.9 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,300.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 950.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 850.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,350.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.5 | 900.0 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 438.8 | 219.3 | 2.00× faster |
| 2D vector addition | pre-existing rows | 436.1 | 217.7 | 2.00× faster |
| bitwise or | 1,024 elements | 765.0 | 381.2 | 2.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 33,020.4 | 16,430.2 | 2.01× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 907.7 | 450.1 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 2,600.0 | 2.02× faster |
| 3D vector component-wise multiplication | pre-existing rows | 445.9 | 220.2 | 2.02× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 370.0 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 733.4 | 361.8 | 2.03× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| logical xor | 3 elements | 457.3 | 225.4 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 570.5 | 281.0 | 2.03× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,335.1 | 1,640.1 | 2.03× faster |
| divide | 3 elements | 426.1 | 209.3 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 22,400.0 | 11,000.0 | 2.04× faster |
| integer true divide | 1,024 elements, int64 | 2,520.8 | 1,237.7 | 2.04× faster |
| arctan | 3 elements | 457.5 | 224.5 | 2.04× faster |
| maximum | 3 elements | 446.0 | 218.8 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.0 | 4,700.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: negative | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 46,700.5 | 22,800.0 | 2.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 32,270.4 | 15,745.2 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,830.1 | 5,770.1 | 2.05× faster |
| integer divide | 1,024 elements, int64 | 2,518.4 | 1,227.5 | 2.05× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,090.1 | 2,480.0 | 2.05× faster |
| operator.xor | 1,024 elements | 780.2 | 379.9 | 2.05× faster |
| Array method: flatten | 1,024 elements | 495.0 | 240.9 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,750.0 | 850.0 | 2.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,750.0 | 850.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| floor | 3 elements | 419.7 | 203.8 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 669.8 | 324.4 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 25,200.0 | 12,200.0 | 2.07× faster |
| ndim | 3 elements | 296.0 | 143.0 | 2.07× faster |
| ndim | 1,024 elements | 296.0 | 143.0 | 2.07× faster |
| logical or | 3 elements | 444.0 | 214.3 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| sqrt out | 8 elements | 540.0 | 260.0 | 2.08× faster |
| Arguments: take clip | 8 × 3, float64 | 1,350.0 | 650.0 | 2.08× faster |
| ptp | 1,024 elements | 2,938.0 | 1,413.5 | 2.08× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,320.0 | 635.0 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 870.7 | 418.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,600.0 | 11,300.0 | 2.09× faster |
| size | 3 elements | 330.0 | 158.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 33,060.4 | 15,805.2 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 24,600.0 | 11,750.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,100.0 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,050.0 | 500.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.5 | 1,000.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,800.0 | 2.10× faster |
| size | 1,024 elements | 326.5 | 155.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,850.0 | 2,300.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,700.0 | 3,650.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 900.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,500.0 | 2.11× faster |
| arctan2 | 3 elements | 470.8 | 222.5 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 2,500.0 | 2.12× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 870.0 | 410.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,700.0 | 2.12× faster |
| arange | 3 elements | 464.8 | 218.9 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 5,600.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 30,001.0 | 14,100.0 | 2.13× faster |
| copy | 3 elements | 552.5 | 259.0 | 2.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,324.3 | 620.4 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 25,200.0 | 11,800.0 | 2.14× faster |
| Output reuse: positive | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,700.1 | 1,260.0 | 2.14× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,770.0 | 1,290.1 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 24,500.0 | 11,400.0 | 2.15× faster |
| Output reuse: isnan | 512 × 3, float64 | 775.1 | 360.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,900.0 | 3,200.0 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,740.9 | 1,265.4 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,650.5 | 2,600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,300.0 | 2.17× faster |
| bitwise xor | 1,024 elements | 844.7 | 388.1 | 2.18× faster |
| integer pow | 3 elements, int64 | 415.1 | 190.5 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,750.0 | 3,550.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 23,800.0 | 10,900.0 | 2.18× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| Output reuse: minimum | 8 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 3,100.0 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,720.1 | 2,150.0 | 2.20× faster |
| integer power | 3 elements, int64 | 413.7 | 188.1 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 7,606.8 | 3,457.2 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 950.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,550.0 | 700.0 | 2.21× faster |
| copysign | 1,024 elements | 1,899.5 | 856.5 | 2.22× faster |
| 2D vector component-wise division | pre-existing rows | 424.2 | 190.9 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: isfinite | 512 × 3, float64 | 800.0 | 360.0 | 2.22× faster |
| column stack | 1,024 elements | 3,096.0 | 1,393.0 | 2.22× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,320.1 | 2,390.0 | 2.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 780.0 | 350.0 | 2.23× faster |
| isscalar | 3 elements | 972.0 | 436.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,400.0 | 5,550.5 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 4,600.0 | 2.24× faster |
| Array method: copy | 1,024 elements | 564.0 | 251.8 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,500.0 | 2.24× faster |
| 3D vector component-wise division | pre-existing rows | 433.0 | 193.3 | 2.24× faster |
| dot | 1,024 elements | 796.1 | 354.1 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,200.0 | 12,950.5 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,650.0 | 2,500.0 | 2.26× faster |
| integer divmod | 3 elements, int64 | 1,003.1 | 443.8 | 2.26× faster |
| clip | 1,024 elements | 3,283.7 | 1,452.4 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| operator.divmod | 3 elements | 1,140.6 | 500.9 | 2.28× faster |
| invert | 1,024 elements | 747.0 | 328.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 30,750.0 | 13,500.0 | 2.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,050.0 | 900.0 | 2.28× faster |
| integer floor divide | 3 elements, int64 | 435.2 | 191.0 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.5 | 2,500.0 | 2.28× faster |
| interp.periodic | 1,024 elements | 37,614.5 | 16,482.2 | 2.28× faster |
| integer not equal | 3 elements, int64 | 430.0 | 188.4 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| bitwise invert | 1,024 elements | 653.4 | 284.2 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,300.0 | 2.30× faster |
| bitwise not | 1,024 elements | 663.3 | 287.7 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 650.0 | 2.31× faster |
| ceil | 3 elements | 415.1 | 179.5 | 2.31× faster |
| integer remainder | 3 elements, int64 | 437.6 | 189.0 | 2.32× faster |
| diagonal | 1 × 3 | 1,088.5 | 470.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,800.0 | 2,500.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,500.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,500.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,250.5 | 5,700.0 | 2.32× faster |
| left shift | 3 elements | 433.4 | 186.4 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 30,250.5 | 13,000.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 27,000.5 | 11,600.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 600.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,700.0 | 10,150.5 | 2.33× faster |
| integer greater | 3 elements, int64 | 431.8 | 184.7 | 2.34× faster |
| integer add | 3 elements, int64 | 418.5 | 178.9 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 447.2 | 191.0 | 2.34× faster |
| integer equal | 3 elements, int64 | 431.8 | 184.4 | 2.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.0 | 1,600.0 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 663.2 | 282.8 | 2.35× faster |
| integer less equal | 3 elements, int64 | 433.0 | 184.5 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,800.0 | 5,450.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,750.0 | 1,170.0 | 2.35× faster |
| sin | 3 elements | 432.3 | 183.9 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 850.5 | 2.35× faster |
| inner | 1,024 elements | 1,053.5 | 448.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,701.0 | 12,200.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 24,000.5 | 10,200.5 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 895.0 | 380.1 | 2.35× faster |
| isscalar | 1,024 elements | 1,079.0 | 458.0 | 2.36× faster |
| logical and | 3 elements | 444.8 | 188.8 | 2.36× faster |
| integer mod | 3 elements, int64 | 443.9 | 188.4 | 2.36× faster |
| integer greater equal | 3 elements, int64 | 434.4 | 184.3 | 2.36× faster |
| bitwise or | 3 elements | 433.9 | 183.6 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 24,600.0 | 10,400.5 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| integer less | 3 elements, int64 | 458.7 | 193.4 | 2.37× faster |
| integer multiply | 3 elements, int64 | 422.9 | 178.3 | 2.37× faster |
| bitwise and | 3 elements | 435.2 | 183.4 | 2.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,900.0 | 800.0 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| hypot | 3 elements | 456.4 | 191.7 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 1,350.1 | 565.0 | 2.39× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,590.0 | 665.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,500.0 | 2,300.0 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| cos | 3 elements | 413.8 | 173.0 | 2.39× faster |
| arccos | 3 elements | 405.3 | 169.4 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 24,000.0 | 10,000.5 | 2.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 28,200.0 | 11,750.5 | 2.40× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 300.0 | 2.40× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 300.0 | 2.40× faster |
| not equal | 3 elements | 493.7 | 205.7 | 2.40× faster |
| minimum | 3 elements | 510.7 | 212.5 | 2.40× faster |
| bitwise xor | 3 elements | 444.9 | 185.0 | 2.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,200.5 | 11,300.0 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,300.0 | 10,900.0 | 2.41× faster |
| squared length | 1,024 elements | 849.7 | 352.1 | 2.41× faster |
| equal | 3 elements | 452.9 | 187.6 | 2.41× faster |
| less | 3 elements | 449.1 | 185.9 | 2.42× faster |
| less equal | 3 elements | 447.0 | 185.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,800.0 | 2,400.0 | 2.42× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,550.5 | 2,700.0 | 2.43× faster |
| Array method: prod | 3 elements | 779.5 | 321.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 32,850.5 | 13,500.0 | 2.43× faster |
| result type | 3 elements | 270.6 | 111.1 | 2.44× faster |
| integer positive | 3 elements, int64 | 398.9 | 163.5 | 2.44× faster |
| integer maximum | 3 elements, int64 | 422.3 | 173.0 | 2.44× faster |
| integer subtract | 3 elements, int64 | 429.2 | 175.7 | 2.44× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 900.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.5 | 4,701.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 31,450.5 | 12,851.0 | 2.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,000.0 | 2.45× faster |
| integer negative | 3 elements, int64 | 402.2 | 164.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 28,500.0 | 11,550.5 | 2.47× faster |
| squared distance | 1,024 elements | 2,063.4 | 835.8 | 2.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 850.5 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.5 | 1,700.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,900.0 | 3,600.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 28,451.0 | 11,500.0 | 2.47× faster |
| integer abs | 3 elements, int64 | 400.4 | 161.8 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 2,200.5 | 2.48× faster |
| 2D vector absolute value | pre-existing rows | 380.4 | 153.5 | 2.48× faster |
| integer operator.less | 3 elements, int64 | 477.6 | 192.7 | 2.48× faster |
| integer operator.less equal | 3 elements, int64 | 547.0 | 220.1 | 2.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 28,601.0 | 11,500.5 | 2.49× faster |
| in-place mod | 1,024 elements | 8,100.0 | 3,250.5 | 2.49× faster |
| nanmax | 1,024 elements, finite/NaN | 4,465.6 | 1,791.0 | 2.49× faster |
| sign | 3 elements | 431.0 | 172.8 | 2.49× faster |
| bitwise not | 3 elements | 403.0 | 161.4 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,750.0 | 2,700.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 700.0 | 280.0 | 2.50× faster |
| integer operator.not equal | 3 elements, int64 | 452.7 | 180.8 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 32,550.5 | 13,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 30,950.5 | 12,350.5 | 2.51× faster |
| 3D vector absolute value | pre-existing rows | 379.2 | 151.3 | 2.51× faster |
| shape | 3 elements | 300.0 | 119.5 | 2.51× faster |
| result type | 1,024 elements | 273.9 | 109.1 | 2.51× faster |
| integer operator.bitwise or | 3 elements, int64 | 499.5 | 198.8 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,550.5 | 3,800.0 | 2.51× faster |
| integer absolute | 3 elements, int64 | 402.2 | 159.8 | 2.52× faster |
| integer operator.greater | 3 elements, int64 | 455.2 | 180.8 | 2.52× faster |
| array equal | 1,024 elements | 1,917.5 | 758.5 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 710.0 | 280.0 | 2.54× faster |
| greater equal | 3 elements | 469.9 | 185.3 | 2.54× faster |
| bitwise invert | 3 elements | 406.6 | 160.2 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| negative | 1,024 elements | 836.4 | 329.4 | 2.54× faster |
| integer operator.greater equal | 3 elements, int64 | 457.1 | 180.0 | 2.54× faster |
| random.randint | 1,024 elements | 13,916.2 | 5,467.6 | 2.55× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,190.0 | 860.0 | 2.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.1 | 860.0 | 2.55× faster |
| greater | 3 elements | 494.5 | 194.1 | 2.55× faster |
| integer minimum | 3 elements, int64 | 435.2 | 170.8 | 2.55× faster |
| shape | 1,024 elements | 302.0 | 118.5 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 410.0 | 160.6 | 2.55× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.1 | 270.0 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 457.6 | 179.0 | 2.56× faster |
| tan | 3 elements | 452.7 | 177.0 | 2.56× faster |
| random.rand | 3 elements | 723.0 | 282.5 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 401.2 | 156.7 | 2.56× faster |
| invert | 3 elements | 457.8 | 178.7 | 2.56× faster |
| column stack | 3 elements | 1,944.5 | 758.5 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 680.0 | 265.0 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,750.5 | 1,850.0 | 2.57× faster |
| operator.right shift | 3 elements | 473.2 | 184.2 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,030.0 | 400.0 | 2.58× faster |
| bool | scalar 1,024 | 309.0 | 120.0 | 2.58× faster |
| integer operator.equal | 3 elements, int64 | 514.0 | 199.6 | 2.58× faster |
| operator.left shift | 3 elements | 475.1 | 183.9 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 850.5 | 2.59× faster |
| integer operator.absolute | 3 elements, int64 | 411.1 | 158.9 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| positive | 3 elements | 467.5 | 180.5 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,200.0 | 2.59× faster |
| 3D vector unary plus | pre-existing rows | 405.5 | 156.5 | 2.59× faster |
| cumprod | 1,024 elements | 5,727.5 | 2,210.0 | 2.59× faster |
| divmod | 3 elements | 1,022.9 | 394.6 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 29,300.5 | 11,300.5 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 414.2 | 159.7 | 2.59× faster |
| logical not | 3 elements | 444.7 | 171.4 | 2.59× faster |
| right shift | 3 elements | 477.1 | 183.6 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| prod | 1,024 elements | 2,868.5 | 1,101.5 | 2.60× faster |
| diag | 3 elements | 1,342.5 | 515.0 | 2.61× faster |
| isneginf | 1,024 elements | 2,086.5 | 799.5 | 2.61× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| unravel index | 3 elements | 1,009.0 | 386.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,300.0 | 2.62× faster |
| nonzero | 1,024 elements | 3,748.1 | 1,433.0 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,120.0 | 810.0 | 2.62× faster |
| operator.floordiv | 3 elements | 498.7 | 190.5 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| integer divmod | 1,024 elements, int64 | 9,328.6 | 3,552.6 | 2.63× faster |
| integer operator.subtract | 3 elements, int64 | 455.4 | 173.4 | 2.63× faster |
| integer operator.bitwise and | 3 elements, int64 | 509.2 | 193.8 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| Array method: all | 1,024 elements | 1,952.0 | 740.4 | 2.64× faster |
| integer mod | 1,024 elements, int64 | 7,773.0 | 2,947.4 | 2.64× faster |
| integer operator.invert | 3 elements, int64 | 417.2 | 158.1 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,500.5 | 3,600.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| flatnonzero | 1,024 elements | 4,132.1 | 1,565.0 | 2.64× faster |
| integer remainder | 1,024 elements, int64 | 7,766.0 | 2,935.4 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 877.3 | 331.2 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 260.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,250.5 | 1,600.0 | 2.66× faster |
| operator.divmod | 1,024 elements | 10,307.7 | 3,876.8 | 2.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,850.5 | 2,200.0 | 2.66× faster |
| integer operator.remainder | 3 elements, int64 | 518.4 | 194.7 | 2.66× faster |
| sqrt | 3 elements | 418.1 | 156.9 | 2.66× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,800.0 | 1,050.0 | 2.67× faster |
| transpose | 1 × 3 | 520.0 | 195.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,600.5 | 3,600.0 | 2.67× faster |
| Output reuse: take | 512 × 3, float64 | 4,135.0 | 1,550.1 | 2.67× faster |
| where | 1,024 elements | 1,856.5 | 694.0 | 2.68× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,611.2 | 3,217.8 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| operator.xor | 3 elements | 493.6 | 183.8 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,000.0 | 2.70× faster |
| negative | 3 elements | 519.3 | 192.1 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| copy | 1,024 elements | 891.5 | 328.5 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| Array method: sum | 1,024 elements | 912.6 | 335.9 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,350.5 | 1,600.0 | 2.72× faster |
| integer operator.add | 3 elements, int64 | 471.5 | 173.3 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,700.0 | 4,300.0 | 2.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,900.0 | 1,800.0 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 4,455.6 | 1,635.0 | 2.73× faster |
| vstack | 1,024 elements | 2,932.0 | 1,073.5 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.5 | 800.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,601.0 | 8,200.0 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 23,750.5 | 8,600.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,210.0 | 800.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| Arguments: interp period | 512 elements | 17,755.2 | 6,420.1 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| array equiv | 1,024 elements | 2,485.0 | 892.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,700.0 | 2,400.0 | 2.79× faster |
| bool | scalar 3 | 330.0 | 118.0 | 2.80× faster |
| fliplr | 3 elements | 470.0 | 168.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,800.0 | 3,500.0 | 2.80× faster |
| Output reuse: positive | 512 × 3, float64 | 1,120.0 | 400.0 | 2.80× faster |
| 2D vector negation | pre-existing rows | 416.0 | 148.2 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,450.0 | 2.82× faster |
| amax | 1,024 elements | 1,955.1 | 693.8 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,750.5 | 3,100.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 1,700.0 | 2.82× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,520.1 | 1,600.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| amin | 1,024 elements | 1,956.9 | 692.2 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 3,800.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 3D vector negation | pre-existing rows | 420.1 | 147.6 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.5 | 1,900.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.5 | 1,900.0 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,450.5 | 1,900.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,960.0 | 1,380.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 22,200.5 | 7,700.0 | 2.88× faster |
| Array method: min | 3 elements | 636.8 | 219.9 | 2.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 2,450.5 | 2.90× faster |
| count nonzero | 3 elements | 415.0 | 143.0 | 2.90× faster |
| reshape | 1,024 elements | 949.5 | 326.5 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,850.1 | 980.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 23,900.0 | 8,200.0 | 2.91× faster |
| Array method: max | 3 elements | 711.5 | 243.7 | 2.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,100.5 | 10,300.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 650.0 | 2.92× faster |
| interp.unordered | 3 elements | 1,033.0 | 353.0 | 2.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 31,400.5 | 10,700.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| diag | 32 elements | 1,673.0 | 568.0 | 2.95× faster |
| vstack | 3 elements | 2,222.0 | 753.5 | 2.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| transpose | 16 × 64 | 568.0 | 192.5 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,700.5 | 4,300.0 | 2.95× faster |
| around.decimals | 3 elements | 3,109.5 | 1,052.5 | 2.95× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,420.1 | 480.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 30,600.0 | 10,300.0 | 2.97× faster |
| integer divide | 3 elements, int64 | 903.8 | 304.0 | 2.97× faster |
| integer true divide | 3 elements, int64 | 902.8 | 303.3 | 2.98× faster |
| operator.floordiv | 1,024 elements | 7,954.4 | 2,663.5 | 2.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| integer operator.positive | 1,024 elements, int64 | 688.9 | 229.3 | 3.00× faster |
| eye | 2 × 2 | 1,214.0 | 403.0 | 3.01× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 790.0 | 3.01× faster |
| integer floor divide | 1,024 elements, int64 | 7,817.0 | 2,593.2 | 3.01× faster |
| abs | 3 elements | 512.5 | 169.4 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,350.5 | 9,700.0 | 3.03× faster |
| Arguments: index range | 512 × 3, float64 | 27,295.3 | 9,015.1 | 3.03× faster |
| Array protocol: iter | 3 int64 elements | 797.0 | 263.1 | 3.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,150.5 | 1,700.0 | 3.03× faster |
| int64 | scalar 3 | 347.0 | 114.5 | 3.03× faster |
| fliplr | 1,024 elements | 456.0 | 150.0 | 3.04× faster |
| int64 | scalar 1,024 | 358.0 | 117.5 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| sort | 3 elements, non-monotonic | 1,118.5 | 365.0 | 3.06× faster |
| Output reuse: stack | 8 × 3, float64 | 3,070.1 | 1,000.0 | 3.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,500.1 | 1,140.0 | 3.07× faster |
| integer positive | 1,024 elements, int64 | 703.3 | 227.5 | 3.09× faster |
| round.decimals | 3 elements | 3,148.5 | 1,017.0 | 3.10× faster |
| integer operator.true divide | 3 elements, int64 | 947.6 | 305.8 | 3.10× faster |
| in-place right shift | 1,024 elements | 1,550.0 | 500.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 443.5 | 142.5 | 3.11× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,400.0 | 770.1 | 3.12× faster |
| interp | 3 elements | 1,074.0 | 344.0 | 3.12× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,910.0 | 610.1 | 3.13× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,225.2 | 5,500.1 | 3.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,890.0 | 920.1 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 32,501.0 | 10,300.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 32,200.5 | 10,200.0 | 3.16× faster |
| reshape | 3 elements | 960.0 | 303.5 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 2,635.0 | 830.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 32,400.5 | 10,200.0 | 3.18× faster |
| intp | scalar 3 | 362.5 | 114.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.5 | 1,100.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.5 | 1,600.0 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,700.0 | 2,100.0 | 3.19× faster |
| absolute | 3 elements | 468.3 | 146.4 | 3.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| intp | scalar 1,024 | 367.0 | 114.5 | 3.21× faster |
| broadcast arrays | 3 elements | 1,550.5 | 483.0 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 32,900.5 | 10,200.0 | 3.23× faster |
| degrees | 1,024 elements | 1,800.4 | 555.6 | 3.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,700.5 | 3,600.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,550.5 | 1,400.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.5 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,225.0 | 1,600.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,405.0 | 430.0 | 3.27× faster |
| eye | 32 × 32 | 1,615.0 | 494.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| array equiv | 3 elements | 1,815.5 | 551.5 | 3.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,001.0 | 1,800.0 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,270.0 | 380.0 | 3.34× faster |
| broadcast arrays | 1,024 elements | 1,623.5 | 485.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,280.1 | 380.0 | 3.37× faster |
| frombuffer.offset | 1,024 elements | 709.5 | 210.5 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| count nonzero | 1,024 elements | 948.0 | 280.5 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,000.0 | 1,750.5 | 3.43× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.5 | 1,600.0 | 3.44× faster |
| Array protocol: iter | 1,024 int64 elements | 35,673.5 | 10,364.6 | 3.44× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,000.0 | 580.0 | 3.45× faster |
| ravel multi index | 3 elements | 1,115.5 | 323.0 | 3.45× faster |
| rad2deg | 1,024 elements | 1,883.7 | 544.4 | 3.46× faster |
| Array protocol: reversed | 1,024 int64 elements | 43,105.0 | 12,437.7 | 3.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.5 | 1,900.0 | 3.47× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,550.0 | 3.48× faster |
| outer | 1,024 elements | 11,492.2 | 3,289.5 | 3.49× faster |
| stack | 1,024 elements | 3,402.5 | 973.6 | 3.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| isposinf | 1,024 elements | 2,734.5 | 776.5 | 3.52× faster |
| distance | 1,024 elements | 3,059.4 | 868.3 | 3.52× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,900.0 | 4,200.0 | 3.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 1,800.0 | 3.56× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,000.0 | 280.0 | 3.57× faster |
| Array method: any | 3 elements | 1,388.5 | 388.5 | 3.57× faster |
| array equal | 3 elements | 1,476.5 | 411.0 | 3.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,520.1 | 1,250.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,050.0 | 3.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,600.0 | 3.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,900.0 | 4,100.0 | 3.63× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,710.1 | 2,940.0 | 3.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,900.0 | 3,800.0 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,410.1 | 1,200.0 | 3.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 1,550.5 | 3.68× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,820.1 | 495.0 | 3.68× faster |
| matmul | 3 elements | 796.0 | 216.4 | 3.68× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.5 | 1,800.0 | 3.69× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,500.5 | 3,900.0 | 3.72× faster |
| frombuffer.offset | 3 elements | 693.5 | 186.0 | 3.73× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,790.0 | 480.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 925.3 | 248.1 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 2,290.1 | 610.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 946.9 | 251.3 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 951.4 | 252.0 | 3.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,780.1 | 470.0 | 3.79× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,600.1 | 950.0 | 3.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,101.0 | 1,600.0 | 3.81× faster |
| trace | 32 × 32 | 1,610.5 | 422.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as left operand | 970.1 | 253.9 | 3.82× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,600.1 | 940.0 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 961.0 | 250.7 | 3.83× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,700.0 | 700.1 | 3.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,901.0 | 3,600.0 | 3.86× faster |
| 2D vector addition | indexed row, tuple as right operand | 959.0 | 248.0 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 968.1 | 250.3 | 3.87× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,800.1 | 980.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 2,500.0 | 3.88× faster |
| full | 1,024 elements | 1,149.5 | 295.5 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 984.9 | 252.7 | 3.90× faster |
| diff | 1,024 elements | 3,849.1 | 987.5 | 3.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,800.5 | 2,000.0 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 16,000.5 | 4,100.0 | 3.90× faster |
| rollaxis | 1 × 3 | 863.0 | 221.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,800.0 | 2,250.0 | 3.91× faster |
| broadcast shapes | 3 elements | 1,416.0 | 362.0 | 3.91× faster |
| flatnonzero | 3 elements | 1,541.5 | 394.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 16,050.0 | 4,100.0 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 17,250.0 | 4,400.0 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 978.7 | 249.2 | 3.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 1,600.0 | 3.94× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,850.1 | 1,990.0 | 3.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,830.0 | 970.0 | 3.95× faster |
| Output reuse: sum | 512 × 3, float64 | 8,965.1 | 2,270.1 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 979.3 | 247.7 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,350.5 | 1,100.0 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 992.0 | 250.3 | 3.96× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,470.1 | 1,125.1 | 3.97× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,430.1 | 1,115.0 | 3.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,002.3 | 252.2 | 3.97× faster |
| cumsum | 1,024 elements | 4,527.6 | 1,137.5 | 3.98× faster |
| searchsorted | 1,024 elements | 15,083.2 | 3,785.6 | 3.98× faster |
| 3D vector addition | indexed row, tuple as right operand | 997.4 | 250.2 | 3.99× faster |
| positive | 1,024 elements | 984.2 | 246.7 | 3.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,000.0 | 3,500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,640.1 | 2,145.0 | 4.03× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 988.8 | 245.0 | 4.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 16,550.0 | 4,100.0 | 4.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 18,200.0 | 4,500.0 | 4.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 17,000.0 | 4,200.0 | 4.05× faster |
| rollaxis | 16 × 64 | 885.0 | 218.5 | 4.05× faster |
| diff | 3 elements | 2,775.5 | 684.5 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,016.1 | 250.4 | 4.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,700.0 | 1,400.0 | 4.07× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,016.0 | 249.2 | 4.08× faster |
| Array method: sum | 3 elements | 641.3 | 157.1 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| full like | 1,024 elements | 1,371.0 | 335.5 | 4.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 17,600.5 | 4,300.0 | 4.09× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,050.0 | 500.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| stack | 3 elements | 2,566.6 | 625.7 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,400.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 18,100.0 | 4,400.0 | 4.11× faster |
| moveaxis | 16 × 64 | 3,597.0 | 872.5 | 4.12× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,240.2 | 2,240.1 | 4.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,495.1 | 2,540.0 | 4.13× faster |
| integer operator.matmul | 3 elements, int64 | 795.1 | 191.8 | 4.15× faster |
| vecdot | 3 elements | 735.5 | 177.0 | 4.16× faster |
| full | 3 elements | 760.5 | 183.0 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,330.0 | 320.0 | 4.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,670.4 | 7,615.1 | 4.16× faster |
| Arguments: searchsorted right | 512 elements | 1,290.0 | 310.0 | 4.16× faster |
| moveaxis | 1 × 3 | 3,637.5 | 873.0 | 4.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 17,550.5 | 4,200.0 | 4.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 16,400.0 | 3,900.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,605.1 | 1,090.0 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 758.8 | 179.1 | 4.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 17,800.0 | 4,200.0 | 4.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| ix  | 1,024 elements | 3,121.8 | 732.9 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 15,800.0 | 3,700.0 | 4.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,800.0 | 3,700.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,800.0 | 4.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 18,401.0 | 4,300.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,350.1 | 315.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 16,300.0 | 3,800.0 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 764.6 | 177.9 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 784.2 | 180.9 | 4.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,500.5 | 3,800.0 | 4.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 16,500.5 | 3,800.0 | 4.34× faster |
| fabs | 1,024 elements | 1,944.0 | 447.5 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 796.5 | 183.3 | 4.35× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 798.7 | 183.4 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D vector addition | existing row, tuple as left operand | 793.1 | 181.9 | 4.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 18,751.0 | 4,300.0 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,490.0 | 570.0 | 4.37× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,750.0 | 400.0 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 15,750.5 | 3,600.0 | 4.38× faster |
| linspace: dtype=int64 | 512 samples | 8,730.1 | 1,995.0 | 4.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 780.4 | 178.3 | 4.38× faster |
| identity | 32 × 32 | 2,310.5 | 527.0 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,800.0 | 3,600.0 | 4.39× faster |
| 2D vector subtraction | existing row, tuple as left operand | 795.9 | 181.3 | 4.39× faster |
| 3D vector addition | existing row, tuple as left operand | 815.0 | 185.4 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D vector subtraction | existing row, tuple as right operand | 788.9 | 179.2 | 4.40× faster |
| 3D vector addition | existing row, tuple as right operand | 808.9 | 183.6 | 4.41× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,410.0 | 320.0 | 4.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 810.9 | 183.6 | 4.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 19,450.5 | 4,400.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 18,601.0 | 4,200.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 820.4 | 185.1 | 4.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,730.1 | 840.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 19,600.0 | 4,400.0 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as left operand | 825.9 | 185.3 | 4.46× faster |
| 2D vector addition | existing row, tuple as right operand | 798.1 | 178.9 | 4.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,900.0 | 650.0 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.5 | 1,300.0 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as right operand | 813.9 | 182.4 | 4.46× faster |
| Array method: any | 1,024 elements | 1,770.0 | 395.5 | 4.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,445.0 | 990.0 | 4.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 15,300.0 | 3,400.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,250.0 | 500.0 | 4.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.5 | 700.0 | 4.50× faster |
| broadcast to | 3 elements | 2,965.5 | 656.5 | 4.52× faster |
| identity | 2 × 2 | 2,035.5 | 450.0 | 4.52× faster |
| broadcast shapes | 1,024 elements | 1,630.0 | 359.5 | 4.53× faster |
| ix  | 3 elements | 3,140.9 | 691.9 | 4.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 17,800.0 | 3,900.0 | 4.56× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,575.1 | 2,315.1 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.5 | 700.0 | 4.57× faster |
| where | 3 elements | 961.9 | 209.9 | 4.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 18,800.0 | 4,100.0 | 4.59× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,570.1 | 560.0 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,550.1 | 2,080.0 | 4.59× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,350.0 | 1,600.0 | 4.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,000.0 | 3,900.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,730.1 | 590.0 | 4.63× faster |
| all | 1,024 elements | 3,145.9 | 679.2 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 1,500.0 | 4.63× faster |
| expand dims | 1,024 elements | 2,007.0 | 432.5 | 4.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,270.0 | 920.0 | 4.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.5 | 1,200.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.5 | 300.0 | 4.67× faster |
| broadcast to | 1,024 elements | 2,979.5 | 637.0 | 4.68× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,040.0 | 435.0 | 4.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,710.1 | 790.0 | 4.70× faster |
| Arguments: searchsorted right | 8 elements | 1,270.0 | 270.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,850.0 | 2,300.0 | 4.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,030.0 | 430.0 | 4.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 1,150.0 | 4.74× faster |
| Arguments: index range | 8 × 3, float64 | 2,990.0 | 630.0 | 4.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,350.0 | 495.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 1,000.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| full like | 3 elements | 1,016.5 | 214.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.5 | 600.0 | 4.75× faster |
| repeat | 3 elements | 1,315.5 | 276.5 | 4.76× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| unique: return counts | 512 elements | 17,030.2 | 3,560.1 | 4.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| indices | 32 × 32 | 4,148.6 | 864.5 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,801.0 | 1,000.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,850.0 | 800.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,850.0 | 800.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,850.5 | 800.0 | 4.81× faster |
| unique: return index | 512 elements | 16,475.2 | 3,420.0 | 4.82× faster |
| 2D vector cross product | pre-existing rows | 509.2 | 105.7 | 4.82× faster |
| Arguments: unique equal nan | 512 elements | 13,690.2 | 2,840.0 | 4.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,450.0 | 300.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,450.0 | 300.0 | 4.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,700.0 | 5,900.0 | 4.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,845.0 | 790.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,305.1 | 880.0 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,850.0 | 1,400.0 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,000.0 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,000.0 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,950.5 | 600.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| array | 1,024 elements | 28,426.9 | 5,767.1 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 19,050.0 | 3,850.5 | 4.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,725.1 | 1,560.0 | 4.95× faster |
| Output reuse: std | 512 × 3, float64 | 30,940.4 | 6,245.1 | 4.95× faster |
| ones | 1,024 elements | 1,456.2 | 293.8 | 4.96× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,025.2 | 1,815.0 | 4.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,855.0 | 775.1 | 4.97× faster |
| hstack | 1,024 elements | 2,686.6 | 537.7 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,000.0 | 600.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.5 | 600.0 | 5.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,455.0 | 690.0 | 5.01× faster |
| expand dims | 3 elements | 2,179.0 | 435.0 | 5.01× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,590.2 | 2,900.1 | 5.03× faster |
| inner | 3 elements | 872.0 | 173.0 | 5.04× faster |
| cross | 1,024 × 3 | 30,185.4 | 5,976.4 | 5.05× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 8,100.0 | 1,600.0 | 5.06× faster |
| zeros like: dtype=bool | 8 elements | 1,270.0 | 250.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,290.1 | 840.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 8,700.0 | 1,700.0 | 5.12× faster |
| radians | 1,024 elements | 1,832.6 | 357.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| interp.unordered | 1,024 elements | 64,295.4 | 12,493.2 | 5.15× faster |
| deg2rad | 1,024 elements | 1,792.3 | 347.9 | 5.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,715.1 | 720.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.5 | 600.0 | 5.17× faster |
| Output reuse: var | 512 × 3, float64 | 30,195.4 | 5,840.1 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,990.1 | 770.0 | 5.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| linalg.det | 32 × 32 | 10,457.2 | 2,000.5 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,900.5 | 1,700.0 | 5.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.5 | 600.0 | 5.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,370.0 | 260.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,700.0 | 700.0 | 5.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,600.0 | 5,400.0 | 5.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,290.4 | 5,705.1 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 8,500.0 | 1,600.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.5 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 900.0 | 5.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,790.1 | 710.0 | 5.34× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,885.4 | 5,965.1 | 5.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,350.0 | 1,000.0 | 5.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 1,400.0 | 5.36× faster |
| meshgrid | two 32-element vectors | 17,226.7 | 3,214.5 | 5.36× faster |
| Arguments: std correction | 512 × 3, float64 | 31,815.5 | 5,925.1 | 5.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,520.1 | 1,400.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 8,600.0 | 1,600.5 | 5.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,810.4 | 5,905.1 | 5.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 8,100.0 | 1,500.0 | 5.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,401.0 | 4,700.0 | 5.40× faster |
| Arguments: var correction | 512 × 3, float64 | 30,205.4 | 5,585.1 | 5.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 8,400.0 | 1,550.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: mean | 512 × 3, float64 | 12,665.1 | 2,330.0 | 5.44× faster |
| take | 3 elements | 1,690.5 | 311.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,700.0 | 1,600.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,700.0 | 1,600.0 | 5.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.5 | 1,100.0 | 5.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 8,200.0 | 1,500.0 | 5.47× faster |
| zeros like: dtype=float | 8 elements | 1,260.0 | 230.0 | 5.48× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,590.0 | 290.0 | 5.48× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,280.4 | 5,510.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 1,400.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,700.0 | 1,400.0 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.5 | 1,100.0 | 5.50× faster |
| ones like | 1,024 elements | 1,704.0 | 308.5 | 5.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,350.0 | 600.0 | 5.58× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,355.0 | 780.0 | 5.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| operator.matmul | 3 elements | 777.0 | 138.5 | 5.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,950.0 | 700.0 | 5.64× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,585.1 | 1,520.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=bool | 512 elements | 1,420.0 | 250.0 | 5.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,000.0 | 5.70× faster |
| outer | 3 elements | 2,025.0 | 355.0 | 5.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| determinant | 32 × 32 | 10,655.2 | 1,863.9 | 5.72× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 8,600.0 | 1,500.0 | 5.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,450.5 | 600.0 | 5.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,955.1 | 860.0 | 5.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,950.5 | 1,550.5 | 5.77× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 4,050.5 | 700.0 | 5.79× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,970.0 | 340.0 | 5.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,150.1 | 1,400.0 | 5.82× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 1,250.0 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,600.0 | 1,300.0 | 5.85× faster |
| zeros like: dtype=int | 8 elements | 1,350.0 | 230.0 | 5.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 9,400.0 | 1,600.0 | 5.88× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,420.0 | 410.0 | 5.90× faster |
| ravel multi index | 1,024 elements | 5,417.1 | 917.5 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,550.5 | 600.0 | 5.92× faster |
| std | 1,024 elements | 18,606.8 | 3,141.5 | 5.92× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,455.1 | 1,425.0 | 5.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,550.5 | 1,100.0 | 5.96× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,055.8 | 10,895.1 | 5.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 34,905.5 | 5,835.1 | 5.98× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 72,356.0 | 12,070.2 | 5.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,300.0 | 550.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Array method: mean | 1,024 elements | 3,421.0 | 568.5 | 6.02× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,700.5 | 4,100.0 | 6.02× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,990.1 | 330.0 | 6.03× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,380.1 | 560.0 | 6.04× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,380.1 | 560.0 | 6.04× faster |
| array split | 1,024 elements | 10,004.6 | 1,652.5 | 6.05× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 73,446.0 | 12,000.2 | 6.12× faster |
| Array method: all | 3 elements | 1,461.2 | 237.7 | 6.15× faster |
| linspace: dtype=float64 | 512 samples | 7,135.0 | 1,160.0 | 6.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,300.2 | 2,320.1 | 6.16× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,500.0 | 1,200.0 | 6.25× faster |
| around | 3 elements | 1,509.0 | 241.0 | 6.26× faster |
| random.uniform | 3 elements | 2,118.0 | 336.0 | 6.30× faster |
| ptp | 3 elements | 2,248.5 | 356.5 | 6.31× faster |
| zeros like: dtype=float | 512 elements | 1,640.0 | 260.0 | 6.31× faster |
| 2D vector dot product | pre-existing rows | 657.9 | 104.0 | 6.33× faster |
| dot | 3 elements | 687.4 | 108.6 | 6.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 900.0 | 6.33× faster |
| sum | 1,024 elements | 2,228.2 | 351.8 | 6.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,300.0 | 1,300.0 | 6.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| zeros like: dtype=int | 512 elements | 1,665.0 | 260.0 | 6.40× faster |
| Output reuse: prod | 8 × 3, float64 | 2,180.1 | 340.0 | 6.41× faster |
| 3D vector dot product | pre-existing rows | 663.2 | 103.0 | 6.44× faster |
| Output reuse: sum | 8 × 3, float64 | 2,320.0 | 360.0 | 6.44× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,870.0 | 290.0 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 13,550.0 | 2,100.0 | 6.45× faster |
| Array protocol: contains | 1,024 int64 elements | 2,345.1 | 362.5 | 6.47× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,700.1 | 1,190.0 | 6.47× faster |
| split | 1,024 elements | 10,675.6 | 1,648.5 | 6.48× faster |
| array split | 3 elements | 8,496.6 | 1,309.5 | 6.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,275.0 | 350.0 | 6.50× faster |
| Output reuse: amax | 8 × 3, float64 | 2,475.1 | 380.0 | 6.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,550.0 | 1,000.0 | 6.55× faster |
| isneginf | 3 elements | 1,443.0 | 219.5 | 6.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 600.0 | 6.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,760.1 | 870.1 | 6.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 71,616.0 | 10,760.2 | 6.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,000.0 | 1,800.0 | 6.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 450.0 | 6.67× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,532.3 | 3,204.5 | 6.72× faster |
| split | 3 elements | 9,524.1 | 1,415.5 | 6.73× faster |
| trace | 1 × 3 | 2,699.0 | 398.0 | 6.78× faster |
| Output reuse: prod | 512 × 3, float64 | 8,410.1 | 1,240.0 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 22,154.8 | 3,255.0 | 6.81× faster |
| searchsorted | 3 elements | 1,339.5 | 196.5 | 6.82× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,710.0 | 250.0 | 6.84× faster |
| argsort | 3 elements, non-monotonic | 1,827.5 | 265.0 | 6.90× faster |
| Output reuse: amin | 8 × 3, float64 | 2,490.0 | 360.0 | 6.92× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,815.1 | 840.0 | 6.92× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,960.1 | 860.0 | 6.93× faster |
| Output reuse: amax | 512 × 3, float64 | 17,875.3 | 2,575.0 | 6.94× faster |
| Output reuse: amin | 512 × 3, float64 | 18,160.2 | 2,610.0 | 6.96× faster |
| Arguments: interp period | 8 elements | 11,080.1 | 1,590.0 | 6.97× faster |
| ones like | 3 elements | 1,387.5 | 199.0 | 6.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 700.0 | 7.00× faster |
| ones | 3 elements | 1,017.9 | 144.2 | 7.06× faster |
| hstack | 3 elements | 1,738.5 | 246.0 | 7.07× faster |
| linspace: dtype=bool | 512 samples | 7,795.1 | 1,100.0 | 7.09× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,340.1 | 330.0 | 7.09× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 450.0 | 7.11× faster |
| argmin | 3 elements | 1,575.0 | 220.5 | 7.14× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,930.1 | 830.0 | 7.14× faster |
| argmax | 3 elements | 1,584.5 | 221.0 | 7.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,115.3 | 2,660.0 | 7.19× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,420.1 | 1,300.0 | 7.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.0 | 400.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,100.0 | 700.0 | 7.29× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,040.0 | 280.0 | 7.29× faster |
| Output reuse: any | 8 × 3, float64 | 2,480.0 | 340.0 | 7.29× faster |
| squared length | 3 elements | 754.6 | 103.2 | 7.31× faster |
| nansum | 1,024 elements, finite/NaN | 8,362.6 | 1,143.0 | 7.32× faster |
| Output reuse: all | 8 × 3, float64 | 2,455.0 | 335.0 | 7.33× faster |
| argwhere | 1,024 elements | 6,580.6 | 892.6 | 7.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Array method: mean | 3 elements | 2,885.5 | 388.0 | 7.44× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,050.0 | 410.0 | 7.44× faster |
| meshgrid | two 3-element vectors | 17,661.7 | 2,368.5 | 7.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 3D vector squared length | pre-existing rows | 749.4 | 99.2 | 7.55× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,510.3 | 2,570.0 | 7.59× faster |
| 2D vector squared length | pre-existing rows | 746.7 | 98.3 | 7.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,775.1 | 890.0 | 7.61× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,685.1 | 1,140.0 | 7.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,290.4 | 3,680.1 | 7.69× faster |
| zeros like | 1,024 elements | 1,587.6 | 205.4 | 7.73× faster |
| zeros like | 3 elements | 1,184.9 | 153.1 | 7.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,490.1 | 830.0 | 7.82× faster |
| diagflat | 32 elements | 5,283.6 | 673.0 | 7.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,700.0 | 2,100.0 | 7.95× faster |
| interp.periodic | 3 elements | 10,881.2 | 1,364.0 | 7.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 500.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| indices | 2 × 2 | 2,833.0 | 354.0 | 8.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,400.0 | 2,000.0 | 8.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,600.0 | 1,900.0 | 8.21× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,800.0 | 340.0 | 8.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| cumsum | 3 elements | 1,961.0 | 237.5 | 8.26× faster |
| prod | 3 elements | 1,625.0 | 195.5 | 8.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.5 | 600.0 | 8.33× faster |
| round | 3 elements | 1,388.0 | 166.1 | 8.36× faster |
| diagflat | 3 elements | 4,861.1 | 580.5 | 8.37× faster |
| isposinf | 3 elements | 1,817.0 | 215.0 | 8.45× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,860.1 | 810.0 | 8.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,520.9 | 7,380.1 | 8.47× faster |
| linspace: endpoint=False | 512 samples | 5,870.1 | 690.0 | 8.51× faster |
| mean method: out | 512 × 4 × 3, float64 | 65,440.9 | 7,690.1 | 8.51× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,730.1 | 790.0 | 8.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 65,925.8 | 7,665.1 | 8.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 62,760.8 | 7,295.1 | 8.60× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,905.9 | 7,300.1 | 8.62× faster |
| linspace: retstep=True | 512 samples | 6,385.1 | 740.0 | 8.63× faster |
| sum method: out | 512 × 4 × 3, float64 | 60,215.8 | 6,935.1 | 8.68× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,345.0 | 270.0 | 8.69× faster |
| linspace | 1,024 elements | 6,903.6 | 794.1 | 8.69× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 66,945.9 | 7,670.1 | 8.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,830.0 | 780.0 | 8.76× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,015.1 | 230.0 | 8.76× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,370.0 | 270.0 | 8.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 65,195.8 | 7,410.1 | 8.80× faster |
| mean function: out | 512 × 4 × 3, float64 | 67,575.9 | 7,635.1 | 8.85× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 68,425.9 | 7,665.1 | 8.93× faster |
| tile | 1,024 elements | 4,412.1 | 494.0 | 8.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,195.9 | 7,515.1 | 8.94× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,855.1 | 430.0 | 8.97× faster |
| isclose | 1,024 elements | 24,975.8 | 2,784.0 | 8.97× faster |
| linspace: dtype=int64 | 8 samples | 7,185.1 | 800.0 | 8.98× faster |
| Arguments: unique options | 512 elements | 35,000.4 | 3,875.1 | 9.03× faster |
| sum function: out | 512 × 4 × 3, float64 | 65,075.9 | 7,200.1 | 9.04× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 66,585.8 | 7,240.1 | 9.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 71,030.9 | 7,720.1 | 9.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 68,330.9 | 7,395.1 | 9.24× faster |
| unique: return index | 8 elements | 6,520.1 | 705.0 | 9.25× faster |
| unique: return index, return counts, return inverse | 512 elements | 38,810.5 | 4,160.0 | 9.33× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,100.0 | 2,900.0 | 9.34× faster |
| mean | 1,024 elements | 3,747.0 | 400.5 | 9.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 68,600.9 | 7,310.1 | 9.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,660.0 | 380.0 | 9.63× faster |
| any | 3 elements | 2,392.0 | 244.5 | 9.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,800.0 | 1,700.0 | 9.88× faster |
| 3D vector squared distance | pre-existing rows | 1,166.8 | 117.7 | 9.91× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,800.0 | 380.0 | 10.00× faster |
| cumprod | 3 elements | 1,910.2 | 190.4 | 10.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,150.5 | 2,900.0 | 10.05× faster |
| clip | 3 elements | 2,514.9 | 249.3 | 10.09× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,120.0 | 210.0 | 10.10× faster |
| 2D vector squared distance | pre-existing rows | 1,172.6 | 115.9 | 10.12× faster |
| Array protocol: repr | 1,024 int64 elements | 45,050.6 | 4,429.5 | 10.17× faster |
| Output reuse: any | 512 × 3, float64 | 7,920.1 | 770.0 | 10.29× faster |
| amin | 3 elements | 1,707.3 | 165.4 | 10.32× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,590.1 | 250.0 | 10.36× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.5 | 700.0 | 10.50× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,450.2 | 1,090.0 | 10.50× faster |
| linspace: dtype=float64 | 8 samples | 6,255.0 | 590.0 | 10.60× faster |
| Output reuse: all | 512 × 3, float64 | 8,640.2 | 810.1 | 10.67× faster |
| linspace: dtype=bool | 8 samples | 6,525.1 | 610.0 | 10.70× faster |
| sum | 3 elements | 1,810.6 | 167.2 | 10.83× faster |
| amax | 3 elements | 1,753.2 | 161.4 | 10.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,400.0 | 1,500.0 | 10.93× faster |
| linspace: endpoint=False | 8 samples | 5,080.1 | 460.0 | 11.04× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,875.0 | 260.0 | 11.06× faster |
| linalg.det | 3 × 3 | 3,249.5 | 293.8 | 11.06× faster |
| squared distance | 3 elements | 1,301.5 | 117.4 | 11.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,800.0 | 1,500.0 | 11.20× faster |
| linspace: retstep=True | 8 samples | 5,490.1 | 490.0 | 11.20× faster |
| determinant | 3 × 3 | 3,323.4 | 294.6 | 11.28× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,635.3 | 2,220.0 | 12.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,240.1 | 270.0 | 12.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,730.4 | 2,300.0 | 12.06× faster |
| allclose | 1,024 elements | 28,457.4 | 2,327.0 | 12.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 3D vector length (norm) | pre-existing rows | 1,543.2 | 124.2 | 12.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 27,760.4 | 2,210.0 | 12.56× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,050.0 | 400.0 | 12.62× faster |
| any | 1,024 elements | 2,990.5 | 236.5 | 12.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,980.0 | 390.0 | 12.77× faster |
| 2D vector length (norm) | pre-existing rows | 1,547.0 | 120.2 | 12.87× faster |
| linalg.norm | 3 elements | 1,598.2 | 123.0 | 12.99× faster |
| distance | 3 elements | 2,194.8 | 168.6 | 13.02× faster |
| nansum | 3 elements, finite/NaN | 4,585.6 | 350.0 | 13.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 17,200.0 | 1,300.0 | 13.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 17,201.0 | 1,300.0 | 13.23× faster |
| 3D vector distance | pre-existing rows | 2,131.1 | 159.7 | 13.34× faster |
| 2D vector distance | pre-existing rows | 2,152.8 | 159.2 | 13.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,400.0 | 2,100.0 | 13.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 18,000.0 | 1,300.0 | 13.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 18,200.0 | 1,300.0 | 14.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,850.5 | 2,200.0 | 14.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 18,300.0 | 1,300.0 | 14.08× faster |
| mean | 3 elements | 3,342.5 | 235.0 | 14.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 18,550.5 | 1,300.0 | 14.27× faster |
| Output reuse: mean | 8 × 3, float64 | 5,220.0 | 360.0 | 14.50× faster |
| all | 3 elements | 2,514.7 | 172.3 | 14.59× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,110.0 | 280.0 | 14.68× faster |
| unravel index | 1,024 elements | 16,798.7 | 1,138.5 | 14.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 19,250.0 | 1,300.0 | 14.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,825.3 | 1,460.0 | 14.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,500.0 | 500.0 | 15.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 18,350.5 | 1,200.0 | 15.29× faster |
| 2D vector normalization | pre-existing rows | 2,421.0 | 156.8 | 15.44× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,590.1 | 230.0 | 15.61× faster |
| 3D vector normalization | pre-existing rows | 2,448.8 | 155.9 | 15.71× faster |
| normalize | 3 elements | 2,456.2 | 153.7 | 15.98× faster |
| argwhere | 3 elements | 2,971.0 | 184.1 | 16.14× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 337,954.6 | 20,755.3 | 16.28× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,075.0 | 250.0 | 16.30× faster |
| roll | 1,024 elements | 9,745.1 | 597.5 | 16.31× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,055.0 | 370.0 | 16.36× faster |
| Output reuse: var | 8 × 3, float64 | 12,120.1 | 730.0 | 16.60× faster |
| Output reuse: std | 8 × 3, float64 | 12,315.2 | 730.0 | 16.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 17,250.5 | 1,000.0 | 17.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 17,350.5 | 1,000.0 | 17.35× faster |
| linspace | 3 elements | 5,461.1 | 308.7 | 17.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 16,400.0 | 900.0 | 18.22× faster |
| tile | 3 elements | 4,332.6 | 235.5 | 18.40× faster |
| Array protocol: contains | 3 int64 elements | 1,837.4 | 99.5 | 18.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 18,700.0 | 1,000.0 | 18.70× faster |
| random.randint | 3 elements | 6,678.1 | 357.0 | 18.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 18,800.0 | 1,000.0 | 18.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 17,300.0 | 900.0 | 19.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,500.5 | 900.0 | 19.45× faster |
| roll | 3 elements | 9,180.1 | 470.5 | 19.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 15,800.0 | 800.0 | 19.75× faster |
| Arguments: unique equal nan | 8 elements | 11,235.2 | 545.0 | 20.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 18,601.0 | 900.0 | 20.67× faster |
| unique: axis=0, return counts | 512 × 2 | 237,838.1 | 11,460.1 | 20.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,900.0 | 700.0 | 21.29× faster |
| unique: return counts | 8 elements | 13,010.1 | 610.0 | 21.33× faster |
| nanmax | 3 elements, finite/NaN | 4,269.1 | 199.5 | 21.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,145.2 | 560.0 | 21.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 15,550.5 | 700.0 | 22.21× faster |
| Arguments: var correction | 8 × 3, float64 | 11,825.1 | 530.0 | 22.31× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,060.2 | 885.0 | 22.67× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,143.4 | 11,920.2 | 23.00× faster |
| unique: axis=0, return index | 512 × 2 | 260,633.4 | 11,255.2 | 23.16× faster |
| nanmin | 3 elements, finite/NaN | 4,660.1 | 200.5 | 23.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,945.2 | 550.0 | 23.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 16,500.5 | 700.0 | 23.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,050.1 | 500.0 | 24.10× faster |
| unique | 3 elements | 9,000.0 | 367.0 | 24.52× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,355.2 | 495.0 | 24.96× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,400.0 | 600.0 | 25.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,550.0 | 600.0 | 25.92× faster |
| unique: return index, return counts, return inverse | 8 elements | 24,880.3 | 930.1 | 26.75× faster |
| Arguments: unique options | 8 elements | 23,145.3 | 840.0 | 27.55× faster |
| Arguments: std correction | 8 × 3, float64 | 12,710.2 | 460.0 | 27.63× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,101.0 | 600.0 | 28.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,150.5 | 600.0 | 28.58× faster |
| isclose | 3 elements | 19,636.8 | 675.0 | 29.09× faster |
| std | 3 elements | 18,582.3 | 483.0 | 38.47× faster |
| allclose | 3 elements | 22,982.3 | 401.5 | 57.24× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 55,585.7 | 970.1 | 57.30× faster |
| unique: axis=0, return index | 8 × 2 | 50,055.6 | 810.0 | 61.80× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 65,180.8 | 920.0 | 70.85× faster |
| unique: axis=0, return counts | 8 × 2 | 50,535.7 | 710.0 | 71.18× faster |
| cross | 3 elements | 22,257.3 | 166.3 | 133.84× faster |
| 3D vector cross product | pre-existing rows | 22,205.3 | 153.2 | 144.94× faster |
| Array protocol: repr | 3 int64 elements | 32,063.4 | 166.7 | 192.34× faster |
| coplanar | 4 points | 29,258.9 | 76.0 | 384.99× faster |
| coplanar | 1,024 points | 1,338,405.1 | 1,514.0 | 884.02× faster |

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
