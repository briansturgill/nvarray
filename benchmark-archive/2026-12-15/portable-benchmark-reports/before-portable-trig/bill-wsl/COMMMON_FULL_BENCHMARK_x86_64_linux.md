# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 12:47 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1900/1997**
Median nvarray vs NumPy: **2.66× faster** · Average nvarray vs NumPy: **4.82× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 1,010.1 | 2,850.1 | 2.82× slower |
| ceil **NumPy wins** | 1,024 elements | 707.2 | 1,872.9 | 2.65× slower |
| trunc **NumPy wins** | 1,024 elements | 744.5 | 1,940.0 | 2.61× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 1,010.0 | 2,570.0 | 2.54× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 1,015.0 | 2,460.0 | 2.42× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 1,010.1 | 2,430.0 | 2.41× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,570.0 | 3,635.1 | 2.32× slower |
| rint **NumPy wins** | 1,024 elements | 802.5 | 1,829.0 | 2.28× slower |
| floor **NumPy wins** | 1,024 elements | 735.9 | 1,580.3 | 2.15× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,650.0 | 3,540.1 | 2.15× slower |
| fmin.different **NumPy wins** | 1,024 elements | 804.5 | 1,641.0 | 2.04× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,570.1 | 3,070.0 | 1.96× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,640.1 | 3,110.1 | 1.90× slower |
| fmin **NumPy wins** | 1,024 elements | 865.0 | 1,620.0 | 1.87× slower |
| fmax **NumPy wins** | 1,024 elements | 835.5 | 1,558.0 | 1.86× slower |
| maximum **NumPy wins** | 1,024 elements | 759.9 | 1,388.7 | 1.83× slower |
| minimum **NumPy wins** | 1,024 elements | 778.7 | 1,417.8 | 1.82× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,939.4 | 4,877.7 | 1.66× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,705.1 | 2,810.0 | 1.65× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 840.0 | 1,340.0 | 1.60× slower |
| isnan **NumPy wins** | 1,024 elements | 607.5 | 913.5 | 1.50× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,795.2 | 20,425.3 | 1.48× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,975.2 | 18,755.2 | 1.45× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,411.8 | 4,885.7 | 1.43× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,035.1 | 2,900.0 | 1.42× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 11,535.2 | 16,190.2 | 1.40× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,570.0 | 2,200.1 | 1.40× slower |
| log1p **NumPy wins** | 1,024 elements | 7,170.6 | 9,762.6 | 1.36× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,800.0 | 2,445.0 | 1.36× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,001.0 | 22,550.0 | 1.33× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,290.1 | 13,515.2 | 1.31× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,170.1 | 11,955.1 | 1.30× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,600.0 | 20,200.0 | 1.29× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,800.0 | 19,800.5 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,350.5 | 20,200.0 | 1.24× slower |
| sqrt **NumPy wins** | 1,024 elements | 1,398.5 | 1,727.7 | 1.24× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,828.6 | 8,398.6 | 1.23× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,900.5 | 20,600.0 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,000.0 | 20,501.0 | 1.21× slower |
| log **NumPy wins** | 1,024 elements | 5,486.6 | 6,576.1 | 1.20× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 752.5 | 901.6 | 1.20× slower |
| arctan **NumPy wins** | 1,024 elements | 6,683.1 | 7,965.1 | 1.19× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 749.8 | 888.3 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,317.1 | 7,415.1 | 1.17× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 766.0 | 898.8 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,201.0 | 20,101.0 | 1.17× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 767.9 | 897.3 | 1.17× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,250.5 | 17,801.0 | 1.17× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,000.0 | 23,200.0 | 1.16× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,620.1 | 8,830.1 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,050.5 | 20,700.0 | 1.15× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,100.0 | 23,000.5 | 1.14× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,800.0 | 18,000.0 | 1.14× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,940.1 | 10,160.2 | 1.14× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 968.1 | 1,096.4 | 1.13× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 799.9 | 900.9 | 1.13× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 2,700.0 | 1.12× slower |
| right shift **NumPy wins** | 1,024 elements | 901.4 | 1,012.8 | 1.12× slower |
| vecdot **NumPy wins** | 1,024 elements | 894.0 | 1,003.0 | 1.12× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,200.5 | 20,401.0 | 1.12× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,300.0 | 18,000.0 | 1.10× slower |
| log2 **NumPy wins** | 1,024 elements | 5,987.6 | 6,578.6 | 1.10× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 865.0 | 950.0 | 1.10× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 813.5 | 890.2 | 1.09× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,550.5 | 18,100.0 | 1.09× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 814.1 | 890.3 | 1.09× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 870.0 | 950.0 | 1.09× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 805.8 | 879.4 | 1.09× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,200.0 | 1,300.0 | 1.08× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,735.1 | 10,490.2 | 1.08× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 22,060.3 | 23,730.3 | 1.08× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,700.0 | 20,100.0 | 1.07× slower |
| argmin **NumPy wins** | 1,024 elements | 1,775.5 | 1,880.0 | 1.06× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,000.3 | 23,220.3 | 1.06× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 8,150.1 | 8,560.1 | 1.05× slower |
| isinf **NumPy wins** | 1,024 elements | 693.0 | 720.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 117.5 | 121.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 117.5 | 121.5 | 1.03× slower |
| argmax **NumPy wins** | 1,024 elements | 1,777.5 | 1,828.0 | 1.03× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,780.1 | 1,830.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 115.0 | 118.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 118.0 | 121.0 | 1.03× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,950.2 | 17,360.3 | 1.02× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,600.0 | 20,000.0 | 1.02× slower |
| Array method: max **NumPy wins** | 1,024 elements | 892.5 | 907.6 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,651.5 | 1,677.6 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 14,644.2 | 14,865.2 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 14,636.7 | 14,843.2 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,650.0 | 19,901.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,300.5 | 17,500.0 | 1.01× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 23,800.0 | 24,000.0 | 1.01× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,715.1 | 4,750.1 | 1.01× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,700.0 | 19,800.0 | 1.01× slower |
| Array method: min **NumPy wins** | 1,024 elements | 907.9 | 911.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 81.2 | 81.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 81.3 | 81.4 | 1.00× slower |
| Output reuse: logical not | 512 × 3, float64 | 1,650.0 | 1,650.0 | same speed |
| logical xor | 1,024 elements | 1,642.5 | 1,641.0 | 1.00× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,950.5 | 23,900.0 | 1.00× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 15,500.5 | 1.01× faster |
| true divide | 1,024 elements | 990.9 | 982.1 | 1.01× faster |
| isfinite | 1,024 elements | 696.0 | 688.0 | 1.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,380.0 | 2,350.0 | 1.01× faster |
| divide | 1,024 elements | 1,086.6 | 1,063.0 | 1.02× faster |
| expm1 | 1,024 elements | 5,837.1 | 5,670.6 | 1.03× faster |
| sign | 1,024 elements | 1,289.0 | 1,243.2 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,000.0 | 15,400.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 141,336.4 | 135,992.3 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,800.0 | 1.04× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,000.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 25,003.3 | 23,806.3 | 1.05× faster |
| Array method: tolist | 3 elements | 212.8 | 201.8 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 118,971.1 | 112,034.0 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,700.0 | 1.06× faster |
| integer equal | 1,024 elements, int64 | 708.0 | 663.0 | 1.07× faster |
| left shift | 1,024 elements | 774.6 | 724.5 | 1.07× faster |
| sqrt out | 512 elements | 1,060.0 | 985.0 | 1.08× faster |
| exp | 1,024 elements | 5,794.6 | 5,381.6 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 195.0 | 180.0 | 1.08× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,780.1 | 7,970.1 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 277.0 | 250.8 | 1.10× faster |
| integer not equal | 1,024 elements, int64 | 738.4 | 665.9 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| around | 1,024 elements | 1,940.0 | 1,740.5 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 5,000.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 5,000.0 | 1.12× faster |
| Output reuse: exp | 512 × 3, float64 | 7,710.1 | 6,855.1 | 1.12× faster |
| random.uniform | 1,024 elements | 8,507.6 | 7,550.6 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 18,500.5 | 16,400.0 | 1.13× faster |
| around.decimals | 1,024 elements | 4,713.1 | 4,172.1 | 1.13× faster |
| divmod | 1,024 elements | 9,442.8 | 8,342.5 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 459.2 | 405.6 | 1.13× faster |
| Array method: tobytes | 3 elements | 160.8 | 140.9 | 1.14× faster |
| logical not | 1,024 elements | 1,174.8 | 1,029.4 | 1.14× faster |
| Array method: transpose | 1,024 elements | 326.5 | 285.5 | 1.14× faster |
| integer operator.equal | 1,024 elements, int64 | 753.2 | 658.3 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 4,700.0 | 1.15× faster |
| interp | 1,024 elements | 6,547.1 | 5,688.6 | 1.15× faster |
| Array method: transpose | 3 elements | 320.5 | 278.0 | 1.15× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,470.0 | 1,270.0 | 1.16× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 19,000.0 | 16,400.0 | 1.16× faster |
| operator.left shift | 1,024 elements | 855.0 | 737.8 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 8,890.1 | 7,665.1 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 5,000.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 4,900.0 | 1.16× faster |
| integer operator.not equal | 1,024 elements, int64 | 786.7 | 676.2 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 92,043.2 | 79,039.5 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 210.0 | 180.0 | 1.17× faster |
| remainder | 1,024 elements | 7,680.1 | 6,573.3 | 1.17× faster |
| less equal | 1,024 elements | 649.8 | 555.4 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 16,400.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 351.0 | 298.5 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,300.0 | 4,500.0 | 1.18× faster |
| equal | 1,024 elements | 641.4 | 543.2 | 1.18× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| less | 1,024 elements | 644.7 | 544.4 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,500.5 | 16,400.0 | 1.19× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,175.1 | 5,165.1 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 121,868.6 | 101,045.8 | 1.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,900.0 | 1.21× faster |
| greater | 1,024 elements | 667.2 | 551.8 | 1.21× faster |
| Output reuse: sin | 512 × 3, float64 | 9,750.1 | 8,060.1 | 1.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,800.0 | 1.21× faster |
| square | 3 elements | 416.5 | 342.5 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 560.0 | 460.0 | 1.22× faster |
| floor divide | 1,024 elements | 8,662.9 | 7,108.4 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,765.1 | 3,900.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| not equal | 1,024 elements | 667.1 | 544.7 | 1.22× faster |
| mod | 1,024 elements | 8,074.5 | 6,583.5 | 1.23× faster |
| Array method: reshape | 1,024 elements | 265.8 | 216.5 | 1.23× faster |
| bincount | 1,024 elements | 1,405.0 | 1,143.0 | 1.23× faster |
| round.decimals | 1,024 elements | 5,616.1 | 4,548.1 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Output reuse: log1p | 8 × 3, float64 | 680.0 | 550.0 | 1.24× faster |
| integer maximum | 1,024 elements, int64 | 863.9 | 698.0 | 1.24× faster |
| arccos | 1,024 elements | 6,923.1 | 5,588.4 | 1.24× faster |
| integer minimum | 1,024 elements, int64 | 865.7 | 697.8 | 1.24× faster |
| greater equal | 1,024 elements | 674.5 | 540.5 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,750.0 | 3,000.0 | 1.25× faster |
| pow | 3 elements | 484.7 | 387.7 | 1.25× faster |
| power | 3 elements | 484.0 | 385.8 | 1.25× faster |
| Output reuse: clip | 512 × 3, float64 | 3,605.0 | 2,870.1 | 1.26× faster |
| round | 1,024 elements | 2,225.5 | 1,771.2 | 1.26× faster |
| squeeze | 1 × 3 | 368.0 | 292.0 | 1.26× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,630.0 | 3,635.1 | 1.27× faster |
| sin | 1,024 elements | 6,690.3 | 5,234.4 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,100.0 | 860.0 | 1.28× faster |
| Output reuse: log2 | 8 × 3, float64 | 630.0 | 490.0 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 220.0 | 170.0 | 1.29× faster |
| Output reuse: log | 8 × 3, float64 | 650.0 | 500.0 | 1.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 990.0 | 760.0 | 1.30× faster |
| Output reuse: arcsin | 8 × 3, float64 | 665.0 | 510.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,300.0 | 1.31× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,300.0 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 550.0 | 420.0 | 1.31× faster |
| arctan2 | 1,024 elements | 19,495.8 | 14,871.2 | 1.31× faster |
| Output reuse: arctan | 8 × 3, float64 | 670.0 | 510.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 190.1 | 143.4 | 1.33× faster |
| Output reuse: signbit | 512 × 3, float64 | 810.0 | 610.0 | 1.33× faster |
| Array method: ravel | 3 elements | 190.8 | 143.3 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 261.0 | 196.0 | 1.33× faster |
| sin out | 512 elements | 3,970.1 | 2,980.1 | 1.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,268.8 | 15,210.7 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,200.0 | 1.33× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,040.0 | 780.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,650.5 | 7,950.5 | 1.34× faster |
| Output reuse: expm1 | 8 × 3, float64 | 630.1 | 470.0 | 1.34× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,210.0 | 3,135.0 | 1.34× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,050.1 | 780.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,400.0 | 7,700.0 | 1.35× faster |
| flip | 3 elements | 567.5 | 420.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 230.0 | 170.0 | 1.35× faster |
| trunc | 3 elements | 474.0 | 350.0 | 1.35× faster |
| log10 | 1,024 elements | 9,295.1 | 6,789.1 | 1.37× faster |
| signbit | 1,024 elements | 634.0 | 463.0 | 1.37× faster |
| remainder | 3 elements | 467.8 | 341.6 | 1.37× faster |
| Output reuse: exp | 8 × 3, float64 | 630.0 | 460.0 | 1.37× faster |
| fromiter | 1,024 elements | 21,608.3 | 15,767.7 | 1.37× faster |
| Output reuse: equal | 512 × 3, float64 | 1,070.0 | 780.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.1 | 290.0 | 1.38× faster |
| mod | 3 elements | 467.8 | 338.8 | 1.38× faster |
| cos | 1,024 elements | 7,065.4 | 5,082.1 | 1.39× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,030.0 | 740.0 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,760.2 | 9,880.2 | 1.39× faster |
| Output reuse: floor divide | 8 × 3, float64 | 950.1 | 680.0 | 1.40× faster |
| Output reuse: greater | 512 × 3, float64 | 1,020.0 | 730.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,840.2 | 9,885.1 | 1.40× faster |
| nvarray | 3 elements | 204.5 | 146.0 | 1.40× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,714.3 | 14,766.7 | 1.40× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,700.0 | 1.41× faster |
| Output reuse: less | 512 × 3, float64 | 1,070.0 | 760.0 | 1.41× faster |
| Output reuse: trunc | 8 × 3, float64 | 550.0 | 390.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,800.0 | 16,150.5 | 1.41× faster |
| Output reuse: log10 | 8 × 3, float64 | 720.0 | 510.0 | 1.41× faster |
| empty | 1,024 elements | 233.2 | 165.1 | 1.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,580.2 | 8,905.1 | 1.41× faster |
| Arguments: fromiter count | 512 Python integers | 10,845.1 | 7,665.1 | 1.41× faster |
| subtract | 1,024 elements | 754.6 | 532.9 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| Array method: reshape | 3 elements | 267.0 | 188.0 | 1.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,770.0 | 1,240.0 | 1.43× faster |
| add | 1,024 elements | 883.0 | 618.5 | 1.43× faster |
| Output reuse: square | 512 × 3, float64 | 1,015.0 | 710.0 | 1.43× faster |
| Output reuse: tan | 512 × 3, float64 | 11,875.1 | 8,300.1 | 1.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,600.0 | 1,810.1 | 1.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 4,300.5 | 1.44× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 4,200.5 | 1.45× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.0 | 420.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.5 | 4,200.0 | 1.45× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| floor divide | 3 elements | 463.4 | 318.4 | 1.46× faster |
| empty | 3 elements | 204.4 | 140.3 | 1.46× faster |
| concatenate | 1,024 elements | 1,113.0 | 763.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 3,000.0 | 1.47× faster |
| concatenate | 3 elements | 684.5 | 466.5 | 1.47× faster |
| flip | 1,024 elements | 581.5 | 395.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 4,200.0 | 1.48× faster |
| float64 | scalar 3 | 205.5 | 139.0 | 1.48× faster |
| float64 | scalar 1,024 | 205.5 | 139.0 | 1.48× faster |
| copysign | 3 elements | 443.5 | 299.0 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 4,500.0 | 1.49× faster |
| zeros | 3 elements | 208.8 | 139.9 | 1.49× faster |
| multiply | 1,024 elements | 844.4 | 565.5 | 1.49× faster |
| Output reuse: divide | 512 × 3, float64 | 1,630.0 | 1,090.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| Arguments: take clip | 512 × 3, float64 | 2,720.0 | 1,805.0 | 1.51× faster |
| Output reuse: square | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,620.1 | 1,070.0 | 1.51× faster |
| zeros | 1,024 elements | 341.8 | 225.5 | 1.52× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,430.0 | 1,600.1 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,350.5 | 6,800.0 | 1.52× faster |
| fabs | 3 elements | 440.5 | 289.0 | 1.52× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 470.8 | 308.7 | 1.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,560.2 | 8,235.1 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 720.1 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| where(condition): 1d | 8 elements | 460.0 | 300.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.5 | 4,300.0 | 1.54× faster |
| integer abs | 1,024 elements, int64 | 732.7 | 477.3 | 1.54× faster |
| unique | 1,024 elements | 12,676.7 | 8,255.7 | 1.54× faster |
| square | 1,024 elements | 746.5 | 484.5 | 1.54× faster |
| Array method: astype | 1,024 elements | 887.2 | 574.9 | 1.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,850.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| array | 3 elements | 357.1 | 230.5 | 1.55× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,695.0 | 1,090.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| random.seed | seed value | 1,721.0 | 1,105.5 | 1.56× faster |
| expm1 | 3 elements | 401.0 | 257.5 | 1.56× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,200.0 | 770.1 | 1.56× faster |
| log2 | 3 elements | 425.0 | 272.5 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,350.5 | 1.56× faster |
| integer absolute | 1,024 elements, int64 | 738.4 | 472.3 | 1.56× faster |
| iterable | 3 elements | 190.5 | 121.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,800.0 | 1.57× faster |
| tan | 1,024 elements | 9,303.1 | 5,913.5 | 1.57× faster |
| Array method: prod | 1,024 elements | 2,033.0 | 1,291.5 | 1.57× faster |
| iterable | 1,024 elements | 190.5 | 121.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,150.5 | 2,000.0 | 1.58× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,860.0 | 2,450.0 | 1.58× faster |
| atleast 1d | 1,024 elements | 362.5 | 229.5 | 1.58× faster |
| Output reuse: sinh | 8 × 3, float64 | 790.0 | 500.0 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 310.5 | 196.5 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,300.0 | 1.58× faster |
| Output reuse: remainder | 8 × 3, float64 | 920.1 | 580.0 | 1.59× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 790.1 | 492.5 | 1.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 754.2 | 468.2 | 1.61× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,475.0 | 915.0 | 1.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 67,790.9 | 41,925.5 | 1.62× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,855.1 | 3,000.1 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,200.0 | 13,100.0 | 1.62× faster |
| frombuffer.writable | 3 elements | 312.5 | 193.0 | 1.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,101.0 | 15,500.5 | 1.62× faster |
| fmin | 3 elements | 480.5 | 296.5 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,590.0 | 980.0 | 1.62× faster |
| integer multiply | 1,024 elements, int64 | 869.1 | 535.4 | 1.62× faster |
| Array method: copy | 3 elements | 289.3 | 177.6 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| Array method: flatten | 3 elements | 293.0 | 178.8 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,350.0 | 2,650.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,500.5 | 13,700.5 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,600.0 | 2,800.0 | 1.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,200.0 | 730.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 13,800.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 4,300.0 | 1.65× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,150.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,300.0 | 4,400.0 | 1.66× faster |
| arctan | 3 elements | 434.0 | 261.5 | 1.66× faster |
| ptp | 1,024 elements | 2,970.5 | 1,789.5 | 1.66× faster |
| hypot | 1,024 elements | 10,029.0 | 6,026.4 | 1.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,300.0 | 15,200.0 | 1.66× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,650.5 | 13,000.0 | 1.67× faster |
| atleast 2d | 1,024 elements | 660.5 | 396.5 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,000.5 | 6,600.0 | 1.67× faster |
| rint | 3 elements | 413.5 | 248.0 | 1.67× faster |
| radians | 3 elements | 406.0 | 243.3 | 1.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,560.0 | 2,130.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 620.0 | 370.0 | 1.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 67,300.9 | 39,960.6 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 2,600.5 | 1.69× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 360.1 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,600.0 | 1.69× faster |
| sinh | 1,024 elements | 12,047.7 | 7,108.1 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,300.0 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 901.5 | 531.2 | 1.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,650.0 | 1.70× faster |
| take | 1,024 elements | 2,582.0 | 1,519.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,200.0 | 6,000.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| log1p | 3 elements | 466.0 | 274.0 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 25,950.5 | 15,250.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,300.0 | 3,700.0 | 1.70× faster |
| var | 1,024 elements | 13,178.7 | 7,729.1 | 1.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,730.1 | 1,600.0 | 1.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 35,250.5 | 20,650.5 | 1.71× faster |
| squeeze | 1 × 16 × 64 | 372.5 | 218.0 | 1.71× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,180.0 | 690.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,800.0 | 13,900.5 | 1.71× faster |
| empty like | 3 elements | 382.0 | 222.5 | 1.72× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,340.0 | 780.0 | 1.72× faster |
| Output reuse: logical not | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 860.0 | 500.0 | 1.72× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,395.2 | 7,200.1 | 1.72× faster |
| nvarray | 1,024 elements | 342.6 | 198.6 | 1.73× faster |
| atleast 2d | 3 elements | 680.0 | 394.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,800.0 | 2,200.5 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 970.0 | 560.0 | 1.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 35,701.0 | 20,600.0 | 1.73× faster |
| fmax | 3 elements | 497.0 | 286.5 | 1.73× faster |
| arcsinh | 3 elements | 455.5 | 262.5 | 1.74× faster |
| deg2rad | 3 elements | 418.0 | 240.7 | 1.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,100.0 | 15,000.0 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,350.5 | 2,500.0 | 1.74× faster |
| atleast 1d | 3 elements | 407.5 | 233.5 | 1.75× faster |
| sinh | 3 elements | 478.5 | 274.0 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,313.8 | 3,039.3 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,200.5 | 2,400.0 | 1.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,000.0 | 570.0 | 1.75× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,900.1 | 2,220.1 | 1.76× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,300.0 | 740.0 | 1.76× faster |
| fmin.different | 3 elements | 431.5 | 245.5 | 1.76× faster |
| where(condition): 1d | 512 elements | 1,600.0 | 910.0 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 837.9 | 476.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,110.0 | 630.0 | 1.76× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,350.5 | 1,900.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 900.0 | 510.1 | 1.76× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 850.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,000.0 | 1,700.0 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 2,600.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 6,100.0 | 1.77× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: radians | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,300.0 | 3,550.5 | 1.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 960.0 | 540.0 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 2,300.0 | 1.78× faster |
| rad2deg | 3 elements | 407.0 | 228.3 | 1.78× faster |
| logical or | 1,024 elements | 1,645.4 | 922.3 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 2,350.5 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,430.0 | 800.1 | 1.79× faster |
| degrees | 3 elements | 406.9 | 227.5 | 1.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 33,020.4 | 18,300.3 | 1.80× faster |
| Output reuse: sin | 8 × 3, float64 | 670.0 | 370.0 | 1.81× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,855.3 | 9,835.1 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,100.5 | 12,700.0 | 1.82× faster |
| var | 3 elements | 11,467.7 | 6,288.1 | 1.82× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,350.0 | 740.0 | 1.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 76,496.0 | 41,905.6 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,405.2 | 6,760.1 | 1.84× faster |
| frombuffer | 1,024 elements | 368.0 | 200.5 | 1.84× faster |
| empty like | 1,024 elements | 396.5 | 216.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| bitwise and | 1,024 elements | 854.6 | 463.0 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,250.0 | 2,300.0 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,900.5 | 11,850.0 | 1.85× faster |
| Output reuse: stack | 512 × 3, float64 | 7,670.1 | 4,150.1 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,500.0 | 13,250.5 | 1.85× faster |
| arange | 1,024 elements | 739.5 | 399.6 | 1.85× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,240.0 | 670.0 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 2,503.4 | 1,349.8 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,900.0 | 11,800.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,860.0 | 1,540.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,100.5 | 11,900.0 | 1.86× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 77,776.0 | 41,830.5 | 1.86× faster |
| exp | 3 elements | 442.0 | 237.5 | 1.86× faster |
| bincount | 3 elements | 467.5 | 251.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,850.5 | 2,600.0 | 1.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,300.0 | 8,200.5 | 1.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 840.0 | 450.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,950.5 | 5,300.0 | 1.88× faster |
| Output reuse: invert | 512 × 3, int64 | 920.0 | 490.0 | 1.88× faster |
| multiply | 3 elements | 441.4 | 234.9 | 1.88× faster |
| Output reuse: tan | 8 × 3, float64 | 715.0 | 380.0 | 1.88× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 960.0 | 510.0 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,676.0 | 890.0 | 1.88× faster |
| log | 3 elements | 459.5 | 244.0 | 1.88× faster |
| subtract | 3 elements | 442.7 | 234.6 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| fromiter | 3 elements | 832.5 | 439.5 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,000.0 | 10,500.0 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 4,938.3 | 2,591.1 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: transpose axes | 512 × 3, float64 | 765.0 | 400.0 | 1.91× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,340.1 | 700.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,400.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| Output reuse: arccos | 8 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,000.0 | 5,200.0 | 1.92× faster |
| add | 3 elements | 484.2 | 251.7 | 1.92× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 818.8 | 425.5 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 820.2 | 426.0 | 1.93× faster |
| log10 | 3 elements | 452.5 | 235.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,125.4 | 1,103.7 | 1.93× faster |
| where(condition): 2d | 8 × 2 | 790.0 | 410.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 540.0 | 280.0 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 2,129.7 | 1,104.1 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,350.5 | 700.0 | 1.93× faster |
| negative | 1,024 elements | 672.6 | 348.3 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 11,900.0 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 455.6 | 235.6 | 1.93× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.5 | 9,650.5 | 1.94× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,260.0 | 650.0 | 1.94× faster |
| arcsin | 3 elements | 441.0 | 227.5 | 1.94× faster |
| integer operator.power | 1,024 elements, int64 | 2,133.2 | 1,097.8 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.5 | 10,601.0 | 1.94× faster |
| where(condition): 2d | 512 × 2 | 5,695.1 | 2,930.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,450.0 | 2,800.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 2,800.0 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,950.0 | 1,000.0 | 1.95× faster |
| Array method: astype | 3 elements | 386.4 | 197.5 | 1.96× faster |
| signbit | 3 elements | 402.5 | 205.5 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 462.6 | 235.8 | 1.96× faster |
| integer true divide | 1,024 elements, int64 | 2,608.5 | 1,329.6 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,050.5 | 9,700.5 | 1.96× faster |
| diagonal | 1 × 3 | 926.0 | 471.5 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 26,200.0 | 13,300.0 | 1.97× faster |
| tan | 3 elements | 453.0 | 229.6 | 1.97× faster |
| Output reuse: divide | 8 × 3, float64 | 770.0 | 390.0 | 1.97× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,580.1 | 1,810.0 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 670.6 | 338.9 | 1.98× faster |
| invert | 1,024 elements | 669.9 | 338.4 | 1.98× faster |
| copy | 3 elements | 600.5 | 303.0 | 1.98× faster |
| diagonal | 32 × 32 | 935.5 | 470.5 | 1.99× faster |
| bitwise or | 1,024 elements | 864.7 | 434.4 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,250.5 | 9,650.5 | 1.99× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,397.4 | 700.5 | 1.99× faster |
| Output reuse: add | 512 × 3, float64 | 1,310.0 | 655.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,000.0 | 9,500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 640.0 | 320.0 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 880.0 | 440.0 | 2.00× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,882.5 | 3,933.3 | 2.00× faster |
| logical or | 3 elements | 448.8 | 223.7 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,701.0 | 12,800.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.0 | 10,200.0 | 2.01× faster |
| repeat | 1,024 elements | 2,882.0 | 1,433.5 | 2.01× faster |
| normalize | 1,024 elements | 3,415.7 | 1,697.4 | 2.01× faster |
| ndim | 3 elements | 296.0 | 147.0 | 2.01× faster |
| frombuffer | 3 elements | 375.5 | 185.5 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,200.0 | 11,400.0 | 2.04× faster |
| isscalar | 3 elements | 862.0 | 423.5 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,700.0 | 2,800.0 | 2.04× faster |
| Array method: flatten | 1,024 elements | 505.9 | 248.5 | 2.04× faster |
| Output reuse: floor | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| isscalar | 1,024 elements | 867.5 | 425.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,350.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| bitwise not | 1,024 elements | 637.7 | 312.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,200.0 | 2.05× faster |
| divide | 3 elements | 450.5 | 219.8 | 2.05× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,591.9 | 1,264.4 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 10,000.0 | 2.05× faster |
| ndim | 1,024 elements | 303.5 | 148.0 | 2.05× faster |
| isinf | 3 elements | 445.0 | 217.0 | 2.05× faster |
| true divide | 3 elements | 438.3 | 213.7 | 2.05× faster |
| isnan | 3 elements | 401.0 | 195.5 | 2.05× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 780.0 | 380.0 | 2.05× faster |
| integer add | 1,024 elements, int64 | 787.6 | 383.6 | 2.05× faster |
| dot | 1,024 elements | 731.3 | 356.0 | 2.05× faster |
| matmul | 1,024 elements | 969.1 | 470.7 | 2.06× faster |
| isfinite | 3 elements | 436.0 | 211.5 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 640.0 | 310.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,950.5 | 11,600.0 | 2.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 35,690.5 | 17,270.2 | 2.07× faster |
| sin out | 8 elements | 620.0 | 300.0 | 2.07× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 35,745.5 | 17,285.3 | 2.07× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,430.0 | 1,170.0 | 2.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 16,001.0 | 7,700.5 | 2.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 467.8 | 225.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,500.0 | 2.08× faster |
| Output reuse: subtract | 8 × 3, float64 | 760.0 | 365.1 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,050.0 | 5,300.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,300.0 | 2.09× faster |
| operator.divmod | 3 elements | 1,035.7 | 496.1 | 2.09× faster |
| Output reuse: concatenate | 8 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| 2D vector component-wise multiplication | pre-existing rows | 467.6 | 223.5 | 2.09× faster |
| size | 1,024 elements | 338.0 | 161.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,450.0 | 2,600.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,200.0 | 2,950.0 | 2.10× faster |
| bitwise invert | 1,024 elements | 659.7 | 313.5 | 2.10× faster |
| integer operator.add | 1,024 elements, int64 | 852.5 | 404.8 | 2.11× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,800.0 | 7,500.0 | 2.11× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,910.0 | 1,380.0 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.5 | 2,300.0 | 2.11× faster |
| 2D vector addition | pre-existing rows | 468.3 | 221.9 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| Output reuse: sign | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| 3D vector addition | pre-existing rows | 473.3 | 223.5 | 2.12× faster |
| size | 3 elements | 341.0 | 161.0 | 2.12× faster |
| Output reuse: multiply | 8 × 3, float64 | 785.0 | 370.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,400.5 | 11,500.0 | 2.12× faster |
| nonzero | 1,024 elements | 3,300.0 | 1,555.0 | 2.12× faster |
| arange | 3 elements | 457.5 | 215.5 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,600.5 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: sqrt | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.5 | 800.0 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.5 | 800.0 | 2.13× faster |
| logical xor | 3 elements | 471.3 | 221.6 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,900.0 | 2,300.0 | 2.13× faster |
| Array method: copy | 1,024 elements | 518.7 | 243.3 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,900.0 | 11,200.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,100.0 | 5,200.0 | 2.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 37,215.5 | 17,430.2 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,200.0 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 535.0 | 250.0 | 2.14× faster |
| Output reuse: take | 8 × 3, float64 | 2,055.0 | 960.0 | 2.14× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,500.0 | 2,100.0 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 463.8 | 216.4 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,265.0 | 2,450.1 | 2.15× faster |
| operator.xor | 1,024 elements | 831.6 | 386.9 | 2.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| bitwise xor | 1,024 elements | 894.4 | 415.4 | 2.15× faster |
| interp.periodic | 1,024 elements | 39,287.0 | 18,242.7 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 840.0 | 390.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,350.0 | 2,000.0 | 2.17× faster |
| Arguments: round decimals | 8 × 3, float64 | 3,090.0 | 1,420.0 | 2.18× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 644.5 | 295.0 | 2.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 800.0 | 2.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.5 | 800.0 | 2.19× faster |
| ceil | 3 elements | 438.2 | 200.1 | 2.19× faster |
| Arguments: take clip | 8 × 3, float64 | 1,490.0 | 680.0 | 2.19× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,360.1 | 2,440.1 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,900.0 | 8,600.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,600.0 | 3,000.0 | 2.20× faster |
| in-place power | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,200.0 | 1,900.0 | 2.21× faster |
| absolute | 1,024 elements | 722.2 | 326.6 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| arctan2 | 3 elements | 528.5 | 238.2 | 2.22× faster |
| integer power | 3 elements, int64 | 433.9 | 195.4 | 2.22× faster |
| integer divmod | 3 elements, int64 | 1,057.8 | 476.2 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 450.0 | 2.22× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 7,400.0 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,750.0 | 4,800.0 | 2.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,895.0 | 2,185.1 | 2.24× faster |
| integer operator.negative | 1,024 elements, int64 | 723.0 | 322.6 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,300.0 | 2.24× faster |
| Array protocol: pickle | 3 int64 elements | 7,248.3 | 3,230.6 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,700.0 | 9,200.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,510.0 | 670.0 | 2.25× faster |
| clip | 1,024 elements | 3,221.3 | 1,427.2 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 22,600.0 | 10,000.0 | 2.26× faster |
| integer pow | 3 elements, int64 | 440.6 | 194.6 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,550.5 | 11,700.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,200.0 | 2.27× faster |
| operator.matmul | 1,024 elements | 913.0 | 401.5 | 2.27× faster |
| squared distance | 1,024 elements | 1,779.4 | 782.5 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 30,250.0 | 13,300.5 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| sin | 3 elements | 436.8 | 191.7 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| Output reuse: abs | 8 × 3, float64 | 570.0 | 250.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,250.0 | 2,300.0 | 2.28× faster |
| cos | 3 elements | 424.1 | 185.6 | 2.29× faster |
| Output reuse: isnan | 8 × 3, float64 | 550.0 | 240.0 | 2.29× faster |
| integer less | 3 elements, int64 | 437.8 | 190.9 | 2.29× faster |
| nonzero | 3 elements | 675.5 | 294.0 | 2.30× faster |
| copy | 1,024 elements | 848.5 | 369.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| sqrt out | 8 elements | 575.0 | 250.0 | 2.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,600.0 | 3,300.0 | 2.30× faster |
| integer less equal | 3 elements, int64 | 438.4 | 190.3 | 2.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,300.5 | 2.30× faster |
| minimum | 3 elements | 456.9 | 198.3 | 2.30× faster |
| integer operator.invert | 1,024 elements, int64 | 686.4 | 297.8 | 2.30× faster |
| Output reuse: right shift | 8 × 3, int64 | 830.0 | 360.0 | 2.31× faster |
| copysign | 1,024 elements | 1,335.5 | 579.0 | 2.31× faster |
| maximum | 3 elements | 460.7 | 199.7 | 2.31× faster |
| inner | 1,024 elements | 956.0 | 414.0 | 2.31× faster |
| integer remainder | 3 elements, int64 | 454.8 | 196.7 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,200.0 | 2.32× faster |
| integer multiply | 3 elements, int64 | 431.8 | 186.1 | 2.32× faster |
| integer greater equal | 3 elements, int64 | 443.9 | 191.1 | 2.32× faster |
| arccos | 3 elements | 440.0 | 189.4 | 2.32× faster |
| integer equal | 3 elements, int64 | 442.4 | 189.9 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,150.5 | 9,500.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 900.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| squared length | 1,024 elements | 818.8 | 350.8 | 2.33× faster |
| floor | 3 elements | 440.1 | 188.4 | 2.34× faster |
| integer add | 3 elements, int64 | 429.9 | 183.9 | 2.34× faster |
| Output reuse: isinf | 8 × 3, float64 | 550.0 | 235.0 | 2.34× faster |
| integer greater | 3 elements, int64 | 443.3 | 189.3 | 2.34× faster |
| hypot | 3 elements | 459.5 | 196.1 | 2.34× faster |
| bitwise and | 3 elements | 471.1 | 200.9 | 2.34× faster |
| Output reuse: positive | 8 × 3, float64 | 540.0 | 230.0 | 2.35× faster |
| Output reuse: signbit | 8 × 3, float64 | 540.0 | 230.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 26,550.5 | 11,300.0 | 2.35× faster |
| integer mod | 3 elements, int64 | 456.3 | 194.2 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,500.5 | 10,000.0 | 2.35× faster |
| bitwise not | 3 elements | 405.3 | 172.4 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| invert | 3 elements | 406.4 | 172.3 | 2.36× faster |
| column stack | 1,024 elements | 3,265.0 | 1,382.5 | 2.36× faster |
| integer subtract | 3 elements, int64 | 432.2 | 183.0 | 2.36× faster |
| logical and | 3 elements | 458.0 | 193.9 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,200.0 | 2,200.0 | 2.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| Array method: all | 1,024 elements | 1,678.1 | 709.8 | 2.36× faster |
| amin | 1,024 elements | 1,969.0 | 832.0 | 2.37× faster |
| bitwise invert | 3 elements | 405.9 | 171.5 | 2.37× faster |
| amax | 1,024 elements | 1,957.2 | 826.9 | 2.37× faster |
| Output reuse: isfinite | 8 × 3, float64 | 545.0 | 230.0 | 2.37× faster |
| array split | 1,024 elements | 9,544.6 | 4,026.6 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,610.0 | 1,100.1 | 2.37× faster |
| transpose | 1 × 3 | 542.5 | 228.5 | 2.37× faster |
| right shift | 3 elements | 442.8 | 186.5 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: fabs | 8 × 3, float64 | 570.0 | 240.0 | 2.38× faster |
| abs | 1,024 elements | 700.3 | 294.7 | 2.38× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| sign | 3 elements | 440.9 | 185.3 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 2,100.0 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,350.5 | 11,000.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,150.5 | 3,400.0 | 2.40× faster |
| bitwise or | 3 elements | 477.0 | 198.9 | 2.40× faster |
| positive | 3 elements | 406.0 | 169.2 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,400.0 | 11,000.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,500.0 | 2.40× faster |
| integer abs | 3 elements, int64 | 402.5 | 167.5 | 2.40× faster |
| logical not | 3 elements | 412.7 | 171.2 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 472.7 | 196.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 800.1 | 330.0 | 2.42× faster |
| integer not equal | 3 elements, int64 | 465.3 | 191.7 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| not equal | 3 elements | 458.6 | 188.5 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D vector component-wise division | pre-existing rows | 477.9 | 196.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,000.0 | 4,100.0 | 2.44× faster |
| integer absolute | 3 elements, int64 | 406.9 | 166.8 | 2.44× faster |
| integer positive | 3 elements, int64 | 414.0 | 169.7 | 2.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,500.0 | 2.44× faster |
| in-place mod | 1,024 elements | 8,300.0 | 3,400.0 | 2.44× faster |
| less | 3 elements | 454.5 | 186.1 | 2.44× faster |
| result type | 3 elements | 268.9 | 110.1 | 2.44× faster |
| Output reuse: invert | 8 × 3, int64 | 540.0 | 220.0 | 2.45× faster |
| Output reuse: negative | 8 × 3, float64 | 565.0 | 230.0 | 2.46× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,695.0 | 690.0 | 2.46× faster |
| integer negative | 3 elements, int64 | 418.8 | 170.2 | 2.46× faster |
| greater | 3 elements | 459.5 | 186.7 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.5 | 1,700.0 | 2.47× faster |
| equal | 3 elements | 464.6 | 188.0 | 2.47× faster |
| integer minimum | 3 elements, int64 | 446.9 | 180.7 | 2.47× faster |
| result type | 1,024 elements | 270.1 | 109.0 | 2.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,300.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,600.0 | 8,300.0 | 2.48× faster |
| isneginf | 1,024 elements | 2,139.5 | 862.0 | 2.48× faster |
| flatnonzero | 1,024 elements | 3,971.6 | 1,599.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,200.0 | 3,300.0 | 2.48× faster |
| integer maximum | 3 elements, int64 | 453.2 | 182.3 | 2.49× faster |
| left shift | 3 elements | 466.0 | 187.4 | 2.49× faster |
| arcsinh | 1,024 elements | 19,353.3 | 7,758.6 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| random.rand | 3 elements | 781.0 | 311.0 | 2.51× faster |
| operator.floordiv | 3 elements | 556.0 | 221.3 | 2.51× faster |
| unravel index | 3 elements | 964.5 | 383.5 | 2.51× faster |
| Output reuse: minimum | 8 × 3, float64 | 805.0 | 320.0 | 2.52× faster |
| divmod | 3 elements | 1,032.7 | 410.4 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 530.0 | 210.0 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,700.5 | 2.53× faster |
| integer operator.power | 3 elements, int64 | 487.4 | 192.5 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,050.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,350.5 | 2,500.0 | 2.54× faster |
| integer operator.subtract | 3 elements, int64 | 502.5 | 197.7 | 2.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,650.5 | 9,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| integer remainder | 1,024 elements, int64 | 7,950.1 | 3,123.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 2,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,600.0 | 1,800.0 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 690.0 | 270.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,350.0 | 1,700.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,350.0 | 1,700.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,250.0 | 2.56× faster |
| cumprod | 1,024 elements | 6,835.9 | 2,669.1 | 2.56× faster |
| where | 1,024 elements | 1,849.9 | 722.2 | 2.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,050.0 | 800.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,300.0 | 2.57× faster |
| less equal | 3 elements | 482.3 | 187.7 | 2.57× faster |
| random.randint | 1,024 elements | 14,468.7 | 5,628.6 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| column stack | 3 elements | 1,961.0 | 761.0 | 2.58× faster |
| bool | scalar 3 | 317.0 | 123.0 | 2.58× faster |
| shape | 1,024 elements | 313.5 | 121.5 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 406.7 | 157.5 | 2.58× faster |
| greater equal | 3 elements | 481.2 | 186.2 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| absolute | 3 elements | 415.9 | 160.6 | 2.59× faster |
| integer mod | 1,024 elements, int64 | 8,028.3 | 3,098.8 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 2,200.0 | 2.59× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,980.0 | 1,150.0 | 2.59× faster |
| bool | scalar 1,024 | 319.5 | 123.0 | 2.60× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,780.1 | 1,070.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,500.0 | 2.60× faster |
| integer divmod | 1,024 elements, int64 | 9,711.6 | 3,734.7 | 2.60× faster |
| shape | 3 elements | 315.0 | 121.0 | 2.60× faster |
| abs | 3 elements | 418.6 | 160.7 | 2.60× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,129.8 | 3,110.9 | 2.61× faster |
| operator.divmod | 1,024 elements | 9,770.1 | 3,730.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,400.0 | 3,200.0 | 2.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 960.0 | 365.0 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,900.0 | 2.63× faster |
| operator.right shift | 3 elements | 498.3 | 188.8 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 829.1 | 313.7 | 2.64× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,350.5 | 19,800.5 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.5 | 1,700.0 | 2.65× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,701.0 | 19,900.0 | 2.65× faster |
| integer operator.remainder | 3 elements, int64 | 508.9 | 192.1 | 2.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,000.0 | 2.65× faster |
| integer operator.less equal | 3 elements, int64 | 497.2 | 187.5 | 2.65× faster |
| integer operator.equal | 3 elements, int64 | 495.7 | 186.8 | 2.65× faster |
| integer operator.bitwise and | 3 elements, int64 | 493.6 | 186.0 | 2.65× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.5 | 2,600.0 | 2.65× faster |
| Output reuse: fmin | 8 × 3, float64 | 770.0 | 290.1 | 2.65× faster |
| integer operator.add | 3 elements, int64 | 497.6 | 187.1 | 2.66× faster |
| integer operator.greater equal | 3 elements, int64 | 497.4 | 186.9 | 2.66× faster |
| prod | 1,024 elements | 3,000.0 | 1,126.5 | 2.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,050.0 | 4,900.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| integer operator.less | 3 elements, int64 | 498.8 | 187.0 | 2.67× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.1 | 850.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,950.5 | 4,100.0 | 2.67× faster |
| integer operator.bitwise or | 3 elements, int64 | 496.6 | 185.9 | 2.67× faster |
| 2D vector unary plus | pre-existing rows | 425.6 | 159.1 | 2.68× faster |
| 3D vector absolute value | pre-existing rows | 411.2 | 153.7 | 2.68× faster |
| integer operator.greater | 3 elements, int64 | 499.0 | 186.5 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,000.0 | 3,350.0 | 2.69× faster |
| split | 1,024 elements | 10,987.1 | 4,082.6 | 2.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.5 | 650.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 28,301.0 | 10,500.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,190.1 | 810.0 | 2.70× faster |
| Array method: prod | 3 elements | 796.5 | 294.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,200.0 | 3,400.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 22,200.0 | 8,200.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,250.0 | 1,200.0 | 2.71× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 705.1 | 260.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.5 | 2,100.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 447.9 | 164.5 | 2.72× faster |
| Output reuse: take | 512 × 3, float64 | 4,190.1 | 1,535.0 | 2.73× faster |
| integer operator.not equal | 3 elements, int64 | 514.3 | 188.4 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,050.0 | 2.73× faster |
| integer operator.multiply | 3 elements, int64 | 496.9 | 181.7 | 2.73× faster |
| array split | 3 elements | 8,507.6 | 3,107.0 | 2.74× faster |
| vstack | 1,024 elements | 3,056.0 | 1,116.0 | 2.74× faster |
| array equiv | 1,024 elements | 2,790.0 | 1,018.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,500.0 | 3,100.0 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,501.0 | 8,900.0 | 2.75× faster |
| nanmax | 1,024 elements, finite/NaN | 3,960.1 | 1,437.0 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,400.0 | 7,400.0 | 2.76× faster |
| around.decimals | 3 elements | 3,077.5 | 1,113.5 | 2.76× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| round.decimals | 3 elements | 3,186.5 | 1,150.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 955.7 | 344.9 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,401.0 | 8,800.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,001.0 | 9,000.0 | 2.78× faster |
| 3D vector unary plus | pre-existing rows | 436.7 | 157.2 | 2.78× faster |
| reshape | 1,024 elements | 918.5 | 330.5 | 2.78× faster |
| diag | 3 elements | 1,371.5 | 492.5 | 2.78× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| negative | 3 elements | 451.7 | 161.9 | 2.79× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,295.0 | 820.0 | 2.80× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,485.4 | 10,525.1 | 2.80× faster |
| Output reuse: round | 8 × 3, float64 | 1,430.0 | 510.0 | 2.80× faster |
| nanmin | 1,024 elements, finite/NaN | 3,995.1 | 1,422.5 | 2.81× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,130.1 | 1,470.1 | 2.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 2,100.0 | 2.81× faster |
| array equal | 1,024 elements | 2,367.5 | 841.5 | 2.81× faster |
| operator.left shift | 3 elements | 528.0 | 187.2 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 6,800.0 | 2.82× faster |
| Array method: max | 3 elements | 643.7 | 227.8 | 2.83× faster |
| Array method: min | 3 elements | 654.6 | 231.1 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.5 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,301.0 | 6,800.0 | 2.84× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,550.0 | 2.84× faster |
| integer operator.absolute | 3 elements, int64 | 458.0 | 161.3 | 2.84× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,670.1 | 940.0 | 2.84× faster |
| diag | 32 elements | 1,701.5 | 597.5 | 2.85× faster |
| integer operator.positive | 3 elements, int64 | 465.8 | 163.5 | 2.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 770.0 | 270.0 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,100.5 | 9,500.0 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 472.1 | 165.4 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,010.1 | 1,050.0 | 2.87× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,901.0 | 1,700.0 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,175.1 | 750.0 | 2.90× faster |
| operator.xor | 3 elements | 536.0 | 184.3 | 2.91× faster |
| Arguments: interp period | 512 elements | 19,140.2 | 6,580.1 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 30,450.0 | 10,400.0 | 2.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,250.5 | 8,900.0 | 2.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,455.0 | 1,510.1 | 2.95× faster |
| interp.unordered | 3 elements | 961.0 | 325.5 | 2.95× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.1 | 750.0 | 2.96× faster |
| Output reuse: equal | 8 × 3, float64 | 770.0 | 260.0 | 2.96× faster |
| sqrt | 3 elements | 492.7 | 166.1 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,650.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,150.0 | 8,800.0 | 2.97× faster |
| integer true divide | 3 elements, int64 | 948.2 | 317.6 | 2.99× faster |
| integer floor divide | 1,024 elements, int64 | 8,011.3 | 2,673.8 | 3.00× faster |
| integer divide | 3 elements, int64 | 954.9 | 318.3 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| in-place mod | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.5 | 1,300.0 | 3.00× faster |
| count nonzero | 3 elements | 420.0 | 139.5 | 3.01× faster |
| split | 3 elements | 9,768.6 | 3,236.5 | 3.02× faster |
| rad2deg | 1,024 elements | 1,911.4 | 633.1 | 3.02× faster |
| 2D vector negation | pre-existing rows | 462.1 | 152.8 | 3.02× faster |
| sort | 3 elements, non-monotonic | 1,059.0 | 350.0 | 3.03× faster |
| integer positive | 1,024 elements, int64 | 725.4 | 238.7 | 3.04× faster |
| reshape | 3 elements | 997.5 | 326.5 | 3.06× faster |
| transpose | 16 × 64 | 570.0 | 186.5 | 3.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,700.0 | 3.06× faster |
| operator.floordiv | 1,024 elements | 9,029.6 | 2,943.1 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: fmax | 8 × 3, float64 | 860.0 | 280.0 | 3.07× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 860.1 | 280.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,300.0 | 3.08× faster |
| Output reuse: less | 8 × 3, float64 | 770.0 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| Array method: any | 3 elements | 1,413.0 | 456.5 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 2,000.0 | 3.10× faster |
| vstack | 3 elements | 2,379.5 | 767.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 3D vector negation | pre-existing rows | 465.2 | 149.8 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,800.0 | 3.11× faster |
| Output reuse: not equal | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| eye | 2 × 2 | 1,325.5 | 424.5 | 3.12× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,100.0 | 1,950.0 | 3.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| degrees | 1,024 elements | 1,898.1 | 605.1 | 3.14× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,545.1 | 490.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: greater equal | 8 × 3, float64 | 760.0 | 240.0 | 3.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,300.0 | 4,500.0 | 3.18× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,580.0 | 810.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| isposinf | 1,024 elements | 2,632.5 | 824.0 | 3.19× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,630.1 | 1,760.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,470.1 | 1,080.0 | 3.21× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 900.0 | 280.0 | 3.21× faster |
| fliplr | 1,024 elements | 471.0 | 146.5 | 3.22× faster |
| fliplr | 3 elements | 483.0 | 150.0 | 3.22× faster |
| interp | 3 elements | 984.0 | 305.0 | 3.23× faster |
| Array protocol: iter | 3 int64 elements | 736.3 | 227.6 | 3.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,040.1 | 630.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.5 | 4,350.5 | 3.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| in-place floor divide | 3 elements | 1,300.0 | 400.0 | 3.25× faster |
| integer operator.true divide | 3 elements, int64 | 991.6 | 304.9 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| Output reuse: stack | 8 × 3, float64 | 3,015.0 | 920.0 | 3.28× faster |
| Array protocol: reversed | 1,024 int64 elements | 36,300.5 | 11,075.6 | 3.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| Output reuse: less equal | 8 × 3, float64 | 790.1 | 240.0 | 3.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: clip | 8 × 3, float64 | 2,520.0 | 760.0 | 3.32× faster |
| trace | 32 × 32 | 1,496.0 | 449.5 | 3.33× faster |
| intp | scalar 3 | 399.5 | 120.0 | 3.33× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 534.5 | 160.5 | 3.33× faster |
| integer operator.positive | 1,024 elements, int64 | 757.6 | 227.3 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| intp | scalar 1,024 | 402.0 | 120.0 | 3.35× faster |
| Output reuse: positive | 512 × 3, float64 | 1,190.0 | 355.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 1,400.0 | 3.36× faster |
| flatnonzero | 3 elements | 1,393.5 | 415.0 | 3.36× faster |
| int64 | scalar 3 | 403.5 | 120.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,050.0 | 1,500.0 | 3.37× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,450.0 | 3.38× faster |
| ravel multi index | 3 elements | 1,035.0 | 305.0 | 3.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| in-place right shift | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| eye | 32 × 32 | 1,796.5 | 527.5 | 3.41× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,300.0 | 8,300.0 | 3.41× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 19,600.2 | 5,740.1 | 3.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,050.0 | 600.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| stack | 1,024 elements | 3,305.6 | 964.0 | 3.43× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,880.1 | 2,585.1 | 3.44× faster |
| array equiv | 3 elements | 2,145.5 | 623.5 | 3.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,760.0 | 510.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| Array protocol: iter | 1,024 int64 elements | 37,138.5 | 10,746.1 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,600.0 | 7,400.0 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,500.0 | 3.47× faster |
| trace | 1 × 3 | 1,415.5 | 408.0 | 3.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,700.0 | 3.47× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,610.1 | 1,040.0 | 3.47× faster |
| frombuffer.offset | 3 elements | 717.0 | 206.0 | 3.48× faster |
| Arguments: index range | 512 × 3, float64 | 29,980.4 | 8,570.1 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,700.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| in-place power | 3 elements | 700.0 | 200.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.5 | 1,450.0 | 3.52× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| bitwise xor | 3 elements | 704.2 | 199.2 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| diff | 1,024 elements | 3,593.0 | 1,013.5 | 3.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,750.0 | 1,900.0 | 3.55× faster |
| count nonzero | 1,024 elements | 954.5 | 268.5 | 3.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,000.0 | 7,300.0 | 3.56× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,535.1 | 430.0 | 3.57× faster |
| int64 | scalar 1,024 | 427.0 | 119.5 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,900.0 | 3,600.0 | 3.58× faster |
| searchsorted | 1,024 elements | 14,348.7 | 4,000.1 | 3.59× faster |
| rollaxis | 16 × 64 | 888.0 | 247.5 | 3.59× faster |
| distance | 1,024 elements | 3,091.3 | 858.9 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,400.0 | 4,000.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,980.0 | 550.0 | 3.60× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,650.5 | 8,500.0 | 3.61× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,870.1 | 1,350.0 | 3.61× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,840.0 | 510.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,500.0 | 3,700.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,250.5 | 3,900.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,250.5 | 3,900.0 | 3.65× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,675.1 | 2,090.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,560.1 | 2,870.0 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,600.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,300.0 | 3,600.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| rollaxis | 1 × 3 | 947.0 | 255.0 | 3.71× faster |
| broadcast shapes | 3 elements | 1,462.5 | 393.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,585.0 | 960.0 | 3.73× faster |
| outer | 1,024 elements | 12,370.2 | 3,303.5 | 3.74× faster |
| broadcast shapes | 1,024 elements | 1,501.0 | 400.5 | 3.75× faster |
| full | 1,024 elements | 1,091.0 | 291.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,820.0 | 1,285.0 | 3.75× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,900.0 | 3,700.0 | 3.76× faster |
| array equal | 3 elements | 1,816.5 | 482.0 | 3.77× faster |
| frombuffer.offset | 1,024 elements | 709.0 | 188.0 | 3.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,150.5 | 1,100.0 | 3.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,800.0 | 3,900.0 | 3.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.5 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| matmul | 3 elements | 819.6 | 215.5 | 3.80× faster |
| broadcast arrays | 1,024 elements | 1,631.5 | 428.0 | 3.81× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,870.0 | 750.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,250.5 | 2,150.0 | 3.84× faster |
| stack | 3 elements | 2,462.3 | 640.4 | 3.84× faster |
| in-place left shift | 1,024 elements | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,650.5 | 1,200.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,800.0 | 3,300.0 | 3.88× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,190.1 | 1,080.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,400.0 | 3.88× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,950.5 | 500.0 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,850.5 | 3,800.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,600.0 | 2,200.0 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,330.0 | 340.0 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,950.0 | 3,300.0 | 3.92× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,200.0 | 1,070.0 | 3.93× faster |
| cumsum | 1,024 elements | 4,630.1 | 1,179.0 | 3.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,750.5 | 3,500.0 | 3.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,300.0 | 3.94× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,340.0 | 340.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,400.0 | 4,400.0 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,250.5 | 3,350.5 | 3.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,050.0 | 3,550.5 | 3.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,150.0 | 1,300.5 | 3.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,900.0 | 3,500.0 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,350.5 | 3,850.0 | 3.99× faster |
| positive | 1,024 elements | 932.5 | 233.6 | 3.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,600.5 | 3,900.5 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,500.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: sum | 512 × 3, float64 | 9,285.1 | 2,320.0 | 4.00× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,065.1 | 1,015.0 | 4.01× faster |
| Array method: sum | 3 elements | 665.3 | 165.9 | 4.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,100.0 | 3,500.0 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 3,500.0 | 4.03× faster |
| ix  | 1,024 elements | 3,032.1 | 750.5 | 4.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 3,800.0 | 4.05× faster |
| vecdot | 3 elements | 736.0 | 181.5 | 4.06× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,910.0 | 1,210.0 | 4.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,050.0 | 3,700.0 | 4.07× faster |
| diff | 3 elements | 2,706.5 | 663.5 | 4.08× faster |
| Output reuse: radians | 512 × 3, float64 | 2,490.1 | 610.0 | 4.08× faster |
| broadcast arrays | 3 elements | 1,691.0 | 413.5 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| fabs | 1,024 elements | 1,886.0 | 461.0 | 4.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,935.0 | 1,205.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,600.0 | 4.11× faster |
| hstack | 1,024 elements | 2,602.1 | 630.9 | 4.12× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: searchsorted right | 512 elements | 1,320.0 | 320.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.5 | 800.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.5 | 800.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.5 | 3,600.0 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,059.9 | 255.9 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,400.0 | 4.14× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,700.1 | 2,580.0 | 4.15× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,052.0 | 253.3 | 4.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,150.0 | 3,400.0 | 4.16× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,059.4 | 254.2 | 4.17× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,250.5 | 300.0 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,053.5 | 252.1 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 822.4 | 195.8 | 4.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,800.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,100.0 | 3,100.0 | 4.23× faster |
| identity | 32 × 32 | 2,347.5 | 555.5 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,800.5 | 3,500.0 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,081.3 | 255.6 | 4.23× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,430.1 | 2,465.1 | 4.23× faster |
| ix  | 3 elements | 3,019.3 | 711.3 | 4.24× faster |
| where | 3 elements | 937.4 | 220.6 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,650.5 | 1,800.0 | 4.25× faster |
| full like | 1,024 elements | 1,450.0 | 340.5 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.5 | 3,000.0 | 4.27× faster |
| Array method: any | 1,024 elements | 1,951.0 | 457.0 | 4.27× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,059.6 | 248.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 792.3 | 185.2 | 4.28× faster |
| 2D vector addition | existing row, tuple as left operand | 792.4 | 185.1 | 4.28× faster |
| moveaxis | 16 × 64 | 3,744.1 | 874.0 | 4.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 803.5 | 187.5 | 4.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,000.0 | 700.0 | 4.29× faster |
| interp.unordered | 1,024 elements | 57,493.3 | 13,407.2 | 4.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,760.1 | 1,110.0 | 4.29× faster |
| 3D vector addition | existing row, tuple as left operand | 805.4 | 187.8 | 4.29× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,088.3 | 253.0 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,082.8 | 251.7 | 4.30× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,056.2 | 245.4 | 4.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 650.0 | 4.31× faster |
| full | 3 elements | 750.5 | 174.0 | 4.31× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 34,985.5 | 8,110.1 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,098.9 | 253.7 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 800.6 | 184.7 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,750.0 | 3,400.0 | 4.34× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,093.3 | 252.0 | 4.34× faster |
| moveaxis | 1 × 3 | 3,680.0 | 847.0 | 4.34× faster |
| integer operator.matmul | 3 elements, int64 | 852.0 | 195.8 | 4.35× faster |
| all | 1,024 elements | 2,756.5 | 632.6 | 4.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,071.4 | 245.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,490.0 | 340.1 | 4.38× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,140.0 | 260.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.5 | 1,300.0 | 4.38× faster |
| identity | 2 × 2 | 1,997.5 | 455.0 | 4.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,086.6 | 247.4 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 837.4 | 190.4 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 839.5 | 190.7 | 4.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,092.5 | 248.0 | 4.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,850.0 | 1,100.0 | 4.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,850.0 | 1,100.0 | 4.41× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,505.1 | 340.1 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector subtraction | existing row, tuple as right operand | 805.9 | 181.8 | 4.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 811.2 | 182.1 | 4.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.5 | 1,200.0 | 4.46× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,235.1 | 2,070.0 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,300.0 | 4.46× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,058.0 | 236.5 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,050.0 | 4.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,050.0 | 4.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 815.7 | 181.3 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,150.5 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,093.4 | 242.9 | 4.50× faster |
| 2D vector addition | existing row, tuple as right operand | 819.2 | 181.2 | 4.52× faster |
| linspace: dtype=int64 | 512 samples | 9,660.1 | 2,130.0 | 4.54× faster |
| 3D vector subtraction | existing row, tuple as right operand | 837.4 | 184.6 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.5 | 650.0 | 4.54× faster |
| broadcast to | 3 elements | 3,090.0 | 680.0 | 4.54× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,950.5 | 5,700.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.5 | 700.0 | 4.57× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,510.1 | 330.0 | 4.58× faster |
| 3D vector addition | existing row, tuple as right operand | 848.0 | 184.8 | 4.59× faster |
| deg2rad | 1,024 elements | 1,877.2 | 407.8 | 4.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,300.0 | 4.62× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,680.1 | 580.0 | 4.62× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 857.0 | 185.0 | 4.63× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 845.6 | 182.3 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.5 | 700.0 | 4.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,160.0 | 465.1 | 4.64× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,600.1 | 990.1 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| broadcast to | 1,024 elements | 3,084.5 | 659.5 | 4.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,510.1 | 750.0 | 4.68× faster |
| ones | 1,024 elements | 1,367.5 | 291.7 | 4.69× faster |
| take | 3 elements | 1,339.5 | 285.5 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| repeat | 3 elements | 1,123.0 | 238.5 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| radians | 1,024 elements | 2,122.4 | 448.8 | 4.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,200.0 | 4.75× faster |
| zeros like: dtype=bool | 8 elements | 1,330.0 | 280.0 | 4.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,520.1 | 950.0 | 4.76× faster |
| expand dims | 1,024 elements | 2,211.0 | 464.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,150.0 | 1,500.0 | 4.77× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.5 | 1,000.0 | 4.80× faster |
| array | 1,024 elements | 28,579.4 | 5,945.1 | 4.81× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,510.1 | 730.1 | 4.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| Arguments: searchsorted right | 8 elements | 1,350.0 | 280.0 | 4.82× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,680.1 | 1,590.0 | 4.83× faster |
| Arguments: std ddof | 512 × 3, float64 | 32,400.4 | 6,705.1 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,250.0 | 1,500.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.5 | 600.0 | 4.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| Output reuse: var | 512 × 3, float64 | 31,100.4 | 6,415.1 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| unique: return counts | 512 elements | 16,840.2 | 3,465.0 | 4.86× faster |
| Arguments: unique equal nan | 512 elements | 14,145.2 | 2,910.0 | 4.86× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,700.1 | 760.0 | 4.87× faster |
| unique: return index | 512 elements | 16,435.2 | 3,370.1 | 4.88× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,155.2 | 2,080.1 | 4.88× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,645.0 | 540.0 | 4.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| full like | 3 elements | 1,085.5 | 221.0 | 4.91× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,505.1 | 510.0 | 4.91× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| zeros like: dtype=float | 8 elements | 1,330.0 | 270.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,450.0 | 700.0 | 4.93× faster |
| Output reuse: std | 512 × 3, float64 | 32,175.4 | 6,490.1 | 4.96× faster |
| 2D vector cross product | pre-existing rows | 541.2 | 109.0 | 4.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,945.2 | 2,990.1 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,660.0 | 730.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,550.0 | 1,500.0 | 5.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,815.4 | 6,100.1 | 5.05× faster |
| Arguments: std dtype | 512 × 3, float64 | 31,715.4 | 6,260.1 | 5.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,670.0 | 920.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| zeros like: dtype=bool | 512 elements | 1,475.0 | 290.0 | 5.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,290.0 | 450.0 | 5.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 5,100.0 | 5.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,130.1 | 810.0 | 5.10× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,285.2 | 1,820.0 | 5.10× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,960.0 | 580.0 | 5.10× faster |
| cross | 1,024 × 3 | 30,587.4 | 5,982.7 | 5.11× faster |
| Arguments: std correction | 512 × 3, float64 | 32,065.4 | 6,235.1 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 4,090.1 | 795.0 | 5.14× faster |
| Arguments: index range | 8 × 3, float64 | 3,450.1 | 670.0 | 5.15× faster |
| Arguments: var dtype | 512 × 3, float64 | 31,085.4 | 6,025.1 | 5.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,180.1 | 810.1 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 250.0 | 5.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 1,150.5 | 5.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 900.0 | 5.22× faster |
| inner | 3 elements | 844.5 | 161.5 | 5.23× faster |
| outer | 3 elements | 2,203.5 | 421.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,350.5 | 1,400.0 | 5.25× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,740.0 | 710.0 | 5.27× faster |
| Arguments: var correction | 512 × 3, float64 | 30,995.4 | 5,880.1 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| meshgrid | two 32-element vectors | 17,997.2 | 3,397.0 | 5.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| indices | 32 × 32 | 4,102.6 | 771.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| dot | 3 elements | 630.3 | 117.7 | 5.36× faster |
| zeros like: dtype=int | 8 elements | 1,340.0 | 250.0 | 5.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,735.0 | 880.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,200.0 | 4,300.0 | 5.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 3D vector dot product | pre-existing rows | 634.2 | 117.4 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,400.0 | 5.43× faster |
| Array method: all | 3 elements | 1,282.9 | 234.2 | 5.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,635.1 | 1,560.0 | 5.54× faster |
| expand dims | 3 elements | 2,378.0 | 429.5 | 5.54× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,265.1 | 1,490.1 | 5.55× faster |
| zeros like: dtype=float | 512 elements | 1,670.0 | 300.0 | 5.57× faster |
| operator.matmul | 3 elements | 844.5 | 151.5 | 5.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,350.5 | 600.0 | 5.58× faster |
| Output reuse: mean | 512 × 3, float64 | 12,960.2 | 2,320.0 | 5.59× faster |
| determinant | 32 × 32 | 11,021.6 | 1,950.3 | 5.65× faster |
| linalg.det | 32 × 32 | 10,931.6 | 1,933.0 | 5.66× faster |
| around | 3 elements | 1,431.0 | 253.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| argsort | 3 elements, non-monotonic | 1,671.0 | 293.5 | 5.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,450.0 | 1,300.0 | 5.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,195.1 | 1,430.0 | 5.73× faster |
| ones like | 1,024 elements | 1,696.0 | 294.5 | 5.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,800.1 | 310.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,690.1 | 290.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,200.0 | 1,400.0 | 5.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,135.0 | 870.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| zeros like: dtype=int | 512 elements | 1,660.1 | 280.0 | 5.93× faster |
| Array method: mean | 1,024 elements | 3,551.5 | 596.0 | 5.96× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,576.0 | 12,655.2 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,275.2 | 2,360.0 | 6.05× faster |
| 2D vector dot product | pre-existing rows | 642.3 | 105.9 | 6.07× faster |
| ravel multi index | 1,024 elements | 5,107.6 | 836.0 | 6.11× faster |
| sum | 1,024 elements | 2,062.5 | 336.2 | 6.13× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 77,036.0 | 12,550.1 | 6.14× faster |
| random.uniform | 3 elements | 2,093.5 | 340.5 | 6.15× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,550.5 | 6,105.1 | 6.15× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,415.0 | 230.0 | 6.15× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,650.0 | 430.0 | 6.16× faster |
| std | 1,024 elements | 14,123.2 | 2,286.0 | 6.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,355.9 | 10,455.2 | 6.25× faster |
| meshgrid | two 3-element vectors | 16,138.7 | 2,573.5 | 6.27× faster |
| linspace: dtype=float64 | 512 samples | 7,935.1 | 1,265.0 | 6.27× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,600.0 | 3,600.0 | 6.28× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,890.0 | 300.0 | 6.30× faster |
| Array protocol: contains | 1,024 int64 elements | 2,277.4 | 360.3 | 6.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 550.0 | 6.36× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,660.1 | 1,200.0 | 6.38× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,900.8 | 10,100.1 | 6.43× faster |
| 2D vector squared length | pre-existing rows | 671.4 | 103.9 | 6.46× faster |
| zeros like | 1,024 elements | 1,600.5 | 246.3 | 6.50× faster |
| in-place right shift | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| 3D vector squared length | pre-existing rows | 673.9 | 103.2 | 6.53× faster |
| squared length | 3 elements | 691.2 | 105.2 | 6.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,800.0 | 2,100.0 | 6.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,880.1 | 1,350.0 | 6.58× faster |
| ptp | 3 elements | 2,445.5 | 371.0 | 6.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,840.1 | 580.0 | 6.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,595.1 | 840.0 | 6.66× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,865.0 | 580.0 | 6.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| Array method: mean | 3 elements | 3,027.0 | 444.0 | 6.82× faster |
| ones | 3 elements | 1,025.0 | 150.1 | 6.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,850.0 | 270.0 | 6.85× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 450.0 | 6.89× faster |
| Output reuse: amax | 512 × 3, float64 | 18,870.2 | 2,730.0 | 6.91× faster |
| searchsorted | 3 elements | 1,252.5 | 181.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,900.0 | 700.0 | 7.00× faster |
| argwhere | 1,024 elements | 6,285.2 | 894.5 | 7.03× faster |
| diagflat | 32 elements | 5,091.6 | 724.5 | 7.03× faster |
| ones like | 3 elements | 1,327.0 | 188.5 | 7.04× faster |
| nansum | 1,024 elements, finite/NaN | 8,602.6 | 1,221.5 | 7.04× faster |
| isneginf | 3 elements | 1,507.0 | 213.0 | 7.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 6,070.0 | 850.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,000.0 | 700.0 | 7.14× faster |
| Output reuse: prod | 512 × 3, float64 | 9,360.1 | 1,310.0 | 7.15× faster |
| indices | 2 × 2 | 2,802.0 | 391.0 | 7.17× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,510.0 | 350.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,200.0 | 1,700.0 | 7.18× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 6,120.1 | 850.0 | 7.20× faster |
| linspace: dtype=bool | 512 samples | 8,840.2 | 1,225.1 | 7.22× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 6,000.1 | 830.0 | 7.23× faster |
| argmin | 3 elements | 1,540.5 | 211.5 | 7.28× faster |
| hstack | 3 elements | 1,825.2 | 249.3 | 7.32× faster |
| Output reuse: amin | 512 × 3, float64 | 19,295.3 | 2,630.1 | 7.34× faster |
| Output reuse: prod | 8 × 3, float64 | 2,220.0 | 300.0 | 7.40× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,670.1 | 1,170.0 | 7.41× faster |
| interp.periodic | 3 elements | 11,083.1 | 1,494.0 | 7.42× faster |
| Arguments: interp period | 8 elements | 11,535.1 | 1,550.0 | 7.44× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,055.3 | 2,690.1 | 7.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,100.5 | 550.0 | 7.46× faster |
| cumsum | 3 elements | 1,994.5 | 267.0 | 7.47× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| zeros like | 3 elements | 1,162.5 | 154.5 | 7.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 650.0 | 7.54× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,790.3 | 2,750.0 | 7.56× faster |
| isposinf | 3 elements | 1,859.0 | 244.5 | 7.60× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,310.0 | 300.0 | 7.70× faster |
| Output reuse: sum | 8 × 3, float64 | 2,470.0 | 320.0 | 7.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| linspace: array endpoints, axis=1 | 512 samples | 31,665.4 | 4,060.0 | 7.80× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,320.0 | 420.0 | 7.90× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,830.0 | 230.0 | 7.96× faster |
| Output reuse: amax | 8 × 3, float64 | 2,590.1 | 325.0 | 7.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: amin | 8 × 3, float64 | 2,640.0 | 330.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.5 | 400.0 | 8.00× faster |
| Output reuse: any | 8 × 3, float64 | 2,450.0 | 305.0 | 8.03× faster |
| Array protocol: repr | 1,024 int64 elements | 45,205.4 | 5,626.0 | 8.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,585.1 | 935.0 | 8.11× faster |
| argmax | 3 elements | 1,609.0 | 197.0 | 8.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,615.8 | 7,280.1 | 8.19× faster |
| linspace: endpoint=False | 512 samples | 6,480.0 | 790.0 | 8.20× faster |
| prod | 3 elements | 1,758.0 | 214.0 | 8.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,890.1 | 830.0 | 8.30× faster |
| mean method: out | 512 × 4 × 3, float64 | 66,760.9 | 8,040.1 | 8.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,500.5 | 1,600.0 | 8.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,670.8 | 7,545.1 | 8.44× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,230.8 | 7,230.1 | 8.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,810.9 | 7,750.1 | 8.49× faster |
| diagflat | 3 elements | 4,807.6 | 565.0 | 8.51× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 69,005.9 | 8,090.1 | 8.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,401.0 | 1,800.0 | 8.56× faster |
| Output reuse: all | 8 × 3, float64 | 2,485.0 | 290.0 | 8.57× faster |
| linspace: dtype=int64 | 8 samples | 8,020.1 | 930.0 | 8.62× faster |
| round | 3 elements | 1,542.8 | 178.6 | 8.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 65,670.9 | 7,600.1 | 8.64× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,250.1 | 260.0 | 8.65× faster |
| mean function: out | 512 × 4 × 3, float64 | 69,736.0 | 8,030.1 | 8.68× faster |
| isclose | 1,024 elements | 22,249.3 | 2,547.5 | 8.73× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 69,800.9 | 7,985.1 | 8.74× faster |
| linspace: retstep=True | 512 samples | 7,350.1 | 840.0 | 8.75× faster |
| linspace | 1,024 elements | 7,001.5 | 797.2 | 8.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,945.1 | 790.0 | 8.79× faster |
| mean function: out | 8 × 4 × 3, float64 | 7,040.1 | 800.0 | 8.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 65,750.9 | 7,445.1 | 8.83× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 64,310.9 | 7,240.1 | 8.88× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,865.0 | 770.0 | 8.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 61,570.8 | 6,820.1 | 9.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 61,780.8 | 6,800.1 | 9.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 4,050.1 | 440.0 | 9.20× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 72,095.9 | 7,830.1 | 9.21× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,210.1 | 1,000.0 | 9.21× faster |
| Arguments: unique options | 512 elements | 36,680.4 | 3,980.0 | 9.22× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 68,155.9 | 7,375.1 | 9.24× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 71,076.0 | 7,675.1 | 9.26× faster |
| tile | 1,024 elements | 4,449.1 | 475.5 | 9.36× faster |
| unique: return index, return counts, return inverse | 512 elements | 38,465.5 | 4,110.1 | 9.36× faster |
| unique: return index | 8 elements | 6,615.1 | 700.0 | 9.45× faster |
| mean | 1,024 elements | 4,037.6 | 416.0 | 9.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,745.1 | 280.0 | 9.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,950.5 | 1,400.0 | 9.96× faster |
| clip | 3 elements | 2,623.4 | 263.0 | 9.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,510.1 | 250.0 | 10.04× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,025.2 | 1,160.0 | 10.37× faster |
| any | 3 elements | 2,556.0 | 246.5 | 10.37× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 28,000.0 | 2,700.0 | 10.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,500.0 | 1,300.0 | 10.38× faster |
| amin | 3 elements | 1,702.0 | 163.7 | 10.40× faster |
| amax | 3 elements | 1,697.8 | 162.9 | 10.42× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,820.0 | 270.0 | 10.44× faster |
| sum | 3 elements | 1,731.4 | 165.6 | 10.46× faster |
| 3D vector squared distance | pre-existing rows | 1,193.0 | 113.5 | 10.51× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,725.1 | 350.0 | 10.64× faster |
| Output reuse: all | 512 × 3, float64 | 9,010.1 | 840.0 | 10.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,660.1 | 340.0 | 10.77× faster |
| squared distance | 3 elements | 1,259.3 | 116.1 | 10.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,500.0 | 2,800.0 | 10.89× faster |
| Output reuse: any | 512 × 3, float64 | 8,400.1 | 770.0 | 10.91× faster |
| 2D vector squared distance | pre-existing rows | 1,213.9 | 111.2 | 10.92× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,065.1 | 280.0 | 10.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,250.1 | 290.0 | 11.21× faster |
| allclose | 1,024 elements | 25,064.8 | 2,224.0 | 11.27× faster |
| linspace: retstep=True | 8 samples | 6,430.1 | 570.0 | 11.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,800.0 | 1,400.0 | 11.29× faster |
| linspace: dtype=float64 | 8 samples | 7,175.1 | 635.0 | 11.30× faster |
| determinant | 3 × 3 | 3,450.4 | 303.4 | 11.37× faster |
| nansum | 3 elements, finite/NaN | 4,859.6 | 424.5 | 11.45× faster |
| linspace: dtype=bool | 8 samples | 7,675.1 | 670.1 | 11.45× faster |
| linalg.det | 3 × 3 | 3,486.5 | 304.0 | 11.47× faster |
| linspace: endpoint=False | 8 samples | 5,640.0 | 490.0 | 11.51× faster |
| any | 1,024 elements | 2,952.0 | 251.0 | 11.76× faster |
| cumprod | 3 elements | 2,364.8 | 199.1 | 11.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 29,945.4 | 2,510.0 | 11.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 29,710.4 | 2,490.0 | 11.93× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,510.1 | 460.0 | 11.98× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,520.1 | 450.0 | 12.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 16,000.0 | 1,300.0 | 12.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 1,150.0 | 12.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,100.0 | 1,300.0 | 12.38× faster |
| distance | 3 elements | 2,241.5 | 180.5 | 12.42× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,400.1 | 190.0 | 12.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 32,380.4 | 2,550.0 | 12.70× faster |
| 3D vector length (norm) | pre-existing rows | 1,520.9 | 119.1 | 12.77× faster |
| unravel index | 1,024 elements | 15,069.2 | 1,179.5 | 12.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,450.5 | 500.0 | 12.90× faster |
| 2D vector length (norm) | pre-existing rows | 1,529.2 | 118.1 | 12.95× faster |
| linalg.norm | 3 elements | 1,577.2 | 121.7 | 12.96× faster |
| 2D vector distance | pre-existing rows | 2,295.7 | 176.3 | 13.02× faster |
| 3D vector distance | pre-existing rows | 2,326.8 | 175.7 | 13.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,300.0 | 1,300.0 | 13.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,800.0 | 1,100.0 | 13.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,850.5 | 1,300.0 | 13.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,200.5 | 1,100.0 | 13.82× faster |
| all | 3 elements | 2,333.2 | 168.3 | 13.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 1,100.0 | 14.00× faster |
| tile | 3 elements | 3,931.0 | 275.5 | 14.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,115.1 | 285.0 | 14.44× faster |
| mean | 3 elements | 3,562.6 | 244.5 | 14.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,670.1 | 250.0 | 14.68× faster |
| roll | 1,024 elements | 10,244.6 | 681.0 | 15.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 24,570.3 | 1,610.1 | 15.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 400.0 | 16.12× faster |
| argwhere | 3 elements | 3,015.6 | 186.0 | 16.21× faster |
| normalize | 3 elements | 2,467.4 | 151.8 | 16.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,850.5 | 850.5 | 16.29× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 353,749.6 | 21,300.2 | 16.61× faster |
| 2D vector normalization | pre-existing rows | 2,502.9 | 150.1 | 16.67× faster |
| Output reuse: mean | 8 × 3, float64 | 5,380.1 | 320.0 | 16.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,550.5 | 800.0 | 16.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,575.1 | 270.0 | 16.94× faster |
| 3D vector normalization | pre-existing rows | 2,527.5 | 147.8 | 17.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| Output reuse: std | 8 × 3, float64 | 12,035.2 | 680.0 | 17.70× faster |
| Output reuse: var | 8 × 3, float64 | 11,525.1 | 650.0 | 17.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,350.0 | 800.0 | 17.94× faster |
| Array protocol: contains | 3 int64 elements | 1,843.8 | 100.6 | 18.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 800.0 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| nanmin | 3 elements, finite/NaN | 3,418.5 | 181.5 | 18.83× faster |
| linspace | 3 elements | 5,760.3 | 305.0 | 18.89× faster |
| nanmax | 3 elements, finite/NaN | 3,506.6 | 183.5 | 19.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 800.0 | 19.25× faster |
| roll | 3 elements | 9,280.1 | 478.5 | 19.39× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,425.1 | 320.1 | 20.07× faster |
| unique: axis=0, return counts | 512 × 2 | 253,388.4 | 12,315.2 | 20.58× faster |
| random.randint | 3 elements | 6,992.1 | 337.5 | 20.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 600.0 | 20.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,500.0 | 600.0 | 20.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,515.1 | 540.1 | 21.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 15,150.0 | 700.0 | 21.64× faster |
| unique: return counts | 8 elements | 13,005.1 | 590.0 | 22.04× faster |
| unique: axis=0, return index | 512 × 2 | 265,908.5 | 11,950.1 | 22.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,400.0 | 600.0 | 22.33× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,255.2 | 540.0 | 22.69× faster |
| linspace: array endpoints, axis=1 | 8 samples | 22,620.3 | 990.0 | 22.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 295,043.9 | 12,705.1 | 23.22× faster |
| Arguments: unique equal nan | 8 elements | 12,935.2 | 540.1 | 23.95× faster |
| Arguments: var correction | 8 × 3, float64 | 12,920.2 | 520.0 | 24.85× faster |
| Arguments: std correction | 8 × 3, float64 | 13,580.2 | 530.0 | 25.62× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,600.0 | 600.0 | 26.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 13,550.1 | 510.0 | 26.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,950.2 | 480.0 | 26.98× faster |
| unique | 3 elements | 9,500.0 | 348.8 | 27.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 25,165.4 | 920.0 | 27.35× faster |
| unique with inverse indices | 8 elements, int64, reversed | 16,500.5 | 600.0 | 27.50× faster |
| Arguments: unique options | 8 elements | 23,490.3 | 830.0 | 28.30× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,600.0 | 600.0 | 29.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,600.5 | 600.0 | 29.33× faster |
| isclose | 3 elements | 18,050.2 | 604.5 | 29.86× faster |
| std | 3 elements | 12,187.2 | 378.0 | 32.24× faster |
| allclose | 3 elements | 20,597.8 | 366.0 | 56.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 63,680.9 | 1,010.0 | 63.05× faster |
| unique: axis=0, return index | 8 × 2 | 54,560.8 | 860.0 | 63.44× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 75,041.0 | 1,050.0 | 71.47× faster |
| unique: axis=0, return counts | 8 × 2 | 59,775.8 | 810.0 | 73.80× faster |
| cross | 3 elements | 22,236.3 | 159.2 | 139.68× faster |
| 3D vector cross product | pre-existing rows | 26,534.4 | 155.7 | 170.42× faster |
| Array protocol: repr | 3 int64 elements | 31,474.4 | 165.7 | 189.95× faster |
| coplanar | 4 points | 29,495.4 | 78.5 | 375.74× faster |
| coplanar | 1,024 points | 1,380,642.1 | 1,651.5 | 835.99× faster |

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
