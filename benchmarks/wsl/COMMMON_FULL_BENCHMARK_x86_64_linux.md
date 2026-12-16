# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 18:22 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1928/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.97× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| trunc **NumPy wins** | 1,024 elements | 746.5 | 1,791.5 | 2.40× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 1,140.0 | 2,720.0 | 2.39× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 1,120.1 | 2,600.0 | 2.32× slower |
| floor **NumPy wins** | 1,024 elements | 721.6 | 1,664.5 | 2.31× slower |
| ceil **NumPy wins** | 1,024 elements | 721.3 | 1,661.6 | 2.30× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 1,145.1 | 2,610.1 | 2.28× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 1,150.0 | 2,590.0 | 2.25× slower |
| rint **NumPy wins** | 1,024 elements | 813.5 | 1,688.0 | 2.07× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,542.7 | 3,797.5 | 1.49× slower |
| fmin.different **NumPy wins** | 1,024 elements | 819.5 | 1,197.0 | 1.46× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,750.0 | 2,550.1 | 1.46× slower |
| isnan **NumPy wins** | 1,024 elements | 744.0 | 1,074.0 | 1.44× slower |
| trunc **NumPy wins** | 3 elements | 443.5 | 634.0 | 1.43× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 995.0 | 1,420.1 | 1.43× slower |
| fmax **NumPy wins** | 1,024 elements | 916.0 | 1,291.5 | 1.41× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 14,620.2 | 19,585.2 | 1.34× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 13,030.1 | 17,425.2 | 1.34× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,795.1 | 2,350.1 | 1.31× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 35,200.0 | 44,500.0 | 1.26× slower |
| fmin **NumPy wins** | 1,024 elements | 960.5 | 1,210.0 | 1.26× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 912.4 | 1,147.6 | 1.26× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 17,000.3 | 21,290.3 | 1.25× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,500.5 | 20,601.0 | 1.25× slower |
| maximum **NumPy wins** | 1,024 elements | 772.0 | 951.9 | 1.23× slower |
| minimum **NumPy wins** | 1,024 elements | 773.6 | 946.8 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,000.0 | 18,250.5 | 1.22× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 2,979.1 | 3,568.0 | 1.20× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,250.5 | 18,250.5 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,150.5 | 20,500.0 | 1.20× slower |
| right shift **NumPy wins** | 1,024 elements | 971.1 | 1,158.9 | 1.19× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 779.1 | 924.2 | 1.19× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 2,600.0 | 1.18× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 780.6 | 920.1 | 1.18× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,603.1 | 8,956.6 | 1.18× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 777.0 | 914.1 | 1.18× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,300.0 | 17,800.0 | 1.16× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,501.0 | 26,000.0 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,100.0 | 18,300.0 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,800.0 | 17,900.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,100.0 | 20,450.5 | 1.13× slower |
| argmin **NumPy wins** | 1,024 elements | 1,760.0 | 1,976.0 | 1.12× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,300.0 | 18,200.0 | 1.12× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,100.0 | 20,200.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 16,600.0 | 18,501.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,900.5 | 25,500.5 | 1.11× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 986.6 | 1,088.4 | 1.10× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 1,940.1 | 2,140.0 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,000.5 | 25,201.0 | 1.10× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 906.2 | 989.7 | 1.09× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 890.1 | 962.4 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,100.5 | 17,400.0 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,500.0 | 25,350.5 | 1.08× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 988.4 | 1,065.2 | 1.08× slower |
| vecdot **NumPy wins** | 1,024 elements | 873.5 | 937.0 | 1.07× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 46,901.0 | 49,101.0 | 1.05× slower |
| argmax **NumPy wins** | 1,024 elements | 1,671.5 | 1,743.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 117.0 | 122.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 117.5 | 122.0 | 1.04× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 19,035.2 | 19,540.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 117.5 | 120.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 118.0 | 120.0 | 1.02× slower |
| divide **NumPy wins** | 1,024 elements | 967.3 | 978.4 | 1.01× slower |
| Array method: max **NumPy wins** | 1,024 elements | 941.6 | 951.7 | 1.01× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,850.5 | 4,900.0 | 1.01× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 1,010.0 | 1,020.1 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 25,401.0 | 25,601.0 | 1.01× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 45,700.5 | 45,900.0 | 1.00× slower |
| logical and **NumPy wins** | 1,024 elements | 1,659.7 | 1,666.6 | 1.00× slower |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,900.0 | same speed |
| true divide | 1,024 elements | 1,088.9 | 1,087.7 | 1.00× faster |
| isinf | 1,024 elements | 758.0 | 757.0 | 1.00× faster |
| Array method: min | 1,024 elements | 929.6 | 925.3 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 81.0 | 80.6 | 1.00× faster |
| Array method: tobytes | 3 elements | 159.4 | 158.3 | 1.01× faster |
| Arguments: round decimals | 512 × 3, float64 | 5,440.1 | 5,390.1 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 81.6 | 80.5 | 1.01× faster |
| divmod | 1,024 elements | 9,428.6 | 9,288.8 | 1.02× faster |
| logical xor | 1,024 elements | 1,642.8 | 1,612.5 | 1.02× faster |
| arccos | 1,024 elements | 6,857.5 | 6,728.8 | 1.02× faster |
| log10 | 1,024 elements | 8,683.6 | 8,506.1 | 1.02× faster |
| sqrt | 1,024 elements | 1,232.0 | 1,204.3 | 1.02× faster |
| sinh | 1,024 elements | 11,803.2 | 11,490.7 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 26,200.0 | 25,401.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 31,300.0 | 30,200.0 | 1.04× faster |
| integer equal | 1,024 elements, int64 | 723.6 | 697.1 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,650.5 | 16,000.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,300.0 | 16,601.0 | 1.04× faster |
| arcsinh | 1,024 elements | 18,836.8 | 18,060.2 | 1.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,800.0 | 4,600.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,200.0 | 20,300.0 | 1.04× faster |
| isfinite | 1,024 elements | 793.0 | 756.0 | 1.05× faster |
| Array method: transpose | 3 elements | 339.0 | 322.5 | 1.05× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,840.0 | 1,750.0 | 1.05× faster |
| Array method: tolist | 3 elements | 215.7 | 205.1 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,050.0 | 4,800.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 24,901.3 | 23,632.3 | 1.05× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 111,460.0 | 105,669.9 | 1.05× faster |
| Output reuse: sign | 512 × 3, float64 | 2,005.0 | 1,895.1 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,700.0 | 20,500.0 | 1.06× faster |
| arcsin | 1,024 elements | 6,543.6 | 6,162.6 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,700.0 | 15,700.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,350.0 | 16,300.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,500.0 | 16,400.5 | 1.07× faster |
| Output reuse: power | 512 × 3, float64 | 24,510.4 | 22,955.3 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,600.5 | 14,600.0 | 1.07× faster |
| log1p | 1,024 elements | 7,256.1 | 6,775.1 | 1.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 1,064.6 | 993.4 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 31,780.4 | 29,640.4 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 279.3 | 259.9 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 215.0 | 200.0 | 1.07× faster |
| arctan2 | 1,024 elements | 17,096.2 | 15,903.2 | 1.08× faster |
| arctan | 1,024 elements | 6,552.6 | 6,092.1 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 16,700.0 | 1.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 5,100.0 | 1.08× faster |
| integer not equal | 1,024 elements, int64 | 754.1 | 699.0 | 1.08× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,710.0 | 2,510.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 19,235.3 | 17,815.2 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,150.5 | 16,800.0 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 16,901.0 | 15,600.0 | 1.08× faster |
| exp | 1,024 elements | 5,627.6 | 5,183.1 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 364.5 | 335.0 | 1.09× faster |
| remainder | 3 elements | 509.8 | 468.3 | 1.09× faster |
| expm1 | 1,024 elements | 5,508.1 | 5,039.6 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,400.5 | 15,900.0 | 1.09× faster |
| Output reuse: arctan | 512 × 3, float64 | 9,860.2 | 8,980.1 | 1.10× faster |
| Array method: transpose | 1,024 elements | 358.0 | 326.0 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 5,000.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 220.0 | 200.0 | 1.10× faster |
| pow | 1,024 elements | 14,696.2 | 13,353.2 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 14,800.0 | 1.10× faster |
| power | 1,024 elements | 14,737.7 | 13,378.2 | 1.10× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,100.0 | 14,600.0 | 1.10× faster |
| left shift | 1,024 elements | 803.2 | 726.8 | 1.11× faster |
| sin out | 512 elements | 3,450.1 | 3,120.1 | 1.11× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,320.2 | 12,035.1 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 4,600.0 | 1.11× faster |
| greater | 1,024 elements | 779.5 | 702.1 | 1.11× faster |
| operator.left shift | 1,024 elements | 842.6 | 758.9 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 122,105.1 | 109,924.0 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,450.5 | 4,900.0 | 1.11× faster |
| random.uniform | 1,024 elements | 9,085.1 | 8,132.6 | 1.12× faster |
| sign | 1,024 elements | 1,297.6 | 1,159.9 | 1.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 14,900.0 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,800.0 | 1,600.0 | 1.12× faster |
| sin | 1,024 elements | 6,658.4 | 5,915.9 | 1.13× faster |
| bincount | 1,024 elements | 1,352.0 | 1,200.5 | 1.13× faster |
| logical not | 1,024 elements | 1,207.2 | 1,071.2 | 1.13× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,250.5 | 13,500.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 92,686.7 | 81,710.6 | 1.13× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,900.0 | 19,200.0 | 1.14× faster |
| tan | 1,024 elements | 9,291.9 | 8,142.5 | 1.14× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 24,080.3 | 21,050.3 | 1.14× faster |
| Output reuse: arccos | 512 × 3, float64 | 10,670.2 | 9,305.2 | 1.15× faster |
| integer operator.not equal | 1,024 elements, int64 | 972.5 | 845.4 | 1.15× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,300.0 | 18,501.0 | 1.15× faster |
| integer operator.equal | 1,024 elements, int64 | 900.2 | 781.9 | 1.15× faster |
| round | 1,024 elements | 1,883.9 | 1,634.9 | 1.15× faster |
| Output reuse: arcsin | 512 × 3, float64 | 10,350.2 | 8,980.1 | 1.15× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,300.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 220.0 | 190.0 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 220.0 | 190.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.5 | 4,900.0 | 1.16× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,655.2 | 10,010.2 | 1.16× faster |
| around | 1,024 elements | 2,059.0 | 1,765.5 | 1.17× faster |
| Array method: reshape | 1,024 elements | 269.8 | 231.3 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,200.0 | 1.17× faster |
| log | 1,024 elements | 5,429.6 | 4,646.1 | 1.17× faster |
| remainder | 1,024 elements | 8,361.1 | 7,151.8 | 1.17× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,800.0 | 13,500.0 | 1.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 13,750.5 | 1.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,900.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 453.0 | 384.1 | 1.18× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,415.1 | 7,980.1 | 1.18× faster |
| not equal | 1,024 elements | 642.1 | 544.0 | 1.18× faster |
| equal | 1,024 elements | 675.3 | 571.6 | 1.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 14,301.0 | 1.18× faster |
| Output reuse: sin | 512 × 3, float64 | 10,465.1 | 8,855.1 | 1.18× faster |
| Array method: ravel | 3 elements | 192.6 | 162.6 | 1.18× faster |
| Output reuse: log1p | 8 × 3, float64 | 770.0 | 650.0 | 1.18× faster |
| interp | 1,024 elements | 6,705.1 | 5,652.6 | 1.19× faster |
| around.decimals | 1,024 elements | 5,092.1 | 4,268.1 | 1.19× faster |
| log2 | 1,024 elements | 5,828.1 | 4,873.6 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 240.0 | 200.0 | 1.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1,090.0 | 905.0 | 1.20× faster |
| copysign | 3 elements | 483.0 | 401.0 | 1.20× faster |
| Array method: ravel | 1,024 elements | 194.0 | 160.9 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 13,701.0 | 1.21× faster |
| less equal | 1,024 elements | 665.4 | 548.6 | 1.21× faster |
| round.decimals | 1,024 elements | 5,203.1 | 4,287.1 | 1.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,800.0 | 1.21× faster |
| greater equal | 1,024 elements | 729.7 | 597.8 | 1.22× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,870.1 | 5,625.1 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| cos | 1,024 elements | 6,911.5 | 5,640.1 | 1.23× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,645.0 | 1,340.0 | 1.23× faster |
| less | 1,024 elements | 658.7 | 536.1 | 1.23× faster |
| Output reuse: log2 | 512 × 3, float64 | 8,760.1 | 7,065.1 | 1.24× faster |
| floor divide | 1,024 elements | 9,240.5 | 7,449.4 | 1.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 820.1 | 660.0 | 1.24× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| mod | 1,024 elements | 8,016.4 | 6,385.4 | 1.26× faster |
| square | 3 elements | 455.0 | 362.0 | 1.26× faster |
| Arguments: astype copy | 8 × 3, float64 | 240.0 | 190.0 | 1.26× faster |
| Output reuse: log | 512 × 3, float64 | 8,380.1 | 6,630.1 | 1.26× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,800.5 | 3,000.0 | 1.27× faster |
| Output reuse: sinh | 8 × 3, float64 | 890.0 | 700.0 | 1.27× faster |
| sqrt out | 512 elements | 920.0 | 720.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,100.0 | 7,900.0 | 1.28× faster |
| Output reuse: cos | 512 × 3, float64 | 9,950.1 | 7,780.1 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,000.5 | 7,800.0 | 1.28× faster |
| pow | 3 elements | 495.3 | 385.8 | 1.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,800.0 | 1,400.0 | 1.29× faster |
| Output reuse: tan | 512 × 3, float64 | 13,525.2 | 10,505.1 | 1.29× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 5,100.0 | 1.29× faster |
| Output reuse: log2 | 8 × 3, float64 | 725.0 | 560.0 | 1.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,090.0 | 840.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 243.0 | 187.0 | 1.30× faster |
| Output reuse: arcsin | 8 × 3, float64 | 730.0 | 560.1 | 1.30× faster |
| repeat | 1,024 elements | 3,072.5 | 2,350.0 | 1.31× faster |
| power | 3 elements | 494.0 | 377.5 | 1.31× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,635.1 | 4,290.0 | 1.31× faster |
| squeeze | 1 × 3 | 371.0 | 282.0 | 1.32× faster |
| Output reuse: log | 8 × 3, float64 | 730.0 | 550.0 | 1.33× faster |
| mod | 3 elements | 453.5 | 340.9 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 655.0 | 490.0 | 1.34× faster |
| Output reuse: degrees | 8 × 3, float64 | 630.0 | 470.0 | 1.34× faster |
| integer operator.multiply | 1,024 elements, int64 | 914.5 | 681.6 | 1.34× faster |
| add | 1,024 elements | 881.2 | 654.8 | 1.35× faster |
| Output reuse: clip | 512 × 3, float64 | 4,150.1 | 3,080.0 | 1.35× faster |
| floor divide | 3 elements | 480.8 | 356.6 | 1.35× faster |
| Output reuse: round | 512 × 3, float64 | 4,230.0 | 3,120.0 | 1.36× faster |
| Output reuse: arctan | 8 × 3, float64 | 750.0 | 550.0 | 1.36× faster |
| Output reuse: signbit | 512 × 3, float64 | 890.0 | 650.0 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| zeros | 1,024 elements | 318.9 | 231.7 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,810.1 | 1,310.0 | 1.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,300.0 | 1.38× faster |
| nvarray | 3 elements | 209.6 | 151.3 | 1.39× faster |
| Arguments: bincount weights | 512 elements | 1,330.0 | 960.0 | 1.39× faster |
| Output reuse: exp | 8 × 3, float64 | 750.0 | 540.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,770.2 | 9,870.1 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 4,300.0 | 1.40× faster |
| Output reuse: equal | 512 × 3, float64 | 1,160.0 | 830.0 | 1.40× faster |
| fromiter | 1,024 elements | 22,978.8 | 16,412.2 | 1.40× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,065.1 | 760.0 | 1.40× faster |
| Output reuse: expm1 | 8 × 3, float64 | 745.0 | 530.0 | 1.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 2,700.0 | 1.41× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,580.2 | 10,350.2 | 1.41× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,170.0 | 830.0 | 1.41× faster |
| Output reuse: greater | 512 × 3, float64 | 1,170.1 | 830.0 | 1.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,400.0 | 1,700.0 | 1.41× faster |
| Array method: reshape | 3 elements | 271.9 | 192.4 | 1.41× faster |
| empty | 1,024 elements | 239.6 | 169.0 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 4,300.0 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 4,300.0 | 1.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,050.0 | 740.0 | 1.42× faster |
| zeros | 3 elements | 210.9 | 148.6 | 1.42× faster |
| Output reuse: exp | 512 × 3, float64 | 10,300.1 | 7,255.1 | 1.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 439.8 | 308.9 | 1.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 4,200.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| signbit | 1,024 elements | 711.5 | 497.5 | 1.43× faster |
| Output reuse: less | 512 × 3, float64 | 1,175.0 | 820.1 | 1.43× faster |
| Output reuse: trunc | 8 × 3, float64 | 620.0 | 430.0 | 1.44× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,190.0 | 825.0 | 1.44× faster |
| flip | 3 elements | 577.0 | 399.0 | 1.45× faster |
| empty | 3 elements | 210.7 | 145.6 | 1.45× faster |
| multiply | 1,024 elements | 803.1 | 554.5 | 1.45× faster |
| random.seed | seed value | 1,763.5 | 1,216.5 | 1.45× faster |
| Arguments: fromiter count | 512 Python integers | 11,955.1 | 8,200.1 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,300.0 | 1.46× faster |
| float64 | scalar 1,024 | 200.0 | 136.5 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,700.0 | 1,840.0 | 1.47× faster |
| float64 | scalar 3 | 200.5 | 136.5 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 610.0 | 410.0 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 751.8 | 502.6 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 3,200.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,050.5 | 700.0 | 1.50× faster |
| flip | 1,024 elements | 596.0 | 396.0 | 1.51× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,250.1 | 830.1 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,250.0 | 830.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,800.0 | 4,500.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,100.0 | 6,600.0 | 1.53× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 201,020.7 | 131,237.3 | 1.53× faster |
| square | 1,024 elements | 771.0 | 503.0 | 1.53× faster |
| Output reuse: square | 512 × 3, float64 | 1,120.0 | 730.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,300.5 | 6,700.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| iterable | 1,024 elements | 194.0 | 125.5 | 1.55× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,780.0 | 1,150.1 | 1.55× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 715.0 | 460.0 | 1.55× faster |
| integer absolute | 1,024 elements, int64 | 762.8 | 490.6 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 2,600.0 | 1.56× faster |
| Array method: flatten | 3 elements | 295.6 | 189.5 | 1.56× faster |
| Array method: prod | 1,024 elements | 2,165.0 | 1,387.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 4,350.0 | 1.56× faster |
| integer abs | 1,024 elements, int64 | 797.8 | 510.1 | 1.56× faster |
| iterable | 3 elements | 194.0 | 124.0 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 968.3 | 616.4 | 1.57× faster |
| atleast 1d | 3 elements | 379.5 | 241.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.5 | 14,500.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,820.1 | 1,150.0 | 1.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,860.0 | 1,175.1 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| integer multiply | 1,024 elements, int64 | 874.8 | 550.9 | 1.59× faster |
| concatenate | 3 elements | 705.5 | 444.0 | 1.59× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,860.1 | 1,170.0 | 1.59× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 1,100.0 | 1.59× faster |
| nvarray | 1,024 elements | 321.1 | 201.8 | 1.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,290.0 | 810.0 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 1,880.0 | 1,180.0 | 1.59× faster |
| array | 3 elements | 394.6 | 247.4 | 1.59× faster |
| Array method: astype | 1,024 elements | 917.5 | 573.7 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,000.0 | 1.60× faster |
| var | 1,024 elements | 13,747.2 | 8,567.6 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 4,300.0 | 1.60× faster |
| Array method: copy | 3 elements | 290.1 | 180.7 | 1.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 65,150.8 | 40,535.5 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,820.1 | 1,130.0 | 1.61× faster |
| fmax | 3 elements | 497.0 | 308.0 | 1.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,600.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.5 | 2,600.0 | 1.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,590.0 | 1,600.0 | 1.62× faster |
| where(condition): 1d | 8 elements | 520.0 | 320.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.5 | 14,050.5 | 1.63× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,885.2 | 8,530.1 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 4,300.0 | 1.63× faster |
| unique | 1,024 elements | 14,826.2 | 9,105.5 | 1.63× faster |
| reshape | 1,024 elements | 945.5 | 580.0 | 1.63× faster |
| Arguments: astype dtype | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,900.5 | 3,000.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,400.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| subtract | 1,024 elements | 919.1 | 561.6 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,900.5 | 14,600.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,100.0 | 14,100.0 | 1.64× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,825.1 | 1,110.0 | 1.64× faster |
| integer operator.absolute | 1,024 elements, int64 | 842.0 | 511.8 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 7,100.0 | 4,300.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,050.0 | 2,450.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.5 | 2,600.0 | 1.65× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,780.8 | 38,545.5 | 1.65× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,650.0 | 995.1 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.5 | 2,800.0 | 1.66× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,345.0 | 2,610.1 | 1.66× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 297.5 | 178.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,600.0 | 2,750.5 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 7,200.0 | 4,300.0 | 1.67× faster |
| concatenate | 1,024 elements | 1,290.5 | 768.5 | 1.68× faster |
| Arguments: bincount weights | 8 elements | 690.0 | 410.0 | 1.68× faster |
| ptp | 1,024 elements | 3,251.0 | 1,928.5 | 1.69× faster |
| integer operator.subtract | 1,024 elements, int64 | 847.8 | 502.4 | 1.69× faster |
| Output reuse: logical not | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,070.0 | 630.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,500.0 | 1.71× faster |
| Arguments: clip aliases | 512 × 3, float64 | 4,300.1 | 2,515.1 | 1.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,900.1 | 2,280.1 | 1.71× faster |
| frombuffer.writable | 3 elements | 296.0 | 173.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,500.0 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 900.0 | 1.72× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,740.0 | 1,010.0 | 1.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.5 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| integer maximum | 1,024 elements, int64 | 1,002.0 | 579.8 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 5,900.0 | 1.73× faster |
| where(condition): 1d | 512 elements | 1,680.0 | 970.0 | 1.73× faster |
| integer add | 1,024 elements, int64 | 746.5 | 430.8 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,250.5 | 1.73× faster |
| fromiter | 3 elements | 838.5 | 482.5 | 1.74× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,370.0 | 780.0 | 1.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 34,650.5 | 19,695.3 | 1.76× faster |
| Output reuse: tan | 8 × 3, float64 | 810.0 | 460.0 | 1.76× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 75,061.0 | 42,535.6 | 1.76× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 850.0 | 1.76× faster |
| Arguments: take clip | 512 × 3, float64 | 3,390.0 | 1,920.1 | 1.77× faster |
| take | 1,024 elements | 2,566.0 | 1,453.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,600.0 | 2,600.0 | 1.77× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,478.8 | 3,095.7 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 770.0 | 435.0 | 1.77× faster |
| linalg.norm | 1,024 elements | 1,929.1 | 1,089.0 | 1.77× faster |
| Output reuse: sin | 8 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.0 | 900.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| atleast 1d | 1,024 elements | 427.0 | 240.0 | 1.78× faster |
| Output reuse: isinf | 512 × 3, float64 | 1,800.0 | 1,010.0 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,300.5 | 12,500.0 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,400.0 | 1.79× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,350.0 | 12,400.0 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 982.1 | 544.2 | 1.80× faster |
| atleast 2d | 3 elements | 692.5 | 383.5 | 1.81× faster |
| arange | 1,024 elements | 802.9 | 442.3 | 1.82× faster |
| logical or | 1,024 elements | 1,653.0 | 909.8 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,100.0 | 2,800.0 | 1.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 77,221.0 | 42,340.6 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 1,040.1 | 570.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,200.0 | 2,300.0 | 1.83× faster |
| integer negative | 1,024 elements, int64 | 814.4 | 445.4 | 1.83× faster |
| bincount | 3 elements | 410.5 | 224.0 | 1.83× faster |
| empty like | 3 elements | 367.5 | 200.5 | 1.83× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,505.1 | 820.0 | 1.84× faster |
| Arguments: transpose axes | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 3,100.0 | 1.84× faster |
| multiply | 3 elements | 427.1 | 232.0 | 1.84× faster |
| subtract | 3 elements | 467.7 | 254.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,800.0 | 2,600.0 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,270.0 | 1,770.1 | 1.85× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,350.0 | 730.0 | 1.85× faster |
| Output reuse: radians | 8 × 3, float64 | 620.0 | 335.0 | 1.85× faster |
| var | 3 elements | 11,815.2 | 6,380.6 | 1.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 700.0 | 1.86× faster |
| log10 | 3 elements | 442.0 | 238.0 | 1.86× faster |
| rad2deg | 3 elements | 415.6 | 223.6 | 1.86× faster |
| arctan | 3 elements | 423.0 | 227.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 750.0 | 1.87× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,055.1 | 2,700.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,500.0 | 4,000.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,500.0 | 2,400.0 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,750.2 | 7,330.1 | 1.88× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,380.0 | 735.0 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,100.0 | 12,300.0 | 1.88× faster |
| degrees | 3 elements | 421.8 | 224.2 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 850.0 | 1.88× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,660.0 | 880.0 | 1.89× faster |
| hypot | 1,024 elements | 10,746.1 | 5,693.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,800.0 | 12,600.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: cos | 8 × 3, float64 | 775.0 | 410.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,850.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,650.5 | 5,100.0 | 1.89× faster |
| atleast 2d | 1,024 elements | 690.0 | 363.5 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 950.0 | 500.0 | 1.90× faster |
| deg2rad | 3 elements | 421.1 | 221.6 | 1.90× faster |
| radians | 3 elements | 419.6 | 220.2 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,950.0 | 5,200.0 | 1.91× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,400.0 | 730.0 | 1.92× faster |
| where(condition): 2d | 512 × 2 | 5,985.1 | 3,120.1 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.5 | 1,900.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 865.0 | 450.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,600.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.0 | 11,750.0 | 1.92× faster |
| Arguments: transpose axes | 8 × 3, float64 | 790.0 | 410.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| bitwise and | 1,024 elements | 847.5 | 439.4 | 1.93× faster |
| Array method: astype | 3 elements | 390.3 | 201.7 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,400.0 | 10,000.0 | 1.94× faster |
| frombuffer | 3 elements | 342.5 | 176.5 | 1.94× faster |
| bitwise or | 1,024 elements | 766.6 | 394.3 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| Array method: flatten | 1,024 elements | 500.3 | 257.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,535.2 | 787.5 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,560.0 | 800.0 | 1.95× faster |
| fabs | 3 elements | 489.0 | 250.5 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,230.0 | 630.0 | 1.95× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,200.0 | 1.95× faster |
| Output reuse: divide | 8 × 3, float64 | 880.0 | 450.0 | 1.96× faster |
| Output reuse: subtract | 8 × 3, float64 | 880.1 | 450.0 | 1.96× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,565.0 | 800.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,300.0 | 1.96× faster |
| rint | 3 elements | 439.5 | 224.5 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 2,328.0 | 1,188.5 | 1.96× faster |
| fmin | 3 elements | 518.0 | 264.0 | 1.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 4,220.0 | 2,150.0 | 1.96× faster |
| integer pow | 3 elements, int64 | 467.3 | 238.0 | 1.96× faster |
| frombuffer | 1,024 elements | 336.0 | 171.0 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,700.0 | 2,900.0 | 1.97× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,725.1 | 1,890.0 | 1.97× faster |
| operator.xor | 1,024 elements | 808.5 | 409.8 | 1.97× faster |
| bitwise xor | 1,024 elements | 767.5 | 389.0 | 1.97× faster |
| sinh | 3 elements | 478.5 | 242.5 | 1.97× faster |
| Array protocol: unpickle | 3 int64 elements | 5,180.3 | 2,623.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,050.5 | 10,650.0 | 1.98× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 506.0 | 255.5 | 1.98× faster |
| logical xor | 3 elements | 438.1 | 221.2 | 1.98× faster |
| Output reuse: negative | 512 × 3, float64 | 1,010.1 | 510.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 10,800.0 | 1.98× faster |
| log2 | 3 elements | 452.0 | 227.0 | 1.99× faster |
| integer divide | 1,024 elements, int64 | 2,637.9 | 1,323.8 | 1.99× faster |
| integer power | 1,024 elements, int64 | 2,373.2 | 1,190.0 | 1.99× faster |
| log1p | 3 elements | 477.0 | 239.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,200.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 550.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 750.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 850.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| Arguments: take clip | 8 × 3, float64 | 1,560.0 | 780.0 | 2.00× faster |
| arange | 3 elements | 472.5 | 236.2 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,850.5 | 12,400.0 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 460.2 | 229.2 | 2.01× faster |
| normalize | 1,024 elements | 3,660.8 | 1,823.0 | 2.01× faster |
| logical or | 3 elements | 435.9 | 217.0 | 2.01× faster |
| Output reuse: invert | 512 × 3, int64 | 1,085.0 | 540.0 | 2.01× faster |
| true divide | 3 elements | 443.2 | 220.4 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,067.2 | 528.5 | 2.02× faster |
| ndim | 1,024 elements | 305.0 | 151.0 | 2.02× faster |
| expm1 | 3 elements | 490.0 | 242.5 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,200.5 | 9,500.0 | 2.02× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,164.7 | 4,039.1 | 2.02× faster |
| add | 3 elements | 485.4 | 240.0 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 459.6 | 227.1 | 2.02× faster |
| divide | 3 elements | 423.7 | 209.1 | 2.03× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,540.0 | 760.0 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 710.0 | 350.0 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,701.0 | 10,200.5 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 614.0 | 302.5 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,500.0 | 9,600.5 | 2.03× faster |
| Output reuse: ceil | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,601.0 | 11,600.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,550.5 | 10,100.0 | 2.03× faster |
| Output reuse: add | 512 × 3, float64 | 1,510.0 | 740.0 | 2.04× faster |
| isscalar | 1,024 elements | 834.5 | 408.5 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.5 | 2,200.0 | 2.05× faster |
| log | 3 elements | 487.0 | 238.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,600.5 | 12,001.0 | 2.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 471.9 | 230.2 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,500.0 | 10,000.0 | 2.05× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,410.1 | 6,530.1 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 467.3 | 227.4 | 2.05× faster |
| fmin.different | 3 elements | 433.0 | 210.0 | 2.06× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.5 | 2,300.0 | 2.07× faster |
| size | 1,024 elements | 342.0 | 165.5 | 2.07× faster |
| Output reuse: multiply | 8 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| signbit | 3 elements | 472.0 | 228.0 | 2.07× faster |
| integer negative | 3 elements, int64 | 435.7 | 210.3 | 2.07× faster |
| size | 3 elements | 342.0 | 165.0 | 2.07× faster |
| integer true divide | 1,024 elements, int64 | 2,740.7 | 1,321.1 | 2.07× faster |
| sin out | 8 elements | 540.0 | 260.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,600.0 | 5,100.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,550.0 | 2.08× faster |
| operator.divmod | 3 elements | 1,084.2 | 521.0 | 2.08× faster |
| vector norm: ord=1, axis=0 | 512 elements | 3,020.0 | 1,450.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,400.0 | 2.08× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 980.0 | 470.0 | 2.09× faster |
| isnan | 3 elements | 488.0 | 234.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.5 | 11,300.0 | 2.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: add | 8 × 3, float64 | 900.0 | 430.0 | 2.09× faster |
| isinf | 3 elements | 482.0 | 230.0 | 2.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 36,150.5 | 17,250.2 | 2.10× faster |
| Output reuse: sqrt | 8 × 3, float64 | 610.0 | 290.1 | 2.10× faster |
| Output reuse: signbit | 8 × 3, float64 | 610.0 | 290.1 | 2.10× faster |
| Output reuse: floor | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| Output reuse: rint | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,100.5 | 4,800.0 | 2.10× faster |
| matmul | 1,024 elements | 1,015.1 | 482.2 | 2.11× faster |
| ndim | 3 elements | 318.0 | 151.0 | 2.11× faster |
| exp | 3 elements | 488.0 | 231.5 | 2.11× faster |
| diagonal | 1 × 3 | 969.0 | 459.5 | 2.11× faster |
| 2D vector addition | pre-existing rows | 476.3 | 225.8 | 2.11× faster |
| Output reuse: stack | 512 × 3, float64 | 9,250.1 | 4,385.1 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| arctan2 | 3 elements | 525.7 | 248.9 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,401.0 | 12,000.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.5 | 2,500.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,400.0 | 11,500.0 | 2.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 36,800.5 | 17,340.3 | 2.12× faster |
| 3D vector addition | pre-existing rows | 481.6 | 226.7 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| Array method: copy | 1,024 elements | 524.7 | 246.5 | 2.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,305.1 | 2,490.0 | 2.13× faster |
| dot | 1,024 elements | 790.7 | 370.9 | 2.13× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 750.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,700.0 | 2,200.0 | 2.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,640.1 | 2,635.0 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,700.0 | 12,000.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: abs | 8 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,150.0 | 1,000.0 | 2.15× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 710.0 | 330.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,200.0 | 5,200.0 | 2.15× faster |
| Output reuse: abs | 512 × 3, float64 | 1,110.0 | 515.0 | 2.16× faster |
| right shift | 3 elements | 440.9 | 204.5 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| in-place power | 1,024 elements | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,650.0 | 11,801.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 2,300.0 | 2.17× faster |
| integer less equal | 3 elements, int64 | 452.2 | 208.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,801.0 | 2,200.0 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 407.0 | 186.5 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,700.0 | 2,150.0 | 2.19× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,700.0 | 1,235.1 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.5 | 2.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,500.0 | 4,800.0 | 2.19× faster |
| Arguments: round decimals | 8 × 3, float64 | 3,260.1 | 1,490.1 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,600.0 | 2.19× faster |
| maximum | 3 elements | 437.0 | 199.0 | 2.20× faster |
| integer power | 3 elements, int64 | 459.7 | 209.2 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 21,155.2 | 9,600.1 | 2.20× faster |
| interp.periodic | 1,024 elements | 39,233.5 | 17,797.7 | 2.20× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 970.0 | 440.0 | 2.20× faster |
| invert | 1,024 elements | 694.3 | 314.8 | 2.21× faster |
| integer operator.power | 1,024 elements, int64 | 2,716.0 | 1,231.4 | 2.21× faster |
| minimum | 3 elements | 437.7 | 198.2 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,100.5 | 9,100.0 | 2.21× faster |
| integer greater | 3 elements, int64 | 453.7 | 205.4 | 2.21× faster |
| empty like | 1,024 elements | 427.5 | 193.5 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.5 | 1,900.0 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 458.5 | 207.3 | 2.21× faster |
| Array method: all | 1,024 elements | 1,623.1 | 732.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| integer operator.add | 1,024 elements, int64 | 862.4 | 388.8 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: isfinite | 8 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| hypot | 3 elements | 478.8 | 215.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| column stack | 1,024 elements | 3,356.5 | 1,505.5 | 2.23× faster |
| clip | 1,024 elements | 3,562.7 | 1,597.3 | 2.23× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.5 | 650.0 | 2.23× faster |
| 2D vector component-wise division | pre-existing rows | 453.2 | 202.9 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 2,500.5 | 2.24× faster |
| integer floor divide | 3 elements, int64 | 462.3 | 206.4 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,450.5 | 12,200.5 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,080.0 | 480.0 | 2.25× faster |
| abs | 1,024 elements | 733.4 | 324.7 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| Output reuse: isinf | 8 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| Array protocol: pickle | 3 int64 elements | 7,636.9 | 3,378.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,300.0 | 2.26× faster |
| arcsin | 3 elements | 499.0 | 220.5 | 2.26× faster |
| integer divmod | 3 elements, int64 | 1,144.4 | 505.3 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 447.2 | 197.3 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,100.5 | 11,500.0 | 2.27× faster |
| squared length | 1,024 elements | 874.3 | 385.2 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,500.0 | 12,101.0 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,200.0 | 2.27× faster |
| isscalar | 3 elements | 910.5 | 400.5 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 798.3 | 350.8 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,500.5 | 9,000.5 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 700.5 | 2.28× faster |
| integer equal | 3 elements, int64 | 446.8 | 195.6 | 2.28× faster |
| negative | 1,024 elements | 714.8 | 312.9 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 8,700.0 | 2.29× faster |
| bitwise and | 3 elements | 461.4 | 201.4 | 2.29× faster |
| bitwise xor | 3 elements | 427.5 | 186.5 | 2.29× faster |
| less | 3 elements | 439.7 | 191.7 | 2.29× faster |
| bitwise or | 3 elements | 424.2 | 184.9 | 2.29× faster |
| integer less | 3 elements, int64 | 448.3 | 195.4 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,450.5 | 1,500.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,300.0 | 2,300.0 | 2.30× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,040.0 | 450.1 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,250.0 | 2.31× faster |
| Output reuse: isnan | 8 × 3, float64 | 625.0 | 270.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,900.0 | 2.32× faster |
| left shift | 3 elements | 430.5 | 185.8 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 2,200.0 | 2.32× faster |
| Arguments: tobytes order | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| not equal | 3 elements | 443.7 | 191.3 | 2.32× faster |
| integer add | 3 elements, int64 | 436.1 | 187.8 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,500.0 | 3,650.0 | 2.33× faster |
| arcsinh | 3 elements | 578.5 | 248.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,100.0 | 9,900.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| amin | 1,024 elements | 2,181.5 | 933.1 | 2.34× faster |
| integer mod | 3 elements, int64 | 469.5 | 200.6 | 2.34× faster |
| sign | 3 elements | 426.0 | 182.0 | 2.34× faster |
| integer mod | 1,024 elements, int64 | 8,336.7 | 3,560.4 | 2.34× faster |
| integer subtract | 3 elements, int64 | 438.5 | 187.2 | 2.34× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,430.1 | 1,890.1 | 2.34× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,300.0 | 2.35× faster |
| integer operator.less equal | 3 elements, int64 | 538.4 | 229.3 | 2.35× faster |
| bitwise not | 1,024 elements | 685.5 | 291.6 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,000.5 | 10,200.5 | 2.35× faster |
| operator.matmul | 1,024 elements | 913.0 | 388.0 | 2.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 41,080.5 | 17,450.3 | 2.35× faster |
| logical and | 3 elements | 448.7 | 190.6 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 2,500.0 | 2.36× faster |
| sqrt out | 8 elements | 520.0 | 220.0 | 2.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,080.0 | 880.0 | 2.36× faster |
| integer multiply | 3 elements, int64 | 452.4 | 191.1 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,150.5 | 8,501.0 | 2.37× faster |
| diagonal | 32 × 32 | 1,079.0 | 455.0 | 2.37× faster |
| ceil | 3 elements | 441.3 | 185.9 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 950.0 | 400.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,400.0 | 2.38× faster |
| sin | 3 elements | 425.6 | 179.1 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 9,800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,450.0 | 1,450.0 | 2.38× faster |
| tan | 3 elements | 459.3 | 192.9 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,100.0 | 3,400.0 | 2.38× faster |
| absolute | 1,024 elements | 730.7 | 306.4 | 2.38× faster |
| array split | 1,024 elements | 10,007.1 | 4,192.6 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.5 | 2,300.0 | 2.39× faster |
| invert | 3 elements | 414.8 | 173.2 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,600.0 | 4,000.0 | 2.40× faster |
| integer not equal | 3 elements, int64 | 475.5 | 197.4 | 2.41× faster |
| bitwise invert | 1,024 elements | 760.2 | 315.5 | 2.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,870.0 | 1,190.1 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| floor | 3 elements | 448.1 | 185.5 | 2.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,700.0 | 3,600.0 | 2.42× faster |
| cos | 3 elements | 431.4 | 178.5 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,600.0 | 3,550.5 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,000.0 | 3,300.0 | 2.42× faster |
| result type | 3 elements | 277.7 | 114.5 | 2.43× faster |
| arccos | 3 elements | 423.5 | 174.6 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| integer remainder | 1,024 elements, int64 | 8,377.3 | 3,443.8 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| less equal | 3 elements | 464.9 | 190.9 | 2.44× faster |
| integer maximum | 3 elements, int64 | 480.1 | 196.9 | 2.44× faster |
| logical not | 3 elements | 424.6 | 173.9 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| isfinite | 3 elements | 555.0 | 227.0 | 2.44× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 980.0 | 400.0 | 2.45× faster |
| integer remainder | 3 elements, int64 | 490.5 | 200.1 | 2.45× faster |
| sqrt | 3 elements | 409.4 | 167.0 | 2.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,550.5 | 10,000.0 | 2.46× faster |
| positive | 3 elements | 416.5 | 169.4 | 2.46× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,205.0 | 490.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| greater | 3 elements | 612.2 | 247.8 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| bitwise invert | 3 elements | 460.6 | 186.3 | 2.47× faster |
| in-place mod | 1,024 elements | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.5 | 4,000.0 | 2.48× faster |
| result type | 1,024 elements | 276.6 | 111.4 | 2.48× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 770.0 | 310.0 | 2.48× faster |
| copy | 1,024 elements | 866.0 | 347.5 | 2.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,600.0 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,125.0 | 1,250.0 | 2.50× faster |
| Output reuse: take | 8 × 3, float64 | 2,300.0 | 920.0 | 2.50× faster |
| bitwise not | 3 elements | 448.7 | 179.4 | 2.50× faster |
| isneginf | 1,024 elements | 2,221.0 | 888.0 | 2.50× faster |
| transpose | 16 × 64 | 523.5 | 208.5 | 2.51× faster |
| integer abs | 3 elements, int64 | 446.1 | 177.6 | 2.51× faster |
| where | 1,024 elements | 1,801.1 | 715.9 | 2.52× faster |
| cumprod | 1,024 elements | 5,710.1 | 2,264.8 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 848.5 | 336.5 | 2.52× faster |
| nonzero | 1,024 elements | 3,336.5 | 1,322.5 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,770.1 | 2,680.1 | 2.53× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,150.0 | 850.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| integer absolute | 3 elements, int64 | 435.5 | 171.8 | 2.53× faster |
| integer minimum | 3 elements, int64 | 454.3 | 179.2 | 2.54× faster |
| prod | 1,024 elements | 3,224.5 | 1,271.5 | 2.54× faster |
| shape | 3 elements | 314.5 | 124.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| column stack | 3 elements | 2,091.5 | 820.0 | 2.55× faster |
| nonzero | 3 elements | 750.0 | 294.0 | 2.55× faster |
| bool | scalar 3 | 307.5 | 120.5 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 14,300.0 | 5,600.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.5 | 1,800.0 | 2.56× faster |
| operator.left shift | 3 elements | 494.4 | 193.2 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 805.6 | 313.8 | 2.57× faster |
| inner | 1,024 elements | 1,046.0 | 407.0 | 2.57× faster |
| array equal | 1,024 elements | 1,978.0 | 769.5 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 594.9 | 231.2 | 2.57× faster |
| Output reuse: fabs | 8 × 3, float64 | 670.1 | 260.0 | 2.58× faster |
| amax | 1,024 elements | 2,473.8 | 959.5 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 890.0 | 345.0 | 2.58× faster |
| operator.right shift | 3 elements | 495.6 | 192.1 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,450.5 | 2,500.0 | 2.58× faster |
| copysign | 1,024 elements | 1,379.0 | 533.5 | 2.58× faster |
| Output reuse: hypot | 8 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| integer divmod | 1,024 elements, int64 | 9,720.1 | 3,756.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.5 | 2,200.0 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| integer positive | 3 elements, int64 | 507.6 | 195.2 | 2.60× faster |
| split | 1,024 elements | 11,253.7 | 4,325.6 | 2.60× faster |
| operator.divmod | 1,024 elements | 9,859.6 | 3,787.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| integer operator.less | 3 elements, int64 | 524.1 | 200.6 | 2.61× faster |
| integer operator.greater equal | 3 elements, int64 | 571.3 | 218.5 | 2.61× faster |
| 3D vector absolute value | pre-existing rows | 420.6 | 160.8 | 2.62× faster |
| 2D vector absolute value | pre-existing rows | 418.7 | 160.0 | 2.62× faster |
| unravel index | 3 elements | 898.0 | 343.0 | 2.62× faster |
| integer operator.greater | 3 elements, int64 | 599.7 | 228.7 | 2.62× faster |
| equal | 3 elements | 514.6 | 196.2 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.5 | 2,000.0 | 2.63× faster |
| integer operator.remainder | 1,024 elements, int64 | 9,095.2 | 3,462.8 | 2.63× faster |
| divmod | 3 elements | 1,057.8 | 402.6 | 2.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,900.0 | 3,000.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,501.0 | 9,300.0 | 2.63× faster |
| in-place floor divide | 1,024 elements | 2,900.0 | 1,100.0 | 2.64× faster |
| random.randint | 1,024 elements | 15,750.2 | 5,963.1 | 2.64× faster |
| abs | 3 elements | 422.5 | 159.8 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,850.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,650.5 | 9,300.0 | 2.65× faster |
| operator.floordiv | 3 elements | 519.7 | 195.8 | 2.65× faster |
| integer operator.equal | 3 elements, int64 | 534.3 | 201.3 | 2.65× faster |
| integer operator.remainder | 3 elements, int64 | 554.2 | 208.3 | 2.66× faster |
| vstack | 1,024 elements | 3,243.5 | 1,217.0 | 2.67× faster |
| operator.xor | 3 elements | 505.6 | 189.7 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place power | 3 elements | 800.0 | 300.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,601.0 | 2,100.0 | 2.67× faster |
| nanmin | 1,024 elements, finite/NaN | 3,825.1 | 1,434.0 | 2.67× faster |
| absolute | 3 elements | 425.1 | 159.3 | 2.67× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,190.0 | 820.0 | 2.67× faster |
| array split | 3 elements | 8,926.6 | 3,338.5 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D vector unary plus | pre-existing rows | 436.1 | 162.3 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,300.5 | 9,400.0 | 2.69× faster |
| integer operator.power | 3 elements, int64 | 565.5 | 210.1 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,850.0 | 1,800.0 | 2.69× faster |
| integer operator.true divide | 1,024 elements, int64 | 3,763.3 | 1,395.9 | 2.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,150.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 1,500.0 | 2.70× faster |
| integer operator.invert | 3 elements, int64 | 527.6 | 195.3 | 2.70× faster |
| 3D vector unary plus | pre-existing rows | 438.8 | 162.4 | 2.70× faster |
| integer operator.multiply | 3 elements, int64 | 508.6 | 188.2 | 2.70× faster |
| array equiv | 1,024 elements | 2,534.5 | 937.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| integer operator.subtract | 3 elements, int64 | 504.6 | 186.3 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,000.0 | 3,300.0 | 2.73× faster |
| Output reuse: maximum | 8 × 3, float64 | 900.0 | 330.0 | 2.73× faster |
| Output reuse: invert | 8 × 3, int64 | 600.0 | 220.0 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.5 | 6,950.5 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,000.5 | 9,500.0 | 2.74× faster |
| nanmax | 1,024 elements, finite/NaN | 3,803.1 | 1,389.5 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,950.5 | 4,000.0 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,700.0 | 7,550.5 | 2.74× faster |
| Output reuse: minimum | 8 × 3, float64 | 905.0 | 330.0 | 2.74× faster |
| squared distance | 1,024 elements | 2,491.1 | 907.3 | 2.75× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 830.0 | 2.75× faster |
| flatnonzero | 1,024 elements | 3,991.6 | 1,453.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: left shift | 8 × 3, int64 | 990.0 | 360.0 | 2.75× faster |
| Output reuse: right shift | 8 × 3, int64 | 990.0 | 360.0 | 2.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,805.1 | 1,380.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,700.0 | 7,500.0 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 5,250.5 | 1,900.0 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 650.0 | 2.77× faster |
| Array method: prod | 3 elements | 910.0 | 327.5 | 2.78× faster |
| Output reuse: take | 512 × 3, float64 | 4,835.1 | 1,740.0 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 514.8 | 185.1 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,900.0 | 3,200.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,350.0 | 3,000.0 | 2.78× faster |
| integer operator.bitwise or | 3 elements, int64 | 556.2 | 199.7 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| bool | scalar 1,024 | 338.0 | 121.0 | 2.79× faster |
| transpose | 1 × 3 | 529.0 | 189.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,600.0 | 2,000.0 | 2.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,150.1 | 410.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,200.5 | 2,200.0 | 2.82× faster |
| integer operator.absolute | 3 elements, int64 | 509.1 | 180.6 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,580.0 | 560.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.5 | 1,400.0 | 2.82× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,275.0 | 1,160.0 | 2.82× faster |
| shape | 1,024 elements | 353.5 | 125.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: fmin | 8 × 3, float64 | 910.0 | 320.0 | 2.84× faster |
| integer operator.add | 3 elements, int64 | 518.9 | 182.4 | 2.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| Arguments: index range | 512 × 3, float64 | 28,775.4 | 10,100.1 | 2.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| Array method: max | 3 elements | 681.4 | 238.8 | 2.85× faster |
| Array method: sum | 1,024 elements | 982.3 | 344.2 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,650.0 | 9,300.0 | 2.87× faster |
| Output reuse: copysign | 8 × 3, float64 | 860.0 | 300.0 | 2.87× faster |
| Output reuse: fmax | 8 × 3, float64 | 890.0 | 310.0 | 2.87× faster |
| greater equal | 3 elements | 592.7 | 206.1 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,900.0 | 6,901.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 900.0 | 310.0 | 2.90× faster |
| around.decimals | 3 elements | 3,452.5 | 1,188.5 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,650.0 | 1,600.0 | 2.91× faster |
| split | 3 elements | 10,088.6 | 3,469.0 | 2.91× faster |
| diag | 3 elements | 1,333.5 | 458.5 | 2.91× faster |
| Array method: min | 3 elements | 689.2 | 236.4 | 2.92× faster |
| integer operator.not equal | 3 elements, int64 | 607.9 | 208.4 | 2.92× faster |
| round.decimals | 3 elements | 3,353.0 | 1,148.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,901.0 | 9,200.0 | 2.92× faster |
| random.rand | 3 elements | 893.0 | 305.0 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,400.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 880.0 | 300.0 | 2.93× faster |
| integer true divide | 3 elements, int64 | 965.3 | 329.0 | 2.93× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,530.0 | 1,200.0 | 2.94× faster |
| Output reuse: left shift | 512 × 3, int64 | 2,210.0 | 750.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,000.0 | 9,500.0 | 2.95× faster |
| negative | 3 elements | 467.5 | 158.6 | 2.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| integer divide | 3 elements, int64 | 958.4 | 324.8 | 2.95× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,175.0 | 735.0 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,350.0 | 2.96× faster |
| Output reuse: less equal | 8 × 3, float64 | 890.0 | 300.1 | 2.97× faster |
| Output reuse: greater | 8 × 3, float64 | 890.0 | 300.0 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,650.0 | 1,900.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,200.5 | 9,100.0 | 2.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,500.0 | 500.0 | 3.00× faster |
| in-place mod | 3 elements | 1,500.0 | 500.0 | 3.00× faster |
| operator.floordiv | 1,024 elements | 8,264.5 | 2,751.8 | 3.00× faster |
| integer operator.negative | 3 elements, int64 | 534.0 | 177.0 | 3.02× faster |
| int64 | scalar 1,024 | 372.0 | 123.0 | 3.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,750.5 | 1,900.0 | 3.03× faster |
| diag | 32 elements | 1,698.5 | 561.0 | 3.03× faster |
| 3D vector negation | pre-existing rows | 468.9 | 154.3 | 3.04× faster |
| integer floor divide | 1,024 elements, int64 | 8,388.9 | 2,756.1 | 3.04× faster |
| integer positive | 1,024 elements, int64 | 793.9 | 260.4 | 3.05× faster |
| interp | 3 elements | 982.5 | 322.0 | 3.05× faster |
| eye | 2 × 2 | 1,418.0 | 464.0 | 3.06× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,365.0 | 1,100.0 | 3.06× faster |
| interp.unordered | 3 elements | 1,022.5 | 333.5 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,300.0 | 750.0 | 3.07× faster |
| vstack | 3 elements | 2,524.0 | 823.0 | 3.07× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,123.9 | 366.2 | 3.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.5 | 1,400.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| count nonzero | 3 elements | 417.0 | 135.5 | 3.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 7,940.1 | 2,580.0 | 3.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,605.1 | 1,490.1 | 3.09× faster |
| 2D vector negation | pre-existing rows | 475.9 | 153.7 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.5 | 1,500.0 | 3.10× faster |
| Output reuse: not equal | 8 × 3, float64 | 870.0 | 280.0 | 3.11× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| Output reuse: round | 8 × 3, float64 | 1,590.0 | 510.0 | 3.12× faster |
| Output reuse: vecdot | 512 × 3, float64 | 11,595.1 | 3,690.1 | 3.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,152.5 | 10,845.2 | 3.15× faster |
| fliplr | 1,024 elements | 480.5 | 152.5 | 3.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 790.0 | 250.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| integer operator.true divide | 3 elements, int64 | 1,041.8 | 327.2 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 1,350.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,350.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 5,100.0 | 1,600.0 | 3.19× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| int64 | scalar 3 | 376.0 | 117.5 | 3.20× faster |
| intp | scalar 3 | 376.5 | 117.5 | 3.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 1,200.0 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| degrees | 1,024 elements | 1,866.0 | 578.5 | 3.23× faster |
| fliplr | 3 elements | 482.5 | 149.5 | 3.23× faster |
| integer operator.positive | 1,024 elements, int64 | 815.2 | 252.2 | 3.23× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,950.1 | 1,840.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| Arguments: reshape copy | 512 × 3, float64 | 2,300.0 | 710.0 | 3.24× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,820.1 | 870.0 | 3.24× faster |
| Array method: any | 3 elements | 1,543.0 | 476.0 | 3.24× faster |
| isposinf | 1,024 elements | 2,735.5 | 843.5 | 3.24× faster |
| intp | scalar 1,024 | 379.5 | 117.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,600.5 | 4,500.0 | 3.24× faster |
| reshape | 3 elements | 1,005.0 | 309.5 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| rad2deg | 1,024 elements | 1,875.0 | 576.3 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,350.0 | 3.26× faster |
| Output reuse: greater equal | 8 × 3, float64 | 880.1 | 270.0 | 3.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,860.1 | 565.0 | 3.29× faster |
| Output reuse: less | 8 × 3, float64 | 890.0 | 270.0 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| diff | 1,024 elements | 3,521.6 | 1,066.0 | 3.30× faster |
| sort | 3 elements, non-monotonic | 1,048.0 | 317.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,950.0 | 2,100.0 | 3.31× faster |
| flatnonzero | 3 elements | 1,304.0 | 392.5 | 3.32× faster |
| Arguments: interp period | 512 elements | 24,625.4 | 7,400.1 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,900.0 | 570.0 | 3.33× faster |
| Array protocol: iter | 1,024 int64 elements | 35,175.5 | 10,515.1 | 3.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,300.0 | 3.35× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,400.0 | 4,300.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,100.0 | 4,200.0 | 3.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,350.0 | 700.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,050.5 | 1,200.0 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 763.2 | 226.0 | 3.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,085.1 | 1,200.0 | 3.40× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.5 | 1,500.0 | 3.43× faster |
| stack | 1,024 elements | 3,859.7 | 1,121.1 | 3.44× faster |
| count nonzero | 1,024 elements | 932.0 | 270.5 | 3.45× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,620.0 | 470.1 | 3.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,600.1 | 750.0 | 3.47× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,980.0 | 570.0 | 3.47× faster |
| eye | 32 × 32 | 1,852.5 | 532.0 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,530.0 | 1,010.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,750.5 | 500.0 | 3.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,700.0 | 3,900.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,350.0 | 3,800.0 | 3.51× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,100.0 | 4,000.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| array equiv | 3 elements | 2,052.0 | 578.5 | 3.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,880.0 | 1,370.0 | 3.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,400.0 | 3.57× faster |
| searchsorted | 1,024 elements | 14,511.2 | 4,056.1 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,810.1 | 1,340.0 | 3.59× faster |
| broadcast arrays | 3 elements | 1,692.5 | 471.0 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| in-place left shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,700.0 | 3,800.0 | 3.61× faster |
| trace | 1 × 3 | 1,509.0 | 415.5 | 3.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,330.0 | 640.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,500.0 | 3,700.0 | 3.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,650.5 | 4,000.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 3,900.5 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| frombuffer.offset | 1,024 elements | 712.5 | 194.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,600.0 | 3,700.0 | 3.68× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,234.3 | 335.4 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,550.0 | 3,950.5 | 3.68× faster |
| Output reuse: clip | 8 × 3, float64 | 2,840.1 | 770.0 | 3.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| Output reuse: positive | 512 × 3, float64 | 1,330.0 | 360.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| trace | 32 × 32 | 1,544.5 | 416.0 | 3.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,550.0 | 950.0 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,154.6 | 308.2 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,900.0 | 2,100.5 | 3.76× faster |
| frombuffer.offset | 3 elements | 731.0 | 194.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,600.0 | 3,600.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 900.0 | 3.78× faster |
| stack | 3 elements | 2,786.2 | 736.0 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,200.8 | 316.2 | 3.80× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,206.7 | 317.7 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,197.4 | 314.7 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,050.0 | 3.81× faster |
| distance | 1,024 elements | 3,056.8 | 802.2 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| copy | 3 elements | 994.0 | 259.5 | 3.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,600.0 | 3.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,100.0 | 2,100.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,750.5 | 3,300.0 | 3.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,860.0 | 1,255.0 | 3.87× faster |
| cumsum | 1,024 elements | 5,151.1 | 1,328.5 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,300.0 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,910.0 | 750.0 | 3.88× faster |
| array equal | 3 elements | 1,524.0 | 392.5 | 3.88× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,515.0 | 390.1 | 3.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| positive | 1,024 elements | 948.6 | 242.8 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,650.5 | 4,000.0 | 3.91× faster |
| full | 1,024 elements | 1,245.0 | 318.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.5 | 3,600.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,700.0 | 4,000.0 | 3.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,400.5 | 3,400.0 | 3.94× faster |
| Output reuse: radians | 512 × 3, float64 | 2,840.1 | 720.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,100.0 | 3,300.0 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,500.0 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 4,000.0 | 3.98× faster |
| full like | 1,024 elements | 1,454.0 | 365.5 | 3.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,240.0 | 1,060.1 | 4.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 15,200.0 | 3,800.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 4,000.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| ravel multi index | 3 elements | 1,131.0 | 282.0 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 11,595.2 | 2,880.1 | 4.03× faster |
| matmul | 3 elements | 947.8 | 235.4 | 4.03× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,470.0 | 365.0 | 4.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 4,190.0 | 1,040.0 | 4.03× faster |
| Array method: sum | 3 elements | 680.5 | 168.3 | 4.04× faster |
| outer | 1,024 elements | 13,802.7 | 3,406.5 | 4.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 4,180.1 | 1,030.1 | 4.06× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,264.5 | 310.6 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,450.0 | 3,300.0 | 4.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| rollaxis | 16 × 64 | 888.5 | 216.5 | 4.10× faster |
| Output reuse: stack | 8 × 3, float64 | 3,625.1 | 880.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,850.0 | 3,600.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.5 | 800.0 | 4.13× faster |
| broadcast arrays | 1,024 elements | 1,789.5 | 433.5 | 4.13× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 750.0 | 4.13× faster |
| Arguments: searchsorted right | 512 elements | 1,490.0 | 360.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,950.5 | 3,600.0 | 4.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,300.0 | 4.15× faster |
| broadcast shapes | 3 elements | 1,584.0 | 380.5 | 4.16× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,885.1 | 1,170.0 | 4.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,930.0 | 1,180.0 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,050.5 | 3,600.0 | 4.18× faster |
| rollaxis | 1 × 3 | 909.5 | 217.5 | 4.18× faster |
| broadcast shapes | 1,024 elements | 1,592.0 | 380.5 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| diff | 3 elements | 2,804.0 | 669.0 | 4.19× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,100.0 | 500.0 | 4.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,300.0 | 3,400.0 | 4.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 792.0 | 188.2 | 4.21× faster |
| vecdot | 3 elements | 759.5 | 180.0 | 4.22× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 8,915.1 | 2,100.0 | 4.25× faster |
| Arguments: diff order axis | 512 × 3, float64 | 14,165.2 | 3,335.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,400.5 | 800.0 | 4.25× faster |
| 2D vector subtraction | existing row, tuple as left operand | 804.2 | 188.9 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.5 | 3,500.0 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,200.0 | 750.0 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.5 | 3,000.0 | 4.27× faster |
| where | 3 elements | 958.7 | 224.4 | 4.27× faster |
| ix  | 3 elements | 3,350.0 | 783.1 | 4.28× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 778.4 | 181.8 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.5 | 700.0 | 4.29× faster |
| 3D vector addition | existing row, tuple as left operand | 822.3 | 191.7 | 4.29× faster |
| moveaxis | 1 × 3 | 3,719.1 | 866.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 1,300.0 | 4.31× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,105.0 | 720.0 | 4.31× faster |
| repeat | 3 elements | 1,204.0 | 279.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| in-place bitwise or | 3 elements | 1,300.0 | 300.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,500.5 | 1,500.0 | 4.33× faster |
| moveaxis | 16 × 64 | 3,899.6 | 899.0 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 832.3 | 191.7 | 4.34× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 796.8 | 183.3 | 4.35× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,550.1 | 355.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,580.0 | 360.0 | 4.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,201.0 | 3,000.0 | 4.40× faster |
| integer operator.matmul | 3 elements, int64 | 931.5 | 210.6 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.5 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.5 | 700.0 | 4.43× faster |
| 2D vector addition | existing row, tuple as left operand | 835.5 | 187.7 | 4.45× faster |
| linspace: dtype=int64 | 512 samples | 8,685.1 | 1,950.0 | 4.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,350.0 | 1,200.0 | 4.46× faster |
| Array method: any | 1,024 elements | 2,140.5 | 479.5 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,500.0 | 4.47× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 11,750.1 | 2,630.0 | 4.47× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,610.0 | 360.0 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,480.2 | 2,340.0 | 4.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,270.1 | 730.0 | 4.48× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,290.1 | 510.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| in-place bitwise and | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| in-place bitwise xor | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,650.5 | 1,700.0 | 4.50× faster |
| full like | 3 elements | 1,148.5 | 253.5 | 4.53× faster |
| identity | 2 × 2 | 2,705.0 | 597.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 750.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| ones | 1,024 elements | 1,324.8 | 290.1 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,191.4 | 260.0 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.5 | 600.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,000.0 | 1,300.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,700.0 | 800.0 | 4.62× faster |
| 2D vector cross product | pre-existing rows | 523.5 | 113.0 | 4.63× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,220.1 | 910.0 | 4.64× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,820.3 | 3,410.1 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,950.0 | 850.0 | 4.65× faster |
| Arguments: var ddof | 512 × 3, float64 | 40,470.6 | 8,705.1 | 4.65× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,725.1 | 1,660.0 | 4.65× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,216.5 | 261.4 | 4.65× faster |
| Output reuse: sum | 512 × 3, float64 | 10,470.1 | 2,245.0 | 4.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| in-place bitwise and | 3 elements | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,600.5 | 1,200.0 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 877.1 | 187.8 | 4.67× faster |
| 2D vector addition | existing row, tuple as right operand | 896.9 | 191.9 | 4.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,245.0 | 266.3 | 4.68× faster |
| Arguments: searchsorted right | 8 elements | 1,450.1 | 310.1 | 4.68× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,248.9 | 267.0 | 4.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,640.0 | 990.0 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,000.0 | 4.70× faster |
| all | 1,024 elements | 3,778.7 | 802.4 | 4.71× faster |
| indices | 32 × 32 | 4,253.1 | 902.5 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.5 | 700.0 | 4.71× faster |
| interp.unordered | 1,024 elements | 62,203.3 | 13,192.2 | 4.72× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,535.0 | 960.0 | 4.72× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,255.4 | 265.7 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,800.0 | 800.0 | 4.75× faster |
| in-place bitwise or | 1,024 elements | 1,900.0 | 400.0 | 4.75× faster |
| take | 3 elements | 1,253.0 | 263.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.5 | 1,400.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.5 | 700.0 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.5 | 700.0 | 4.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| ix  | 1,024 elements | 4,188.1 | 869.8 | 4.82× faster |
| radians | 1,024 elements | 1,863.9 | 387.0 | 4.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 36,415.5 | 7,560.1 | 4.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,211.9 | 251.4 | 4.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,233.4 | 255.5 | 4.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,311.7 | 271.4 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,600.0 | 5,500.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 650.0 | 4.85× faster |
| deg2rad | 1,024 elements | 1,852.4 | 382.1 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 911.4 | 187.3 | 4.87× faster |
| hstack | 1,024 elements | 3,019.8 | 619.9 | 4.87× faster |
| 2D vector subtraction | existing row, tuple as right operand | 885.9 | 181.6 | 4.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| Arguments: prod dtype | 8 × 3, float64 | 3,045.0 | 620.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as right operand | 916.5 | 186.5 | 4.91× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| unique: return index | 512 elements | 14,555.2 | 2,960.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| unique: return counts | 512 elements | 15,225.2 | 3,090.1 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 920.5 | 186.5 | 4.94× faster |
| expand dims | 1,024 elements | 2,203.5 | 445.5 | 4.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,470.9 | 297.0 | 4.95× faster |
| zeros like: dtype=bool | 8 elements | 1,440.0 | 290.0 | 4.97× faster |
| identity | 32 × 32 | 2,813.0 | 565.5 | 4.97× faster |
| expand dims | 3 elements | 2,201.0 | 442.0 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 964.8 | 193.4 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,800.0 | 760.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.5 | 900.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,500.5 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.5 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.5 | 600.0 | 5.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,360.1 | 670.0 | 5.02× faster |
| zeros like: dtype=float | 8 elements | 1,410.0 | 280.0 | 5.04× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,260.0 | 250.0 | 5.04× faster |
| Arguments: std correction | 512 × 3, float64 | 33,505.4 | 6,630.0 | 5.05× faster |
| 3D vector addition | existing row, tuple as right operand | 925.5 | 182.7 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| Arguments: unique equal nan | 512 elements | 16,500.3 | 3,250.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.5 | 600.0 | 5.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,150.5 | 1,400.0 | 5.11× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,050.5 | 5,100.0 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,650.5 | 1,300.0 | 5.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.0 | 1,200.0 | 5.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 4,100.0 | 800.0 | 5.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: var correction | 512 × 3, float64 | 32,490.4 | 6,335.1 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 4,115.0 | 800.0 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,125.1 | 800.0 | 5.16× faster |
| Arguments: index range | 8 × 3, float64 | 3,715.1 | 720.0 | 5.16× faster |
| zeros like: dtype=int | 8 elements | 1,420.0 | 275.0 | 5.16× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,460.0 | 670.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,550.5 | 300.0 | 5.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,845.1 | 550.0 | 5.17× faster |
| cross | 1,024 × 3 | 34,440.5 | 6,626.2 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| in-place bitwise xor | 3 elements | 1,300.0 | 250.0 | 5.20× faster |
| in-place left shift | 3 elements | 1,300.0 | 250.0 | 5.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,580.1 | 880.0 | 5.20× faster |
| inner | 3 elements | 833.0 | 160.0 | 5.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,660.1 | 890.0 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| Array method: all | 3 elements | 1,252.2 | 238.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 35,465.5 | 6,685.1 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,255.2 | 1,550.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.5 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,600.5 | 300.0 | 5.33× faster |
| zeros like: dtype=bool | 512 elements | 1,550.0 | 290.0 | 5.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,950.0 | 1,300.0 | 5.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.5 | 1,000.0 | 5.35× faster |
| Output reuse: std | 512 × 3, float64 | 35,335.4 | 6,590.1 | 5.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,580.1 | 480.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,720.1 | 500.0 | 5.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| Arguments: var dtype | 512 × 3, float64 | 34,165.5 | 6,270.1 | 5.45× faster |
| Output reuse: var | 512 × 3, float64 | 34,195.5 | 6,265.1 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| ones like | 1,024 elements | 1,846.5 | 337.5 | 5.47× faster |
| linalg.det | 32 × 32 | 11,003.1 | 2,009.8 | 5.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 1,031.6 | 187.5 | 5.50× faster |
| broadcast to | 3 elements | 3,243.0 | 588.5 | 5.51× faster |
| Output reuse: cumprod | 8 × 3, float64 | 3,090.0 | 560.0 | 5.52× faster |
| Output reuse: cumsum | 8 × 3, float64 | 3,050.0 | 550.0 | 5.55× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| fabs | 1,024 elements | 1,921.5 | 344.0 | 5.59× faster |
| Output reuse: cumsum | 512 × 3, float64 | 13,400.2 | 2,395.0 | 5.60× faster |
| broadcast to | 1,024 elements | 3,299.5 | 587.5 | 5.62× faster |
| array | 1,024 elements | 30,500.4 | 5,417.1 | 5.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,100.0 | 4,100.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,050.5 | 1,250.0 | 5.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,786.0 | 13,200.1 | 5.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| determinant | 32 × 32 | 11,274.1 | 1,984.3 | 5.68× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,825.0 | 320.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| Arguments: array split axis | 512 × 3, float64 | 9,670.1 | 1,685.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 1,100.0 | 5.77× faster |
| Arguments: array split axis | 8 × 3, float64 | 9,440.2 | 1,630.0 | 5.79× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,710.1 | 1,500.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,000.0 | 5.85× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,490.9 | 11,180.2 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 1,100.0 | 5.86× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,600.0 | 3,850.5 | 5.87× faster |
| zeros like: dtype=int | 512 elements | 1,820.1 | 310.0 | 5.87× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 73,205.9 | 12,465.2 | 5.87× faster |
| operator.matmul | 3 elements | 902.0 | 153.5 | 5.88× faster |
| outer | 3 elements | 2,185.0 | 371.5 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Array method: mean | 1,024 elements | 3,746.0 | 635.0 | 5.90× faster |
| zeros like: dtype=float | 512 elements | 1,780.0 | 300.1 | 5.93× faster |
| ravel multi index | 1,024 elements | 5,137.6 | 862.5 | 5.96× faster |
| meshgrid | two 32-element vectors | 18,609.7 | 3,122.5 | 5.96× faster |
| 2D vector dot product | pre-existing rows | 648.5 | 108.8 | 5.96× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,755.1 | 1,295.0 | 5.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,800.0 | 300.0 | 6.00× faster |
| random.uniform | 3 elements | 2,710.0 | 448.5 | 6.04× faster |
| sum | 1,024 elements | 2,647.7 | 436.4 | 6.07× faster |
| dot | 3 elements | 651.5 | 107.1 | 6.08× faster |
| Arguments: std ddof | 512 × 3, float64 | 40,335.5 | 6,605.1 | 6.11× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,080.1 | 340.0 | 6.12× faster |
| 3D vector dot product | pre-existing rows | 652.2 | 106.4 | 6.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,750.5 | 1,100.0 | 6.14× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,825.1 | 940.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,270.9 | 9,970.1 | 6.25× faster |
| hstack | 3 elements | 1,785.1 | 285.8 | 6.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 900.0 | 6.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 4,055.1 | 640.0 | 6.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,140.1 | 810.0 | 6.35× faster |
| ptp | 3 elements | 2,614.5 | 409.5 | 6.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,200.0 | 500.0 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.5 | 500.0 | 6.40× faster |
| Array protocol: contains | 1,024 int64 elements | 2,329.9 | 363.7 | 6.41× faster |
| full | 3 elements | 1,242.0 | 193.5 | 6.42× faster |
| around | 3 elements | 1,374.0 | 213.0 | 6.45× faster |
| linspace: dtype=float64 | 512 samples | 7,050.1 | 1,090.0 | 6.47× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 12,550.2 | 1,940.0 | 6.47× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 200.0 | 6.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,210.1 | 340.0 | 6.50× faster |
| meshgrid | two 3-element vectors | 16,303.2 | 2,495.5 | 6.53× faster |
| 3D vector squared length | pre-existing rows | 733.8 | 111.7 | 6.57× faster |
| ones | 3 elements | 993.5 | 151.1 | 6.58× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,070.1 | 770.0 | 6.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: mean | 512 × 3, float64 | 14,295.2 | 2,165.0 | 6.60× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,489.8 | 3,098.5 | 6.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,900.5 | 1,950.0 | 6.62× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,027.8 | 3,178.0 | 6.62× faster |
| ones like | 3 elements | 1,417.5 | 214.0 | 6.62× faster |
| argmin | 3 elements | 1,376.0 | 207.0 | 6.65× faster |
| argmax | 3 elements | 1,384.0 | 206.0 | 6.72× faster |
| Output reuse: cumprod | 512 × 3, float64 | 16,910.2 | 2,510.1 | 6.74× faster |
| Output reuse: sum | 8 × 3, float64 | 2,705.1 | 400.0 | 6.76× faster |
| 2D vector squared length | pre-existing rows | 725.2 | 106.0 | 6.84× faster |
| isneginf | 3 elements | 1,563.0 | 227.5 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,500.0 | 800.0 | 6.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 24,915.3 | 3,580.1 | 6.96× faster |
| in-place right shift | 3 elements | 1,400.0 | 200.0 | 7.00× faster |
| searchsorted | 3 elements | 1,235.5 | 176.5 | 7.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,185.0 | 740.0 | 7.01× faster |
| argsort | 3 elements, non-monotonic | 1,680.0 | 239.0 | 7.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 24,910.3 | 3,535.1 | 7.05× faster |
| squared length | 3 elements | 751.3 | 105.9 | 7.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,245.1 | 1,145.1 | 7.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,815.0 | 390.0 | 7.22× faster |
| Array method: mean | 3 elements | 3,191.0 | 441.5 | 7.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,205.0 | 305.0 | 7.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 6,180.0 | 850.0 | 7.27× faster |
| Arguments: interp period | 8 elements | 13,040.2 | 1,780.0 | 7.33× faster |
| linspace: endpoint=False | 512 samples | 5,905.1 | 805.0 | 7.34× faster |
| interp.periodic | 3 elements | 11,285.2 | 1,534.5 | 7.35× faster |
| Output reuse: prod | 512 × 3, float64 | 10,185.1 | 1,380.0 | 7.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,830.1 | 1,060.0 | 7.39× faster |
| zeros like | 1,024 elements | 1,542.9 | 208.4 | 7.40× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,270.1 | 305.0 | 7.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,775.0 | 910.0 | 7.45× faster |
| diagflat | 32 elements | 5,332.1 | 713.0 | 7.48× faster |
| linspace: dtype=bool | 512 samples | 8,050.1 | 1,075.0 | 7.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 500.0 | 7.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,650.0 | 220.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.5 | 400.0 | 7.50× faster |
| argwhere | 1,024 elements | 7,214.0 | 960.6 | 7.51× faster |
| Output reuse: amin | 512 × 3, float64 | 21,165.3 | 2,815.0 | 7.52× faster |
| round | 3 elements | 1,367.0 | 181.5 | 7.53× faster |
| Output reuse: prod | 8 × 3, float64 | 2,645.1 | 350.0 | 7.56× faster |
| Output reuse: nansum | 512 × 3, float64 | 16,295.2 | 2,150.0 | 7.58× faster |
| zeros like | 3 elements | 1,184.8 | 156.3 | 7.58× faster |
| Output reuse: ptp | 512 × 3, float64 | 48,375.6 | 6,375.1 | 7.59× faster |
| indices | 2 × 2 | 2,970.5 | 391.0 | 7.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,600.0 | 1,900.0 | 7.68× faster |
| mean method: out | 512 × 4 × 3, float64 | 57,345.8 | 7,445.1 | 7.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 5,400.0 | 700.0 | 7.71× faster |
| nansum | 1,024 elements, finite/NaN | 9,674.1 | 1,253.5 | 7.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,920.1 | 890.0 | 7.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,970.7 | 7,430.1 | 7.80× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 67,115.9 | 8,600.1 | 7.80× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 63,925.8 | 8,110.1 | 7.88× faster |
| linspace: dtype=int64 | 8 samples | 8,260.1 | 1,040.0 | 7.94× faster |
| diagflat | 3 elements | 4,744.1 | 596.5 | 7.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,600.0 | 700.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,600.0 | 1,700.0 | 8.00× faster |
| isclose | 1,024 elements | 22,477.3 | 2,791.5 | 8.05× faster |
| Output reuse: amin | 8 × 3, float64 | 2,905.1 | 360.0 | 8.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,800.0 | 1,700.0 | 8.12× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 5,200.1 | 640.0 | 8.13× faster |
| std | 1,024 elements | 14,954.7 | 1,808.0 | 8.27× faster |
| Output reuse: amax | 8 × 3, float64 | 2,985.1 | 355.0 | 8.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 4,375.1 | 520.0 | 8.41× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,565.1 | 780.1 | 8.42× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,215.8 | 6,790.1 | 8.43× faster |
| mean function: out | 512 × 4 × 3, float64 | 72,711.0 | 8,615.2 | 8.44× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,730.8 | 6,840.0 | 8.44× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,940.1 | 820.0 | 8.46× faster |
| Output reuse: all | 8 × 3, float64 | 2,735.0 | 320.0 | 8.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 350.0 | 8.57× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,340.1 | 270.0 | 8.67× faster |
| prod | 3 elements | 1,981.0 | 227.5 | 8.71× faster |
| isposinf | 3 elements | 1,969.0 | 226.0 | 8.71× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,951.0 | 3,200.0 | 8.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,200.0 | 3,200.0 | 8.81× faster |
| Output reuse: amax | 512 × 3, float64 | 25,055.3 | 2,820.0 | 8.88× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,030.1 | 225.0 | 9.02× faster |
| cumsum | 3 elements | 2,284.5 | 253.0 | 9.03× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 800.0 | 9.06× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 67,585.9 | 7,400.1 | 9.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,800.8 | 6,490.1 | 9.21× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,995.0 | 325.0 | 9.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,900.0 | 1,500.0 | 9.27× faster |
| linspace: retstep=True | 512 samples | 7,620.1 | 820.0 | 9.29× faster |
| linspace | 1,024 elements | 8,206.5 | 879.4 | 9.33× faster |
| linspace: array endpoints, axis=1 | 512 samples | 33,195.5 | 3,530.0 | 9.40× faster |
| unique: return index | 8 elements | 5,740.0 | 610.0 | 9.41× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 11,150.1 | 1,180.0 | 9.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,180.8 | 6,320.1 | 9.52× faster |
| any | 3 elements | 2,551.0 | 266.5 | 9.57× faster |
| tile | 1,024 elements | 5,157.6 | 533.5 | 9.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,690.1 | 1,310.0 | 9.69× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,085.8 | 6,190.1 | 9.71× faster |
| sum | 3 elements | 2,089.3 | 215.2 | 9.71× faster |
| Output reuse: any | 8 × 3, float64 | 3,015.0 | 310.0 | 9.73× faster |
| unique: return index, return counts, return inverse | 512 elements | 39,510.5 | 4,060.1 | 9.73× faster |
| Output reuse: nanmax | 8 × 3, float64 | 4,205.1 | 430.0 | 9.78× faster |
| cumprod | 3 elements | 1,887.8 | 191.4 | 9.86× faster |
| mean | 1,024 elements | 4,568.1 | 462.5 | 9.88× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,930.1 | 290.0 | 10.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,200.0 | 1,400.0 | 10.14× faster |
| Array protocol: repr | 1,024 int64 elements | 44,833.9 | 4,389.2 | 10.21× faster |
| clip | 3 elements | 2,724.9 | 266.2 | 10.24× faster |
| 3D vector squared distance | pre-existing rows | 1,291.1 | 124.6 | 10.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,645.0 | 250.0 | 10.58× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,630.9 | 5,720.1 | 10.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 68,950.9 | 6,500.1 | 10.61× faster |
| amax | 3 elements | 2,125.5 | 200.3 | 10.61× faster |
| amin | 3 elements | 1,880.1 | 177.0 | 10.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 13,850.0 | 1,300.0 | 10.65× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 3,115.0 | 290.0 | 10.74× faster |
| determinant | 3 × 3 | 3,441.0 | 316.9 | 10.86× faster |
| Arguments: unique options | 512 elements | 46,140.7 | 4,240.0 | 10.88× faster |
| linspace: dtype=bool | 8 samples | 6,645.1 | 610.0 | 10.89× faster |
| linalg.det | 3 × 3 | 3,460.3 | 315.7 | 10.96× faster |
| linspace: dtype=float64 | 8 samples | 6,175.1 | 560.0 | 11.03× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 59,730.8 | 5,320.0 | 11.23× faster |
| linspace: endpoint=False | 8 samples | 5,290.1 | 470.0 | 11.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,320.8 | 5,435.1 | 11.28× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,180.1 | 370.0 | 11.30× faster |
| squared distance | 3 elements | 1,330.4 | 117.5 | 11.32× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 73,246.0 | 6,440.1 | 11.37× faster |
| 2D vector squared distance | pre-existing rows | 1,287.0 | 113.0 | 11.39× faster |
| linspace: retstep=True | 8 samples | 6,790.1 | 595.0 | 11.41× faster |
| Arguments: clip aliases | 8 × 3, float64 | 5,200.1 | 450.0 | 11.56× faster |
| any | 1,024 elements | 3,131.5 | 267.0 | 11.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,485.1 | 210.0 | 11.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,425.1 | 450.0 | 12.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 31,375.4 | 2,590.0 | 12.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,600.0 | 1,200.0 | 12.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,700.0 | 1,200.0 | 12.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,730.0 | 465.0 | 12.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 30,485.4 | 2,470.0 | 12.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 1,150.0 | 12.52× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,635.1 | 290.0 | 12.53× faster |
| 3D vector distance | pre-existing rows | 2,198.3 | 171.4 | 12.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 1,200.0 | 12.88× faster |
| allclose | 1,024 elements | 26,726.9 | 2,075.5 | 12.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,500.0 | 2,200.0 | 12.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 33,710.4 | 2,590.0 | 13.02× faster |
| 2D vector distance | pre-existing rows | 2,209.7 | 169.6 | 13.03× faster |
| 2D vector length (norm) | pre-existing rows | 1,568.7 | 120.1 | 13.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,400.0 | 1,100.0 | 13.09× faster |
| all | 3 elements | 2,441.4 | 185.5 | 13.16× faster |
| 3D vector length (norm) | pre-existing rows | 1,602.5 | 121.3 | 13.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,500.5 | 1,150.0 | 13.48× faster |
| mean | 3 elements | 3,526.5 | 261.0 | 13.51× faster |
| linalg.norm | 3 elements | 1,768.9 | 130.7 | 13.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,450.0 | 1,200.0 | 13.71× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,551.0 | 2,200.0 | 13.89× faster |
| distance | 3 elements | 2,388.8 | 171.4 | 13.94× faster |
| Output reuse: all | 512 × 3, float64 | 12,170.2 | 870.0 | 13.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,600.0 | 1,100.0 | 14.18× faster |
| unravel index | 1,024 elements | 15,254.2 | 1,071.5 | 14.24× faster |
| nansum | 3 elements, finite/NaN | 5,490.6 | 384.5 | 14.28× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,740.0 | 260.0 | 14.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,660.1 | 320.0 | 14.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 25,960.3 | 1,770.0 | 14.67× faster |
| tile | 3 elements | 4,140.6 | 276.5 | 14.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 900.0 | 15.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,800.0 | 900.0 | 15.33× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,795.1 | 310.0 | 15.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| argwhere | 3 elements | 3,459.8 | 214.9 | 16.10× faster |
| Output reuse: any | 512 × 3, float64 | 11,390.2 | 700.0 | 16.27× faster |
| 3D vector normalization | pre-existing rows | 2,567.0 | 152.5 | 16.83× faster |
| 2D vector normalization | pre-existing rows | 2,559.8 | 151.1 | 16.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 385,675.1 | 22,685.3 | 17.00× faster |
| roll | 1,024 elements | 11,663.7 | 686.0 | 17.00× faster |
| normalize | 3 elements | 2,726.1 | 159.3 | 17.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| Output reuse: mean | 8 × 3, float64 | 6,515.1 | 370.0 | 17.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,301.0 | 800.0 | 17.88× faster |
| nanmax | 3 elements, finite/NaN | 3,393.0 | 189.0 | 17.95× faster |
| Array protocol: contains | 3 int64 elements | 1,834.4 | 100.8 | 18.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| random.randint | 3 elements | 7,646.6 | 412.0 | 18.56× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,900.5 | 800.0 | 18.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 800.0 | 18.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,100.0 | 800.0 | 18.88× faster |
| nanmin | 3 elements, finite/NaN | 3,332.5 | 176.5 | 18.88× faster |
| roll | 3 elements | 10,679.6 | 554.0 | 19.28× faster |
| Output reuse: std | 8 × 3, float64 | 14,105.2 | 720.0 | 19.59× faster |
| Output reuse: nansum | 8 × 3, float64 | 7,195.1 | 360.0 | 19.99× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,560.3 | 1,020.0 | 20.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,701.0 | 600.0 | 21.17× faster |
| unique: axis=0, return counts | 512 × 2 | 235,108.1 | 11,080.1 | 21.22× faster |
| Arguments: unique equal nan | 8 elements | 13,445.2 | 620.0 | 21.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,300.0 | 600.0 | 22.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,300.5 | 600.0 | 22.17× faster |
| unique: return counts | 8 elements | 11,850.2 | 530.0 | 22.36× faster |
| unique: axis=0, return index | 512 × 2 | 265,208.5 | 11,840.2 | 22.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 13,605.1 | 600.0 | 22.68× faster |
| Arguments: std ddof | 8 × 3, float64 | 14,510.2 | 620.0 | 23.40× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 277,543.7 | 11,840.2 | 23.44× faster |
| Output reuse: var | 8 × 3, float64 | 16,325.2 | 690.1 | 23.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,200.0 | 600.0 | 25.33× faster |
| Arguments: var correction | 8 × 3, float64 | 14,230.2 | 560.0 | 25.41× faster |
| Arguments: var dtype | 8 × 3, float64 | 13,290.2 | 520.0 | 25.56× faster |
| Arguments: std correction | 8 × 3, float64 | 14,890.2 | 550.0 | 27.07× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 16,250.5 | 600.0 | 27.08× faster |
| Arguments: std dtype | 8 × 3, float64 | 14,550.2 | 520.0 | 27.98× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,550.5 | 550.0 | 28.27× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,110.3 | 780.0 | 28.35× faster |
| Arguments: unique options | 8 elements | 27,155.3 | 920.0 | 29.52× faster |
| isclose | 3 elements | 18,096.7 | 549.5 | 32.93× faster |
| unique | 3 elements | 13,900.0 | 398.5 | 34.88× faster |
| linspace | 3 elements | 11,875.2 | 334.1 | 35.54× faster |
| std | 3 elements | 12,740.7 | 352.0 | 36.20× faster |
| unique with inverse indices | 8 elements, float64, reversed | 22,250.0 | 600.0 | 37.08× faster |
| allclose | 3 elements | 21,789.3 | 378.0 | 57.64× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 74,501.0 | 1,280.0 | 58.20× faster |
| unique: axis=0, return index | 8 × 2 | 52,160.7 | 810.0 | 64.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 65,145.9 | 900.0 | 72.38× faster |
| unique: axis=0, return counts | 8 × 2 | 59,845.8 | 730.0 | 81.98× faster |
| 3D vector cross product | pre-existing rows | 22,054.3 | 164.1 | 134.40× faster |
| cross | 3 elements | 25,233.3 | 173.1 | 145.77× faster |
| Array protocol: repr | 3 int64 elements | 32,344.4 | 165.9 | 194.96× faster |
| coplanar | 4 points | 35,338.5 | 84.5 | 418.21× faster |
| coplanar | 1,024 points | 1,480,316.3 | 1,626.5 | 910.12× faster |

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
