# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 17:39 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1920/1997**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **4.89× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 930.1 | 2,600.0 | 2.80× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 910.0 | 2,480.0 | 2.73× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 910.0 | 2,480.0 | 2.73× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 890.0 | 2,260.0 | 2.54× slower |
| floor **NumPy wins** | 1,024 elements | 693.2 | 1,680.3 | 2.42× slower |
| trunc **NumPy wins** | 1,024 elements | 749.0 | 1,769.0 | 2.36× slower |
| ceil **NumPy wins** | 1,024 elements | 717.7 | 1,682.4 | 2.34× slower |
| rint **NumPy wins** | 1,024 elements | 813.0 | 1,845.5 | 2.27× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,430.0 | 2,650.0 | 1.85× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,470.0 | 2,700.1 | 1.84× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 750.0 | 1,330.0 | 1.77× slower |
| fmin.different **NumPy wins** | 1,024 elements | 763.0 | 1,145.5 | 1.50× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,775.2 | 20,680.2 | 1.50× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,020.0 | 2,935.0 | 1.45× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,190.2 | 18,915.3 | 1.43× slower |
| isnan **NumPy wins** | 1,024 elements | 633.5 | 898.0 | 1.42× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,845.2 | 16,535.2 | 1.40× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,485.0 | 3,451.8 | 1.39× slower |
| fmax **NumPy wins** | 1,024 elements | 874.5 | 1,192.0 | 1.36× slower |
| fmin **NumPy wins** | 1,024 elements | 933.5 | 1,265.0 | 1.36× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 19,700.0 | 24,850.5 | 1.26× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 739.3 | 929.5 | 1.26× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 723.5 | 900.9 | 1.25× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 2,963.8 | 3,647.9 | 1.23× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 723.5 | 882.3 | 1.22× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 733.3 | 887.6 | 1.21× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,800.5 | 21,501.0 | 1.21× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,900.0 | 21,600.0 | 1.21× slower |
| vecdot **NumPy wins** | 1,024 elements | 911.5 | 1,090.0 | 1.20× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,155.6 | 7,332.6 | 1.19× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 790.0 | 940.0 | 1.19× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 830.0 | 970.0 | 1.17× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,810.0 | 2,110.0 | 1.17× slower |
| right shift **NumPy wins** | 1,024 elements | 863.6 | 1,003.0 | 1.16× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 20,900.0 | 24,201.0 | 1.16× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 859.7 | 994.4 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,300.0 | 21,050.5 | 1.15× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,800.0 | 23,901.0 | 1.15× slower |
| minimum **NumPy wins** | 1,024 elements | 937.0 | 1,072.4 | 1.14× slower |
| arccos **NumPy wins** | 1,024 elements | 7,560.5 | 8,643.0 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 21,001.0 | 24,000.0 | 1.14× slower |
| pow **NumPy wins** | 1,024 elements | 15,525.2 | 17,710.2 | 1.14× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 874.7 | 995.8 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,100.0 | 21,701.0 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,500.0 | 21,000.0 | 1.14× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 2,600.0 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,200.0 | 21,700.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,500.0 | 29,900.0 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,900.0 | 21,300.0 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,900.0 | 21,300.0 | 1.13× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 787.5 | 883.4 | 1.12× slower |
| argmin **NumPy wins** | 1,024 elements | 1,697.0 | 1,901.0 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 26,600.0 | 29,500.5 | 1.11× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 984.3 | 1,091.3 | 1.11× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,987.7 | 2,187.4 | 1.10× slower |
| 2D true divide with broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 2,200.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,550.5 | 30,001.0 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,400.0 | 29,801.0 | 1.09× slower |
| argmax **NumPy wins** | 1,024 elements | 1,643.5 | 1,785.0 | 1.09× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,690.0 | 1,810.0 | 1.07× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 952.4 | 1,019.4 | 1.07× slower |
| true divide **NumPy wins** | 1,024 elements | 953.5 | 1,008.6 | 1.06× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,190.3 | 18,090.2 | 1.05× slower |
| logical and **NumPy wins** | 1,024 elements | 1,726.8 | 1,813.5 | 1.05× slower |
| divide **NumPy wins** | 1,024 elements | 1,112.6 | 1,165.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 120.0 | 125.5 | 1.05× slower |
| greater **NumPy wins** | 1,024 elements | 754.2 | 784.3 | 1.04× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,570.0 | 1,630.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 120.0 | 124.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 120.5 | 125.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 124.5 | 1.03× slower |
| power **NumPy wins** | 3 elements | 479.7 | 490.1 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 81.4 | 82.9 | 1.02× slower |
| isfinite **NumPy wins** | 1,024 elements | 679.0 | 685.5 | 1.01× slower |
| isinf **NumPy wins** | 1,024 elements | 678.5 | 682.5 | 1.01× slower |
| Array method: max **NumPy wins** | 1,024 elements | 994.2 | 999.7 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 5,940.1 | 5,972.1 | 1.01× slower |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 47,700.5 | 47,601.0 | 1.00× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,810.0 | 4,790.1 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 81.5 | 80.9 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 49,100.5 | 48,701.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,470.4 | 29,200.4 | 1.01× faster |
| pow | 3 elements | 444.6 | 436.4 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 23,701.0 | 23,200.5 | 1.02× faster |
| Array method: min | 1,024 elements | 937.5 | 917.7 | 1.02× faster |
| integer equal | 1,024 elements, int64 | 674.8 | 659.4 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 24,300.0 | 23,700.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,100.0 | 31,301.0 | 1.03× faster |
| arcsinh | 1,024 elements | 17,997.2 | 17,481.2 | 1.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,340.2 | 11,965.2 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 17,450.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,151.0 | 16,600.0 | 1.03× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,480.1 | 2,400.0 | 1.03× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,350.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 132,441.3 | 127,686.2 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,400.0 | 18,700.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 25,090.3 | 24,164.3 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 22,545.3 | 21,680.3 | 1.04× faster |
| left shift | 1,024 elements | 829.9 | 797.4 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,800.0 | 17,100.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 32,601.0 | 31,301.0 | 1.04× faster |
| sqrt | 1,024 elements | 1,266.1 | 1,211.4 | 1.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,390.2 | 8,970.1 | 1.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,820.2 | 16,995.2 | 1.05× faster |
| sinh | 1,024 elements | 11,687.2 | 11,139.7 | 1.05× faster |
| integer not equal | 1,024 elements, int64 | 698.6 | 665.6 | 1.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,650.0 | 16,800.0 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,150.0 | 4,900.0 | 1.05× faster |
| Array method: tolist | 3 elements | 210.9 | 200.6 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 200.0 | 190.0 | 1.05× faster |
| Arguments: asarray copy | 8 × 3, float64 | 200.0 | 190.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,800.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 112,974.5 | 106,502.9 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.5 | 4,800.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 15,900.5 | 1.06× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,700.2 | 10,010.2 | 1.07× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.0 | 420.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 266.1 | 248.3 | 1.07× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 21,955.3 | 20,455.3 | 1.07× faster |
| power | 1,024 elements | 17,929.2 | 16,624.7 | 1.08× faster |
| log10 | 1,024 elements | 9,023.1 | 8,364.6 | 1.08× faster |
| integer operator.equal | 1,024 elements, int64 | 748.6 | 693.3 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,665.1 | 7,085.0 | 1.08× faster |
| arctan2 | 1,024 elements | 15,769.2 | 14,575.7 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,885.2 | 9,135.1 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,400.0 | 17,000.0 | 1.08× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,400.0 | 13,300.0 | 1.08× faster |
| log1p | 1,024 elements | 7,050.1 | 6,509.6 | 1.08× faster |
| Output reuse: sin | 512 × 3, float64 | 9,460.1 | 8,700.1 | 1.09× faster |
| mod | 3 elements | 452.2 | 415.8 | 1.09× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,330.1 | 8,570.1 | 1.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,700.1 | 7,975.1 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,400.5 | 19,600.0 | 1.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,200.5 | 18,500.0 | 1.09× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 760.0 | 1.09× faster |
| random.uniform | 1,024 elements | 8,167.6 | 7,478.6 | 1.09× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,040.1 | 5,530.1 | 1.09× faster |
| arctan | 1,024 elements | 6,424.6 | 5,867.1 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 13,500.5 | 1.10× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,450.0 | 15,900.0 | 1.10× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,600.0 | 13,300.0 | 1.10× faster |
| sign | 1,024 elements | 1,284.8 | 1,166.6 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 5,900.0 | 1.10× faster |
| sin out | 512 elements | 3,470.0 | 3,140.0 | 1.11× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 1,900.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.5 | 900.0 | 1.11× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 12,500.0 | 1.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,200.0 | 13,600.0 | 1.12× faster |
| less | 1,024 elements | 596.1 | 533.1 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 368.5 | 329.0 | 1.12× faster |
| expm1 | 1,024 elements | 5,710.6 | 5,091.1 | 1.12× faster |
| logical not | 1,024 elements | 1,153.8 | 1,028.4 | 1.12× faster |
| square | 3 elements | 376.5 | 335.5 | 1.12× faster |
| integer operator.not equal | 1,024 elements, int64 | 789.0 | 702.4 | 1.12× faster |
| maximum | 1,024 elements | 1,291.5 | 1,149.7 | 1.12× faster |
| Output reuse: tan | 512 × 3, float64 | 11,800.2 | 10,460.2 | 1.13× faster |
| Output reuse: log | 512 × 3, float64 | 7,815.1 | 6,925.0 | 1.13× faster |
| exp | 1,024 elements | 5,822.6 | 5,156.1 | 1.13× faster |
| sin | 1,024 elements | 6,674.0 | 5,906.8 | 1.13× faster |
| divmod | 1,024 elements | 9,649.6 | 8,513.5 | 1.13× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 22,000.0 | 19,401.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 333.5 | 294.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 110,187.5 | 96,794.8 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,850.0 | 6,000.0 | 1.14× faster |
| bincount | 1,024 elements | 1,327.0 | 1,159.0 | 1.14× faster |
| Output reuse: log10 | 8 × 3, float64 | 630.0 | 550.0 | 1.15× faster |
| less equal | 1,024 elements | 653.8 | 570.7 | 1.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 15,100.0 | 1.15× faster |
| Array method: tobytes | 3 elements | 155.1 | 134.6 | 1.15× faster |
| tan | 1,024 elements | 8,706.9 | 7,550.1 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 87,696.2 | 75,863.0 | 1.16× faster |
| Output reuse: expm1 | 8 × 3, float64 | 555.0 | 480.0 | 1.16× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 17,700.5 | 15,300.0 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 8,985.1 | 7,760.1 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,100.0 | 4,400.0 | 1.16× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 500.0 | 1.16× faster |
| remainder | 3 elements | 487.4 | 419.6 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 465.7 | 400.4 | 1.16× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,050.1 | 6,900.1 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 180.0 | 1.17× faster |
| Output reuse: sinh | 8 × 3, float64 | 700.0 | 600.0 | 1.17× faster |
| Output reuse: arctan | 8 × 3, float64 | 560.1 | 480.0 | 1.17× faster |
| operator.left shift | 1,024 elements | 847.9 | 724.2 | 1.17× faster |
| sqrt out | 512 elements | 855.1 | 730.0 | 1.17× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.0 | 15,950.5 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 5,201.0 | 1.17× faster |
| log | 1,024 elements | 5,529.1 | 4,713.1 | 1.17× faster |
| equal | 1,024 elements | 661.1 | 563.4 | 1.17× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,700.0 | 12,501.0 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 15,400.0 | 13,000.0 | 1.18× faster |
| around | 1,024 elements | 2,159.0 | 1,819.5 | 1.19× faster |
| greater equal | 1,024 elements | 727.4 | 611.2 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,800.5 | 12,400.0 | 1.19× faster |
| Output reuse: log | 8 × 3, float64 | 550.0 | 460.0 | 1.20× faster |
| not equal | 1,024 elements | 687.4 | 574.5 | 1.20× faster |
| mod | 1,024 elements | 8,631.2 | 7,205.4 | 1.20× faster |
| Output reuse: signbit | 512 × 3, float64 | 720.0 | 600.1 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,816.8 | 17,337.7 | 1.20× faster |
| Output reuse: exp | 8 × 3, float64 | 580.0 | 480.0 | 1.21× faster |
| round | 1,024 elements | 1,995.9 | 1,649.1 | 1.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,800.0 | 1.21× faster |
| Array method: ravel | 3 elements | 207.3 | 170.6 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,875.0 | 4,000.0 | 1.22× faster |
| Output reuse: less | 512 × 3, float64 | 940.0 | 770.0 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 780.0 | 1.23× faster |
| cos | 1,024 elements | 6,976.3 | 5,661.7 | 1.23× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 235.0 | 190.5 | 1.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 940.0 | 760.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 284.3 | 229.8 | 1.24× faster |
| log2 | 1,024 elements | 5,882.1 | 4,752.1 | 1.24× faster |
| Output reuse: arcsin | 8 × 3, float64 | 610.0 | 490.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 5,300.0 | 1.25× faster |
| around.decimals | 1,024 elements | 5,200.6 | 4,170.1 | 1.25× faster |
| remainder | 1,024 elements | 9,063.0 | 7,258.3 | 1.25× faster |
| floor divide | 3 elements | 442.3 | 353.9 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,800.0 | 1.25× faster |
| Output reuse: square | 8 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.0 | 775.0 | 1.25× faster |
| round.decimals | 1,024 elements | 5,314.1 | 4,242.1 | 1.25× faster |
| Output reuse: equal | 512 × 3, float64 | 960.0 | 765.1 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 590.0 | 470.0 | 1.26× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,460.0 | 1,160.0 | 1.26× faster |
| Output reuse: clip | 512 × 3, float64 | 3,575.0 | 2,835.0 | 1.26× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 450.0 | 1.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 230.0 | 180.0 | 1.28× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,150.5 | 900.0 | 1.28× faster |
| Output reuse: greater | 512 × 3, float64 | 1,000.0 | 780.0 | 1.28× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,850.5 | 3,000.5 | 1.28× faster |
| Arguments: tobytes order | 512 × 3, float64 | 995.0 | 775.1 | 1.28× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 214.1 | 166.4 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 890.0 | 690.0 | 1.29× faster |
| Arguments: bincount weights | 512 elements | 1,100.1 | 850.0 | 1.29× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,540.0 | 1,180.0 | 1.31× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,660.0 | 3,570.1 | 1.31× faster |
| Array method: transpose | 3 elements | 383.5 | 293.5 | 1.31× faster |
| trunc | 3 elements | 437.0 | 333.5 | 1.31× faster |
| Output reuse: floor divide | 8 × 3, float64 | 865.0 | 660.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,300.0 | 1.33× faster |
| subtract | 1,024 elements | 718.0 | 541.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,800.0 | 1.33× faster |
| Array method: reshape | 3 elements | 301.4 | 224.8 | 1.34× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,480.1 | 1,100.0 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,455.2 | 9,190.1 | 1.36× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,921.3 | 16,086.2 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,060.0 | 770.1 | 1.38× faster |
| interp | 1,024 elements | 8,956.1 | 6,444.1 | 1.39× faster |
| floor divide | 1,024 elements | 10,919.6 | 7,855.5 | 1.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 400.5 | 287.8 | 1.39× faster |
| integer absolute | 1,024 elements, int64 | 643.0 | 461.7 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,795.2 | 9,165.1 | 1.40× faster |
| Arguments: astype dtype | 8 × 3, float64 | 420.0 | 300.0 | 1.40× faster |
| nvarray | 3 elements | 204.9 | 146.3 | 1.40× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,700.0 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,550.1 | 1,100.0 | 1.41× faster |
| empty | 1,024 elements | 229.7 | 162.6 | 1.41× faster |
| Output reuse: remainder | 8 × 3, float64 | 890.0 | 630.0 | 1.41× faster |
| Output reuse: divide | 512 × 3, float64 | 1,540.1 | 1,090.0 | 1.41× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 430.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 792.4 | 557.1 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,150.5 | 5,000.0 | 1.43× faster |
| fromiter | 1,024 elements | 21,065.3 | 14,644.7 | 1.44× faster |
| zeros | 3 elements | 204.8 | 142.3 | 1.44× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,350.1 | 1,630.1 | 1.44× faster |
| flip | 3 elements | 545.0 | 375.5 | 1.45× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.5 | 4,200.0 | 1.45× faster |
| empty | 3 elements | 206.0 | 141.3 | 1.46× faster |
| float64 | scalar 3 | 232.0 | 158.5 | 1.46× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,570.0 | 1,070.0 | 1.47× faster |
| unique | 1,024 elements | 12,658.7 | 8,626.0 | 1.47× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,600.0 | 1,090.0 | 1.47× faster |
| integer minimum | 1,024 elements, int64 | 815.5 | 553.9 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 4,750.0 | 1.47× faster |
| squeeze | 1 × 3 | 372.5 | 252.5 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,520.0 | 1,030.0 | 1.48× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,150.5 | 1.48× faster |
| atleast 1d | 3 elements | 360.5 | 243.0 | 1.48× faster |
| integer abs | 1,024 elements, int64 | 702.2 | 473.3 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| atleast 1d | 1,024 elements | 378.0 | 254.5 | 1.49× faster |
| random.seed | seed value | 1,641.5 | 1,104.0 | 1.49× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 4,100.0 | 1.49× faster |
| Output reuse: power | 8 × 3, float64 | 1,045.0 | 700.0 | 1.49× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 4,750.5 | 1.49× faster |
| zeros | 1,024 elements | 336.4 | 224.9 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,250.0 | 1,500.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 700.9 | 466.3 | 1.50× faster |
| concatenate | 3 elements | 671.5 | 444.5 | 1.51× faster |
| copysign | 3 elements | 418.0 | 276.5 | 1.51× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,440.0 | 950.0 | 1.52× faster |
| Arguments: fromiter count | 512 Python integers | 11,200.2 | 7,380.1 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,700.0 | 1.52× faster |
| concatenate | 1,024 elements | 1,103.0 | 724.0 | 1.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,740.0 | 1,140.0 | 1.53× faster |
| Array method: prod | 1,024 elements | 2,026.0 | 1,324.0 | 1.53× faster |
| Arguments: empty like shape | 8 × 3, float64 | 490.0 | 320.0 | 1.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,550.0 | 1,010.0 | 1.53× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.5 | 1,300.0 | 1.54× faster |
| iterable | 3 elements | 183.0 | 118.5 | 1.54× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| integer multiply | 1,024 elements, int64 | 837.8 | 541.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,700.0 | 1.56× faster |
| where(condition): 1d | 8 elements | 420.0 | 270.0 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 4,500.0 | 1.56× faster |
| Array method: flatten | 3 elements | 287.1 | 184.3 | 1.56× faster |
| nvarray | 1,024 elements | 309.9 | 198.7 | 1.56× faster |
| var | 1,024 elements | 13,100.2 | 8,380.1 | 1.56× faster |
| flip | 1,024 elements | 587.0 | 374.5 | 1.57× faster |
| Array method: astype | 1,024 elements | 891.2 | 568.4 | 1.57× faster |
| add | 1,024 elements | 848.6 | 541.2 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,185.1 | 2,660.0 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,255.1 | 7,775.1 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,050.5 | 1,300.0 | 1.58× faster |
| Arguments: take clip | 512 × 3, float64 | 2,990.0 | 1,895.1 | 1.58× faster |
| hypot | 1,024 elements | 10,830.1 | 6,859.5 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,170.0 | 740.1 | 1.58× faster |
| Output reuse: sin | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,065.9 | 40,440.5 | 1.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,190.0 | 750.0 | 1.59× faster |
| Array method: copy | 3 elements | 281.9 | 177.4 | 1.59× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 64,195.8 | 40,340.6 | 1.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,900.1 | 2,440.0 | 1.60× faster |
| iterable | 1,024 elements | 185.5 | 116.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| square | 1,024 elements | 693.5 | 433.0 | 1.60× faster |
| array | 3 elements | 365.7 | 228.2 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 610.0 | 380.0 | 1.61× faster |
| frombuffer.writable | 1,024 elements | 349.5 | 217.5 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 840.4 | 520.7 | 1.61× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: negative | 512 × 3, float64 | 840.0 | 520.0 | 1.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,870.1 | 1,775.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,300.0 | 1.63× faster |
| multiply | 3 elements | 429.1 | 263.3 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 3,000.0 | 1.63× faster |
| Output reuse: cos | 8 × 3, float64 | 540.1 | 330.0 | 1.64× faster |
| multiply | 1,024 elements | 1,033.3 | 631.2 | 1.64× faster |
| degrees | 3 elements | 376.4 | 229.6 | 1.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,200.0 | 5,000.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,378.3 | 3,255.6 | 1.65× faster |
| deg2rad | 3 elements | 373.5 | 225.5 | 1.66× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,160.0 | 700.0 | 1.66× faster |
| radians | 3 elements | 376.3 | 226.6 | 1.66× faster |
| ptp | 1,024 elements | 2,977.5 | 1,790.0 | 1.66× faster |
| rad2deg | 3 elements | 380.1 | 228.4 | 1.66× faster |
| logical xor | 3 elements | 417.0 | 250.3 | 1.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,550.1 | 2,130.1 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,100.0 | 4,850.0 | 1.67× faster |
| frombuffer.writable | 3 elements | 332.5 | 199.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,850.5 | 2,900.0 | 1.67× faster |
| take | 1,024 elements | 2,720.5 | 1,623.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,250.5 | 1.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,100.0 | 6,600.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 4,200.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,200.0 | 1,300.0 | 1.69× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 360.0 | 1.69× faster |
| Output reuse: arccos | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| Output reuse: invert | 512 × 3, int64 | 865.0 | 510.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,700.0 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 920.0 | 540.0 | 1.70× faster |
| add | 3 elements | 409.8 | 238.9 | 1.72× faster |
| var | 3 elements | 10,985.6 | 6,381.6 | 1.72× faster |
| frombuffer | 1,024 elements | 384.5 | 223.0 | 1.72× faster |
| linalg.norm | 1,024 elements | 1,667.6 | 965.8 | 1.73× faster |
| subtract | 3 elements | 408.2 | 236.4 | 1.73× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,210.0 | 700.0 | 1.73× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,021.0 | 39,330.5 | 1.73× faster |
| Output reuse: rint | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| repeat | 1,024 elements | 2,770.0 | 1,597.0 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 990.0 | 570.0 | 1.74× faster |
| where(condition): 1d | 512 elements | 1,460.0 | 840.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,700.0 | 1.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,410.0 | 810.0 | 1.74× faster |
| Arguments: empty like shape | 512 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,100.0 | 2,350.0 | 1.74× faster |
| bitwise and | 1,024 elements | 776.4 | 444.7 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 910.0 | 520.0 | 1.75× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 71,246.0 | 40,705.5 | 1.75× faster |
| logical or | 1,024 elements | 1,677.5 | 953.4 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,600.0 | 1.77× faster |
| sin out | 8 elements | 460.0 | 260.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,600.0 | 2,600.0 | 1.77× faster |
| Arguments: transpose axes | 512 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 1,800.0 | 1.78× faster |
| Output reuse: ceil | 8 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,750.5 | 6,600.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,650.5 | 14,400.0 | 1.78× faster |
| fabs | 3 elements | 391.0 | 219.5 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 428.4 | 240.2 | 1.78× faster |
| Arguments: transpose axes | 8 × 3, float64 | 680.0 | 380.0 | 1.79× faster |
| integer operator.subtract | 1,024 elements, int64 | 765.2 | 427.3 | 1.79× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,895.0 | 1,615.0 | 1.79× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,070.1 | 2,270.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| fromiter | 3 elements | 754.0 | 417.0 | 1.81× faster |
| true divide | 3 elements | 395.7 | 218.7 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 435.0 | 240.0 | 1.81× faster |
| bitwise or | 1,024 elements | 775.3 | 427.7 | 1.81× faster |
| sinh | 3 elements | 436.0 | 240.5 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,750.0 | 14,200.0 | 1.81× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 380.0 | 1.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,355.2 | 6,800.1 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,000.0 | 12,100.0 | 1.82× faster |
| divide | 3 elements | 459.0 | 252.4 | 1.82× faster |
| 2D vector subtraction | pre-existing rows | 430.5 | 236.5 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| bincount | 3 elements | 427.5 | 234.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,750.5 | 2,600.0 | 1.83× faster |
| empty like | 3 elements | 375.5 | 205.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,350.0 | 12,200.5 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,400.0 | 1.83× faster |
| log10 | 3 elements | 429.0 | 234.0 | 1.83× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,225.0 | 665.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,500.0 | 12,750.5 | 1.84× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 590.0 | 320.0 | 1.84× faster |
| Array protocol: unpickle | 3 int64 elements | 4,789.6 | 2,597.2 | 1.84× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.5 | 1,000.0 | 1.85× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,240.0 | 670.0 | 1.85× faster |
| 3D vector addition | pre-existing rows | 429.2 | 231.6 | 1.85× faster |
| arcsinh | 3 elements | 438.5 | 236.0 | 1.86× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,320.0 | 710.0 | 1.86× faster |
| normalize | 1,024 elements | 3,307.0 | 1,776.8 | 1.86× faster |
| log1p | 3 elements | 427.5 | 229.5 | 1.86× faster |
| Output reuse: multiply | 8 × 3, float64 | 690.0 | 370.0 | 1.86× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 750.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,350.5 | 3,400.0 | 1.87× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 380.0 | 1.87× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 32,435.4 | 17,355.3 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| integer power | 1,024 elements, int64 | 2,049.8 | 1,093.1 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 450.1 | 240.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,450.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,350.5 | 11,900.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 2,500.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| Output reuse: add | 512 × 3, float64 | 1,280.0 | 680.0 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 790.3 | 419.4 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,700.0 | 1.89× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,705.0 | 1,430.1 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,850.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,800.5 | 5,700.0 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 434.0 | 228.9 | 1.90× faster |
| logical or | 3 elements | 427.0 | 225.2 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 794.9 | 419.2 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,000.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 2,060.8 | 1,083.0 | 1.90× faster |
| nanmin | 1,024 elements, finite/NaN | 4,357.6 | 2,289.5 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 26,850.5 | 14,101.0 | 1.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 800.0 | 420.0 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 820.0 | 430.0 | 1.91× faster |
| 2D vector addition | pre-existing rows | 433.1 | 227.0 | 1.91× faster |
| atleast 2d | 1,024 elements | 621.5 | 325.5 | 1.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,740.1 | 2,480.1 | 1.91× faster |
| integer operator.invert | 1,024 elements, int64 | 612.4 | 320.1 | 1.91× faster |
| Output reuse: abs | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 431.0 | 224.8 | 1.92× faster |
| integer subtract | 1,024 elements, int64 | 735.5 | 383.1 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 2,500.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 2,500.0 | 1.92× faster |
| log2 | 3 elements | 436.0 | 227.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 730.0 | 380.0 | 1.92× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,270.0 | 660.0 | 1.92× faster |
| bitwise xor | 1,024 elements | 774.5 | 402.2 | 1.93× faster |
| isscalar | 1,024 elements | 828.5 | 430.0 | 1.93× faster |
| frombuffer | 3 elements | 380.0 | 197.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,200.0 | 5,800.0 | 1.93× faster |
| integer add | 1,024 elements, int64 | 768.9 | 397.8 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 600.1 | 310.0 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,065.0 | 550.0 | 1.94× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,415.2 | 6,400.1 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| integer operator.negative | 1,024 elements, int64 | 654.2 | 336.3 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 2,099.0 | 1,079.0 | 1.95× faster |
| arange | 3 elements | 407.0 | 209.1 | 1.95× faster |
| arctan | 3 elements | 417.0 | 214.0 | 1.95× faster |
| signbit | 1,024 elements | 856.5 | 439.5 | 1.95× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,945.1 | 4,075.1 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,050.5 | 11,800.0 | 1.95× faster |
| Output reuse: isinf | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| Arguments: take clip | 8 × 3, float64 | 1,395.0 | 710.0 | 1.96× faster |
| Array method: astype | 3 elements | 382.4 | 194.5 | 1.97× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 6,500.0 | 1.97× faster |
| expm1 | 3 elements | 462.0 | 234.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,901.0 | 11,100.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 23,200.0 | 11,750.5 | 1.97× faster |
| atleast 2d | 3 elements | 697.0 | 353.0 | 1.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 930.0 | 470.0 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 648.5 | 327.2 | 1.98× faster |
| arctan2 | 3 elements | 456.9 | 230.4 | 1.98× faster |
| operator.xor | 1,024 elements | 775.1 | 389.2 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,901.0 | 12,000.0 | 1.99× faster |
| where(condition): 2d | 512 × 2 | 5,200.1 | 2,610.0 | 1.99× faster |
| log | 3 elements | 442.5 | 222.0 | 1.99× faster |
| diagonal | 1 × 3 | 860.5 | 431.5 | 1.99× faster |
| Output reuse: add | 8 × 3, float64 | 720.0 | 360.1 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,200.5 | 9,600.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 850.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 440.0 | 220.0 | 2.00× faster |
| integer true divide | 1,024 elements, int64 | 2,540.5 | 1,268.8 | 2.00× faster |
| fmin | 3 elements | 504.0 | 251.5 | 2.00× faster |
| matmul | 1,024 elements | 953.1 | 475.4 | 2.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 30,875.4 | 15,400.2 | 2.00× faster |
| ndim | 1,024 elements | 288.0 | 143.5 | 2.01× faster |
| Array method: flatten | 1,024 elements | 508.8 | 252.9 | 2.01× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 805.0 | 400.0 | 2.01× faster |
| exp | 3 elements | 441.5 | 219.0 | 2.02× faster |
| ndim | 3 elements | 288.5 | 143.0 | 2.02× faster |
| Output reuse: positive | 8 × 3, float64 | 465.0 | 230.0 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,450.5 | 2,200.0 | 2.02× faster |
| integer divide | 1,024 elements, int64 | 2,585.2 | 1,271.5 | 2.03× faster |
| fmin.different | 3 elements | 403.0 | 198.0 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 575.0 | 282.5 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,800.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,001.0 | 10,300.0 | 2.04× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,365.0 | 1,650.0 | 2.04× faster |
| isnan | 3 elements | 389.0 | 190.5 | 2.04× faster |
| integer greater equal | 3 elements, int64 | 409.7 | 200.6 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,300.0 | 2.04× faster |
| sqrt out | 8 elements | 460.0 | 225.0 | 2.04× faster |
| size | 1,024 elements | 324.5 | 158.5 | 2.05× faster |
| isscalar | 3 elements | 822.0 | 401.5 | 2.05× faster |
| arcsin | 3 elements | 411.0 | 200.5 | 2.05× faster |
| Output reuse: take | 8 × 3, float64 | 2,050.0 | 1,000.0 | 2.05× faster |
| rint | 3 elements | 491.0 | 239.5 | 2.05× faster |
| Output reuse: stack | 512 × 3, float64 | 8,100.1 | 3,950.0 | 2.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 32,260.4 | 15,720.2 | 2.05× faster |
| signbit | 3 elements | 419.0 | 204.0 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| size | 3 elements | 323.5 | 157.0 | 2.06× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,350.1 | 1,140.1 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,750.5 | 5,700.0 | 2.06× faster |
| isfinite | 3 elements | 419.0 | 203.0 | 2.06× faster |
| integer less | 3 elements, int64 | 405.0 | 195.3 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 2,450.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.5 | 2,350.0 | 2.09× faster |
| integer pow | 3 elements, int64 | 403.9 | 193.6 | 2.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| Output reuse: negative | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,350.5 | 9,750.5 | 2.09× faster |
| sin | 3 elements | 385.0 | 184.4 | 2.09× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,400.1 | 670.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 920.0 | 440.0 | 2.09× faster |
| cos | 3 elements | 385.6 | 184.4 | 2.09× faster |
| Output reuse: fabs | 8 × 3, float64 | 460.1 | 220.0 | 2.09× faster |
| integer power | 3 elements, int64 | 402.8 | 192.5 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 811.2 | 387.6 | 2.09× faster |
| integer greater | 3 elements, int64 | 406.7 | 194.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,250.0 | 2,500.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,350.5 | 5,400.0 | 2.10× faster |
| isinf | 3 elements | 430.0 | 204.5 | 2.10× faster |
| Array method: copy | 1,024 elements | 545.6 | 258.6 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 900.5 | 2.11× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,625.3 | 1,244.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 9,000.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,900.0 | 9,900.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.5 | 2,700.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| equal | 3 elements | 426.3 | 201.5 | 2.12× faster |
| less | 3 elements | 399.1 | 188.6 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| operator.divmod | 3 elements | 1,023.8 | 483.4 | 2.12× faster |
| tan | 3 elements | 386.2 | 182.3 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 28,501.0 | 13,450.5 | 2.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 33,600.5 | 15,850.2 | 2.12× faster |
| integer equal | 3 elements, int64 | 405.0 | 191.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,650.0 | 2.12× faster |
| integer less equal | 3 elements, int64 | 406.9 | 191.7 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| float64 | scalar 1,024 | 302.0 | 142.0 | 2.13× faster |
| integer multiply | 3 elements, int64 | 410.3 | 192.9 | 2.13× faster |
| sign | 3 elements | 386.0 | 181.4 | 2.13× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,450.1 | 2,560.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,300.0 | 2.13× faster |
| bitwise not | 1,024 elements | 691.0 | 324.2 | 2.13× faster |
| ceil | 3 elements | 403.0 | 189.0 | 2.13× faster |
| bitwise and | 3 elements | 411.8 | 192.6 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,350.0 | 2,500.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,500.5 | 4,900.0 | 2.14× faster |
| dot | 1,024 elements | 762.8 | 355.9 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 420.7 | 195.8 | 2.15× faster |
| not equal | 3 elements | 449.0 | 208.8 | 2.15× faster |
| greater | 3 elements | 439.4 | 204.3 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,885.1 | 1,340.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,600.0 | 2,600.0 | 2.15× faster |
| bitwise invert | 1,024 elements | 686.2 | 318.5 | 2.15× faster |
| Output reuse: vecdot | 8 × 3, float64 | 970.0 | 450.0 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,680.1 | 2,170.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,800.0 | 5,000.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,500.0 | 2.16× faster |
| integer add | 3 elements, int64 | 404.6 | 187.3 | 2.16× faster |
| diagonal | 32 × 32 | 940.0 | 435.0 | 2.16× faster |
| bitwise not | 3 elements | 388.8 | 179.9 | 2.16× faster |
| squeeze | 1 × 16 × 64 | 376.5 | 174.0 | 2.16× faster |
| integer subtract | 3 elements, int64 | 396.7 | 183.3 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| arccos | 3 elements | 448.3 | 206.7 | 2.17× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,385.1 | 2,480.0 | 2.17× faster |
| logical and | 3 elements | 426.3 | 196.3 | 2.17× faster |
| column stack | 1,024 elements | 3,028.0 | 1,394.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,300.0 | 2.17× faster |
| floor | 3 elements | 414.9 | 190.8 | 2.17× faster |
| bitwise or | 3 elements | 414.0 | 190.3 | 2.18× faster |
| copy | 3 elements | 547.5 | 251.5 | 2.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 785.0 | 360.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| minimum | 3 elements | 485.3 | 222.3 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,150.0 | 1,900.0 | 2.18× faster |
| integer mod | 3 elements, int64 | 420.7 | 192.6 | 2.18× faster |
| integer remainder | 3 elements, int64 | 422.7 | 193.2 | 2.19× faster |
| Arguments: tobytes order | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 5,200.0 | 2.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 360.0 | 2.19× faster |
| fmax | 3 elements | 591.5 | 269.5 | 2.19× faster |
| Array protocol: pickle | 3 int64 elements | 7,497.3 | 3,414.7 | 2.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,600.0 | 2.20× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,354.6 | 616.4 | 2.20× faster |
| integer positive | 3 elements, int64 | 374.5 | 170.3 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| in-place power | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer divmod | 3 elements, int64 | 1,016.3 | 461.6 | 2.20× faster |
| right shift | 3 elements | 432.8 | 196.4 | 2.20× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,785.0 | 1,260.1 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| positive | 3 elements | 377.2 | 170.6 | 2.21× faster |
| abs | 3 elements | 378.9 | 171.2 | 2.21× faster |
| invert | 3 elements | 378.1 | 170.8 | 2.21× faster |
| bitwise xor | 3 elements | 428.9 | 193.7 | 2.21× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 700.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 371.6 | 167.8 | 2.21× faster |
| nonzero | 1,024 elements | 3,133.5 | 1,414.5 | 2.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,300.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,101.0 | 11,300.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 450.0 | 2.22× faster |
| integer absolute | 3 elements, int64 | 371.7 | 167.2 | 2.22× faster |
| arange | 1,024 elements | 756.4 | 339.7 | 2.23× faster |
| empty like | 1,024 elements | 441.0 | 198.0 | 2.23× faster |
| left shift | 3 elements | 452.1 | 202.9 | 2.23× faster |
| integer not equal | 3 elements, int64 | 436.1 | 195.1 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,700.0 | 2,550.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.5 | 2,100.0 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,600.0 | 2,500.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 800.0 | 2.25× faster |
| greater equal | 3 elements | 482.1 | 214.1 | 2.25× faster |
| logical not | 3 elements | 389.9 | 173.1 | 2.25× faster |
| invert | 1,024 elements | 680.2 | 301.8 | 2.25× faster |
| squared length | 1,024 elements | 791.0 | 350.5 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,550.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,200.0 | 11,600.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,000.0 | 11,500.5 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,250.5 | 11,600.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 23,100.5 | 10,200.0 | 2.26× faster |
| integer operator.greater equal | 3 elements, int64 | 497.7 | 219.7 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,900.0 | 2,600.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 2,600.0 | 2.27× faster |
| maximum | 3 elements | 608.0 | 267.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 408.0 | 179.1 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 8,600.0 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,450.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.5 | 2,100.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,150.5 | 10,100.0 | 2.29× faster |
| inner | 1,024 elements | 1,033.5 | 450.5 | 2.29× faster |
| 2D vector component-wise division | pre-existing rows | 452.3 | 196.9 | 2.30× faster |
| amin | 1,024 elements | 1,938.8 | 843.8 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 31,050.5 | 13,501.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,750.0 | 2,500.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 410.2 | 178.2 | 2.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,600.0 | 3,300.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,800.0 | 11,200.5 | 2.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,300.0 | 2.30× faster |
| 3D vector absolute value | pre-existing rows | 372.9 | 161.8 | 2.30× faster |
| integer negative | 3 elements, int64 | 389.5 | 169.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 23,050.5 | 10,000.0 | 2.31× faster |
| clip | 1,024 elements | 3,287.7 | 1,423.2 | 2.31× faster |
| abs | 1,024 elements | 741.3 | 320.6 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,200.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,600.0 | 11,500.0 | 2.31× faster |
| 3D vector component-wise division | pre-existing rows | 470.0 | 203.1 | 2.31× faster |
| sqrt | 3 elements | 373.2 | 161.2 | 2.32× faster |
| less equal | 3 elements | 453.9 | 196.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,100.0 | 2,200.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,100.0 | 2,200.0 | 2.32× faster |
| squared distance | 1,024 elements | 1,819.2 | 783.3 | 2.32× faster |
| amax | 1,024 elements | 1,941.0 | 833.3 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,750.5 | 9,700.0 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 371.7 | 158.4 | 2.35× faster |
| indices | 32 × 32 | 4,670.6 | 1,988.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| bitwise invert | 3 elements | 430.4 | 182.7 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,800.0 | 10,100.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,800.0 | 2.36× faster |
| random.randint | 1,024 elements | 13,692.7 | 5,803.6 | 2.36× faster |
| integer operator.equal | 3 elements, int64 | 473.2 | 200.4 | 2.36× faster |
| hypot | 3 elements | 507.7 | 215.0 | 2.36× faster |
| integer operator.power | 3 elements, int64 | 447.6 | 188.9 | 2.37× faster |
| absolute | 1,024 elements | 713.9 | 301.1 | 2.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 3,200.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,850.5 | 11,300.0 | 2.38× faster |
| absolute | 3 elements | 422.0 | 177.5 | 2.38× faster |
| interp.periodic | 1,024 elements | 43,628.6 | 18,339.7 | 2.38× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,690.0 | 710.0 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.5 | 1,700.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,550.0 | 2.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,350.5 | 10,200.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,000.5 | 11,700.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,750.0 | 2.40× faster |
| integer operator.less | 3 elements, int64 | 456.8 | 190.1 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 457.0 | 189.8 | 2.41× faster |
| copysign | 1,024 elements | 1,375.0 | 570.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,250.5 | 8,400.0 | 2.41× faster |
| divmod | 3 elements | 1,109.7 | 459.3 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| negative | 1,024 elements | 745.8 | 307.7 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,150.5 | 11,600.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 3,700.0 | 2.43× faster |
| 3D vector unary plus | pre-existing rows | 394.4 | 162.1 | 2.43× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,451.0 | 9,600.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,800.0 | 3,600.0 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,200.0 | 900.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.0 | 4,000.0 | 2.45× faster |
| operator.matmul | 1,024 elements | 930.0 | 379.5 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,801.0 | 4,400.5 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,400.0 | 2,200.0 | 2.45× faster |
| copy | 1,024 elements | 838.0 | 341.0 | 2.46× faster |
| operator.right shift | 3 elements | 459.6 | 186.8 | 2.46× faster |
| result type | 1,024 elements | 266.6 | 108.2 | 2.46× faster |
| result type | 3 elements | 265.8 | 107.8 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 402.7 | 163.0 | 2.47× faster |
| prod | 1,024 elements | 2,939.0 | 1,189.0 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 552.7 | 223.5 | 2.47× faster |
| array split | 1,024 elements | 9,272.6 | 3,749.5 | 2.47× faster |
| integer operator.less equal | 3 elements, int64 | 460.7 | 186.1 | 2.48× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,550.0 | 1,030.0 | 2.48× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 751.4 | 303.2 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,300.0 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 469.5 | 188.7 | 2.49× faster |
| cumprod | 1,024 elements | 5,531.1 | 2,213.9 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,400.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 1,024 elements | 8,500.0 | 3,400.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,250.5 | 1,700.0 | 2.50× faster |
| operator.floordiv | 3 elements | 472.5 | 188.8 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 880.1 | 350.0 | 2.51× faster |
| integer operator.not equal | 3 elements, int64 | 517.6 | 205.7 | 2.52× faster |
| shape | 3 elements | 299.5 | 119.0 | 2.52× faster |
| Output reuse: maximum | 8 × 3, float64 | 730.0 | 290.0 | 2.52× faster |
| unravel index | 3 elements | 998.5 | 396.5 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,301.0 | 2,500.0 | 2.52× faster |
| integer operator.bitwise or | 3 elements, int64 | 464.5 | 183.7 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| operator.xor | 3 elements | 468.7 | 185.2 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| shape | 1,024 elements | 300.5 | 118.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,600.0 | 2.54× faster |
| random.rand | 3 elements | 670.0 | 263.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 416.8 | 163.5 | 2.55× faster |
| negative | 3 elements | 419.0 | 164.1 | 2.55× faster |
| column stack | 3 elements | 1,967.5 | 770.5 | 2.55× faster |
| Array method: all | 1,024 elements | 1,770.8 | 692.3 | 2.56× faster |
| operator.divmod | 1,024 elements | 9,643.1 | 3,763.9 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| integer operator.add | 3 elements, int64 | 457.3 | 178.3 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| where | 1,024 elements | 1,811.9 | 704.1 | 2.57× faster |
| bool | scalar 3 | 295.0 | 114.5 | 2.58× faster |
| operator.left shift | 3 elements | 472.9 | 183.4 | 2.58× faster |
| integer mod | 1,024 elements, int64 | 7,919.9 | 3,070.3 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 419.1 | 162.3 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| integer operator.multiply | 3 elements, int64 | 464.3 | 179.3 | 2.59× faster |
| integer remainder | 1,024 elements, int64 | 7,928.3 | 3,050.1 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 690.0 | 265.0 | 2.60× faster |
| nonzero | 3 elements | 698.0 | 268.0 | 2.60× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 280.0 | 2.61× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.0 | 280.0 | 2.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 730.0 | 280.0 | 2.61× faster |
| integer operator.bitwise and | 3 elements, int64 | 488.9 | 187.3 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 430.5 | 164.7 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| array equal | 1,024 elements | 2,120.5 | 809.5 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,550.5 | 2,500.0 | 2.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| flatnonzero | 1,024 elements | 3,910.6 | 1,488.5 | 2.63× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,740.0 | 1,040.1 | 2.63× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,877.6 | 2,988.2 | 2.64× faster |
| integer divmod | 1,024 elements, int64 | 9,652.9 | 3,654.6 | 2.64× faster |
| Array method: prod | 3 elements | 807.0 | 305.5 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 2,100.0 | 2.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,960.1 | 1,120.0 | 2.64× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,830.0 | 1,070.0 | 2.64× faster |
| split | 1,024 elements | 10,257.6 | 3,877.6 | 2.65× faster |
| integer operator.negative | 3 elements, int64 | 430.2 | 162.6 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.5 | 2,000.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| Output reuse: take | 512 × 3, float64 | 4,265.0 | 1,605.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,350.5 | 8,400.0 | 2.66× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,290.0 | 860.0 | 2.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,400.5 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,500.0 | 2.67× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: fmax | 8 × 3, float64 | 720.0 | 270.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.5 | 1,200.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 414.2 | 154.7 | 2.68× faster |
| vstack | 1,024 elements | 2,910.5 | 1,086.5 | 2.68× faster |
| Output reuse: less | 8 × 3, float64 | 670.0 | 250.0 | 2.68× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 870.0 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,350.0 | 500.0 | 2.70× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 270.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,900.0 | 4,400.0 | 2.70× faster |
| Arguments: interp period | 512 elements | 18,475.2 | 6,830.1 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 850.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.5 | 3,400.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,250.5 | 10,800.0 | 2.71× faster |
| array equiv | 1,024 elements | 2,599.5 | 959.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,950.5 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,100.0 | 4,800.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.5 | 1,300.0 | 2.73× faster |
| Array method: max | 3 elements | 666.1 | 243.7 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 245.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,100.5 | 10,600.0 | 2.75× faster |
| isneginf | 1,024 elements | 2,024.5 | 736.5 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 250.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,300.0 | 3,000.0 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,100.0 | 6,900.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,500.0 | 8,850.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,550.0 | 2,000.0 | 2.77× faster |
| transpose | 1 × 3 | 520.5 | 187.5 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,050.5 | 7,200.0 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,850.5 | 2,100.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,800.0 | 7,100.0 | 2.79× faster |
| 2D vector negation | pre-existing rows | 428.1 | 153.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,050.5 | 3,600.0 | 2.79× faster |
| transpose | 16 × 64 | 527.0 | 188.5 | 2.80× faster |
| bool | scalar 1,024 | 322.0 | 115.0 | 2.80× faster |
| round.decimals | 3 elements | 3,533.5 | 1,261.5 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,050.5 | 1,800.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,101.0 | 9,300.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,350.0 | 2.81× faster |
| array split | 3 elements | 8,259.6 | 2,932.5 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.0 | 1,400.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| Array method: sum | 1,024 elements | 1,053.6 | 372.1 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| operator.floordiv | 1,024 elements | 7,517.7 | 2,627.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,701.0 | 10,700.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,415.0 | 490.0 | 2.89× faster |
| around.decimals | 3 elements | 3,304.0 | 1,144.0 | 2.89× faster |
| vstack | 3 elements | 2,335.0 | 807.5 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 31,250.5 | 10,800.0 | 2.89× faster |
| reshape | 1,024 elements | 890.5 | 307.5 | 2.90× faster |
| interp.unordered | 3 elements | 1,045.5 | 361.0 | 2.90× faster |
| rollaxis | 1 × 3 | 857.5 | 296.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.0 | 1,500.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.5 | 1,600.0 | 2.91× faster |
| integer positive | 1,024 elements, int64 | 692.1 | 237.3 | 2.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,160.1 | 1,410.0 | 2.95× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,390.0 | 810.0 | 2.95× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,280.1 | 1,450.1 | 2.95× faster |
| Output reuse: round | 8 × 3, float64 | 1,360.0 | 460.0 | 2.96× faster |
| integer divide | 3 elements, int64 | 937.9 | 316.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,550.5 | 2,200.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,800.5 | 9,000.0 | 2.98× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 478.0 | 160.5 | 2.98× faster |
| integer true divide | 3 elements, int64 | 949.4 | 318.5 | 2.98× faster |
| count nonzero | 3 elements | 404.5 | 135.5 | 2.99× faster |
| int64 | scalar 1,024 | 368.0 | 123.0 | 2.99× faster |
| integer floor divide | 1,024 elements, int64 | 8,004.6 | 2,675.3 | 2.99× faster |
| diag | 3 elements | 1,276.0 | 425.5 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place mod | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,470.1 | 820.0 | 3.01× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,450.0 | 480.0 | 3.02× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,000.0 | 990.0 | 3.03× faster |
| split | 3 elements | 9,321.1 | 3,072.5 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,350.0 | 3.04× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,370.1 | 780.0 | 3.04× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 17,210.2 | 5,660.1 | 3.04× faster |
| Output reuse: positive | 512 × 3, float64 | 1,130.0 | 370.0 | 3.05× faster |
| integer operator.positive | 1,024 elements, int64 | 712.2 | 232.9 | 3.06× faster |
| Array protocol: iter | 3 int64 elements | 763.8 | 249.2 | 3.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,500.5 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| Arguments: index range | 512 × 3, float64 | 28,325.3 | 9,195.1 | 3.08× faster |
| Array method: min | 3 elements | 755.9 | 244.9 | 3.09× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| isposinf | 1,024 elements | 2,314.5 | 748.0 | 3.09× faster |
| intp | scalar 1,024 | 348.0 | 112.0 | 3.11× faster |
| diag | 32 elements | 1,674.5 | 538.5 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,301.0 | 3,300.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: equal | 8 × 3, float64 | 750.0 | 240.0 | 3.12× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,000.1 | 640.0 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,550.0 | 8,800.0 | 3.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| sort | 3 elements, non-monotonic | 1,096.0 | 346.5 | 3.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| degrees | 1,024 elements | 1,872.1 | 588.7 | 3.18× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,990.1 | 625.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| int64 | scalar 3 | 394.0 | 123.5 | 3.19× faster |
| rad2deg | 1,024 elements | 1,854.4 | 580.9 | 3.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: stack | 8 × 3, float64 | 3,060.0 | 955.1 | 3.20× faster |
| eye | 2 × 2 | 1,263.5 | 393.0 | 3.22× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,160.1 | 1,600.0 | 3.23× faster |
| integer operator.true divide | 3 elements, int64 | 962.9 | 298.5 | 3.23× faster |
| nanmax | 1,024 elements, finite/NaN | 4,334.1 | 1,341.5 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.5 | 1,300.0 | 3.23× faster |
| fliplr | 3 elements | 455.5 | 140.5 | 3.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,350.0 | 3.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,250.5 | 1,900.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.5 | 1,200.0 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,600.0 | 3.31× faster |
| reshape | 3 elements | 945.0 | 285.0 | 3.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.5 | 1,200.0 | 3.33× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,500.0 | 8,150.0 | 3.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.5 | 1,700.0 | 3.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 1,800.0 | 3.39× faster |
| Array protocol: reversed | 1,024 int64 elements | 38,831.0 | 11,453.2 | 3.39× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,445.0 | 720.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| in-place right shift | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,810.1 | 1,120.0 | 3.40× faster |
| stack | 1,024 elements | 3,409.3 | 1,002.1 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,350.0 | 3,900.0 | 3.42× faster |
| Array method: any | 3 elements | 1,558.5 | 455.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| Array protocol: iter | 1,024 int64 elements | 37,241.0 | 10,756.1 | 3.46× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,835.1 | 530.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,500.0 | 3.47× faster |
| count nonzero | 1,024 elements | 922.5 | 265.5 | 3.47× faster |
| frombuffer.offset | 1,024 elements | 798.0 | 229.5 | 3.48× faster |
| fliplr | 1,024 elements | 489.5 | 140.5 | 3.48× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,850.0 | 530.0 | 3.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| in-place power | 3 elements | 700.0 | 200.0 | 3.50× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,400.0 | 4,100.0 | 3.51× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,700.0 | 3,900.0 | 3.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,450.5 | 4,100.0 | 3.52× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,800.5 | 8,450.0 | 3.53× faster |
| Output reuse: clip | 8 × 3, float64 | 2,650.0 | 750.1 | 3.53× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 700.0 | 3.57× faster |
| eye | 32 × 32 | 1,713.5 | 479.0 | 3.58× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,580.0 | 1,000.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 15,400.0 | 4,300.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.5 | 1,700.5 | 3.59× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,830.1 | 510.0 | 3.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.5 | 3.60× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,490.1 | 970.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,100.0 | 2,250.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| array equal | 3 elements | 1,727.0 | 478.5 | 3.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,300.0 | 3.62× faster |
| searchsorted | 1,024 elements | 14,124.2 | 3,903.6 | 3.62× faster |
| outer | 1,024 elements | 12,461.7 | 3,433.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,800.0 | 3.63× faster |
| Arguments: diff order axis | 512 × 3, float64 | 11,015.1 | 3,030.0 | 3.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,450.0 | 3.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,570.1 | 1,250.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,850.0 | 4,600.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 16,850.5 | 4,600.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| array equiv | 3 elements | 1,975.5 | 537.0 | 3.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| distance | 1,024 elements | 3,096.8 | 837.8 | 3.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.5 | 500.0 | 3.70× faster |
| trace | 32 × 32 | 1,469.0 | 395.5 | 3.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,500.1 | 2,010.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 15,750.5 | 4,200.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.5 | 1,200.0 | 3.75× faster |
| frombuffer.offset | 3 elements | 793.0 | 211.0 | 3.76× faster |
| rollaxis | 16 × 64 | 853.5 | 226.5 | 3.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,950.5 | 3,700.0 | 3.77× faster |
| full | 1,024 elements | 1,073.5 | 284.5 | 3.77× faster |
| broadcast arrays | 3 elements | 1,500.0 | 397.0 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,700.0 | 2,300.5 | 3.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,550.5 | 1,200.0 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 1,450.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| matmul | 3 elements | 828.7 | 217.5 | 3.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 3,700.0 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.5 | 3,400.0 | 3.82× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,150.0 | 1,600.0 | 3.84× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,500.0 | 3,750.5 | 3.87× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,210.2 | 2,380.1 | 3.87× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,870.0 | 1,000.0 | 3.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,150.0 | 3,900.0 | 3.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,970.1 | 1,020.0 | 3.89× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,670.1 | 685.1 | 3.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,950.1 | 1,270.0 | 3.90× faster |
| stack | 3 elements | 2,508.5 | 642.1 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: radians | 512 × 3, float64 | 2,470.1 | 630.0 | 3.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,300.5 | 3,900.0 | 3.92× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,810.1 | 970.0 | 3.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,500.0 | 1,400.0 | 3.93× faster |
| diff | 1,024 elements | 3,612.0 | 918.5 | 3.93× faster |
| ravel multi index | 3 elements | 1,204.0 | 306.0 | 3.93× faster |
| broadcast arrays | 1,024 elements | 1,639.5 | 416.0 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,200.5 | 3,600.0 | 3.94× faster |
| trace | 1 × 3 | 1,451.5 | 367.5 | 3.95× faster |
| broadcast shapes | 1,024 elements | 1,388.0 | 350.0 | 3.97× faster |
| Arguments: searchsorted right | 512 elements | 1,310.0 | 330.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.5 | 3,300.0 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,700.0 | 3,700.0 | 3.97× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,150.5 | 2,050.0 | 3.98× faster |
| flatnonzero | 3 elements | 1,442.0 | 362.5 | 3.98× faster |
| cumsum | 1,024 elements | 4,455.6 | 1,119.5 | 3.98× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,315.0 | 330.0 | 3.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 18,000.0 | 4,500.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| positive | 1,024 elements | 939.5 | 234.0 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 18,100.0 | 4,500.0 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,100.5 | 4,000.0 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 3,300.0 | 4.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,250.5 | 1,300.0 | 4.04× faster |
| moveaxis | 16 × 64 | 3,549.5 | 877.5 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,950.0 | 3,200.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,500.0 | 4.07× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,060.1 | 260.0 | 4.08× faster |
| interp.unordered | 1,024 elements | 73,353.0 | 17,989.7 | 4.08× faster |
| Array method: any | 1,024 elements | 1,874.0 | 459.5 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,101.0 | 3,700.0 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,100.0 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,395.0 | 340.0 | 4.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,400.0 | 340.0 | 4.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,450.0 | 3,500.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,301.0 | 3,700.0 | 4.14× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,410.0 | 340.0 | 4.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,870.1 | 1,170.0 | 4.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,850.5 | 3,800.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,200.0 | 3,400.0 | 4.18× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,025.2 | 245.2 | 4.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 18,401.0 | 4,400.0 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 806.5 | 192.6 | 4.19× faster |
| interp | 3 elements | 1,326.5 | 316.5 | 4.19× faster |
| broadcast shapes | 3 elements | 1,473.5 | 351.5 | 4.19× faster |
| 2D vector subtraction | existing row, tuple as left operand | 790.9 | 188.5 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 771.6 | 183.9 | 4.20× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,300.2 | 2,215.0 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 801.4 | 190.5 | 4.21× faster |
| integer operator.matmul | 3 elements, int64 | 873.4 | 207.5 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 831.3 | 196.7 | 4.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,501.0 | 1,300.0 | 4.23× faster |
| ix  | 1,024 elements | 3,121.6 | 737.3 | 4.23× faster |
| moveaxis | 1 × 3 | 3,591.0 | 846.5 | 4.24× faster |
| Array method: sum | 3 elements | 743.5 | 175.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,800.0 | 1,600.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 816.0 | 191.9 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,400.0 | 3,150.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 775.1 | 182.2 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,100.0 | 4.26× faster |
| diff | 3 elements | 2,734.0 | 639.5 | 4.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,700.5 | 1,800.0 | 4.28× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,032.1 | 241.2 | 4.28× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,071.8 | 250.3 | 4.28× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,054.5 | 246.2 | 4.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| linspace: dtype=int64 | 512 samples | 8,700.1 | 2,030.0 | 4.29× faster |
| where | 3 elements | 898.7 | 208.9 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,058.3 | 245.9 | 4.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,285.1 | 995.0 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as right operand | 780.5 | 181.2 | 4.31× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,048.6 | 242.9 | 4.32× faster |
| Arguments: index range | 8 × 3, float64 | 2,980.0 | 690.0 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 860.1 | 199.0 | 4.32× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 776.0 | 179.5 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 818.1 | 189.2 | 4.32× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| ix  | 3 elements | 3,096.5 | 713.7 | 4.34× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,650.5 | 3,600.0 | 4.35× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,081.1 | 248.6 | 4.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,250.0 | 3,500.0 | 4.36× faster |
| full like | 1,024 elements | 1,359.5 | 312.0 | 4.36× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,075.4 | 246.3 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,350.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,790.1 | 2,460.0 | 4.39× faster |
| vecdot | 3 elements | 813.0 | 185.0 | 4.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 32,315.4 | 7,350.1 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| full | 3 elements | 792.0 | 180.0 | 4.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,102.4 | 250.2 | 4.41× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,089.6 | 246.7 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 813.3 | 183.9 | 4.42× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,086.9 | 245.5 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.0 | 1,500.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,100.0 | 1,600.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| identity | 2 × 2 | 2,001.5 | 450.0 | 4.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,082.1 | 242.9 | 4.45× faster |
| Output reuse: sum | 512 × 3, float64 | 9,380.1 | 2,105.0 | 4.46× faster |
| 2D vector addition | existing row, tuple as left operand | 814.7 | 182.8 | 4.46× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,102.2 | 247.0 | 4.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,935.1 | 1,105.0 | 4.47× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,113.5 | 248.7 | 4.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,150.0 | 700.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as right operand | 815.6 | 181.2 | 4.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,310.0 | 735.0 | 4.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,120.6 | 247.6 | 4.53× faster |
| 3D vector addition | existing row, tuple as left operand | 850.0 | 187.5 | 4.53× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D vector addition | existing row, tuple as right operand | 839.9 | 185.0 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,195.1 | 2,240.0 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,420.1 | 530.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,840.0 | 840.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,825.2 | 2,360.0 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,700.0 | 4.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 17,950.0 | 3,900.0 | 4.60× faster |
| hstack | 1,024 elements | 2,474.1 | 537.5 | 4.60× faster |
| unique: return index | 512 elements | 14,795.2 | 3,210.1 | 4.61× faster |
| expand dims | 1,024 elements | 2,116.5 | 458.5 | 4.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,450.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,200.5 | 5,650.0 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,250.5 | 700.0 | 4.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,050.5 | 1,300.0 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| repeat | 3 elements | 1,101.5 | 235.5 | 4.68× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,170.1 | 250.1 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.5 | 1,450.0 | 4.69× faster |
| Arguments: searchsorted right | 8 elements | 1,315.0 | 280.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 260.0 | 4.73× faster |
| take | 3 elements | 1,411.5 | 298.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| ones | 1,024 elements | 1,330.4 | 279.8 | 4.75× faster |
| all | 1,024 elements | 3,038.3 | 635.6 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,350.5 | 700.0 | 4.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,065.0 | 430.0 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,350.5 | 900.0 | 4.83× faster |
| fabs | 1,024 elements | 1,816.5 | 375.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.5 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| cross | 1,024 × 3 | 31,956.4 | 6,542.0 | 4.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,200.1 | 450.0 | 4.89× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 1,400.0 | 4.89× faster |
| unique: return counts | 512 elements | 15,625.2 | 3,190.0 | 4.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,675.1 | 950.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.5 | 1,300.0 | 4.92× faster |
| full like | 3 elements | 997.5 | 202.5 | 4.93× faster |
| identity | 32 × 32 | 2,569.0 | 521.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: std | 512 × 3, float64 | 31,985.5 | 6,480.1 | 4.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| deg2rad | 1,024 elements | 1,880.3 | 376.7 | 4.99× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,050.1 | 1,410.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,501.0 | 5,100.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.5 | 1,400.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,500.5 | 700.0 | 5.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,030.1 | 805.0 | 5.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,970.1 | 790.0 | 5.03× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,990.1 | 590.0 | 5.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,550.0 | 700.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,550.5 | 700.0 | 5.07× faster |
| Output reuse: var | 512 × 3, float64 | 30,800.4 | 6,060.1 | 5.08× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| Arguments: unique equal nan | 512 elements | 14,295.1 | 2,810.0 | 5.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,870.0 | 760.0 | 5.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 300.0 | 5.10× faster |
| Arguments: std correction | 512 × 3, float64 | 31,280.4 | 6,130.1 | 5.10× faster |
| inner | 3 elements | 893.0 | 174.5 | 5.12× faster |
| radians | 1,024 elements | 1,872.3 | 365.6 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,200.0 | 1,600.0 | 5.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 240.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,060.5 | 6,225.1 | 5.15× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,630.0 | 510.0 | 5.16× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 4,150.5 | 800.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,800.0 | 1,500.0 | 5.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,660.1 | 895.0 | 5.21× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,650.0 | 700.5 | 5.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,960.1 | 760.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,830.2 | 2,840.0 | 5.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,750.5 | 1,100.0 | 5.23× faster |
| expand dims | 3 elements | 2,196.5 | 419.0 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 240.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.5 | 1,200.0 | 5.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,200.5 | 800.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.5 | 600.0 | 5.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 32,380.4 | 6,165.1 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,350.5 | 5.26× faster |
| 2D vector cross product | pre-existing rows | 579.5 | 110.1 | 5.26× faster |
| zeros like: dtype=bool | 512 elements | 1,370.0 | 260.0 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.5 | 700.0 | 5.29× faster |
| Arguments: var correction | 512 × 3, float64 | 30,885.4 | 5,840.1 | 5.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,955.4 | 5,840.1 | 5.30× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,690.4 | 5,790.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,720.0 | 700.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.5 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.5 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,470.2 | 3,835.1 | 5.34× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,085.1 | 1,510.1 | 5.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,800.0 | 2,200.0 | 5.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,535.2 | 1,775.0 | 5.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| broadcast to | 3 elements | 3,054.0 | 567.0 | 5.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,635.0 | 860.0 | 5.39× faster |
| linalg.det | 32 × 32 | 10,650.6 | 1,971.3 | 5.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 1,350.0 | 5.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,710.0 | 500.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.5 | 5.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 8,150.5 | 1,500.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 8,150.5 | 1,500.0 | 5.43× faster |
| broadcast to | 1,024 elements | 3,033.0 | 558.0 | 5.44× faster |
| determinant | 32 × 32 | 10,804.1 | 1,976.5 | 5.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,200.0 | 1,500.0 | 5.47× faster |
| array | 1,024 elements | 28,593.9 | 5,212.8 | 5.49× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,295.1 | 1,510.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,740.1 | 680.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 8,250.5 | 1,500.0 | 5.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,700.0 | 4,300.0 | 5.51× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,910.0 | 890.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 1,450.0 | 5.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,300.0 | 5.54× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,755.1 | 1,400.0 | 5.54× faster |
| Array method: mean | 1,024 elements | 3,501.0 | 630.5 | 5.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.5 | 1,300.0 | 5.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,400.0 | 1,500.0 | 5.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,740.1 | 1,380.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,300.0 | 1,300.0 | 5.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,900.0 | 1,400.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,900.0 | 1,400.0 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,950.0 | 700.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,901.0 | 1,400.0 | 5.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,950.5 | 700.0 | 5.64× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,430.1 | 430.0 | 5.65× faster |
| operator.matmul | 3 elements | 834.0 | 147.5 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,800.5 | 1,200.0 | 5.67× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,336.0 | 11,855.2 | 5.68× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| meshgrid | two 32-element vectors | 17,453.2 | 3,049.5 | 5.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,765.1 | 830.0 | 5.74× faster |
| in-place bitwise and | 3 elements | 1,150.0 | 200.0 | 5.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,000.0 | 1,200.0 | 5.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 4,100.0 | 700.0 | 5.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 4,100.0 | 700.0 | 5.86× faster |
| zeros like: dtype=int | 512 elements | 1,590.0 | 270.0 | 5.89× faster |
| sum | 1,024 elements | 2,020.7 | 343.1 | 5.89× faster |
| outer | 3 elements | 2,149.0 | 364.0 | 5.90× faster |
| Array method: all | 3 elements | 1,357.3 | 229.8 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,100.0 | 5.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,200.0 | 5.92× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,635.3 | 3,480.1 | 5.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,550.0 | 1,100.0 | 5.95× faster |
| zeros like: dtype=float | 512 elements | 1,610.0 | 270.0 | 5.96× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 60,490.8 | 10,120.1 | 5.98× faster |
| 3D vector dot product | pre-existing rows | 642.4 | 107.3 | 5.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 600.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,600.0 | 600.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,516.0 | 11,500.1 | 6.04× faster |
| linspace: dtype=float64 | 512 samples | 7,075.1 | 1,170.1 | 6.05× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,570.1 | 590.0 | 6.05× faster |
| Output reuse: mean | 512 × 3, float64 | 13,065.2 | 2,150.0 | 6.08× faster |
| dot | 3 elements | 649.9 | 106.7 | 6.09× faster |
| ones like | 1,024 elements | 1,867.0 | 306.0 | 6.10× faster |
| Output reuse: prod | 512 × 3, float64 | 9,080.1 | 1,485.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,350.5 | 1,200.0 | 6.13× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 700.0 | 6.14× faster |
| 2D vector dot product | pre-existing rows | 651.4 | 106.0 | 6.15× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 230.0 | 6.22× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,670.0 | 590.0 | 6.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| intp | scalar 3 | 697.5 | 112.0 | 6.23× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,550.5 | 3,600.0 | 6.26× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,095.9 | 10,045.1 | 6.28× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,890.0 | 300.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,950.5 | 1,100.0 | 6.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,990.5 | 5,845.1 | 6.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| ravel multi index | 1,024 elements | 5,763.1 | 899.5 | 6.41× faster |
| Array protocol: contains | 1,024 int64 elements | 2,341.9 | 362.8 | 6.46× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,470.1 | 840.0 | 6.51× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,955.1 | 300.0 | 6.52× faster |
| ones | 3 elements | 961.4 | 147.5 | 6.52× faster |
| ptp | 3 elements | 2,315.0 | 353.0 | 6.56× faster |
| argwhere | 1,024 elements | 6,441.4 | 977.0 | 6.59× faster |
| squared length | 3 elements | 692.5 | 104.9 | 6.60× faster |
| 2D vector squared length | pre-existing rows | 695.7 | 104.9 | 6.63× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| around | 3 elements | 1,545.0 | 231.5 | 6.67× faster |
| 3D vector squared length | pre-existing rows | 702.4 | 105.2 | 6.68× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,345.0 | 800.0 | 6.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,050.0 | 900.0 | 6.72× faster |
| random.uniform | 3 elements | 2,158.5 | 320.5 | 6.73× faster |
| Arguments: interp period | 8 elements | 11,305.1 | 1,670.0 | 6.77× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,295.1 | 1,065.0 | 6.85× faster |
| hstack | 3 elements | 1,686.6 | 245.0 | 6.88× faster |
| meshgrid | two 3-element vectors | 15,817.2 | 2,288.0 | 6.91× faster |
| argsort | 3 elements, non-monotonic | 1,662.0 | 239.5 | 6.94× faster |
| argmax | 3 elements | 1,414.5 | 202.5 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,900.0 | 700.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 700.0 | 7.00× faster |
| searchsorted | 3 elements | 1,206.0 | 172.0 | 7.01× faster |
| argmin | 3 elements | 1,445.0 | 206.0 | 7.01× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,470.1 | 350.0 | 7.06× faster |
| linspace: dtype=bool | 512 samples | 7,830.1 | 1,105.0 | 7.09× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,420.8 | 8,210.1 | 7.12× faster |
| ones like | 3 elements | 1,488.5 | 208.5 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,000.0 | 700.0 | 7.14× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,080.0 | 430.0 | 7.16× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,100.1 | 990.0 | 7.17× faster |
| Output reuse: amax | 512 × 3, float64 | 19,220.3 | 2,665.0 | 7.21× faster |
| isneginf | 3 elements | 1,420.0 | 196.0 | 7.24× faster |
| Array method: mean | 3 elements | 3,082.5 | 422.5 | 7.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,650.5 | 500.0 | 7.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 450.0 | 7.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,910.0 | 260.0 | 7.35× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,480.1 | 1,145.0 | 7.41× faster |
| zeros like | 3 elements | 1,151.0 | 154.8 | 7.44× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,590.0 | 750.1 | 7.45× faster |
| Output reuse: amin | 512 × 3, float64 | 19,100.3 | 2,560.0 | 7.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| std | 1,024 elements | 15,776.7 | 2,102.5 | 7.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,740.0 | 230.0 | 7.57× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,610.0 | 740.1 | 7.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,200.0 | 1,600.0 | 7.62× faster |
| nansum | 1,024 elements, finite/NaN | 8,485.6 | 1,112.0 | 7.63× faster |
| Output reuse: nansum | 512 × 3, float64 | 15,035.2 | 1,970.0 | 7.63× faster |
| Output reuse: sum | 8 × 3, float64 | 2,530.0 | 330.0 | 7.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,200.0 | 2,100.0 | 7.71× faster |
| Output reuse: prod | 8 × 3, float64 | 2,435.0 | 315.0 | 7.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 400.0 | 7.75× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,100.0 | 270.0 | 7.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| zeros like | 1,024 elements | 1,641.5 | 209.8 | 7.82× faster |
| linspace: endpoint=False | 512 samples | 5,510.0 | 700.0 | 7.87× faster |
| sum method: out | 512 × 4 × 3, float64 | 59,215.8 | 7,520.1 | 7.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,320.1 | 800.0 | 7.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,600.0 | 2,100.0 | 7.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,505.8 | 7,685.1 | 8.00× faster |
| round | 3 elements | 1,395.6 | 173.2 | 8.06× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,100.7 | 6,940.1 | 8.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,160.1 | 760.0 | 8.11× faster |
| diagflat | 32 elements | 4,918.6 | 606.0 | 8.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,300.8 | 7,650.1 | 8.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,300.0 | 2,000.0 | 8.15× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,805.8 | 7,690.1 | 8.17× faster |
| isclose | 1,024 elements | 21,981.8 | 2,686.5 | 8.18× faster |
| linspace: retstep=True | 512 samples | 6,275.1 | 765.0 | 8.20× faster |
| linspace: dtype=int64 | 8 samples | 7,070.1 | 860.0 | 8.22× faster |
| interp.periodic | 3 elements | 13,247.2 | 1,609.5 | 8.23× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,700.8 | 7,590.1 | 8.26× faster |
| Output reuse: amax | 8 × 3, float64 | 2,760.1 | 330.0 | 8.36× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,350.0 | 400.0 | 8.38× faster |
| indices | 2 × 2 | 2,809.5 | 335.0 | 8.39× faster |
| diagflat | 3 elements | 4,565.6 | 544.0 | 8.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,200.0 | 500.0 | 8.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 500.0 | 8.40× faster |
| linspace | 1,024 elements | 6,740.8 | 799.8 | 8.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,640.1 | 1,130.1 | 8.53× faster |
| Output reuse: amin | 8 × 3, float64 | 2,820.0 | 330.0 | 8.55× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,455.1 | 750.0 | 8.61× faster |
| cumsum | 3 elements | 1,903.5 | 221.0 | 8.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,885.4 | 3,340.1 | 8.65× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,685.8 | 6,845.0 | 8.72× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,935.1 | 450.0 | 8.74× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 500.0 | 8.80× faster |
| prod | 3 elements | 1,803.0 | 204.5 | 8.82× faster |
| unique: return index | 8 elements | 6,090.1 | 680.1 | 8.95× faster |
| Output reuse: all | 8 × 3, float64 | 2,610.1 | 290.0 | 9.00× faster |
| mean | 1,024 elements | 3,734.6 | 410.0 | 9.11× faster |
| isposinf | 3 elements | 1,681.0 | 184.5 | 9.11× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,150.0 | 235.0 | 9.15× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,320.1 | 690.0 | 9.16× faster |
| Output reuse: any | 8 × 3, float64 | 2,660.1 | 290.0 | 9.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,585.0 | 280.0 | 9.23× faster |
| tile | 1,024 elements | 4,466.1 | 480.0 | 9.30× faster |
| Arguments: unique options | 512 elements | 36,075.5 | 3,870.1 | 9.32× faster |
| unique: return index, return counts, return inverse | 512 elements | 36,260.4 | 3,855.1 | 9.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,010.2 | 1,250.0 | 9.61× faster |
| clip | 3 elements | 2,551.4 | 264.4 | 9.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,385.8 | 6,330.1 | 9.86× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 61,985.8 | 6,270.1 | 9.89× faster |
| cumprod | 3 elements | 1,964.7 | 197.7 | 9.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 400.0 | 10.00× faster |
| amin | 3 elements | 1,657.8 | 164.8 | 10.06× faster |
| amax | 3 elements | 1,666.1 | 164.8 | 10.11× faster |
| any | 3 elements | 2,479.5 | 244.5 | 10.14× faster |
| linspace: dtype=float64 | 8 samples | 6,190.1 | 610.0 | 10.15× faster |
| sum | 3 elements | 1,697.6 | 165.9 | 10.23× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,685.0 | 260.0 | 10.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 17,700.5 | 1,700.0 | 10.41× faster |
| squared distance | 3 elements | 1,210.0 | 115.6 | 10.47× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,350.5 | 2,700.5 | 10.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,100.0 | 200.0 | 10.50× faster |
| linspace: dtype=bool | 8 samples | 6,615.1 | 630.0 | 10.50× faster |
| linspace: retstep=True | 8 samples | 5,705.1 | 540.0 | 10.57× faster |
| 2D vector squared distance | pre-existing rows | 1,205.9 | 114.0 | 10.58× faster |
| determinant | 3 × 3 | 3,232.4 | 305.2 | 10.59× faster |
| linspace: endpoint=False | 8 samples | 5,430.1 | 510.0 | 10.65× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 67,766.0 | 6,355.1 | 10.66× faster |
| Array protocol: repr | 1,024 int64 elements | 46,718.8 | 4,374.4 | 10.68× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,060.8 | 5,890.1 | 10.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,560.9 | 5,840.1 | 10.71× faster |
| 3D vector squared distance | pre-existing rows | 1,238.4 | 115.1 | 10.76× faster |
| linalg.det | 3 × 3 | 3,298.0 | 304.9 | 10.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,300.0 | 1,500.0 | 10.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,860.1 | 350.0 | 11.03× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,870.0 | 350.0 | 11.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,600.5 | 1,500.0 | 11.07× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,285.9 | 5,870.1 | 11.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,435.9 | 5,770.1 | 11.17× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,690.0 | 240.0 | 11.21× faster |
| Output reuse: all | 512 × 3, float64 | 9,255.1 | 820.0 | 11.29× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,085.0 | 270.0 | 11.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,005.9 | 5,555.1 | 11.70× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,901.0 | 2,600.0 | 11.88× faster |
| allclose | 1,024 elements | 24,766.3 | 2,071.5 | 11.96× faster |
| any | 1,024 elements | 2,947.5 | 246.0 | 11.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 27,080.4 | 2,230.0 | 12.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,450.0 | 280.0 | 12.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 28,085.3 | 2,270.1 | 12.37× faster |
| Output reuse: any | 512 × 3, float64 | 8,415.1 | 670.0 | 12.56× faster |
| 2D vector length (norm) | pre-existing rows | 1,537.5 | 122.4 | 12.56× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,035.1 | 400.0 | 12.59× faster |
| 3D vector length (norm) | pre-existing rows | 1,541.8 | 122.1 | 12.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,940.0 | 390.0 | 12.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 16,550.5 | 1,300.0 | 12.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,600.0 | 1,300.0 | 12.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 1,150.0 | 12.78× faster |
| linalg.norm | 3 elements | 1,578.4 | 122.9 | 12.84× faster |
| distance | 3 elements | 2,160.8 | 166.6 | 12.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 30,625.5 | 2,350.1 | 13.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 17,100.0 | 1,300.0 | 13.15× faster |
| mean | 3 elements | 3,287.5 | 249.5 | 13.18× faster |
| unravel index | 1,024 elements | 16,632.7 | 1,236.5 | 13.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,700.0 | 1,300.0 | 13.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,700.0 | 1,300.0 | 13.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,800.0 | 1,300.0 | 13.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 17,850.0 | 1,300.0 | 13.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| nansum | 3 elements, finite/NaN | 4,855.6 | 338.0 | 14.37× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,350.1 | 300.0 | 14.50× faster |
| all | 3 elements | 2,494.7 | 171.0 | 14.59× faster |
| 3D vector distance | pre-existing rows | 2,520.5 | 167.6 | 15.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,685.3 | 1,490.0 | 15.23× faster |
| roll | 1,024 elements | 9,774.1 | 641.5 | 15.24× faster |
| 2D vector distance | pre-existing rows | 2,552.8 | 166.1 | 15.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,000.0 | 900.0 | 15.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,050.0 | 900.0 | 15.61× faster |
| normalize | 3 elements | 2,416.1 | 154.4 | 15.65× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,640.1 | 230.0 | 15.83× faster |
| argwhere | 3 elements | 2,980.6 | 184.4 | 16.16× faster |
| Output reuse: mean | 8 × 3, float64 | 5,545.1 | 340.0 | 16.31× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 356,484.8 | 21,735.3 | 16.40× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,130.1 | 250.0 | 16.52× faster |
| 2D vector normalization | pre-existing rows | 2,549.5 | 152.1 | 16.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,150.0 | 900.0 | 16.83× faster |
| tile | 3 elements | 3,886.1 | 230.0 | 16.90× faster |
| 3D vector normalization | pre-existing rows | 2,616.0 | 154.5 | 16.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 900.0 | 17.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,600.0 | 850.0 | 17.18× faster |
| linspace | 3 elements | 5,320.3 | 308.4 | 17.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,600.0 | 900.0 | 17.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 400.0 | 17.50× faster |
| Output reuse: var | 8 × 3, float64 | 12,015.2 | 685.0 | 17.54× faster |
| roll | 3 elements | 8,829.1 | 502.5 | 17.57× faster |
| Output reuse: std | 8 × 3, float64 | 12,075.1 | 680.0 | 17.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,300.5 | 800.0 | 17.88× faster |
| Array protocol: contains | 3 int64 elements | 1,860.4 | 101.2 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,850.5 | 800.5 | 18.55× faster |
| nanmin | 3 elements, finite/NaN | 3,361.5 | 180.0 | 18.68× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,320.1 | 330.1 | 19.15× faster |
| nanmax | 3 elements, finite/NaN | 3,641.0 | 189.0 | 19.26× faster |
| random.randint | 3 elements | 6,661.6 | 341.5 | 19.51× faster |
| unique: axis=0, return counts | 512 × 2 | 242,378.2 | 11,760.1 | 20.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 15,250.0 | 700.0 | 21.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,100.5 | 600.0 | 21.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,130.2 | 550.0 | 22.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,300.0 | 600.0 | 22.17× faster |
| Arguments: unique equal nan | 8 elements | 11,580.2 | 520.0 | 22.27× faster |
| Arguments: var correction | 8 × 3, float64 | 12,525.1 | 560.0 | 22.37× faster |
| unique: axis=0, return index | 512 × 2 | 258,758.4 | 11,515.2 | 22.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,500.0 | 600.0 | 22.50× faster |
| unique: return counts | 8 elements | 12,360.1 | 540.0 | 22.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,620.2 | 890.0 | 23.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 279,878.7 | 11,995.2 | 23.33× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,800.2 | 540.0 | 23.70× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,290.2 | 510.0 | 24.10× faster |
| unique | 3 elements | 8,900.0 | 361.9 | 24.59× faster |
| Arguments: std correction | 8 × 3, float64 | 12,620.2 | 500.0 | 25.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,420.1 | 490.0 | 25.35× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,600.0 | 600.0 | 26.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,900.0 | 600.0 | 26.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,980.3 | 840.0 | 27.36× faster |
| Arguments: unique options | 8 elements | 24,060.3 | 870.0 | 27.66× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,500.5 | 600.0 | 29.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,650.5 | 600.0 | 29.42× faster |
| isclose | 3 elements | 17,548.2 | 555.0 | 31.62× faster |
| std | 3 elements | 13,481.2 | 375.5 | 35.90× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 57,665.8 | 1,050.0 | 54.92× faster |
| allclose | 3 elements | 20,231.3 | 356.0 | 56.83× faster |
| unique: axis=0, return index | 8 × 2 | 46,775.7 | 740.0 | 63.21× faster |
| unique: axis=0, return counts | 8 × 2 | 54,415.7 | 850.0 | 64.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 65,145.9 | 950.0 | 68.57× faster |
| cross | 3 elements | 23,206.3 | 165.1 | 140.56× faster |
| 3D vector cross product | pre-existing rows | 25,084.3 | 161.6 | 155.22× faster |
| Array protocol: repr | 3 int64 elements | 32,982.4 | 164.3 | 200.74× faster |
| coplanar | 4 points | 28,713.4 | 74.5 | 385.41× faster |
| coplanar | 1,024 points | 1,332,859.2 | 1,522.0 | 875.73× faster |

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
