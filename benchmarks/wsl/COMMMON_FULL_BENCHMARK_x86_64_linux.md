# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 20:37 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1926/1997**
Median nvarray vs NumPy: **2.57× faster** · Average nvarray vs NumPy: **4.85× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 870.0 | 2,550.0 | 2.93× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 850.0 | 2,360.0 | 2.78× slower |
| floor **NumPy wins** | 1,024 elements | 664.8 | 1,835.8 | 2.76× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 870.0 | 2,385.0 | 2.74× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 870.0 | 2,380.1 | 2.74× slower |
| ceil **NumPy wins** | 1,024 elements | 648.6 | 1,631.9 | 2.52× slower |
| trunc **NumPy wins** | 1,024 elements | 779.0 | 1,824.0 | 2.34× slower |
| rint **NumPy wins** | 1,024 elements | 746.5 | 1,668.0 | 2.23× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,520.0 | 2,430.0 | 1.60× slower |
| isnan **NumPy wins** | 1,024 elements | 659.0 | 1,009.0 | 1.53× slower |
| fmax **NumPy wins** | 1,024 elements | 829.5 | 1,247.0 | 1.50× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,865.0 | 2,770.0 | 1.49× slower |
| fmin.different **NumPy wins** | 1,024 elements | 795.5 | 1,178.0 | 1.48× slower |
| fmin **NumPy wins** | 1,024 elements | 842.5 | 1,232.0 | 1.46× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,470.2 | 19,520.3 | 1.45× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,265.2 | 17,770.3 | 1.45× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,615.0 | 2,250.0 | 1.39× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,340.2 | 15,735.2 | 1.39× slower |
| maximum **NumPy wins** | 1,024 elements | 820.9 | 1,079.5 | 1.32× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,700.0 | 23,900.0 | 1.28× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 698.9 | 888.9 | 1.27× slower |
| minimum **NumPy wins** | 1,024 elements | 801.5 | 1,017.0 | 1.27× slower |
| right shift **NumPy wins** | 1,024 elements | 887.7 | 1,103.5 | 1.24× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 700.1 | 866.1 | 1.24× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 709.7 | 868.1 | 1.22× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 715.8 | 872.1 | 1.22× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,801.0 | 20,400.5 | 1.21× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 735.5 | 884.9 | 1.20× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,800.0 | 21,401.0 | 1.20× slower |
| vecdot **NumPy wins** | 1,024 elements | 832.0 | 991.5 | 1.19× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,500.0 | 1.19× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,800.5 | 21,000.5 | 1.18× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,800.5 | 20,950.5 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,364.1 | 8,592.6 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,600.5 | 22,800.5 | 1.16× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 745.0 | 862.4 | 1.16× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 750.7 | 863.4 | 1.15× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,300.0 | 30,150.5 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,550.0 | 23,550.0 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,850.5 | 20,400.0 | 1.14× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 759.2 | 866.9 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,500.0 | 19,950.5 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 21,050.5 | 23,950.0 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,500.0 | 30,101.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,900.5 | 21,401.0 | 1.13× slower |
| logical not **NumPy wins** | 1,024 elements | 1,091.5 | 1,222.7 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,901.0 | 19,900.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,300.0 | 30,200.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,300.0 | 30,200.0 | 1.11× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 920.2 | 1,008.7 | 1.10× slower |
| argmin **NumPy wins** | 1,024 elements | 1,643.5 | 1,795.0 | 1.09× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,610.0 | 1,740.0 | 1.08× slower |
| divide **NumPy wins** | 1,024 elements | 942.8 | 1,004.8 | 1.07× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,470.1 | 1,560.0 | 1.06× slower |
| isinf **NumPy wins** | 1,024 elements | 708.0 | 747.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 107.0 | 112.5 | 1.05× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,200.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 106.5 | 111.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 107.0 | 112.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 107.5 | 112.0 | 1.04× slower |
| random.uniform **NumPy wins** | 1,024 elements | 9,329.6 | 9,686.1 | 1.04× slower |
| logical and **NumPy wins** | 1,024 elements | 1,624.8 | 1,674.1 | 1.03× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,824.7 | 1,877.1 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 11,480.2 | 11,775.2 | 1.03× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 5,090.1 | 5,210.1 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 28,060.4 | 28,560.4 | 1.02× slower |
| argmax **NumPy wins** | 1,024 elements | 1,709.5 | 1,737.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 79.1 | 80.0 | 1.01× slower |
| mod **NumPy wins** | 3 elements | 448.9 | 452.0 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 25,300.0 | 25,400.0 | 1.00× slower |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,300.0 | same speed |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,400.5 | 52,101.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 79.9 | 79.4 | 1.01× faster |
| integer equal | 1,024 elements, int64 | 649.6 | 645.3 | 1.01× faster |
| true divide | 1,024 elements | 931.1 | 922.7 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,601.0 | 52,100.5 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 16,615.2 | 16,445.3 | 1.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,325.1 | 2,300.0 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 132,780.8 | 131,188.3 | 1.01× faster |
| Array method: transpose | 3 elements | 304.0 | 298.5 | 1.02× faster |
| Output reuse: exp | 512 × 3, float64 | 7,430.1 | 7,280.1 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,600.0 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,600.0 | 1.02× faster |
| arcsinh | 1,024 elements | 18,172.2 | 17,779.2 | 1.02× faster |
| isfinite | 1,024 elements | 739.5 | 723.5 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 21,285.2 | 20,805.3 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,201.0 | 34,401.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,101.0 | 25,501.0 | 1.02× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 19,000.3 | 18,560.3 | 1.02× faster |
| log10 | 1,024 elements | 8,594.6 | 8,341.1 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,601.0 | 34,500.0 | 1.03× faster |
| Array method: tolist | 3 elements | 203.9 | 197.5 | 1.03× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 108,425.0 | 104,541.4 | 1.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,125.2 | 8,780.1 | 1.04× faster |
| log1p | 1,024 elements | 6,825.1 | 6,550.1 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,700.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,500.0 | 19,650.5 | 1.04× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,220.1 | 9,775.1 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 17,500.5 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,400.5 | 14,700.0 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,050.0 | 15,300.0 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,401.0 | 20,400.5 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,300.0 | 20,301.0 | 1.05× faster |
| integer not equal | 1,024 elements, int64 | 682.4 | 649.7 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 423.3 | 403.0 | 1.05× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,901.6 | 2,761.3 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,900.0 | 1.05× faster |
| left shift | 1,024 elements | 758.1 | 720.0 | 1.05× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,730.1 | 8,275.1 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 20,100.0 | 19,050.0 | 1.06× faster |
| Output reuse: tan | 512 × 3, float64 | 10,800.1 | 10,220.1 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 114,031.1 | 107,717.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 24,152.3 | 22,810.3 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 20,250.0 | 19,100.0 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,201.0 | 4,900.0 | 1.06× faster |
| exp | 1,024 elements | 5,602.1 | 5,250.1 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,400.5 | 1.07× faster |
| pow | 1,024 elements | 16,429.2 | 15,374.2 | 1.07× faster |
| arctan2 | 1,024 elements | 15,165.2 | 14,162.2 | 1.07× faster |
| power | 1,024 elements | 15,673.2 | 14,635.7 | 1.07× faster |
| sign | 1,024 elements | 1,228.3 | 1,145.8 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,800.0 | 17,500.0 | 1.07× faster |
| operator.left shift | 1,024 elements | 781.6 | 727.1 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 15,250.5 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,430.1 | 8,760.2 | 1.08× faster |
| not equal | 1,024 elements | 653.8 | 607.2 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,600.0 | 19,101.0 | 1.08× faster |
| greater | 1,024 elements | 598.3 | 552.1 | 1.08× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,185.3 | 19,540.3 | 1.08× faster |
| Array method: transpose | 1,024 elements | 336.0 | 309.0 | 1.09× faster |
| expm1 | 1,024 elements | 5,715.6 | 5,251.1 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,900.0 | 14,600.0 | 1.09× faster |
| square | 3 elements | 427.5 | 392.5 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 20,050.0 | 18,400.0 | 1.09× faster |
| arcsin | 1,024 elements | 6,604.1 | 6,023.6 | 1.10× faster |
| arctan | 1,024 elements | 6,542.6 | 5,967.1 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 19,800.0 | 18,001.0 | 1.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 25,100.0 | 22,800.5 | 1.10× faster |
| integer operator.not equal | 1,024 elements, int64 | 717.5 | 651.2 | 1.10× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 390.0 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 4,800.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 210.0 | 190.0 | 1.11× faster |
| power | 3 elements | 473.3 | 428.1 | 1.11× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.0 | 740.0 | 1.11× faster |
| arccos | 1,024 elements | 6,591.2 | 5,945.2 | 1.11× faster |
| integer operator.equal | 1,024 elements, int64 | 705.0 | 635.7 | 1.11× faster |
| Output reuse: sin | 512 × 3, float64 | 9,410.1 | 8,480.1 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: log1p | 8 × 3, float64 | 550.0 | 495.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 157.7 | 141.7 | 1.11× faster |
| Output reuse: log10 | 8 × 3, float64 | 590.0 | 530.0 | 1.11× faster |
| tan | 1,024 elements | 8,534.3 | 7,642.7 | 1.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,420.2 | 7,540.1 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 350.0 | 313.0 | 1.12× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 13,500.0 | 1.12× faster |
| sin | 1,024 elements | 6,431.8 | 5,742.9 | 1.12× faster |
| sinh | 1,024 elements | 12,517.2 | 11,172.2 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 3,200.0 | 1.12× faster |
| bincount | 1,024 elements | 1,314.5 | 1,166.5 | 1.13× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,680.0 | 1,490.1 | 1.13× faster |
| remainder | 3 elements | 432.0 | 383.0 | 1.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 20,950.0 | 18,500.0 | 1.13× faster |
| less equal | 1,024 elements | 620.3 | 546.9 | 1.13× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 24,900.5 | 21,900.0 | 1.14× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 19,300.0 | 16,900.0 | 1.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,400.0 | 1.14× faster |
| sin out | 512 elements | 3,870.1 | 3,380.0 | 1.15× faster |
| divmod | 1,024 elements | 10,072.1 | 8,794.5 | 1.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.5 | 13,600.0 | 1.15× faster |
| less | 1,024 elements | 614.7 | 535.5 | 1.15× faster |
| round.decimals | 1,024 elements | 4,580.6 | 3,975.6 | 1.15× faster |
| greater equal | 1,024 elements | 617.1 | 535.0 | 1.15× faster |
| interp | 1,024 elements | 6,391.1 | 5,540.6 | 1.15× faster |
| Output reuse: sinh | 8 × 3, float64 | 675.0 | 585.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 220.0 | 190.0 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 13,700.0 | 1.16× faster |
| around.decimals | 1,024 elements | 4,602.6 | 3,960.1 | 1.16× faster |
| equal | 1,024 elements | 620.1 | 533.2 | 1.16× faster |
| Output reuse: less | 512 × 3, float64 | 880.0 | 755.1 | 1.17× faster |
| Output reuse: log | 512 × 3, float64 | 7,530.1 | 6,460.1 | 1.17× faster |
| Output reuse: signbit | 512 × 3, float64 | 690.0 | 590.0 | 1.17× faster |
| Output reuse: equal | 512 × 3, float64 | 890.0 | 760.0 | 1.17× faster |
| Output reuse: greater | 512 × 3, float64 | 890.0 | 760.0 | 1.17× faster |
| around | 1,024 elements | 1,999.0 | 1,699.5 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 94,012.8 | 79,925.6 | 1.18× faster |
| Array method: tobytes | 1,024 elements | 294.8 | 250.5 | 1.18× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 450.0 | 1.18× faster |
| trunc | 3 elements | 439.5 | 371.5 | 1.18× faster |
| Output reuse: less equal | 512 × 3, float64 | 900.0 | 760.1 | 1.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 2,700.0 | 1.19× faster |
| round | 1,024 elements | 1,901.0 | 1,603.4 | 1.19× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 430.0 | 1.19× faster |
| integer minimum | 1,024 elements, int64 | 797.8 | 672.4 | 1.19× faster |
| pow | 3 elements | 525.5 | 442.4 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 13,800.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 4,700.0 | 1.19× faster |
| log2 | 1,024 elements | 5,650.6 | 4,741.1 | 1.19× faster |
| log10 | 3 elements | 458.5 | 384.0 | 1.19× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,900.1 | 6,595.1 | 1.20× faster |
| Output reuse: clip | 512 × 3, float64 | 3,190.0 | 2,660.0 | 1.20× faster |
| cos | 1,024 elements | 6,679.3 | 5,567.8 | 1.20× faster |
| Output reuse: exp | 8 × 3, float64 | 540.0 | 450.0 | 1.20× faster |
| remainder | 1,024 elements | 8,208.0 | 6,839.1 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 8,975.2 | 7,430.1 | 1.21× faster |
| Output reuse: log2 | 8 × 3, float64 | 520.0 | 430.0 | 1.21× faster |
| Output reuse: arcsin | 8 × 3, float64 | 570.0 | 470.0 | 1.21× faster |
| mod | 1,024 elements | 9,017.5 | 7,405.2 | 1.22× faster |
| integer maximum | 1,024 elements, int64 | 830.2 | 678.3 | 1.22× faster |
| Array method: reshape | 1,024 elements | 262.6 | 214.3 | 1.23× faster |
| Output reuse: square | 8 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.5 | 7,650.5 | 1.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 910.0 | 740.1 | 1.23× faster |
| log | 1,024 elements | 5,820.6 | 4,730.1 | 1.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.5 | 4,700.0 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,900.0 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 234.0 | 188.0 | 1.24× faster |
| Output reuse: square | 512 × 3, float64 | 810.0 | 650.0 | 1.25× faster |
| Array method: max | 1,024 elements | 915.7 | 733.8 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: asarray copy | 8 × 3, float64 | 200.0 | 160.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,338.3 | 2,664.8 | 1.25× faster |
| Array method: min | 1,024 elements | 886.0 | 704.4 | 1.26× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 365.1 | 1.26× faster |
| Output reuse: arctan | 8 × 3, float64 | 580.0 | 460.0 | 1.26× faster |
| floor divide | 1,024 elements | 8,559.4 | 6,786.7 | 1.26× faster |
| Output reuse: floor divide | 8 × 3, float64 | 820.0 | 650.0 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,350.0 | 1,070.0 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,900.0 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 240.0 | 190.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 4,400.0 | 1.27× faster |
| squeeze | 1 × 3 | 357.0 | 279.5 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,150.5 | 900.0 | 1.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 1,180.0 | 910.1 | 1.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,320.1 | 3,330.1 | 1.30× faster |
| sqrt | 1,024 elements | 1,100.4 | 845.7 | 1.30× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,280.0 | 4,040.1 | 1.31× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,350.0 | 1,020.0 | 1.32× faster |
| Output reuse: not equal | 512 × 3, float64 | 980.0 | 740.0 | 1.32× faster |
| floor divide | 3 elements | 420.9 | 316.9 | 1.33× faster |
| Array method: ravel | 3 elements | 188.7 | 141.7 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,230.2 | 9,180.1 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 400.0 | 300.0 | 1.33× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,060.0 | 3,040.1 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,255.1 | 9,175.1 | 1.34× faster |
| Array method: ravel | 1,024 elements | 186.0 | 138.9 | 1.34× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,400.0 | 1,045.0 | 1.34× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 420.4 | 312.7 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.5 | 7,500.0 | 1.35× faster |
| sqrt out | 512 elements | 950.0 | 700.0 | 1.36× faster |
| signbit | 1,024 elements | 648.5 | 477.0 | 1.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,700.0 | 14,450.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 4,100.0 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 950.0 | 1.37× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,490.1 | 4,730.1 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 4,200.0 | 1.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,120.0 | 810.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,300.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,300.0 | 1.38× faster |
| flip | 3 elements | 569.5 | 409.5 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,300.0 | 1.39× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,410.1 | 1,010.0 | 1.40× faster |
| random.seed | seed value | 1,974.0 | 1,412.0 | 1.40× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,440.0 | 1,030.0 | 1.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,850.0 | 1.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 4,700.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 4,200.0 | 1.40× faster |
| Arguments: astype copy | 8 × 3, float64 | 225.0 | 160.0 | 1.41× faster |
| Array method: reshape | 3 elements | 262.2 | 186.3 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,485.0 | 1,050.0 | 1.41× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,200.0 | 1.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 810.0 | 570.0 | 1.42× faster |
| flip | 1,024 elements | 580.5 | 407.5 | 1.42× faster |
| integer absolute | 1,024 elements, int64 | 664.5 | 465.7 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,400.0 | 1.43× faster |
| empty | 3 elements | 205.2 | 143.4 | 1.43× faster |
| empty | 1,024 elements | 231.4 | 161.3 | 1.43× faster |
| concatenate | 3 elements | 670.0 | 467.0 | 1.43× faster |
| nvarray | 3 elements | 208.5 | 145.0 | 1.44× faster |
| Output reuse: power | 8 × 3, float64 | 950.0 | 660.1 | 1.44× faster |
| fromiter | 1,024 elements | 25,218.8 | 17,509.7 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 620.0 | 430.0 | 1.44× faster |
| integer abs | 1,024 elements, int64 | 665.0 | 459.9 | 1.45× faster |
| subtract | 1,024 elements | 950.9 | 655.7 | 1.45× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,100.0 | 1.45× faster |
| float64 | scalar 3 | 198.0 | 136.0 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,300.0 | 1.46× faster |
| float64 | scalar 1,024 | 199.0 | 135.5 | 1.47× faster |
| square | 1,024 elements | 760.0 | 514.5 | 1.48× faster |
| unique | 1,024 elements | 12,319.7 | 8,330.0 | 1.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,550.0 | 2,400.0 | 1.48× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,500.0 | 1.48× faster |
| concatenate | 1,024 elements | 1,104.0 | 745.5 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,000.0 | 2,700.0 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.5 | 6,600.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 3,500.0 | 1.49× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,720.0 | 1,150.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 420.0 | 280.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 450.0 | 300.0 | 1.50× faster |
| Output reuse: invert | 512 × 3, int64 | 750.0 | 500.0 | 1.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 714.2 | 474.1 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 6,500.0 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,620.0 | 2,400.0 | 1.51× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 4,400.5 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 3,100.0 | 1.52× faster |
| Array method: prod | 1,024 elements | 1,929.0 | 1,262.5 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,750.0 | 3,100.0 | 1.53× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,975.0 | 1,940.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 4,300.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,800.0 | 1.54× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,900.5 | 13,601.0 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| Array method: astype | 1,024 elements | 889.9 | 577.5 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,400.0 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,670.0 | 1,730.0 | 1.54× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,700.0 | 1.56× faster |
| integer add | 1,024 elements, int64 | 764.4 | 489.8 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,150.0 | 1.57× faster |
| iterable | 3 elements | 182.0 | 116.0 | 1.57× faster |
| nvarray | 1,024 elements | 312.0 | 198.1 | 1.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,670.0 | 1,060.0 | 1.58× faster |
| iterable | 1,024 elements | 186.0 | 118.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| zeros | 1,024 elements | 380.8 | 239.9 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,160.0 | 730.0 | 1.59× faster |
| zeros | 3 elements | 269.5 | 169.5 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,601.0 | 16,100.0 | 1.59× faster |
| Arguments: take clip | 512 × 3, float64 | 3,105.0 | 1,950.0 | 1.59× faster |
| Arguments: astype dtype | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| atleast 1d | 3 elements | 356.0 | 223.5 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 4,200.0 | 1.60× faster |
| empty like | 3 elements | 333.5 | 209.0 | 1.60× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,500.0 | 940.0 | 1.60× faster |
| integer operator.multiply | 1,024 elements, int64 | 821.0 | 514.1 | 1.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,540.0 | 1,590.0 | 1.60× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,725.0 | 2,955.1 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,265.0 | 790.0 | 1.60× faster |
| atleast 1d | 1,024 elements | 364.5 | 227.5 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 14,150.5 | 1.60× faster |
| Array method: copy | 3 elements | 289.2 | 179.7 | 1.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,600.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,300.0 | 1.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,200.5 | 7,550.5 | 1.62× faster |
| Output reuse: add | 512 × 3, float64 | 1,060.0 | 655.0 | 1.62× faster |
| hypot | 1,024 elements | 10,143.8 | 6,266.3 | 1.62× faster |
| Array method: flatten | 3 elements | 286.4 | 176.8 | 1.62× faster |
| rad2deg | 3 elements | 391.5 | 241.3 | 1.62× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,540.1 | 2,180.0 | 1.62× faster |
| add | 1,024 elements | 847.8 | 521.8 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,750.0 | 6,000.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,600.0 | 1.62× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 65,205.9 | 40,020.5 | 1.63× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 245.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.5 | 4,100.0 | 1.63× faster |
| degrees | 3 elements | 360.5 | 220.5 | 1.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,030.0 | 630.0 | 1.63× faster |
| radians | 3 elements | 353.3 | 215.9 | 1.64× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,040.0 | 635.0 | 1.64× faster |
| var | 1,024 elements | 12,837.7 | 7,827.6 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 4,200.0 | 1.64× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 650.0 | 395.1 | 1.65× faster |
| integer multiply | 1,024 elements, int64 | 991.4 | 599.9 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,600.0 | 1.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,150.0 | 1,300.0 | 1.65× faster |
| array | 3 elements | 456.5 | 275.8 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,000.5 | 14,500.0 | 1.66× faster |
| deg2rad | 3 elements | 375.3 | 226.1 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.5 | 5,900.0 | 1.66× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,180.0 | 710.0 | 1.66× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,055.2 | 7,855.1 | 1.66× faster |
| sinh | 3 elements | 479.0 | 288.0 | 1.66× faster |
| take | 1,024 elements | 2,456.0 | 1,475.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| copysign | 3 elements | 426.0 | 255.0 | 1.67× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,590.0 | 950.0 | 1.67× faster |
| Output reuse: arccos | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 68,030.9 | 40,510.5 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 840.1 | 500.0 | 1.68× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 950.0 | 1.68× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 950.0 | 1.68× faster |
| repeat | 1,024 elements | 2,781.0 | 1,648.5 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| arcsinh | 3 elements | 473.5 | 280.5 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 866.8 | 512.7 | 1.69× faster |
| fabs | 3 elements | 422.5 | 249.5 | 1.69× faster |
| rint | 3 elements | 420.0 | 248.0 | 1.69× faster |
| log1p | 3 elements | 457.0 | 269.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| sin out | 8 elements | 510.0 | 300.0 | 1.70× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,210.0 | 710.0 | 1.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,210.0 | 710.0 | 1.70× faster |
| multiply | 3 elements | 432.6 | 253.6 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 304.5 | 178.5 | 1.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,500.0 | 1.72× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,550.0 | 900.0 | 1.72× faster |
| subtract | 3 elements | 416.9 | 241.5 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,200.0 | 695.0 | 1.73× faster |
| logical or | 1,024 elements | 1,926.4 | 1,115.4 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,500.0 | 2,600.0 | 1.73× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| fmin | 3 elements | 508.5 | 291.0 | 1.75× faster |
| add | 3 elements | 399.1 | 228.2 | 1.75× faster |
| log2 | 3 elements | 454.0 | 259.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 67,520.9 | 38,475.5 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 2,450.0 | 1.76× faster |
| var | 3 elements | 11,064.7 | 6,300.6 | 1.76× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,770.1 | 1,005.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,100.0 | 1.76× faster |
| Arguments: transpose axes | 512 × 3, float64 | 705.0 | 400.0 | 1.76× faster |
| isscalar | 3 elements | 867.0 | 491.5 | 1.76× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| logical or | 3 elements | 401.0 | 227.1 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,950.5 | 2,800.0 | 1.77× faster |
| bitwise and | 1,024 elements | 729.2 | 412.3 | 1.77× faster |
| bincount | 3 elements | 418.0 | 236.0 | 1.77× faster |
| expm1 | 3 elements | 459.5 | 258.5 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.5 | 12,400.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 375.0 | 1.79× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,531.3 | 3,086.6 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,450.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.5 | 2,500.0 | 1.80× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,210.0 | 670.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,401.0 | 12,400.0 | 1.81× faster |
| empty like | 1,024 elements | 372.5 | 206.0 | 1.81× faster |
| 2D vector addition | pre-existing rows | 419.6 | 231.6 | 1.81× faster |
| 3D vector addition | pre-existing rows | 426.3 | 234.5 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,200.0 | 660.0 | 1.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 74,081.0 | 40,710.6 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,300.5 | 5,100.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.1 | 230.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,500.0 | 12,300.0 | 1.83× faster |
| frombuffer.writable | 3 elements | 325.0 | 177.5 | 1.83× faster |
| isscalar | 1,024 elements | 823.0 | 449.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D vector component-wise multiplication | pre-existing rows | 427.7 | 232.9 | 1.84× faster |
| integer negative | 1,024 elements, int64 | 600.1 | 326.2 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,500.0 | 1.84× faster |
| sqrt out | 8 elements | 460.0 | 250.0 | 1.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,020.0 | 1,640.1 | 1.84× faster |
| atleast 2d | 1,024 elements | 665.5 | 361.0 | 1.84× faster |
| arange | 1,024 elements | 840.7 | 455.8 | 1.84× faster |
| integer operator.negative | 1,024 elements, int64 | 605.6 | 328.1 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,700.0 | 1.85× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 767.3 | 414.2 | 1.85× faster |
| Arguments: fromiter count | 512 Python integers | 14,840.2 | 8,010.1 | 1.85× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 410.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| atleast 2d | 3 elements | 670.0 | 359.0 | 1.87× faster |
| divide | 3 elements | 386.0 | 206.7 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,300.0 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.5 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,500.5 | 2,400.0 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,190.0 | 1,700.1 | 1.88× faster |
| fromiter | 3 elements | 786.0 | 418.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,400.0 | 5,000.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,100.5 | 11,750.5 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,600.0 | 850.0 | 1.88× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,200.0 | 1,700.0 | 1.88× faster |
| exp | 3 elements | 411.5 | 218.5 | 1.88× faster |
| Output reuse: multiply | 8 × 3, float64 | 650.0 | 345.0 | 1.88× faster |
| Arguments: fromiter count | 8 Python integers | 980.0 | 520.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 520.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,100.5 | 13,301.0 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,675.9 | 887.9 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,020.0 | 540.0 | 1.89× faster |
| Arguments: empty like shape | 8 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,600.5 | 14,050.5 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 720.0 | 380.0 | 1.89× faster |
| normalize | 1,024 elements | 3,245.4 | 1,712.6 | 1.90× faster |
| multiply | 1,024 elements | 1,191.8 | 628.8 | 1.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,700.5 | 6,700.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,200.0 | 9,600.0 | 1.90× faster |
| log | 3 elements | 463.0 | 244.0 | 1.90× faster |
| fmax | 3 elements | 501.5 | 263.5 | 1.90× faster |
| floor | 3 elements | 389.1 | 204.2 | 1.91× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| arange | 3 elements | 471.3 | 246.3 | 1.91× faster |
| operator.xor | 1,024 elements | 747.1 | 390.3 | 1.91× faster |
| matmul | 1,024 elements | 913.3 | 477.0 | 1.91× faster |
| Output reuse: stack | 512 × 3, float64 | 7,690.1 | 4,000.1 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,600.0 | 1.92× faster |
| arctan | 3 elements | 440.0 | 228.5 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: empty like shape | 512 × 3, float64 | 540.0 | 280.0 | 1.93× faster |
| bitwise or | 1,024 elements | 741.7 | 383.6 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.5 | 10,600.5 | 1.93× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| Array method: astype | 3 elements | 379.4 | 195.7 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,750.0 | 900.0 | 1.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.5 | 900.0 | 1.95× faster |
| signbit | 3 elements | 420.5 | 216.0 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 443.7 | 227.8 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 390.0 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 405.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,150.0 | 1,100.0 | 1.95× faster |
| 3D vector subtraction | pre-existing rows | 450.0 | 229.8 | 1.96× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,690.2 | 6,990.1 | 1.96× faster |
| integer operator.add | 1,024 elements, int64 | 757.9 | 386.5 | 1.96× faster |
| frombuffer | 3 elements | 353.0 | 180.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,600.5 | 11,000.0 | 1.96× faster |
| Arguments: bincount weights | 8 elements | 650.0 | 330.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 660.0 | 335.0 | 1.97× faster |
| Arguments: transpose axes | 8 × 3, float64 | 710.0 | 360.0 | 1.97× faster |
| Array protocol: unpickle | 3 int64 elements | 5,156.5 | 2,611.1 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.0 | 2,200.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.5 | 2,200.0 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 890.0 | 450.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,000.0 | 9,600.0 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 799.8 | 404.1 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,000.0 | 10,100.0 | 1.98× faster |
| isfinite | 3 elements | 435.0 | 219.5 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,000.0 | 11,600.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,600.0 | 12,900.0 | 1.98× faster |
| minimum | 3 elements | 421.1 | 211.5 | 1.99× faster |
| true divide | 3 elements | 403.8 | 202.7 | 1.99× faster |
| where(condition): 2d | 512 × 2 | 5,240.1 | 2,630.1 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 850.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 350.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: isnan | 512 × 3, float64 | 720.0 | 360.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 740.0 | 370.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,100.0 | 9,500.0 | 2.01× faster |
| maximum | 3 elements | 447.6 | 222.1 | 2.02× faster |
| size | 3 elements | 324.5 | 161.0 | 2.02× faster |
| Array method: all | 1,024 elements | 1,542.0 | 764.5 | 2.02× faster |
| integer operator.subtract | 1,024 elements, int64 | 764.0 | 378.5 | 2.02× faster |
| arctan2 | 3 elements | 447.1 | 221.3 | 2.02× faster |
| not equal | 3 elements | 439.5 | 217.5 | 2.02× faster |
| isnan | 3 elements | 436.5 | 216.0 | 2.02× faster |
| ndim | 1,024 elements | 289.0 | 143.0 | 2.02× faster |
| squared distance | 1,024 elements | 1,800.5 | 890.1 | 2.02× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,550.0 | 1,260.1 | 2.02× faster |
| frombuffer | 1,024 elements | 360.0 | 177.5 | 2.03× faster |
| diagonal | 32 × 32 | 929.0 | 458.0 | 2.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 31,960.4 | 15,755.2 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,100.0 | 3,500.0 | 2.03× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,350.5 | 11,500.0 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,550.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,200.0 | 5,000.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,901.0 | 12,200.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,800.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: fabs | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| Output reuse: vecdot | 8 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Array method: flatten | 1,024 elements | 502.3 | 244.9 | 2.05× faster |
| in-place mod | 1,024 elements | 8,000.5 | 3,900.0 | 2.05× faster |
| integer pow | 3 elements, int64 | 393.7 | 191.8 | 2.05× faster |
| bitwise xor | 1,024 elements | 786.7 | 383.2 | 2.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 32,375.4 | 15,760.2 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 584.5 | 284.5 | 2.05× faster |
| Array method: copy | 1,024 elements | 502.0 | 244.3 | 2.05× faster |
| 2D vector component-wise division | pre-existing rows | 426.3 | 207.4 | 2.06× faster |
| ndim | 3 elements | 294.0 | 143.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,900.0 | 5,300.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,250.5 | 13,250.0 | 2.06× faster |
| diagonal | 1 × 3 | 911.5 | 442.5 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 361.0 | 174.5 | 2.07× faster |
| size | 1,024 elements | 325.0 | 157.0 | 2.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 32,895.4 | 15,890.2 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,450.5 | 700.0 | 2.07× faster |
| operator.divmod | 3 elements | 1,035.6 | 499.0 | 2.08× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 36,105.5 | 17,310.3 | 2.09× faster |
| bitwise invert | 1,024 elements | 627.3 | 300.6 | 2.09× faster |
| arcsin | 3 elements | 460.5 | 220.5 | 2.09× faster |
| integer power | 3 elements, int64 | 392.8 | 188.0 | 2.09× faster |
| sin | 3 elements | 371.0 | 177.5 | 2.09× faster |
| fmin.different | 3 elements | 424.5 | 203.0 | 2.09× faster |
| bitwise or | 3 elements | 394.2 | 188.4 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 3,100.0 | 2.10× faster |
| arccos | 3 elements | 360.1 | 171.6 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,250.5 | 2,500.0 | 2.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,400.0 | 11,600.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: isfinite | 512 × 3, float64 | 760.0 | 360.0 | 2.11× faster |
| integer operator.invert | 1,024 elements, int64 | 669.3 | 317.0 | 2.11× faster |
| abs | 1,024 elements | 727.3 | 344.1 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| bitwise not | 1,024 elements | 614.3 | 289.6 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,080.1 | 2,390.0 | 2.13× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.5 | 800.0 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.5 | 800.0 | 2.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,323.6 | 622.2 | 2.13× faster |
| hypot | 3 elements | 409.9 | 192.4 | 2.13× faster |
| integer not equal | 3 elements, int64 | 414.4 | 194.5 | 2.13× faster |
| ceil | 3 elements | 390.5 | 183.2 | 2.13× faster |
| dot | 1,024 elements | 759.7 | 356.2 | 2.13× faster |
| logical xor | 3 elements | 543.7 | 254.9 | 2.13× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,377.6 | 3,926.1 | 2.13× faster |
| integer less equal | 3 elements, int64 | 397.6 | 186.3 | 2.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,450.0 | 2,080.0 | 2.14× faster |
| integer operator.power | 1,024 elements, int64 | 2,036.4 | 951.8 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,150.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,350.5 | 2,500.0 | 2.14× faster |
| negative | 1,024 elements | 835.1 | 389.9 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 406.2 | 189.5 | 2.14× faster |
| 3D vector component-wise multiplication | pre-existing rows | 506.8 | 236.3 | 2.14× faster |
| integer less | 3 elements, int64 | 396.0 | 184.4 | 2.15× faster |
| clip | 1,024 elements | 3,430.8 | 1,594.9 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,600.0 | 2.15× faster |
| integer greater | 3 elements, int64 | 399.7 | 185.7 | 2.15× faster |
| cos | 3 elements | 378.3 | 175.7 | 2.15× faster |
| bitwise and | 3 elements | 394.6 | 183.2 | 2.15× faster |
| integer mod | 3 elements, int64 | 411.7 | 191.1 | 2.15× faster |
| integer remainder | 1,024 elements, int64 | 7,802.4 | 3,618.4 | 2.16× faster |
| integer mod | 1,024 elements, int64 | 7,831.3 | 3,629.8 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,800.0 | 3,150.0 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 397.3 | 184.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,400.0 | 2,500.0 | 2.16× faster |
| copy | 3 elements | 576.5 | 266.5 | 2.16× faster |
| sign | 3 elements | 369.6 | 170.8 | 2.16× faster |
| integer divide | 1,024 elements, int64 | 2,753.6 | 1,270.4 | 2.17× faster |
| integer remainder | 3 elements, int64 | 412.8 | 190.4 | 2.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 770.0 | 355.0 | 2.17× faster |
| integer equal | 3 elements, int64 | 400.2 | 184.5 | 2.17× faster |
| isinf | 3 elements | 470.0 | 216.5 | 2.17× faster |
| greater | 3 elements | 403.7 | 185.9 | 2.17× faster |
| bitwise invert | 3 elements | 357.6 | 164.6 | 2.17× faster |
| tan | 3 elements | 394.8 | 181.5 | 2.18× faster |
| invert | 3 elements | 395.4 | 181.7 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,250.5 | 11,600.0 | 2.18× faster |
| logical and | 3 elements | 409.4 | 187.9 | 2.18× faster |
| integer power | 1,024 elements, int64 | 2,030.3 | 931.4 | 2.18× faster |
| less | 3 elements | 404.9 | 185.7 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,800.0 | 2,200.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,800.0 | 2,200.0 | 2.18× faster |
| positive | 3 elements | 394.6 | 180.8 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 440.1 | 201.3 | 2.19× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| integer positive | 3 elements, int64 | 356.2 | 162.8 | 2.19× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,535.2 | 6,185.1 | 2.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 2,100.0 | 2.19× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,931.6 | 3,618.6 | 2.19× faster |
| integer negative | 3 elements, int64 | 360.3 | 164.3 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,950.5 | 10,000.0 | 2.20× faster |
| ptp | 1,024 elements | 3,091.5 | 1,408.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,000.0 | 10,000.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 2,500.0 | 2.20× faster |
| Output reuse: take | 8 × 3, float64 | 1,980.0 | 900.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,150.5 | 8,700.5 | 2.20× faster |
| bitwise not | 3 elements | 364.1 | 165.3 | 2.20× faster |
| left shift | 3 elements | 411.3 | 186.3 | 2.21× faster |
| integer true divide | 1,024 elements, int64 | 2,426.3 | 1,098.0 | 2.21× faster |
| bitwise xor | 3 elements | 407.0 | 184.1 | 2.21× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,570.0 | 1,160.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,850.5 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,500.0 | 11,500.0 | 2.22× faster |
| integer add | 3 elements, int64 | 430.9 | 194.2 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.0 | 2,500.0 | 2.22× faster |
| integer pow | 1,024 elements, int64 | 2,126.9 | 957.3 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 450.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 450.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| right shift | 3 elements | 434.0 | 195.3 | 2.22× faster |
| squared length | 1,024 elements | 778.6 | 350.3 | 2.22× faster |
| Arguments: take clip | 8 × 3, float64 | 1,490.0 | 670.0 | 2.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,600.0 | 8,350.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,400.5 | 9,600.0 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,450.1 | 650.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,450.0 | 13,200.0 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 850.5 | 2.23× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 340.0 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,550.0 | 11,400.0 | 2.24× faster |
| integer abs | 3 elements, int64 | 361.4 | 160.9 | 2.25× faster |
| 3D vector component-wise division | pre-existing rows | 455.7 | 202.6 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,300.0 | 2.26× faster |
| 3D vector absolute value | pre-existing rows | 368.2 | 162.8 | 2.26× faster |
| equal | 3 elements | 419.0 | 185.2 | 2.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,900.5 | 5,700.0 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 750.0 | 2.27× faster |
| integer subtract | 3 elements, int64 | 407.7 | 179.7 | 2.27× faster |
| integer maximum | 3 elements, int64 | 401.2 | 176.8 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,100.5 | 4,000.0 | 2.28× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,494.6 | 1,096.2 | 2.28× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 660.0 | 290.0 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 3,650.5 | 1,600.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 401.0 | 175.6 | 2.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,280.0 | 2,310.1 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 7,200.0 | 3,150.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| integer absolute | 3 elements, int64 | 369.4 | 161.5 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,400.5 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 7,315.0 | 3,188.7 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 365.7 | 159.0 | 2.30× faster |
| integer divmod | 3 elements, int64 | 1,040.5 | 452.3 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,650.0 | 2.30× faster |
| copy | 1,024 elements | 869.5 | 377.5 | 2.30× faster |
| operator.matmul | 1,024 elements | 901.0 | 391.0 | 2.30× faster |
| interp.periodic | 1,024 elements | 38,204.5 | 16,574.7 | 2.30× faster |
| greater equal | 3 elements | 429.4 | 186.2 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,651.0 | 11,550.5 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,050.5 | 1,750.5 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,520.0 | 655.0 | 2.32× faster |
| absolute | 1,024 elements | 686.4 | 295.3 | 2.32× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,490.0 | 640.0 | 2.33× faster |
| column stack | 1,024 elements | 3,165.5 | 1,359.0 | 2.33× faster |
| where | 1,024 elements | 1,791.1 | 768.4 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,050.5 | 11,600.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,700.0 | 3,300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| intp | scalar 1,024 | 345.5 | 148.0 | 2.33× faster |
| integer multiply | 3 elements, int64 | 526.0 | 225.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,351.0 | 10,800.0 | 2.35× faster |
| absolute | 3 elements | 381.6 | 162.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,901.0 | 10,600.0 | 2.35× faster |
| invert | 1,024 elements | 674.1 | 286.9 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,650.5 | 700.0 | 2.36× faster |
| less equal | 3 elements | 442.9 | 187.5 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 2,200.0 | 2.36× faster |
| abs | 3 elements | 407.8 | 172.2 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: round decimals | 8 × 3, float64 | 3,080.0 | 1,300.0 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,300.0 | 3,500.0 | 2.37× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,300.0 | 3,500.0 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,750.0 | 2,000.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,500.0 | 3,150.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,005.0 | 420.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,550.5 | 1,900.0 | 2.40× faster |
| array equiv | 1,024 elements | 2,299.0 | 958.5 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| divmod | 3 elements | 1,013.6 | 422.1 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,200.0 | 2.41× faster |
| unravel index | 3 elements | 901.0 | 374.0 | 2.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,450.5 | 600.0 | 2.42× faster |
| sqrt | 3 elements | 374.6 | 154.8 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,850.5 | 2,000.0 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.0 | 2,200.0 | 2.43× faster |
| copysign | 1,024 elements | 1,313.0 | 539.0 | 2.44× faster |
| operator.floordiv | 3 elements | 475.9 | 195.2 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,950.5 | 800.0 | 2.44× faster |
| integer operator.less | 3 elements, int64 | 445.7 | 182.7 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| operator.right shift | 3 elements | 457.5 | 186.8 | 2.45× faster |
| inner | 1,024 elements | 995.5 | 406.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,100.0 | 3,300.0 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 840.0 | 340.0 | 2.47× faster |
| integer operator.not equal | 3 elements, int64 | 450.3 | 182.2 | 2.47× faster |
| integer operator.less equal | 3 elements, int64 | 452.3 | 182.9 | 2.47× faster |
| bool | scalar 3 | 300.5 | 121.5 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,900.0 | 2.47× faster |
| integer operator.greater equal | 3 elements, int64 | 451.5 | 182.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,650.0 | 3,900.0 | 2.47× faster |
| integer operator.bitwise and | 3 elements, int64 | 469.6 | 189.6 | 2.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.5 | 2,200.0 | 2.48× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 784.0 | 316.4 | 2.48× faster |
| bool | scalar 1,024 | 307.5 | 124.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.5 | 2,500.0 | 2.48× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.5 | 1,450.0 | 2.48× faster |
| integer operator.greater | 3 elements, int64 | 452.7 | 182.1 | 2.49× faster |
| result type | 1,024 elements | 268.8 | 108.0 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 464.5 | 186.3 | 2.49× faster |
| cumprod | 1,024 elements | 5,533.1 | 2,217.8 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place floor divide | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place floor divide | 1,024 elements | 2,000.0 | 800.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,001.0 | 2,000.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.5 | 600.0 | 2.50× faster |
| 2D vector unary plus | pre-existing rows | 403.0 | 160.9 | 2.50× faster |
| result type | 3 elements | 270.5 | 107.9 | 2.51× faster |
| integer operator.equal | 3 elements, int64 | 457.0 | 182.1 | 2.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,500.0 | 2.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,100.0 | 2.52× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,120.1 | 840.0 | 2.52× faster |
| operator.left shift | 3 elements | 464.9 | 184.0 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 407.0 | 160.5 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,700.5 | 11,700.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,550.5 | 4,150.5 | 2.54× faster |
| integer operator.bitwise or | 3 elements, int64 | 463.2 | 182.1 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,900.0 | 3,100.0 | 2.55× faster |
| shape | 3 elements | 302.5 | 118.5 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 419.8 | 164.4 | 2.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.5 | 1,800.0 | 2.56× faster |
| operator.xor | 3 elements | 475.5 | 185.9 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,760.1 | 2,250.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,600.0 | 2.56× faster |
| random.randint | 1,024 elements | 20,557.3 | 8,012.6 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,700.0 | 3,000.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,350.5 | 8,300.0 | 2.57× faster |
| integer divmod | 1,024 elements, int64 | 9,175.8 | 3,564.8 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 413.5 | 160.5 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,650.0 | 1,800.0 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 430.9 | 166.6 | 2.59× faster |
| prod | 1,024 elements | 3,120.5 | 1,205.5 | 2.59× faster |
| isneginf | 1,024 elements | 2,194.0 | 847.5 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,150.5 | 1,600.0 | 2.59× faster |
| integer operator.add | 3 elements, int64 | 444.8 | 171.4 | 2.60× faster |
| nonzero | 3 elements | 699.0 | 269.0 | 2.60× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,120.1 | 1,200.0 | 2.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,010.0 | 1,540.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.0 | 1,900.0 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 452.5 | 173.4 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,700.0 | 1,800.0 | 2.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,065.0 | 790.0 | 2.61× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| shape | 1,024 elements | 313.0 | 119.5 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 429.4 | 163.8 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,400.0 | 3,200.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| integer operator.subtract | 3 elements, int64 | 453.7 | 172.2 | 2.63× faster |
| Output reuse: take | 512 × 3, float64 | 3,900.0 | 1,480.0 | 2.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,800.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,000.0 | 2.65× faster |
| operator.divmod | 1,024 elements | 10,290.1 | 3,874.9 | 2.66× faster |
| eye | 2 × 2 | 1,270.5 | 478.0 | 2.66× faster |
| column stack | 3 elements | 1,978.0 | 743.5 | 2.66× faster |
| nanmin | 1,024 elements, finite/NaN | 3,621.0 | 1,361.0 | 2.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,950.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,400.5 | 6,900.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.5 | 1,500.0 | 2.67× faster |
| random.rand | 3 elements | 884.5 | 331.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,600.5 | 9,200.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 2,500.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,175.0 | 810.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| Arguments: interp period | 512 elements | 18,985.3 | 7,040.1 | 2.70× faster |
| Array method: prod | 3 elements | 798.5 | 296.0 | 2.70× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.1 | 820.0 | 2.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,150.5 | 4,100.0 | 2.72× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 680.0 | 250.0 | 2.72× faster |
| logical not | 3 elements | 444.5 | 163.0 | 2.73× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,200.0 | 440.0 | 2.73× faster |
| vstack | 1,024 elements | 2,932.5 | 1,075.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,700.5 | 7,200.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| nanmax | 1,024 elements, finite/NaN | 3,719.6 | 1,355.5 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 600.5 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,300.0 | 4,100.0 | 2.76× faster |
| interp | 3 elements | 908.5 | 329.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,300.5 | 7,700.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,200.0 | 3,300.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| around.decimals | 3 elements | 3,209.5 | 1,150.0 | 2.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 1,200.0 | 2.79× faster |
| interp.unordered | 3 elements | 881.0 | 315.0 | 2.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,900.1 | 1,390.0 | 2.81× faster |
| array equal | 1,024 elements | 2,277.5 | 811.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,101.0 | 10,001.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,750.5 | 2,400.0 | 2.81× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 760.0 | 270.0 | 2.81× faster |
| reshape | 1,024 elements | 937.0 | 332.5 | 2.82× faster |
| integer positive | 1,024 elements, int64 | 650.0 | 230.6 | 2.82× faster |
| integer true divide | 3 elements, int64 | 996.4 | 353.3 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,700.5 | 9,100.0 | 2.82× faster |
| Output reuse: less equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: less | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,250.5 | 1,500.0 | 2.83× faster |
| Array method: sum | 1,024 elements | 881.4 | 310.9 | 2.83× faster |
| 2D vector negation | pre-existing rows | 434.3 | 153.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| Array method: min | 3 elements | 639.0 | 224.4 | 2.85× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 770.0 | 270.0 | 2.85× faster |
| negative | 3 elements | 508.2 | 177.7 | 2.86× faster |
| integer divide | 3 elements, int64 | 1,005.6 | 351.6 | 2.86× faster |
| Output reuse: round | 8 × 3, float64 | 1,330.1 | 465.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,101.0 | 10,500.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,450.0 | 1,900.0 | 2.87× faster |
| Output reuse: copysign | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: equal | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: not equal | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 720.0 | 250.0 | 2.88× faster |
| 3D vector negation | pre-existing rows | 441.6 | 153.0 | 2.89× faster |
| transpose | 16 × 64 | 524.0 | 180.5 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,600.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.5 | 1,600.0 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 550.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,950.5 | 1,700.0 | 2.91× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.1 | 230.0 | 2.91× faster |
| in-place right shift | 1,024 elements | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,270.0 | 1,120.0 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,350.0 | 10,000.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,050.0 | 9,200.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| Output reuse: positive | 512 × 3, float64 | 1,060.1 | 360.0 | 2.94× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,100.0 | 710.0 | 2.96× faster |
| Array method: max | 3 elements | 679.7 | 229.4 | 2.96× faster |
| diag | 3 elements | 1,262.5 | 425.0 | 2.97× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 1,800.0 | 2.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,490.0 | 500.0 | 2.98× faster |
| round.decimals | 3 elements | 3,199.0 | 1,070.0 | 2.99× faster |
| operator.floordiv | 1,024 elements | 7,959.3 | 2,656.1 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.5 | 1,400.0 | 3.00× faster |
| integer floor divide | 1,024 elements, int64 | 7,826.5 | 2,603.8 | 3.01× faster |
| sort | 3 elements, non-monotonic | 994.0 | 330.5 | 3.01× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,350.0 | 780.0 | 3.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 9,100.0 | 3,000.0 | 3.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 37,400.5 | 12,274.2 | 3.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,200.5 | 1,700.0 | 3.06× faster |
| int64 | scalar 3 | 327.5 | 107.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,150.5 | 700.0 | 3.07× faster |
| integer operator.positive | 1,024 elements, int64 | 705.5 | 229.6 | 3.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,920.0 | 1,600.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| diff | 1,024 elements | 3,426.0 | 1,109.5 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,250.0 | 1,700.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,950.0 | 1,600.0 | 3.09× faster |
| vstack | 3 elements | 2,340.0 | 756.0 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| degrees | 1,024 elements | 1,755.7 | 565.4 | 3.11× faster |
| isposinf | 1,024 elements | 2,643.5 | 850.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| amax | 1,024 elements | 1,920.1 | 613.8 | 3.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,850.5 | 3.13× faster |
| distance | 1,024 elements | 3,014.1 | 961.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,750.5 | 3.14× faster |
| diag | 32 elements | 1,665.0 | 528.5 | 3.15× faster |
| array equiv | 3 elements | 1,848.5 | 586.0 | 3.15× faster |
| count nonzero | 3 elements | 415.0 | 131.5 | 3.16× faster |
| rad2deg | 1,024 elements | 1,738.1 | 550.7 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| fliplr | 1,024 elements | 459.5 | 145.0 | 3.17× faster |
| amin | 1,024 elements | 2,139.4 | 672.8 | 3.18× faster |
| fliplr | 3 elements | 457.0 | 143.5 | 3.18× faster |
| integer operator.true divide | 3 elements, int64 | 941.6 | 295.5 | 3.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,080.0 | 960.0 | 3.21× faster |
| int64 | scalar 1,024 | 345.0 | 107.5 | 3.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 560.0 | 174.0 | 3.22× faster |
| intp | scalar 3 | 352.5 | 109.5 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| full | 1,024 elements | 1,108.5 | 344.0 | 3.22× faster |
| Array method: any | 3 elements | 1,424.5 | 441.5 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| Arguments: index range | 512 × 3, float64 | 30,330.4 | 9,360.1 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.5 | 4,350.0 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,050.5 | 9,250.5 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 18,725.3 | 5,750.1 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.5 | 1,700.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,865.0 | 570.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.5 | 1,700.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 1,100.0 | 3.32× faster |
| Array protocol: iter | 1,024 int64 elements | 34,383.5 | 10,348.1 | 3.32× faster |
| eye | 32 × 32 | 1,724.5 | 519.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| Array protocol: iter | 3 int64 elements | 747.6 | 222.5 | 3.36× faster |
| reshape | 3 elements | 958.0 | 285.0 | 3.36× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,050.2 | 3,275.1 | 3.37× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| count nonzero | 1,024 elements | 908.5 | 269.0 | 3.38× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,280.1 | 675.0 | 3.38× faster |
| Output reuse: clip | 8 × 3, float64 | 2,400.0 | 710.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.5 | 3,900.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| flatnonzero | 3 elements | 1,370.5 | 404.0 | 3.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,950.0 | 4,101.0 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,280.0 | 1,235.0 | 3.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,550.0 | 3,900.0 | 3.47× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,530.0 | 440.0 | 3.48× faster |
| stack | 1,024 elements | 3,349.1 | 962.7 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,420.0 | 1,270.1 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 2,970.1 | 850.0 | 3.49× faster |
| searchsorted | 1,024 elements | 14,012.2 | 4,006.6 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,050.0 | 300.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,200.5 | 4,050.0 | 3.51× faster |
| matmul | 3 elements | 820.4 | 233.8 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,800.5 | 4,500.0 | 3.51× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| trace | 32 × 32 | 1,427.0 | 402.0 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,800.5 | 4,450.0 | 3.55× faster |
| array equal | 3 elements | 1,759.5 | 495.5 | 3.55× faster |
| outer | 1,024 elements | 12,070.2 | 3,385.6 | 3.57× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,145.1 | 880.0 | 3.57× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,900.0 | 2,200.0 | 3.59× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,480.0 | 690.0 | 3.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,400.0 | 4,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| nonzero | 1,024 elements | 3,242.0 | 900.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,800.0 | 4,100.0 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,700.0 | 1,300.0 | 3.62× faster |
| full | 3 elements | 787.5 | 216.5 | 3.64× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,960.1 | 1,085.1 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,500.0 | 3.66× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,600.0 | 3,700.0 | 3.68× faster |
| broadcast arrays | 3 elements | 1,596.5 | 434.0 | 3.68× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,350.0 | 3,900.0 | 3.68× faster |
| Output reuse: radians | 512 × 3, float64 | 2,290.0 | 620.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,950.0 | 3,500.0 | 3.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,180.1 | 1,940.1 | 3.70× faster |
| ravel multi index | 3 elements | 1,134.5 | 306.5 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,700.5 | 3,700.0 | 3.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,800.0 | 2,100.0 | 3.71× faster |
| broadcast arrays | 1,024 elements | 1,614.0 | 433.5 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 4,000.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,100.0 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,130.0 | 1,100.0 | 3.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.1 | 980.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,400.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.5 | 3,400.0 | 3.76× faster |
| frombuffer.offset | 1,024 elements | 682.5 | 181.0 | 3.77× faster |
| positive | 1,024 elements | 950.7 | 252.0 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.0 | 1,100.0 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,450.0 | 3,300.0 | 3.77× faster |
| diff | 3 elements | 2,613.0 | 691.5 | 3.78× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| moveaxis | 1 × 3 | 3,539.6 | 930.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.5 | 3,600.0 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.5 | 3,700.0 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 980.8 | 257.2 | 3.81× faster |
| Array method: any | 1,024 elements | 1,819.0 | 477.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 942.0 | 246.9 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,400.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,250.5 | 4,500.0 | 3.83× faster |
| trace | 1 × 3 | 1,444.5 | 376.5 | 3.84× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 987.2 | 257.0 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,001.8 | 260.6 | 3.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,700.1 | 960.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,000.0 | 4,400.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 959.9 | 248.0 | 3.87× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,240.0 | 320.0 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 965.2 | 248.6 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 969.1 | 249.2 | 3.89× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,245.0 | 320.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector addition | indexed row, tuple as right operand | 999.0 | 256.0 | 3.90× faster |
| 2D vector addition | indexed row, tuple as right operand | 974.7 | 249.5 | 3.91× faster |
| moveaxis | 16 × 64 | 3,518.5 | 899.0 | 3.91× faster |
| frombuffer.offset | 3 elements | 712.5 | 182.0 | 3.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,100.0 | 1,300.0 | 3.92× faster |
| identity | 2 × 2 | 1,959.0 | 498.5 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 990.8 | 252.0 | 3.93× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 993.5 | 252.5 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,400.0 | 3,400.0 | 3.94× faster |
| broadcast shapes | 3 elements | 1,427.0 | 359.5 | 3.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 992.8 | 249.4 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 993.0 | 248.9 | 3.99× faster |
| cumsum | 1,024 elements | 4,862.1 | 1,217.0 | 4.00× faster |
| full like | 1,024 elements | 1,447.0 | 362.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,000.0 | 250.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,801.0 | 3,700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.5 | 700.0 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 988.2 | 246.7 | 4.01× faster |
| integer operator.matmul | 3 elements, int64 | 780.8 | 194.6 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,900.0 | 3,700.0 | 4.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,360.1 | 1,080.0 | 4.04× faster |
| linspace: dtype=int64 | 512 samples | 8,330.1 | 2,060.0 | 4.04× faster |
| transpose | 1 × 3 | 747.0 | 184.5 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 3,700.0 | 4.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,780.1 | 930.1 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 999.4 | 245.9 | 4.06× faster |
| rollaxis | 1 × 3 | 858.0 | 210.5 | 4.08× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,820.4 | 7,550.1 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 757.4 | 185.4 | 4.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,028.3 | 250.8 | 4.10× faster |
| rollaxis | 16 × 64 | 861.5 | 210.0 | 4.10× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,975.0 | 480.0 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,600.5 | 1,600.0 | 4.13× faster |
| where | 3 elements | 871.3 | 211.2 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| broadcast shapes | 1,024 elements | 1,490.0 | 359.5 | 4.14× faster |
| all | 1,024 elements | 2,732.2 | 658.9 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 776.4 | 187.1 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,950.5 | 3,350.5 | 4.16× faster |
| ix  | 1,024 elements | 3,114.2 | 746.9 | 4.17× faster |
| Array method: sum | 3 elements | 631.3 | 151.3 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 4,060.1 | 970.0 | 4.19× faster |
| vecdot | 3 elements | 757.0 | 180.5 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 765.2 | 182.2 | 4.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,700.5 | 3,500.0 | 4.20× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,245.0 | 1,010.0 | 4.20× faster |
| Arguments: searchsorted right | 512 elements | 1,430.0 | 340.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,150.0 | 3,600.0 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 773.6 | 183.6 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.5 | 700.0 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as left operand | 801.4 | 190.1 | 4.22× faster |
| stack | 3 elements | 2,548.4 | 602.8 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 802.3 | 189.4 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 2,900.0 | 4.24× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as right operand | 794.6 | 186.7 | 4.26× faster |
| interp.unordered | 1,024 elements | 56,901.3 | 13,355.2 | 4.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.5 | 1,200.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D vector addition | existing row, tuple as left operand | 783.4 | 181.4 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 806.8 | 186.3 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,390.2 | 2,165.0 | 4.34× faster |
| fabs | 1,024 elements | 1,906.5 | 439.0 | 4.34× faster |
| full like | 3 elements | 1,060.5 | 243.5 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,100.1 | 940.1 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,550.0 | 1,500.0 | 4.37× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 2,140.0 | 490.0 | 4.37× faster |
| ix  | 3 elements | 3,148.1 | 720.8 | 4.37× faster |
| ones | 1,024 elements | 1,327.3 | 303.4 | 4.37× faster |
| hstack | 1,024 elements | 2,403.7 | 549.3 | 4.38× faster |
| 2D vector subtraction | existing row, tuple as right operand | 774.7 | 176.7 | 4.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,420.0 | 780.0 | 4.38× faster |
| 3D vector addition | existing row, tuple as left operand | 807.9 | 183.8 | 4.40× faster |
| 2D vector subtraction | existing row, tuple as left operand | 773.0 | 175.8 | 4.40× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,000.0 | 4.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,500.0 | 340.0 | 4.41× faster |
| 2D vector addition | existing row, tuple as right operand | 771.5 | 174.7 | 4.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,360.1 | 760.0 | 4.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,300.0 | 520.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| array | 1,024 elements | 35,051.5 | 7,899.4 | 4.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 782.2 | 175.3 | 4.46× faster |
| expand dims | 1,024 elements | 2,082.5 | 466.0 | 4.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 7,150.5 | 1,600.0 | 4.47× faster |
| take | 3 elements | 1,242.5 | 277.0 | 4.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,150.0 | 700.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as right operand | 799.9 | 177.7 | 4.50× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,165.1 | 2,035.0 | 4.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.1 | 340.0 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 750.0 | 4.53× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,180.0 | 700.0 | 4.54× faster |
| Output reuse: sum | 512 × 3, float64 | 8,870.2 | 1,950.0 | 4.55× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.5 | 700.0 | 4.57× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,250.1 | 1,580.1 | 4.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| identity | 32 × 32 | 2,493.5 | 542.0 | 4.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,190.0 | 910.0 | 4.60× faster |
| repeat | 3 elements | 1,186.5 | 257.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,600.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.5 | 700.0 | 4.64× faster |
| expand dims | 3 elements | 2,150.5 | 463.0 | 4.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,530.1 | 760.0 | 4.64× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 260.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 12,230.2 | 2,600.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.5 | 700.0 | 4.71× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 798.7 | 169.3 | 4.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,535.0 | 535.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 1,200.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.5 | 600.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.5 | 600.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| unique: return index | 512 elements | 15,085.2 | 3,150.1 | 4.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,690.0 | 770.0 | 4.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,565.0 | 740.0 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.5 | 1,100.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,400.0 | 4.86× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,710.2 | 2,195.0 | 4.88× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,601.0 | 5,850.5 | 4.89× faster |
| unique: return counts | 512 elements | 15,100.2 | 3,085.1 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,000.0 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 550.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| cross | 1,024 × 3 | 29,425.4 | 5,977.0 | 4.92× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 12,270.1 | 2,490.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 950.0 | 4.95× faster |
| Output reuse: std | 512 × 3, float64 | 30,905.4 | 6,200.1 | 4.98× faster |
| indices | 32 × 32 | 4,037.6 | 809.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 800.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,650.1 | 730.0 | 5.00× faster |
| radians | 1,024 elements | 1,753.9 | 347.5 | 5.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,140.0 | 820.0 | 5.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,700.1 | 730.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,145.0 | 810.0 | 5.12× faster |
| deg2rad | 1,024 elements | 1,799.2 | 350.1 | 5.14× faster |
| operator.matmul | 3 elements | 812.0 | 158.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 16,475.2 | 3,190.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 600.0 | 5.17× faster |
| Array method: all | 3 elements | 1,204.9 | 233.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,350.0 | 5.19× faster |
| Arguments: searchsorted right | 8 elements | 1,400.0 | 270.0 | 5.19× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,600.0 | 5,500.0 | 5.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,620.0 | 310.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| Arguments: unique equal nan | 512 elements | 15,775.2 | 3,015.0 | 5.23× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,120.1 | 1,550.0 | 5.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| broadcast to | 3 elements | 3,051.0 | 579.0 | 5.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.5 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.5 | 1,300.0 | 5.31× faster |
| broadcast to | 1,024 elements | 3,099.5 | 583.5 | 5.31× faster |
| inner | 3 elements | 855.0 | 160.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 1,050.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=int | 8 elements | 1,280.1 | 240.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.5 | 600.0 | 5.33× faster |
| Output reuse: var | 512 × 3, float64 | 29,715.4 | 5,570.1 | 5.33× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,905.1 | 540.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,585.1 | 480.0 | 5.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,400.0 | 4,700.0 | 5.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,600.0 | 480.0 | 5.42× faster |
| linalg.det | 32 × 32 | 10,571.1 | 1,950.7 | 5.42× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,385.1 | 440.0 | 5.42× faster |
| 2D vector cross product | pre-existing rows | 598.3 | 109.7 | 5.45× faster |
| meshgrid | two 32-element vectors | 17,527.7 | 3,210.5 | 5.46× faster |
| Array method: mean | 1,024 elements | 3,353.5 | 610.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,050.0 | 5.52× faster |
| Arguments: std dtype | 512 × 3, float64 | 35,520.5 | 6,425.1 | 5.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 220.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 1,100.0 | 5.59× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,690.1 | 300.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: std correction | 512 × 3, float64 | 35,365.5 | 6,240.1 | 5.67× faster |
| Arguments: index range | 8 × 3, float64 | 3,520.0 | 620.0 | 5.68× faster |
| ones like | 1,024 elements | 1,682.0 | 295.5 | 5.69× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,310.1 | 230.0 | 5.70× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,310.9 | 12,515.1 | 5.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,775.1 | 1,540.0 | 5.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,000.0 | 5.70× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,510.1 | 440.0 | 5.70× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 240.0 | 5.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,840.1 | 1,720.1 | 5.72× faster |
| outer | 3 elements | 2,219.0 | 386.0 | 5.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| array split | 1,024 elements | 9,196.6 | 1,587.0 | 5.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| zeros like: dtype=int | 512 elements | 1,520.0 | 260.0 | 5.85× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,710.0 | 290.0 | 5.90× faster |
| Arguments: var correction | 512 × 3, float64 | 34,030.4 | 5,760.1 | 5.91× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,905.2 | 2,350.0 | 5.92× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,781.0 | 12,290.2 | 5.92× faster |
| linspace: dtype=float64 | 512 samples | 7,035.1 | 1,185.0 | 5.94× faster |
| argwhere | 1,024 elements | 6,678.4 | 1,123.3 | 5.95× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,000.0 | 500.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| zeros like: dtype=float | 512 elements | 1,500.1 | 250.0 | 6.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 34,455.5 | 5,730.1 | 6.01× faster |
| ravel multi index | 1,024 elements | 5,384.6 | 895.0 | 6.02× faster |
| dot | 3 elements | 649.9 | 108.0 | 6.02× faster |
| isneginf | 3 elements | 1,505.5 | 249.5 | 6.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 35,440.4 | 5,860.1 | 6.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.0 | 1,000.0 | 6.05× faster |
| random.uniform | 3 elements | 2,557.0 | 422.5 | 6.05× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,735.9 | 10,690.2 | 6.06× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,650.5 | 4,050.0 | 6.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.5 | 1,000.0 | 6.10× faster |
| split | 1,024 elements | 10,392.6 | 1,696.0 | 6.13× faster |
| Arguments: std ddof | 512 × 3, float64 | 33,760.4 | 5,495.0 | 6.14× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,340.1 | 1,190.0 | 6.17× faster |
| flatnonzero | 1,024 elements | 5,800.6 | 938.5 | 6.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,101.0 | 500.0 | 6.20× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,235.0 | 360.0 | 6.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 450.0 | 6.22× faster |
| Output reuse: mean | 512 × 3, float64 | 12,270.2 | 1,950.0 | 6.29× faster |
| Array protocol: contains | 1,024 int64 elements | 2,252.0 | 356.8 | 6.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 900.0 | 6.33× faster |
| linspace: dtype=bool | 512 samples | 7,480.2 | 1,180.0 | 6.34× faster |
| ones | 3 elements | 957.6 | 151.0 | 6.34× faster |
| array split | 3 elements | 8,420.1 | 1,321.5 | 6.37× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,300.1 | 830.0 | 6.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,170.9 | 10,355.1 | 6.39× faster |
| std | 1,024 elements | 13,906.7 | 2,176.0 | 6.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,670.0 | 260.0 | 6.42× faster |
| Arguments: var ddof | 512 × 3, float64 | 32,750.5 | 5,080.0 | 6.45× faster |
| ptp | 3 elements | 2,527.5 | 391.5 | 6.46× faster |
| meshgrid | two 3-element vectors | 15,970.7 | 2,465.5 | 6.48× faster |
| determinant | 32 × 32 | 12,853.2 | 1,983.8 | 6.48× faster |
| split | 3 elements | 9,408.1 | 1,447.0 | 6.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,910.2 | 1,370.0 | 6.50× faster |
| 3D vector dot product | pre-existing rows | 704.8 | 107.7 | 6.54× faster |
| 2D vector squared length | pre-existing rows | 678.8 | 103.5 | 6.56× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,385.3 | 2,955.0 | 6.56× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,350.2 | 2,930.0 | 6.60× faster |
| 3D vector squared length | pre-existing rows | 684.8 | 103.6 | 6.61× faster |
| Output reuse: prod | 512 × 3, float64 | 8,540.1 | 1,290.0 | 6.62× faster |
| sum | 1,024 elements | 2,112.2 | 318.9 | 6.62× faster |
| squared length | 3 elements | 695.8 | 104.2 | 6.68× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,640.1 | 840.0 | 6.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,120.1 | 760.0 | 6.74× faster |
| Array method: mean | 3 elements | 2,876.0 | 426.0 | 6.75× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,780.1 | 1,300.0 | 6.75× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,338.8 | 2,975.5 | 6.84× faster |
| Output reuse: amin | 512 × 3, float64 | 17,735.3 | 2,590.1 | 6.85× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,784.8 | 2,878.5 | 6.87× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,920.1 | 570.0 | 6.88× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,300.1 | 770.0 | 6.88× faster |
| searchsorted | 3 elements | 1,188.0 | 171.5 | 6.93× faster |
| nansum | 1,024 elements, finite/NaN | 9,014.6 | 1,297.5 | 6.95× faster |
| ones like | 3 elements | 1,294.0 | 186.0 | 6.96× faster |
| argmin | 3 elements | 1,445.5 | 207.0 | 6.98× faster |
| around | 3 elements | 1,429.0 | 204.5 | 6.99× faster |
| Output reuse: amax | 512 × 3, float64 | 18,100.3 | 2,590.1 | 6.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,800.0 | 400.0 | 7.00× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,120.2 | 1,150.0 | 7.06× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 450.0 | 7.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,925.0 | 550.1 | 7.14× faster |
| argmax | 3 elements | 1,481.5 | 207.5 | 7.14× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,215.0 | 730.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 500.0 | 7.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,660.0 | 230.0 | 7.22× faster |
| hstack | 3 elements | 1,707.6 | 235.8 | 7.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Output reuse: prod | 8 × 3, float64 | 2,115.0 | 290.0 | 7.29× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,970.0 | 270.0 | 7.30× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 13,050.2 | 1,785.0 | 7.31× faster |
| diagflat | 32 elements | 4,813.1 | 657.5 | 7.32× faster |
| linspace: endpoint=False | 512 samples | 5,565.0 | 760.0 | 7.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 400.0 | 7.38× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 2,585.1 | 350.0 | 7.39× faster |
| 2D vector dot product | pre-existing rows | 793.3 | 107.1 | 7.41× faster |
| Output reuse: sum | 8 × 3, float64 | 2,300.0 | 310.0 | 7.42× faster |
| Output reuse: amax | 8 × 3, float64 | 2,385.1 | 320.0 | 7.45× faster |
| linspace: dtype=int64 | 8 samples | 6,735.1 | 900.0 | 7.48× faster |
| round | 3 elements | 1,341.6 | 179.1 | 7.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| argsort | 3 elements, non-monotonic | 1,699.5 | 225.0 | 7.55× faster |
| zeros like | 1,024 elements | 1,670.3 | 220.6 | 7.57× faster |
| Output reuse: amin | 8 × 3, float64 | 2,360.0 | 310.0 | 7.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,285.4 | 3,710.1 | 7.62× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,110.1 | 930.0 | 7.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,680.0 | 350.0 | 7.66× faster |
| zeros like | 3 elements | 1,242.7 | 162.0 | 7.67× faster |
| Output reuse: all | 8 × 3, float64 | 2,230.1 | 290.1 | 7.69× faster |
| linspace: retstep=True | 512 samples | 6,030.1 | 780.0 | 7.73× faster |
| Arguments: interp period | 8 elements | 11,920.2 | 1,540.1 | 7.74× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| cumsum | 3 elements | 2,093.0 | 269.0 | 7.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,255.0 | 800.0 | 7.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,701.0 | 2,000.0 | 7.85× faster |
| indices | 2 × 2 | 2,884.5 | 365.5 | 7.89× faster |
| interp.periodic | 3 elements | 11,123.6 | 1,385.5 | 8.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,300.0 | 1,900.0 | 8.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,250.1 | 400.0 | 8.13× faster |
| isclose | 1,024 elements | 21,989.3 | 2,701.5 | 8.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,420.1 | 780.0 | 8.23× faster |
| linspace | 1,024 elements | 6,599.1 | 799.7 | 8.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 64,085.9 | 7,745.1 | 8.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,150.9 | 7,490.1 | 8.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,200.0 | 1,950.0 | 8.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,605.1 | 790.0 | 8.36× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,930.0 | 230.0 | 8.39× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,040.8 | 7,245.1 | 8.43× faster |
| Output reuse: any | 8 × 3, float64 | 2,360.0 | 280.0 | 8.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,580.1 | 780.0 | 8.44× faster |
| prod | 3 elements | 1,831.0 | 216.5 | 8.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 62,760.9 | 7,420.1 | 8.46× faster |
| diagflat | 3 elements | 4,500.1 | 531.5 | 8.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,720.0 | 320.0 | 8.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,630.8 | 7,010.1 | 8.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,285.9 | 6,950.1 | 8.53× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 66,415.9 | 7,735.1 | 8.59× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,690.1 | 1,125.1 | 8.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,505.9 | 7,605.1 | 8.61× faster |
| isposinf | 3 elements | 1,908.5 | 219.0 | 8.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 68,140.9 | 7,710.1 | 8.84× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 64,920.9 | 7,330.1 | 8.86× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,135.8 | 6,875.1 | 8.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 67,350.9 | 7,540.1 | 8.93× faster |
| amin | 3 elements | 1,606.1 | 178.9 | 8.98× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 62,405.9 | 6,900.1 | 9.04× faster |
| mean | 1,024 elements | 3,814.6 | 421.0 | 9.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,355.9 | 6,870.1 | 9.08× faster |
| Arguments: sort descending | 8 × 3, float64 | 4,190.1 | 460.0 | 9.11× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 62,450.9 | 6,840.1 | 9.13× faster |
| tile | 1,024 elements | 4,524.1 | 494.0 | 9.16× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 68,740.9 | 7,435.1 | 9.25× faster |
| Arguments: unique options | 512 elements | 38,595.5 | 4,040.1 | 9.55× faster |
| 3D vector squared distance | pre-existing rows | 1,103.1 | 114.7 | 9.62× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,310.5 | 3,670.1 | 9.62× faster |
| linspace: dtype=float64 | 8 samples | 6,065.1 | 630.0 | 9.63× faster |
| linspace: dtype=bool | 8 samples | 6,550.1 | 680.1 | 9.63× faster |
| unique: return index | 8 elements | 6,080.1 | 630.0 | 9.65× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,500.0 | 2,700.0 | 9.81× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,360.0 | 240.0 | 9.83× faster |
| determinant | 3 × 3 | 3,297.8 | 334.4 | 9.86× faster |
| any | 3 elements | 2,423.5 | 245.5 | 9.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,360.1 | 340.0 | 9.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 16,900.5 | 1,700.0 | 9.94× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,590.0 | 260.0 | 9.96× faster |
| clip | 3 elements | 2,711.3 | 270.4 | 10.03× faster |
| amax | 3 elements | 1,609.1 | 159.9 | 10.06× faster |
| squared distance | 3 elements | 1,163.3 | 115.0 | 10.12× faster |
| Output reuse: all | 512 × 3, float64 | 8,445.1 | 830.0 | 10.17× faster |
| linspace: endpoint=False | 8 samples | 5,105.1 | 500.0 | 10.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,350.0 | 1,300.0 | 10.27× faster |
| sum | 3 elements | 1,713.1 | 166.1 | 10.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,500.0 | 1,500.0 | 10.33× faster |
| Output reuse: any | 512 × 3, float64 | 7,770.1 | 750.1 | 10.36× faster |
| Array protocol: repr | 1,024 int64 elements | 44,641.5 | 4,304.1 | 10.37× faster |
| linspace: retstep=True | 8 samples | 5,500.1 | 530.0 | 10.38× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,050.5 | 2,700.0 | 10.39× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,500.0 | 240.0 | 10.42× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,725.0 | 260.0 | 10.48× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,440.0 | 325.0 | 10.58× faster |
| 2D vector squared distance | pre-existing rows | 1,234.5 | 112.4 | 10.98× faster |
| linalg.det | 3 × 3 | 3,346.6 | 303.5 | 11.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,700.0 | 1,500.0 | 11.13× faster |
| any | 1,024 elements | 2,887.5 | 252.0 | 11.46× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,095.1 | 270.1 | 11.46× faster |
| allclose | 1,024 elements | 24,445.8 | 2,120.0 | 11.53× faster |
| cumprod | 3 elements | 2,128.3 | 182.2 | 11.68× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 26,835.3 | 2,270.1 | 11.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 26,485.4 | 2,240.0 | 11.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,650.1 | 390.0 | 11.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,410.0 | 200.0 | 12.05× faster |
| mean | 3 elements | 3,343.5 | 274.0 | 12.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,550.5 | 1,100.0 | 12.32× faster |
| all | 3 elements | 2,268.1 | 183.6 | 12.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,700.0 | 380.0 | 12.37× faster |
| distance | 3 elements | 2,105.3 | 168.7 | 12.48× faster |
| linalg.norm | 3 elements | 1,533.3 | 122.6 | 12.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,150.5 | 1,200.0 | 12.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 27,720.4 | 2,190.0 | 12.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,250.5 | 1,200.0 | 12.71× faster |
| unravel index | 1,024 elements | 15,375.7 | 1,198.5 | 12.83× faster |
| nansum | 3 elements, finite/NaN | 5,134.1 | 398.0 | 12.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,800.0 | 1,300.0 | 12.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,700.0 | 1,200.0 | 13.08× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,000.0 | 2,100.0 | 13.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,401.0 | 2,200.0 | 13.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,750.0 | 1,100.0 | 13.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 1,100.0 | 14.00× faster |
| 2D vector length (norm) | pre-existing rows | 1,715.2 | 120.5 | 14.23× faster |
| 3D vector length (norm) | pre-existing rows | 1,741.4 | 121.2 | 14.37× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,485.1 | 310.0 | 14.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,700.5 | 1,000.0 | 14.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,395.0 | 230.0 | 14.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 21,495.3 | 1,440.0 | 14.93× faster |
| normalize | 3 elements | 2,347.1 | 152.4 | 15.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| 3D vector distance | pre-existing rows | 2,629.4 | 168.1 | 15.64× faster |
| 2D vector distance | pre-existing rows | 2,659.9 | 166.9 | 15.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,920.0 | 245.0 | 16.00× faster |
| Output reuse: mean | 8 × 3, float64 | 4,960.0 | 310.0 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 800.0 | 16.25× faster |
| 2D vector normalization | pre-existing rows | 2,738.0 | 164.2 | 16.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,150.5 | 900.0 | 16.83× faster |
| roll | 1,024 elements | 11,105.6 | 659.5 | 16.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,550.0 | 800.0 | 16.94× faster |
| linspace | 3 elements | 5,298.5 | 309.8 | 17.10× faster |
| tile | 3 elements | 4,053.6 | 237.0 | 17.10× faster |
| nanmin | 3 elements, finite/NaN | 3,111.5 | 179.0 | 17.38× faster |
| argwhere | 3 elements | 3,311.1 | 188.4 | 17.57× faster |
| nanmax | 3 elements, finite/NaN | 3,315.0 | 186.5 | 17.77× faster |
| Output reuse: var | 8 × 3, float64 | 11,110.1 | 620.0 | 17.92× faster |
| 3D vector normalization | pre-existing rows | 2,745.9 | 153.2 | 17.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,150.5 | 900.0 | 17.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,200.5 | 900.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 800.0 | 18.12× faster |
| Array protocol: contains | 3 int64 elements | 1,786.5 | 98.2 | 18.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| Output reuse: std | 8 × 3, float64 | 11,650.2 | 615.0 | 18.94× faster |
| roll | 3 elements | 10,140.6 | 523.5 | 19.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,600.5 | 700.0 | 19.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 426,990.8 | 21,455.3 | 19.90× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,195.0 | 310.0 | 19.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,300.0 | 600.0 | 20.50× faster |
| unique: axis=0, return counts | 512 × 2 | 238,398.2 | 11,470.2 | 20.78× faster |
| random.randint | 3 elements | 8,554.1 | 409.5 | 20.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 19,710.2 | 880.0 | 22.40× faster |
| unique: axis=0, return index | 512 × 2 | 252,868.4 | 11,200.2 | 22.58× faster |
| unique: return counts | 8 elements | 11,345.1 | 500.0 | 22.69× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 275,508.8 | 11,915.2 | 23.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,100.0 | 600.0 | 23.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,250.5 | 600.0 | 23.75× faster |
| Arguments: unique equal nan | 8 elements | 12,055.2 | 500.0 | 24.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,780.2 | 520.0 | 24.58× faster |
| Arguments: var correction | 8 × 3, float64 | 12,655.2 | 500.0 | 25.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,225.2 | 500.0 | 26.45× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,765.2 | 470.0 | 27.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,500.0 | 600.0 | 27.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,650.0 | 600.0 | 27.75× faster |
| unique | 3 elements | 9,200.0 | 331.1 | 27.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,210.2 | 470.0 | 28.11× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,260.3 | 780.0 | 28.54× faster |
| Arguments: std correction | 8 × 3, float64 | 14,235.2 | 490.1 | 29.05× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,850.0 | 500.0 | 29.70× faster |
| isclose | 3 elements | 17,439.7 | 585.5 | 29.79× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,100.0 | 500.0 | 30.20× faster |
| Arguments: unique options | 8 elements | 24,660.4 | 785.0 | 31.41× faster |
| std | 3 elements | 11,889.7 | 336.0 | 35.39× faster |
| allclose | 3 elements | 19,990.8 | 358.0 | 55.84× faster |
| unique: axis=0, return index | 8 × 2 | 45,330.7 | 680.0 | 66.66× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 64,490.9 | 940.0 | 68.61× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 64,495.9 | 900.0 | 71.66× faster |
| unique: axis=0, return counts | 8 × 2 | 51,445.7 | 690.1 | 74.55× faster |
| cross | 3 elements | 23,047.3 | 158.6 | 145.32× faster |
| 3D vector cross product | pre-existing rows | 28,948.4 | 159.9 | 181.04× faster |
| Array protocol: repr | 3 int64 elements | 31,435.4 | 162.5 | 193.45× faster |
| coplanar | 4 points | 34,050.0 | 86.0 | 395.93× faster |
| coplanar | 1,024 points | 1,352,145.9 | 1,555.0 | 869.55× faster |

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
