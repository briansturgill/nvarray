# nvarray common-path full benchmark (x86_64, linux)

**2026-12-15 19:00 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1930/1997**
Median nvarray vs NumPy: **2.63× faster** · Average nvarray vs NumPy: **4.85× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| floor **NumPy wins** | 1,024 elements | 668.8 | 1,999.6 | 2.99× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 980.0 | 2,610.0 | 2.66× slower |
| ceil **NumPy wins** | 1,024 elements | 668.9 | 1,680.0 | 2.51× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 970.0 | 2,375.1 | 2.45× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 980.1 | 2,360.1 | 2.41× slower |
| trunc **NumPy wins** | 1,024 elements | 782.0 | 1,870.0 | 2.39× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 1,030.0 | 2,370.0 | 2.30× slower |
| rint **NumPy wins** | 1,024 elements | 798.0 | 1,748.5 | 2.19× slower |
| fmin.different **NumPy wins** | 1,024 elements | 738.0 | 1,191.0 | 1.61× slower |
| isnan **NumPy wins** | 1,024 elements | 596.0 | 919.0 | 1.54× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,460.0 | 2,250.0 | 1.54× slower |
| fmax **NumPy wins** | 1,024 elements | 869.5 | 1,275.0 | 1.47× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,490.2 | 19,760.3 | 1.46× slower |
| fmin **NumPy wins** | 1,024 elements | 892.5 | 1,273.5 | 1.43× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 2,045.0 | 2,800.0 | 1.37× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,580.0 | 2,080.1 | 1.32× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,800.2 | 18,095.2 | 1.31× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,275.1 | 16,045.2 | 1.31× slower |
| minimum **NumPy wins** | 1,024 elements | 856.0 | 1,069.5 | 1.25× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 724.4 | 896.3 | 1.24× slower |
| maximum **NumPy wins** | 1,024 elements | 878.4 | 1,086.1 | 1.24× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 716.0 | 884.4 | 1.24× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,500.0 | 21,601.0 | 1.23× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 723.9 | 888.1 | 1.23× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 722.2 | 882.0 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,800.0 | 19,150.5 | 1.21× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,950.5 | 19,150.5 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 18,201.0 | 21,400.0 | 1.18× slower |
| integer operator.less **NumPy wins** | 1,024 elements, int64 | 749.0 | 878.2 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,350.5 | 21,500.0 | 1.17× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 18,400.5 | 21,400.0 | 1.16× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 756.2 | 872.6 | 1.15× slower |
| integer operator.greater equal **NumPy wins** | 1,024 elements, int64 | 753.7 | 868.7 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,300.0 | 18,700.0 | 1.15× slower |
| argmax **NumPy wins** | 1,024 elements | 1,657.0 | 1,900.0 | 1.15× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 901.5 | 1,032.6 | 1.15× slower |
| integer operator.greater **NumPy wins** | 1,024 elements, int64 | 757.3 | 864.5 | 1.14× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,300.0 | 18,601.0 | 1.14× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,200.0 | 2,500.0 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 23,450.5 | 26,600.0 | 1.13× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,363.6 | 7,192.6 | 1.13× slower |
| vecdot **NumPy wins** | 1,024 elements | 820.5 | 927.0 | 1.13× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 23,500.0 | 26,200.5 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,050.0 | 19,000.0 | 1.11× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 3,500.0 | 3,900.0 | 1.11× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,650.5 | 18,550.5 | 1.11× slower |
| argmin **NumPy wins** | 1,024 elements | 1,709.5 | 1,891.5 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,800.5 | 27,200.5 | 1.10× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 24,100.5 | 26,400.5 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,100.0 | 18,600.0 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,050.5 | 18,200.0 | 1.07× slower |
| logical and **NumPy wins** | 1,024 elements | 1,771.7 | 1,887.2 | 1.07× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,600.0 | 18,700.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 123.5 | 130.5 | 1.06× slower |
| right shift **NumPy wins** | 1,024 elements | 944.4 | 994.7 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 123.0 | 129.5 | 1.05× slower |
| divide **NumPy wins** | 1,024 elements | 955.4 | 1,002.5 | 1.05× slower |
| true divide **NumPy wins** | 1,024 elements | 930.4 | 972.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 123.0 | 128.5 | 1.04× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 17,170.2 | 17,925.3 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 123.5 | 127.5 | 1.03× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 133,200.3 | 136,765.3 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 48,951.0 | 49,501.0 | 1.01× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 23,700.0 | 23,801.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 80.4 | 80.6 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 190.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 190.0 | 190.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 80.6 | 80.4 | 1.00× faster |
| logical xor | 1,024 elements | 1,863.9 | 1,857.1 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 24,400.0 | 24,300.0 | 1.00× faster |
| isfinite | 1,024 elements | 701.5 | 695.5 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 49,150.5 | 48,500.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,250.5 | 18,900.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 9,995.1 | 9,790.2 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 29,805.4 | 29,175.4 | 1.02× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 2,350.0 | 2,300.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 32,801.0 | 32,100.0 | 1.02× faster |
| arcsinh | 1,024 elements | 18,264.7 | 17,861.7 | 1.02× faster |
| isinf | 1,024 elements | 730.0 | 713.5 | 1.02× faster |
| left shift | 1,024 elements | 1,045.5 | 1,019.1 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,200.5 | 16,700.5 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,100.2 | 8,820.2 | 1.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 12,090.2 | 11,715.1 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,660.1 | 8,370.1 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 23,090.3 | 22,245.3 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 34,101.0 | 32,801.0 | 1.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,670.1 | 4,490.1 | 1.04× faster |
| divmod | 1,024 elements | 9,566.9 | 9,186.0 | 1.04× faster |
| log10 | 1,024 elements | 8,684.1 | 8,321.1 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,700.0 | 17,900.0 | 1.04× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,524.5 | 2,416.5 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 17,800.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 16,300.0 | 1.05× faster |
| Array method: tolist | 3 elements | 217.0 | 206.4 | 1.05× faster |
| bincount | 1,024 elements | 1,319.0 | 1,254.5 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,385.1 | 8,895.1 | 1.06× faster |
| log1p | 1,024 elements | 6,938.6 | 6,566.1 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 13,900.0 | 1.06× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,690.0 | 1,595.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 24,628.3 | 23,216.3 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 112,360.0 | 105,857.4 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 266.5 | 251.0 | 1.06× faster |
| Output reuse: sign | 512 × 3, float64 | 1,840.0 | 1,730.0 | 1.06× faster |
| integer not equal | 1,024 elements, int64 | 694.3 | 652.7 | 1.06× faster |
| Output reuse: sin | 512 × 3, float64 | 9,220.1 | 8,655.1 | 1.07× faster |
| sign | 1,024 elements | 1,254.1 | 1,175.6 | 1.07× faster |
| sinh | 1,024 elements | 11,956.7 | 11,193.1 | 1.07× faster |
| power | 1,024 elements | 16,868.2 | 15,769.2 | 1.07× faster |
| arctan | 1,024 elements | 6,479.1 | 6,040.6 | 1.07× faster |
| greater | 1,024 elements | 707.8 | 659.8 | 1.07× faster |
| Array method: transpose | 1,024 elements | 327.5 | 304.5 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 448.4 | 416.6 | 1.08× faster |
| exp | 1,024 elements | 5,566.6 | 5,166.1 | 1.08× faster |
| operator.left shift | 1,024 elements | 801.4 | 743.4 | 1.08× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 16,600.0 | 1.08× faster |
| integer equal | 1,024 elements, int64 | 701.9 | 648.6 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,100.5 | 13,900.0 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,600.0 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 7,450.1 | 6,840.0 | 1.09× faster |
| pow | 1,024 elements | 17,312.7 | 15,884.2 | 1.09× faster |
| arctan2 | 1,024 elements | 15,770.2 | 14,457.7 | 1.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,800.5 | 16,300.0 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 699.3 | 639.3 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 13,600.0 | 1.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 18,225.2 | 16,620.2 | 1.10× faster |
| less equal | 1,024 elements | 663.4 | 604.6 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,200.0 | 13,800.5 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 346.5 | 314.5 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 18,000.5 | 16,300.0 | 1.10× faster |
| arccos | 1,024 elements | 6,794.5 | 6,151.3 | 1.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 840.0 | 760.0 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 4,700.0 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,301.0 | 20,150.5 | 1.11× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,700.0 | 18,700.0 | 1.11× faster |
| pow | 3 elements | 491.1 | 443.6 | 1.11× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,550.0 | 1,400.0 | 1.11× faster |
| less | 1,024 elements | 674.0 | 608.3 | 1.11× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,540.0 | 2,290.1 | 1.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,800.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 200.0 | 180.0 | 1.11× faster |
| logical not | 1,024 elements | 1,142.5 | 1,026.7 | 1.11× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,520.3 | 20,210.3 | 1.11× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,465.1 | 7,595.1 | 1.11× faster |
| Output reuse: sinh | 8 × 3, float64 | 680.0 | 610.0 | 1.11× faster |
| arcsin | 1,024 elements | 6,882.6 | 6,150.1 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 16,800.5 | 15,000.5 | 1.12× faster |
| power | 3 elements | 499.9 | 445.7 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 108,697.9 | 96,761.8 | 1.12× faster |
| equal | 1,024 elements | 680.7 | 605.6 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| Array method: tobytes | 3 elements | 154.8 | 137.4 | 1.13× faster |
| greater equal | 1,024 elements | 697.6 | 619.0 | 1.13× faster |
| Output reuse: tan | 512 × 3, float64 | 11,535.1 | 10,235.1 | 1.13× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 12,850.5 | 1.13× faster |
| Output reuse: cos | 512 × 3, float64 | 8,590.1 | 7,605.1 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 4,600.0 | 1.13× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 495.0 | 1.13× faster |
| sin | 1,024 elements | 6,682.6 | 5,898.9 | 1.13× faster |
| integer operator.not equal | 1,024 elements, int64 | 735.5 | 648.4 | 1.13× faster |
| sin out | 512 elements | 3,635.0 | 3,200.1 | 1.14× faster |
| random.uniform | 1,024 elements | 8,209.1 | 7,224.6 | 1.14× faster |
| Output reuse: log | 512 × 3, float64 | 7,510.1 | 6,605.1 | 1.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 13,100.0 | 1.14× faster |
| round | 1,024 elements | 1,884.2 | 1,656.5 | 1.14× faster |
| not equal | 1,024 elements | 706.2 | 619.8 | 1.14× faster |
| log | 1,024 elements | 5,280.6 | 4,630.6 | 1.14× faster |
| interp | 1,024 elements | 6,421.6 | 5,615.6 | 1.14× faster |
| Array method: transpose | 3 elements | 334.5 | 292.5 | 1.14× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 22,150.0 | 19,301.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 4,700.5 | 1.15× faster |
| tan | 1,024 elements | 8,767.9 | 7,622.9 | 1.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,400.0 | 12,500.0 | 1.15× faster |
| remainder | 3 elements | 470.7 | 408.4 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| expm1 | 1,024 elements | 5,761.1 | 4,954.6 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,900.0 | 1.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 4,550.5 | 1.16× faster |
| Arguments: astype copy | 8 × 3, float64 | 210.0 | 180.0 | 1.17× faster |
| Output reuse: arctan | 8 × 3, float64 | 560.0 | 480.0 | 1.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,850.5 | 3,300.0 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,050.5 | 900.0 | 1.17× faster |
| mod | 3 elements | 450.9 | 386.1 | 1.17× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,885.1 | 6,750.1 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,730.0 | 1,480.0 | 1.17× faster |
| squeeze | 1 × 3 | 351.5 | 300.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 88,657.7 | 75,401.0 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| round.decimals | 1,024 elements | 4,698.6 | 3,980.1 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.0 | 4,900.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,800.5 | 4,900.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,700.0 | 4,800.0 | 1.19× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,200.0 | 17,000.0 | 1.19× faster |
| around.decimals | 1,024 elements | 4,678.6 | 3,934.6 | 1.19× faster |
| Output reuse: exp | 8 × 3, float64 | 550.0 | 460.0 | 1.20× faster |
| log2 | 1,024 elements | 5,721.6 | 4,781.1 | 1.20× faster |
| Output reuse: log | 8 × 3, float64 | 540.0 | 450.0 | 1.20× faster |
| Output reuse: log10 | 8 × 3, float64 | 640.0 | 530.0 | 1.21× faster |
| Output reuse: trunc | 8 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: expm1 | 8 × 3, float64 | 560.0 | 460.0 | 1.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 3,200.0 | 1.22× faster |
| cos | 1,024 elements | 6,879.8 | 5,641.7 | 1.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: square | 8 × 3, float64 | 440.0 | 360.0 | 1.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,325.0 | 3,535.1 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 239.5 | 195.5 | 1.23× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 15,701.0 | 12,800.0 | 1.23× faster |
| remainder | 1,024 elements | 8,792.2 | 7,151.5 | 1.23× faster |
| Array method: reshape | 1,024 elements | 258.5 | 210.2 | 1.23× faster |
| around | 1,024 elements | 2,008.0 | 1,624.5 | 1.24× faster |
| floor divide | 1,024 elements | 9,705.8 | 7,805.1 | 1.24× faster |
| trunc | 3 elements | 456.5 | 367.0 | 1.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,850.0 | 3,895.1 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,540.1 | 1,230.1 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 640.0 | 510.0 | 1.25× faster |
| Output reuse: floor divide | 8 × 3, float64 | 830.0 | 660.0 | 1.26× faster |
| mod | 1,024 elements | 8,695.0 | 6,911.6 | 1.26× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,300.1 | 5,000.1 | 1.26× faster |
| Array method: min | 1,024 elements | 873.2 | 692.2 | 1.26× faster |
| floor divide | 3 elements | 461.2 | 365.2 | 1.26× faster |
| Output reuse: log1p | 8 × 3, float64 | 610.0 | 480.0 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,900.0 | 1.28× faster |
| zeros | 1,024 elements | 349.9 | 273.5 | 1.28× faster |
| Array method: max | 1,024 elements | 981.2 | 765.4 | 1.28× faster |
| Output reuse: clip | 512 × 3, float64 | 3,590.0 | 2,790.0 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 220.0 | 170.1 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,022.7 | 2,334.4 | 1.29× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 440.0 | 1.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,010.0 | 770.0 | 1.31× faster |
| sqrt | 1,024 elements | 1,160.2 | 877.0 | 1.32× faster |
| Array method: copy | 3 elements | 298.8 | 225.3 | 1.33× faster |
| subtract | 1,024 elements | 707.1 | 531.4 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| square | 3 elements | 453.0 | 335.0 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,550.0 | 1,140.1 | 1.36× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,020.0 | 750.0 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 409.7 | 300.9 | 1.36× faster |
| Array method: ravel | 1,024 elements | 189.8 | 139.3 | 1.36× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,120.0 | 820.0 | 1.37× faster |
| Array method: ravel | 3 elements | 189.3 | 138.1 | 1.37× faster |
| Output reuse: greater | 512 × 3, float64 | 1,060.1 | 770.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,130.0 | 820.0 | 1.38× faster |
| Output reuse: less | 512 × 3, float64 | 1,020.0 | 740.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 1,300.0 | 1.38× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,740.1 | 9,190.1 | 1.39× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,040.0 | 750.0 | 1.39× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,800.0 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,765.1 | 9,190.1 | 1.39× faster |
| Array method: reshape | 3 elements | 258.4 | 185.9 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 4,300.0 | 1.40× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,050.0 | 750.0 | 1.40× faster |
| integer multiply | 1,024 elements, int64 | 796.3 | 568.5 | 1.40× faster |
| sqrt out | 512 elements | 925.0 | 660.0 | 1.40× faster |
| nvarray | 3 elements | 203.0 | 144.7 | 1.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 800.0 | 570.1 | 1.40× faster |
| Output reuse: equal | 512 × 3, float64 | 1,040.0 | 740.0 | 1.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,650.0 | 1,170.0 | 1.41× faster |
| Output reuse: signbit | 512 × 3, float64 | 820.0 | 580.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,160.0 | 820.0 | 1.41× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,200.0 | 1.42× faster |
| fromiter | 1,024 elements | 21,330.3 | 15,055.2 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 4,300.0 | 1.42× faster |
| Arguments: astype dtype | 8 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| empty | 1,024 elements | 228.1 | 160.6 | 1.42× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,195.0 | 2,950.0 | 1.42× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.0 | 1,300.0 | 1.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.0 | 1,400.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 808.7 | 563.0 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,540.0 | 1,070.0 | 1.44× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 4,300.0 | 1.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,430.0 | 990.0 | 1.44× faster |
| empty | 3 elements | 202.6 | 139.7 | 1.45× faster |
| integer maximum | 1,024 elements, int64 | 819.3 | 563.2 | 1.45× faster |
| float64 | scalar 1,024 | 198.5 | 136.0 | 1.46× faster |
| float64 | scalar 3 | 199.5 | 136.5 | 1.46× faster |
| multiply | 1,024 elements | 911.2 | 622.6 | 1.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 4,300.0 | 1.47× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Arguments: fromiter count | 512 Python integers | 11,055.1 | 7,455.1 | 1.48× faster |
| Output reuse: power | 8 × 3, float64 | 980.0 | 660.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 980.0 | 660.0 | 1.48× faster |
| hypot | 1,024 elements | 10,778.1 | 7,217.9 | 1.49× faster |
| integer absolute | 1,024 elements, int64 | 725.3 | 485.3 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,200.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 435.0 | 290.0 | 1.50× faster |
| flip | 3 elements | 576.5 | 384.0 | 1.50× faster |
| Array method: astype | 1,024 elements | 922.3 | 609.1 | 1.51× faster |
| Output reuse: negative | 512 × 3, float64 | 780.0 | 515.0 | 1.51× faster |
| integer abs | 1,024 elements, int64 | 760.7 | 502.2 | 1.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 729.5 | 480.5 | 1.52× faster |
| random.seed | seed value | 1,686.5 | 1,110.5 | 1.52× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,845.0 | 1,870.1 | 1.52× faster |
| add | 1,024 elements | 828.4 | 543.3 | 1.52× faster |
| integer subtract | 1,024 elements, int64 | 797.3 | 522.9 | 1.52× faster |
| Arguments: take clip | 512 × 3, float64 | 2,900.0 | 1,900.0 | 1.53× faster |
| zeros | 3 elements | 218.5 | 143.1 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 3,600.0 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,450.0 | 1,600.0 | 1.53× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,540.1 | 2,960.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,150.0 | 2,700.0 | 1.54× faster |
| signbit | 1,024 elements | 690.5 | 449.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 1,300.0 | 1.54× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,560.1 | 1,010.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| concatenate | 1,024 elements | 1,253.0 | 810.5 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,742.5 | 1,773.4 | 1.55× faster |
| flip | 1,024 elements | 598.5 | 385.5 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 2,700.0 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,700.0 | 4,300.0 | 1.56× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,400.0 | 2,170.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 2,200.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| array | 3 elements | 355.6 | 226.2 | 1.57× faster |
| atleast 1d | 1,024 elements | 401.0 | 255.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,200.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 1,200.0 | 1.58× faster |
| Output reuse: radians | 8 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| iterable | 1,024 elements | 189.0 | 119.0 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.5 | 4,400.0 | 1.59× faster |
| atleast 1d | 3 elements | 401.5 | 252.0 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 910.1 | 570.0 | 1.60× faster |
| unique | 1,024 elements | 15,160.2 | 9,494.0 | 1.60× faster |
| concatenate | 3 elements | 745.0 | 466.5 | 1.60× faster |
| square | 1,024 elements | 778.5 | 487.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,640.0 | 1,025.0 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 1,700.0 | 1,060.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 64,060.8 | 39,805.6 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 4,400.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.5 | 4,400.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 834.9 | 516.1 | 1.62× faster |
| multiply | 3 elements | 426.9 | 263.5 | 1.62× faster |
| integer operator.multiply | 1,024 elements, int64 | 904.0 | 556.2 | 1.63× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 980.0 | 600.0 | 1.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,700.0 | 4,100.5 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 6,300.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 4,400.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| Array method: prod | 1,024 elements | 1,962.5 | 1,196.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,620.0 | 985.0 | 1.64× faster |
| rad2deg | 3 elements | 380.5 | 231.0 | 1.65× faster |
| Output reuse: tan | 8 × 3, float64 | 610.0 | 370.0 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,300.0 | 2,600.0 | 1.65× faster |
| fromiter | 3 elements | 781.5 | 472.5 | 1.65× faster |
| Output reuse: arccos | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| degrees | 3 elements | 383.4 | 231.2 | 1.66× faster |
| Arguments: transpose axes | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.5 | 2,800.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,300.0 | 6,200.0 | 1.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,330.0 | 800.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,200.0 | 720.0 | 1.67× faster |
| radians | 3 elements | 382.5 | 229.1 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,190.0 | 710.0 | 1.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 65,175.8 | 38,785.5 | 1.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 1,100.0 | 1.68× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 800.0 | 1.69× faster |
| deg2rad | 3 elements | 385.6 | 227.2 | 1.70× faster |
| Array method: flatten | 3 elements | 290.5 | 171.1 | 1.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,060.1 | 2,390.0 | 1.70× faster |
| subtract | 3 elements | 393.0 | 231.2 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,770.0 | 1,040.0 | 1.70× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,720.0 | 1,010.0 | 1.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,770.1 | 2,210.0 | 1.71× faster |
| Arguments: bincount weights | 8 elements | 650.0 | 380.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,100.5 | 5,900.0 | 1.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,705.0 | 1,580.0 | 1.71× faster |
| iterable | 3 elements | 205.5 | 119.5 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,900.0 | 1.72× faster |
| add | 3 elements | 409.6 | 237.5 | 1.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 6,050.0 | 3,500.0 | 1.73× faster |
| Output reuse: invert | 512 × 3, int64 | 830.0 | 480.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,600.0 | 1.73× faster |
| take | 1,024 elements | 2,556.0 | 1,476.0 | 1.73× faster |
| fabs | 3 elements | 411.5 | 237.5 | 1.73× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,180.0 | 680.0 | 1.74× faster |
| Output reuse: abs | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| where(condition): 1d | 512 elements | 1,500.0 | 860.0 | 1.74× faster |
| nvarray | 1,024 elements | 342.5 | 196.2 | 1.75× faster |
| squared length | 1,024 elements | 818.8 | 469.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,750.5 | 1,000.0 | 1.75× faster |
| frombuffer.writable | 3 elements | 310.5 | 177.0 | 1.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.5 | 2,450.5 | 1.75× faster |
| bincount | 3 elements | 430.5 | 245.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,750.0 | 2,700.0 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,250.0 | 710.0 | 1.76× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 380.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.0 | 550.0 | 1.76× faster |
| Output reuse: hypot | 512 × 3, float64 | 13,125.1 | 7,435.1 | 1.77× faster |
| bitwise or | 1,024 elements | 767.3 | 434.2 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,600.0 | 2,600.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,600.0 | 2,600.0 | 1.77× faster |
| fmax | 3 elements | 471.5 | 266.5 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 305.5 | 172.5 | 1.77× faster |
| linalg.norm | 1,024 elements | 1,663.9 | 939.2 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,900.0 | 2,200.0 | 1.77× faster |
| var | 1,024 elements | 12,978.2 | 7,307.6 | 1.78× faster |
| logical or | 1,024 elements | 1,753.0 | 986.4 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,600.0 | 900.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,700.0 | 6,000.5 | 1.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,000.5 | 2,800.0 | 1.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,215.9 | 38,155.5 | 1.79× faster |
| sinh | 3 elements | 478.5 | 267.0 | 1.79× faster |
| Output reuse: sin | 8 × 3, float64 | 610.1 | 340.0 | 1.79× faster |
| fmin | 3 elements | 476.5 | 265.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| bitwise and | 1,024 elements | 776.6 | 431.3 | 1.80× faster |
| logical xor | 3 elements | 432.4 | 239.7 | 1.80× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 740.1 | 410.0 | 1.81× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,860.0 | 1,580.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,800.0 | 2,650.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 5,400.0 | 1.81× faster |
| copysign | 3 elements | 468.0 | 257.5 | 1.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 757.9 | 416.4 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 7,100.0 | 3,900.0 | 1.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,205.1 | 6,675.1 | 1.83× faster |
| logical or | 3 elements | 422.3 | 230.6 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| Output reuse: cos | 8 × 3, float64 | 605.0 | 330.0 | 1.83× faster |
| isscalar | 3 elements | 824.5 | 449.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,050.5 | 13,100.0 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,500.0 | 1.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| Output reuse: sign | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| var | 3 elements | 10,881.6 | 5,909.1 | 1.84× faster |
| integer add | 1,024 elements, int64 | 783.6 | 424.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 2,600.0 | 1.85× faster |
| isscalar | 1,024 elements | 828.5 | 448.5 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,750.0 | 1.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 2,100.0 | 1.86× faster |
| true divide | 3 elements | 392.3 | 211.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,050.0 | 5,400.0 | 1.86× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 360.0 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 34,600.5 | 18,570.2 | 1.86× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 769.6 | 412.5 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,650.5 | 13,200.0 | 1.87× faster |
| divide | 3 elements | 407.6 | 218.2 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 2,300.0 | 1.87× faster |
| empty like | 3 elements | 394.5 | 211.0 | 1.87× faster |
| matmul | 1,024 elements | 868.0 | 464.2 | 1.87× faster |
| atleast 2d | 1,024 elements | 745.5 | 398.5 | 1.87× faster |
| atleast 2d | 3 elements | 741.5 | 395.5 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,500.5 | 2,400.0 | 1.88× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 770.0 | 410.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 620.0 | 330.0 | 1.88× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,625.9 | 37,565.5 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 423.0 | 224.9 | 1.88× faster |
| arange | 1,024 elements | 750.6 | 398.8 | 1.88× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,730.1 | 1,450.0 | 1.88× faster |
| arcsinh | 3 elements | 485.0 | 257.5 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,500.0 | 13,000.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,501.0 | 13,000.0 | 1.88× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.5 | 1,750.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| sin out | 8 elements | 520.0 | 275.1 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 950.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| arctan2 | 3 elements | 447.0 | 235.3 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 2,000.0 | 1.90× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,255.0 | 660.1 | 1.90× faster |
| 3D vector addition | pre-existing rows | 425.7 | 223.7 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 2,100.0 | 1.90× faster |
| integer negative | 1,024 elements, int64 | 622.1 | 326.4 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 419.3 | 219.8 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,050.0 | 12,600.0 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,300.0 | 3,300.0 | 1.91× faster |
| integer multiply | 3 elements, int64 | 404.2 | 211.6 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| integer operator.power | 1,024 elements, int64 | 2,056.6 | 1,073.9 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,950.5 | 12,500.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Array protocol: unpickle | 3 int64 elements | 5,089.1 | 2,653.7 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,800.0 | 12,400.0 | 1.92× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,155.1 | 1,640.1 | 1.92× faster |
| 2D vector addition | pre-existing rows | 423.3 | 220.0 | 1.92× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,317.1 | 683.7 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 427.4 | 221.6 | 1.93× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,566.3 | 2,880.5 | 1.93× faster |
| operator.xor | 1,024 elements | 759.4 | 392.8 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 425.8 | 219.7 | 1.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 350.0 | 1.94× faster |
| normalize | 1,024 elements | 3,350.8 | 1,722.3 | 1.95× faster |
| where(condition): 2d | 8 × 2 | 760.0 | 390.0 | 1.95× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,270.0 | 650.0 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,300.0 | 2,200.0 | 1.95× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 220.0 | 1.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,300.0 | 1.96× faster |
| Output reuse: isnan | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| Output reuse: isfinite | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| Output reuse: signbit | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| sqrt out | 8 elements | 470.0 | 240.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 24,001.0 | 12,200.0 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 963.6 | 489.2 | 1.97× faster |
| Output reuse: add | 8 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| bitwise xor | 1,024 elements | 791.0 | 401.2 | 1.97× faster |
| Arguments: take clip | 8 × 3, float64 | 1,440.0 | 730.0 | 1.97× faster |
| Array method: copy | 1,024 elements | 455.3 | 230.7 | 1.97× faster |
| frombuffer | 1,024 elements | 349.5 | 177.0 | 1.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,385.0 | 700.0 | 1.98× faster |
| diagonal | 1 × 3 | 924.0 | 467.0 | 1.98× faster |
| integer power | 1,024 elements, int64 | 2,236.8 | 1,130.0 | 1.98× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,290.0 | 650.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,850.0 | 11,000.0 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 2,139.0 | 1,076.4 | 1.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 33,070.4 | 16,635.2 | 1.99× faster |
| rint | 3 elements | 448.0 | 225.0 | 1.99× faster |
| integer true divide | 1,024 elements, int64 | 2,802.9 | 1,404.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 620.0 | 310.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| signbit | 3 elements | 413.0 | 206.5 | 2.00× faster |
| log1p | 3 elements | 470.0 | 235.0 | 2.00× faster |
| log10 | 3 elements | 466.5 | 233.0 | 2.00× faster |
| fmin.different | 3 elements | 427.5 | 213.5 | 2.00× faster |
| frombuffer | 3 elements | 357.5 | 178.5 | 2.00× faster |
| integer mod | 3 elements, int64 | 451.1 | 225.2 | 2.00× faster |
| where(condition): 2d | 512 × 2 | 5,330.1 | 2,660.0 | 2.00× faster |
| ndim | 1,024 elements | 287.5 | 143.0 | 2.01× faster |
| ndim | 3 elements | 288.0 | 143.0 | 2.01× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,926.4 | 3,933.3 | 2.02× faster |
| Output reuse: add | 512 × 3, float64 | 1,310.0 | 650.0 | 2.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 34,170.5 | 16,905.2 | 2.02× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,330.2 | 6,080.1 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 7,100.0 | 3,500.0 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 669.0 | 329.2 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,000.0 | 5,400.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,000.0 | 10,800.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,600.0 | 5,200.0 | 2.04× faster |
| operator.divmod | 3 elements | 1,027.3 | 503.2 | 2.04× faster |
| squeeze | 1 × 16 × 64 | 365.5 | 179.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 2,300.0 | 2.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 32,860.4 | 16,075.2 | 2.04× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 920.0 | 450.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 920.0 | 450.0 | 2.04× faster |
| Array method: astype | 3 elements | 421.1 | 205.8 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,300.0 | 10,400.0 | 2.05× faster |
| integer power | 3 elements, int64 | 427.8 | 208.8 | 2.05× faster |
| arctan | 3 elements | 446.0 | 217.5 | 2.05× faster |
| exp | 3 elements | 447.5 | 218.0 | 2.05× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,525.0 | 1,230.0 | 2.05× faster |
| arange | 3 elements | 453.1 | 220.4 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,350.0 | 2,600.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 10,300.0 | 2.06× faster |
| log | 3 elements | 459.0 | 223.0 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,800.5 | 9,600.0 | 2.06× faster |
| Array method: flatten | 1,024 elements | 516.5 | 250.1 | 2.07× faster |
| column stack | 1,024 elements | 3,418.5 | 1,654.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,100.0 | 10,200.0 | 2.07× faster |
| bitwise not | 1,024 elements | 618.3 | 298.8 | 2.07× faster |
| right shift | 3 elements | 423.4 | 204.5 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 627.0 | 302.5 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 410.0 | 197.7 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,750.5 | 10,000.0 | 2.08× faster |
| bitwise invert | 1,024 elements | 623.4 | 300.2 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.5 | 2,600.0 | 2.08× faster |
| integer pow | 3 elements, int64 | 410.2 | 197.3 | 2.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,400.0 | 5,000.5 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,500.0 | 2.08× faster |
| left shift | 3 elements | 504.8 | 242.5 | 2.08× faster |
| log2 | 3 elements | 450.5 | 216.0 | 2.09× faster |
| bitwise or | 3 elements | 403.3 | 193.3 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,300.0 | 2.09× faster |
| Output reuse: negative | 8 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| integer equal | 3 elements, int64 | 401.0 | 192.1 | 2.09× faster |
| bitwise xor | 3 elements | 417.0 | 199.5 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer less equal | 3 elements, int64 | 401.4 | 191.7 | 2.09× faster |
| negative | 1,024 elements | 634.1 | 302.7 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,100.0 | 2.10× faster |
| integer greater equal | 3 elements, int64 | 400.1 | 190.9 | 2.10× faster |
| maximum | 3 elements | 462.3 | 220.4 | 2.10× faster |
| integer divmod | 3 elements, int64 | 984.3 | 469.0 | 2.10× faster |
| integer less | 3 elements, int64 | 397.0 | 189.1 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,050.5 | 500.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,150.1 | 2,445.0 | 2.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 370.0 | 2.11× faster |
| Output reuse: abs | 8 × 3, float64 | 485.0 | 230.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 900.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,200.5 | 5,300.0 | 2.11× faster |
| minimum | 3 elements | 458.2 | 216.8 | 2.11× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| Output reuse: vecdot | 8 × 3, float64 | 910.1 | 430.0 | 2.12× faster |
| integer greater | 3 elements, int64 | 401.8 | 189.7 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,950.0 | 12,250.5 | 2.12× faster |
| abs | 1,024 elements | 698.9 | 329.4 | 2.12× faster |
| sign | 3 elements | 380.2 | 179.0 | 2.12× faster |
| bitwise and | 3 elements | 405.8 | 191.0 | 2.12× faster |
| isfinite | 3 elements | 434.5 | 204.5 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 800.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.5 | 2,400.0 | 2.13× faster |
| invert | 1,024 elements | 636.8 | 299.4 | 2.13× faster |
| repeat | 1,024 elements | 2,920.5 | 1,371.5 | 2.13× faster |
| Output reuse: stack | 512 × 3, float64 | 7,970.1 | 3,740.0 | 2.13× faster |
| isneginf | 1,024 elements | 2,184.5 | 1,024.5 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,200.0 | 2.14× faster |
| Arguments: tobytes order | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| integer add | 3 elements, int64 | 521.7 | 243.9 | 2.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,900.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| equal | 3 elements | 463.1 | 216.0 | 2.14× faster |
| ceil | 3 elements | 406.8 | 189.6 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,600.0 | 9,600.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,400.5 | 11,800.0 | 2.15× faster |
| floor | 3 elements | 406.2 | 188.6 | 2.15× faster |
| not equal | 3 elements | 452.5 | 210.0 | 2.15× faster |
| dot | 1,024 elements | 753.6 | 349.7 | 2.15× faster |
| greater | 3 elements | 451.1 | 209.1 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,100.0 | 1,900.0 | 2.16× faster |
| logical and | 3 elements | 438.7 | 203.3 | 2.16× faster |
| expm1 | 3 elements | 477.0 | 221.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,600.0 | 4,900.0 | 2.16× faster |
| squared distance | 1,024 elements | 1,677.7 | 775.4 | 2.16× faster |
| Array method: all | 1,024 elements | 1,768.5 | 817.2 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,785.1 | 2,210.0 | 2.17× faster |
| integer remainder | 3 elements, int64 | 452.1 | 208.8 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 418.5 | 193.2 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 360.0 | 2.17× faster |
| logical not | 3 elements | 374.9 | 172.9 | 2.17× faster |
| invert | 3 elements | 369.7 | 170.1 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,000.0 | 2,300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 2,300.0 | 2.17× faster |
| less | 3 elements | 447.9 | 205.2 | 2.18× faster |
| arcsin | 3 elements | 478.5 | 219.0 | 2.18× faster |
| tan | 3 elements | 402.4 | 183.9 | 2.19× faster |
| integer subtract | 3 elements, int64 | 427.0 | 195.1 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.5 | 2,100.0 | 2.19× faster |
| size | 1,024 elements | 345.5 | 157.5 | 2.19× faster |
| integer abs | 3 elements, int64 | 388.0 | 176.8 | 2.19× faster |
| nonzero | 1,024 elements | 3,142.5 | 1,431.5 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,900.5 | 12,250.5 | 2.20× faster |
| integer positive | 3 elements, int64 | 378.7 | 172.4 | 2.20× faster |
| bitwise invert | 3 elements | 371.9 | 169.3 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| in-place power | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| empty like | 1,024 elements | 445.5 | 202.5 | 2.20× faster |
| bitwise not | 3 elements | 373.8 | 169.8 | 2.20× faster |
| positive | 3 elements | 375.5 | 170.4 | 2.20× faster |
| diagonal | 32 × 32 | 957.5 | 434.5 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,350.5 | 11,950.0 | 2.21× faster |
| arccos | 3 elements | 395.0 | 179.1 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 7,180.7 | 3,251.2 | 2.21× faster |
| size | 3 elements | 349.5 | 158.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,850.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,756.3 | 1,239.7 | 2.22× faster |
| isnan | 3 elements | 423.0 | 190.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.5 | 2,200.0 | 2.23× faster |
| sqrt | 3 elements | 386.4 | 173.4 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,800.0 | 2,600.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,800.0 | 2,600.0 | 2.23× faster |
| Output reuse: positive | 8 × 3, float64 | 470.0 | 210.1 | 2.24× faster |
| integer operator.invert | 1,024 elements, int64 | 657.1 | 292.9 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,450.0 | 2.24× faster |
| 2D vector unary plus | pre-existing rows | 386.9 | 172.3 | 2.25× faster |
| interp.periodic | 1,024 elements | 38,543.5 | 17,159.7 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| isinf | 3 elements | 471.5 | 209.5 | 2.25× faster |
| integer not equal | 3 elements, int64 | 427.8 | 189.6 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,250.5 | 9,400.0 | 2.26× faster |
| 3D vector unary plus | pre-existing rows | 388.5 | 171.8 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,850.0 | 1,700.0 | 2.26× faster |
| clip | 1,024 elements | 3,170.6 | 1,396.5 | 2.27× faster |
| Output reuse: isnan | 512 × 3, float64 | 820.0 | 360.1 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.5 | 1,800.0 | 2.28× faster |
| Output reuse: take | 8 × 3, float64 | 1,960.0 | 860.0 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,801.0 | 9,100.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.5 | 700.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,700.0 | 3,800.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,700.0 | 3,800.0 | 2.29× faster |
| integer negative | 3 elements, int64 | 379.5 | 165.5 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| operator.matmul | 1,024 elements | 894.0 | 389.5 | 2.30× faster |
| copy | 3 elements | 572.0 | 249.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 28,501.0 | 12,400.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,400.5 | 12,350.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,701.0 | 9,000.0 | 2.30× faster |
| sin | 3 elements | 422.7 | 183.6 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,300.5 | 2,300.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 2,600.0 | 2.31× faster |
| absolute | 1,024 elements | 698.2 | 302.3 | 2.31× faster |
| integer absolute | 3 elements, int64 | 422.2 | 182.8 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 439.1 | 189.9 | 2.31× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,850.5 | 800.0 | 2.31× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,550.0 | 670.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,650.0 | 2,000.0 | 2.33× faster |
| array split | 1,024 elements | 9,361.1 | 4,024.6 | 2.33× faster |
| ptp | 1,024 elements | 3,042.0 | 1,307.5 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,201.0 | 9,100.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 366.0 | 156.8 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,601.0 | 11,800.0 | 2.34× faster |
| hypot | 3 elements | 518.0 | 221.2 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,600.5 | 10,500.0 | 2.34× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| less equal | 3 elements | 484.3 | 206.5 | 2.35× faster |
| greater equal | 3 elements | 489.8 | 208.8 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 2,300.0 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,350.5 | 1,000.0 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,000.5 | 10,200.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,500.0 | 3,600.0 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,800.0 | 10,500.0 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,100.5 | 10,600.0 | 2.37× faster |
| Output reuse: hypot | 8 × 3, float64 | 830.0 | 350.0 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,200.0 | 10,200.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,330.0 | 560.0 | 2.38× faster |
| result type | 3 elements | 262.9 | 110.6 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,201.0 | 10,600.0 | 2.38× faster |
| Output reuse: floor | 8 × 3, float64 | 690.0 | 290.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,900.0 | 11,301.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,000.0 | 4,200.0 | 2.38× faster |
| absolute | 3 elements | 384.9 | 161.5 | 2.38× faster |
| Output reuse: isinf | 512 × 3, float64 | 870.0 | 365.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 373.2 | 156.5 | 2.38× faster |
| integer minimum | 3 elements, int64 | 418.2 | 175.3 | 2.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,300.0 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| Output reuse: minimum | 8 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,780.1 | 1,160.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,620.0 | 1,090.1 | 2.40× faster |
| inner | 1,024 elements | 988.0 | 410.5 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| integer operator.bitwise and | 3 elements, int64 | 448.7 | 185.8 | 2.41× faster |
| random.randint | 1,024 elements | 14,552.2 | 6,011.6 | 2.42× faster |
| integer operator.less | 3 elements, int64 | 453.5 | 187.1 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 24,250.5 | 10,000.0 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,500.0 | 10,100.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 300.0 | 2.43× faster |
| cos | 3 elements | 440.7 | 180.7 | 2.44× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,440.1 | 2,230.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,250.0 | 4,200.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,300.0 | 3,400.0 | 2.44× faster |
| abs | 3 elements | 394.0 | 161.3 | 2.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 1,800.0 | 2.44× faster |
| Output reuse: isfinite | 512 × 3, float64 | 880.0 | 360.0 | 2.44× faster |
| operator.right shift | 3 elements | 464.1 | 189.8 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,650.0 | 2,300.0 | 2.46× faster |
| integer operator.bitwise or | 3 elements, int64 | 449.6 | 182.9 | 2.46× faster |
| integer maximum | 3 elements, int64 | 432.3 | 175.8 | 2.46× faster |
| cumprod | 1,024 elements | 6,537.4 | 2,657.3 | 2.46× faster |
| divmod | 3 elements | 996.7 | 405.0 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 454.1 | 184.5 | 2.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 751.0 | 305.1 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| result type | 1,024 elements | 270.7 | 109.7 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,950.5 | 2,000.0 | 2.48× faster |
| integer operator.greater equal | 3 elements, int64 | 457.2 | 184.5 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 2,300.0 | 2.48× faster |
| nonzero | 3 elements | 675.5 | 272.5 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 455.9 | 183.8 | 2.48× faster |
| operator.left shift | 3 elements | 465.4 | 187.4 | 2.48× faster |
| random.rand | 3 elements | 741.5 | 298.5 | 2.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,200.0 | 3,300.5 | 2.48× faster |
| integer operator.greater | 3 elements, int64 | 457.4 | 184.0 | 2.49× faster |
| integer operator.less equal | 3 elements, int64 | 456.3 | 183.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,600.0 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 485.1 | 194.0 | 2.50× faster |
| negative | 3 elements | 406.0 | 162.2 | 2.50× faster |
| operator.floordiv | 3 elements | 513.5 | 204.3 | 2.51× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 2,300.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.5 | 2,300.0 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,700.0 | 2.53× faster |
| in-place mod | 1,024 elements | 8,600.0 | 3,400.0 | 2.53× faster |
| integer operator.positive | 3 elements, int64 | 492.5 | 194.7 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,100.0 | 3,200.0 | 2.53× faster |
| prod | 1,024 elements | 3,224.0 | 1,273.5 | 2.53× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 760.0 | 300.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,550.0 | 1,400.0 | 2.54× faster |
| bool | scalar 3 | 315.0 | 123.5 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 270.0 | 2.56× faster |
| operator.xor | 3 elements | 475.5 | 186.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 422.3 | 165.0 | 2.56× faster |
| shape | 1,024 elements | 303.5 | 118.5 | 2.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 2,050.0 | 800.0 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.5 | 1,400.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,550.5 | 4,100.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,600.0 | 2.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,550.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,050.0 | 2.59× faster |
| integer divmod | 1,024 elements, int64 | 9,497.7 | 3,670.9 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,300.0 | 3,200.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| integer operator.multiply | 3 elements, int64 | 471.9 | 181.5 | 2.60× faster |
| in-place floor divide | 3 elements | 1,300.0 | 500.0 | 2.60× faster |
| integer mod | 1,024 elements, int64 | 9,623.1 | 3,693.2 | 2.61× faster |
| column stack | 3 elements | 2,196.0 | 842.0 | 2.61× faster |
| operator.divmod | 1,024 elements | 9,694.4 | 3,714.7 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,000.0 | 4,200.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 13,400.5 | 5,100.0 | 2.63× faster |
| integer operator.subtract | 3 elements, int64 | 499.4 | 190.0 | 2.63× faster |
| split | 1,024 elements | 10,579.6 | 4,022.6 | 2.63× faster |
| bool | scalar 1,024 | 316.0 | 120.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,050.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,800.0 | 2,200.0 | 2.64× faster |
| integer remainder | 1,024 elements, int64 | 8,921.2 | 3,383.8 | 2.64× faster |
| Output reuse: not equal | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,521.1 | 3,208.4 | 2.66× faster |
| array equiv | 1,024 elements | 2,340.0 | 880.5 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,350.5 | 2,000.0 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 438.5 | 163.8 | 2.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,500.0 | 2.68× faster |
| integer operator.add | 3 elements, int64 | 553.2 | 206.4 | 2.68× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,015.0 | 1,120.1 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| array split | 3 elements | 8,351.6 | 3,090.0 | 2.70× faster |
| flatnonzero | 1,024 elements | 4,057.1 | 1,501.0 | 2.70× faster |
| Array method: max | 3 elements | 652.1 | 241.2 | 2.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,950.5 | 2,200.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,200.0 | 3,400.0 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,140.0 | 790.0 | 2.71× faster |
| Array method: prod | 3 elements | 810.0 | 299.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 1,900.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,060.0 | 390.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,200.5 | 10,000.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| Output reuse: fmax | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| 2D vector negation | pre-existing rows | 416.4 | 151.9 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: interp period | 512 elements | 18,285.2 | 6,635.0 | 2.76× faster |
| vstack | 1,024 elements | 3,398.5 | 1,233.0 | 2.76× faster |
| Output reuse: take | 512 × 3, float64 | 4,185.1 | 1,515.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,700.0 | 9,300.0 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,901.0 | 7,550.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 650.0 | 2.77× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,080.1 | 750.0 | 2.77× faster |
| transpose | 16 × 64 | 519.5 | 187.0 | 2.78× faster |
| 3D vector negation | pre-existing rows | 417.8 | 150.2 | 2.78× faster |
| nanmin | 1,024 elements, finite/NaN | 3,811.0 | 1,368.5 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,200.0 | 9,400.0 | 2.79× faster |
| Output reuse: round | 8 × 3, float64 | 1,310.0 | 470.0 | 2.79× faster |
| integer true divide | 3 elements, int64 | 1,009.2 | 362.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| Output reuse: equal | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,500.0 | 7,700.0 | 2.79× faster |
| unravel index | 3 elements | 947.5 | 337.5 | 2.81× faster |
| integer operator.negative | 3 elements, int64 | 472.6 | 168.2 | 2.81× faster |
| shape | 3 elements | 326.0 | 116.0 | 2.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| where | 1,024 elements | 1,976.0 | 702.0 | 2.81× faster |
| integer divide | 3 elements, int64 | 943.0 | 334.3 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.0 | 1,400.0 | 2.82× faster |
| transpose | 1 × 3 | 518.0 | 183.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| integer positive | 1,024 elements, int64 | 708.8 | 250.9 | 2.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| nanmax | 1,024 elements, finite/NaN | 3,832.6 | 1,353.0 | 2.83× faster |
| Array method: min | 3 elements | 726.6 | 256.5 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| copysign | 1,024 elements | 1,460.5 | 512.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| array equal | 1,024 elements | 2,115.0 | 739.0 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| split | 3 elements | 9,302.6 | 3,237.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 800.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.5 | 1,600.0 | 2.88× faster |
| copy | 1,024 elements | 923.0 | 320.5 | 2.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,100.0 | 9,400.0 | 2.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 937.7 | 324.7 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 28,601.0 | 9,900.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,080.0 | 1,060.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,300.0 | 3,200.0 | 2.91× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,270.0 | 780.0 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 820.0 | 2.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 20,700.0 | 7,100.0 | 2.92× faster |
| operator.floordiv | 1,024 elements | 7,787.4 | 2,671.0 | 2.92× faster |
| reshape | 1,024 elements | 934.0 | 320.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,800.0 | 7,100.0 | 2.93× faster |
| integer operator.positive | 1,024 elements, int64 | 720.4 | 244.6 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,251.0 | 9,900.5 | 2.95× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,170.0 | 1,410.0 | 2.96× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,450.0 | 2.97× faster |
| Array method: sum | 1,024 elements | 954.8 | 321.6 | 2.97× faster |
| diag | 3 elements | 1,264.5 | 425.5 | 2.97× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 235.0 | 2.98× faster |
| int64 | scalar 1,024 | 350.0 | 117.5 | 2.98× faster |
| diag | 32 elements | 1,683.0 | 565.0 | 2.98× faster |
| round.decimals | 3 elements | 3,254.5 | 1,085.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 400.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| int64 | scalar 3 | 350.0 | 116.5 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,651.0 | 9,200.0 | 3.01× faster |
| interp.unordered | 3 elements | 873.5 | 290.0 | 3.01× faster |
| intp | scalar 3 | 357.0 | 118.0 | 3.03× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 18,135.2 | 5,990.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,650.0 | 9,100.0 | 3.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,900.0 | 3.05× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,440.0 | 470.1 | 3.06× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,875.1 | 1,590.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,301.0 | 1,400.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 770.0 | 250.0 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 975.6 | 315.2 | 3.10× faster |
| count nonzero | 3 elements | 426.5 | 137.5 | 3.10× faster |
| degrees | 1,024 elements | 1,853.0 | 593.5 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.5 | 1,200.0 | 3.13× faster |
| around.decimals | 3 elements | 3,257.5 | 1,042.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,500.0 | 3.13× faster |
| rad2deg | 1,024 elements | 1,853.6 | 590.8 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| interp | 3 elements | 949.5 | 302.0 | 3.14× faster |
| eye | 2 × 2 | 1,462.5 | 465.0 | 3.15× faster |
| integer operator.true divide | 3 elements, int64 | 915.6 | 291.1 | 3.15× faster |
| Array protocol: reversed | 1,024 int64 elements | 34,974.5 | 11,092.1 | 3.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,050.0 | 1,600.0 | 3.16× faster |
| vstack | 3 elements | 2,655.0 | 841.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 1,105.0 | 350.0 | 3.16× faster |
| integer floor divide | 1,024 elements, int64 | 9,350.6 | 2,957.8 | 3.16× faster |
| fliplr | 3 elements | 468.5 | 148.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| integer floor divide | 3 elements, int64 | 670.0 | 210.8 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 5,100.0 | 1,600.0 | 3.19× faster |
| amax | 1,024 elements | 2,015.6 | 631.9 | 3.19× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| intp | scalar 1,024 | 381.0 | 118.5 | 3.22× faster |
| fliplr | 1,024 elements | 450.0 | 139.5 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,360.0 | 730.0 | 3.23× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,590.1 | 800.0 | 3.24× faster |
| Arguments: index range | 512 × 3, float64 | 27,985.4 | 8,630.1 | 3.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| isposinf | 1,024 elements | 2,681.5 | 823.5 | 3.26× faster |
| sort | 3 elements, non-monotonic | 1,049.5 | 322.0 | 3.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,201.0 | 1,900.0 | 3.26× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 958.5 | 293.1 | 3.27× faster |
| amin | 1,024 elements | 2,001.4 | 611.1 | 3.28× faster |
| Array protocol: iter | 3 int64 elements | 760.1 | 231.6 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,300.0 | 700.0 | 3.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,355.0 | 1,320.1 | 3.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| trace | 32 × 32 | 1,439.5 | 433.5 | 3.32× faster |
| Array protocol: iter | 1,024 int64 elements | 35,406.5 | 10,661.1 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 952.3 | 285.1 | 3.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,300.0 | 3.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,380.0 | 1,010.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,350.0 | 700.0 | 3.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,701.0 | 1,400.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,350.0 | 400.0 | 3.38× faster |
| Output reuse: clip | 8 × 3, float64 | 2,470.0 | 730.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as right operand | 975.3 | 288.1 | 3.39× faster |
| count nonzero | 1,024 elements | 882.5 | 260.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| in-place right shift | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,400.0 | 700.0 | 3.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,955.0 | 570.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 550.0 | 3.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| reshape | 3 elements | 989.0 | 284.5 | 3.48× faster |
| eye | 32 × 32 | 1,941.5 | 557.5 | 3.48× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 935.4 | 267.9 | 3.49× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,635.1 | 1,040.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,800.0 | 800.0 | 3.50× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.5 | 1,100.0 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 3,190.0 | 910.1 | 3.51× faster |
| array equiv | 3 elements | 1,811.0 | 516.5 | 3.51× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,450.0 | 3.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.5 | 1,900.0 | 3.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,500.0 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 959.6 | 271.5 | 3.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.5 | 1,300.0 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| outer | 1,024 elements | 12,068.2 | 3,403.5 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,130.0 | 600.0 | 3.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,600.0 | 3.56× faster |
| searchsorted | 1,024 elements | 14,034.2 | 3,931.1 | 3.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| broadcast arrays | 3 elements | 1,580.5 | 441.0 | 3.58× faster |
| distance | 1,024 elements | 3,015.7 | 840.7 | 3.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,700.1 | 1,030.0 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,895.2 | 3,030.1 | 3.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,840.1 | 510.0 | 3.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.5 | 1,300.0 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 952.1 | 262.8 | 3.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 571.5 | 157.5 | 3.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,050.0 | 2,200.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,050.0 | 4,100.0 | 3.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,380.1 | 2,010.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,800.0 | 3,750.5 | 3.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,100.0 | 2,200.0 | 3.68× faster |
| Array method: any | 3 elements | 1,521.5 | 413.0 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,000.0 | 3,800.0 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 979.9 | 265.7 | 3.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,800.1 | 1,030.0 | 3.69× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,800.1 | 1,030.0 | 3.69× faster |
| matmul | 3 elements | 830.1 | 224.2 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 947.9 | 255.3 | 3.71× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 964.1 | 259.1 | 3.72× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,940.0 | 520.0 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.5 | 1,500.0 | 3.73× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,200.0 | 3,800.0 | 3.74× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,910.0 | 510.0 | 3.75× faster |
| frombuffer.offset | 3 elements | 691.5 | 184.5 | 3.75× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,625.0 | 700.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 951.9 | 253.4 | 3.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,590.1 | 1,220.0 | 3.76× faster |
| trace | 1 × 3 | 1,499.5 | 398.5 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| all | 1,024 elements | 2,830.9 | 750.4 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 952.5 | 252.2 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 972.9 | 257.5 | 3.78× faster |
| full | 1,024 elements | 1,265.5 | 334.5 | 3.78× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,200.0 | 4,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,700.0 | 1,500.0 | 3.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,450.5 | 3,800.0 | 3.80× faster |
| positive | 1,024 elements | 891.8 | 234.5 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 970.3 | 254.6 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.5 | 1,100.0 | 3.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 31,890.5 | 8,280.1 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 800.0 | 3.88× faster |
| broadcast shapes | 3 elements | 1,467.0 | 378.0 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 719.5 | 185.3 | 3.88× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,505.0 | 1,160.0 | 3.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,200.0 | 3,900.5 | 3.90× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,600.0 | 4,000.0 | 3.90× faster |
| 2D vector addition | existing row, tuple as left operand | 776.6 | 198.7 | 3.91× faster |
| moveaxis | 16 × 64 | 3,647.1 | 933.0 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,290.0 | 330.0 | 3.91× faster |
| ravel multi index | 3 elements | 1,061.0 | 271.0 | 3.92× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,002.8 | 255.9 | 3.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 980.0 | 250.0 | 3.92× faster |
| broadcast arrays | 1,024 elements | 1,600.5 | 408.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,550.0 | 3,950.0 | 3.94× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,300.0 | 330.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,200.5 | 3,600.0 | 3.94× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,945.1 | 1,000.0 | 3.95× faster |
| flatnonzero | 3 elements | 1,486.0 | 376.0 | 3.95× faster |
| stack | 1,024 elements | 4,360.8 | 1,103.2 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.5 | 1,500.0 | 3.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 14,300.0 | 3,600.0 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.5 | 3,600.0 | 3.97× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,835.2 | 2,720.0 | 3.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,351.0 | 3,600.0 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,400.0 | 3,600.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 300.0 | 4.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,200.5 | 3,800.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,600.5 | 3,400.0 | 4.00× faster |
| frombuffer.offset | 1,024 elements | 761.5 | 189.5 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,300.0 | 4.03× faster |
| diff | 1,024 elements | 3,728.6 | 925.0 | 4.03× faster |
| rollaxis | 16 × 64 | 875.0 | 217.0 | 4.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,400.0 | 4,050.0 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,460.1 | 360.1 | 4.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,401.0 | 3,300.0 | 4.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,300.0 | 4,000.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 773.6 | 189.5 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,430.0 | 350.1 | 4.08× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,430.0 | 350.0 | 4.09× faster |
| linspace: dtype=int64 | 512 samples | 8,910.1 | 2,180.0 | 4.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,350.0 | 4,000.0 | 4.09× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 751.4 | 183.5 | 4.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 774.7 | 189.1 | 4.10× faster |
| integer operator.matmul | 3 elements, int64 | 788.9 | 192.3 | 4.10× faster |
| rollaxis | 1 × 3 | 872.0 | 212.5 | 4.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 7,800.0 | 1,900.0 | 4.11× faster |
| Array method: sum | 3 elements | 658.8 | 160.3 | 4.11× faster |
| full like | 1,024 elements | 1,527.0 | 371.5 | 4.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,800.0 | 3,600.0 | 4.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 14,000.0 | 3,400.0 | 4.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,000.0 | 3,400.0 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,600.0 | 3,300.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,650.5 | 3,300.0 | 4.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,940.1 | 2,160.0 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| moveaxis | 1 × 3 | 3,729.6 | 900.0 | 4.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,300.0 | 4.15× faster |
| Output reuse: radians | 512 × 3, float64 | 2,620.1 | 630.0 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 782.3 | 187.6 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 798.1 | 191.1 | 4.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,500.0 | 3,950.0 | 4.18× faster |
| broadcast shapes | 1,024 elements | 1,564.5 | 374.5 | 4.18× faster |
| 3D vector addition | existing row, tuple as left operand | 801.0 | 191.7 | 4.18× faster |
| fabs | 1,024 elements | 1,881.5 | 449.5 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 770.6 | 183.4 | 4.20× faster |
| 2D vector addition | existing row, tuple as right operand | 774.4 | 184.2 | 4.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,750.0 | 3,500.5 | 4.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,400.0 | 4.21× faster |
| where | 3 elements | 952.0 | 225.6 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 802.6 | 190.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,501.0 | 1,300.0 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 788.9 | 186.0 | 4.24× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,825.2 | 2,550.0 | 4.25× faster |
| Array method: any | 1,024 elements | 1,929.0 | 454.0 | 4.25× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 798.1 | 187.4 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,800.0 | 4.28× faster |
| cumsum | 1,024 elements | 4,651.6 | 1,086.5 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,300.0 | 3,100.0 | 4.29× faster |
| interp.unordered | 1,024 elements | 56,742.3 | 13,201.7 | 4.30× faster |
| ix  | 1,024 elements | 3,089.4 | 717.8 | 4.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,700.0 | 1,090.0 | 4.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,550.5 | 3,600.0 | 4.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,800.0 | 1,800.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: searchsorted right | 512 elements | 1,350.0 | 310.0 | 4.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,400.0 | 4.36× faster |
| Arguments: searchsorted right | 8 elements | 1,310.0 | 300.0 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| diff | 3 elements | 2,675.0 | 610.5 | 4.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,700.0 | 1,300.0 | 4.38× faster |
| vecdot | 3 elements | 744.0 | 169.0 | 4.40× faster |
| array equal | 3 elements | 1,825.5 | 414.5 | 4.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,450.5 | 3,500.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| stack | 3 elements | 3,146.5 | 710.4 | 4.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,950.5 | 3,600.0 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 800.3 | 180.5 | 4.43× faster |
| full | 3 elements | 897.0 | 202.0 | 4.44× faster |
| Output reuse: std | 512 × 3, float64 | 30,370.4 | 6,835.1 | 4.44× faster |
| Output reuse: sum | 512 × 3, float64 | 9,865.1 | 2,215.0 | 4.45× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,605.4 | 7,080.1 | 4.46× faster |
| ix  | 3 elements | 3,092.2 | 691.8 | 4.47× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,600.0 | 800.0 | 4.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,750.5 | 3,500.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| ones | 1,024 elements | 1,301.3 | 289.1 | 4.50× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,490.0 | 330.1 | 4.51× faster |
| Output reuse: var | 512 × 3, float64 | 29,285.4 | 6,460.1 | 4.53× faster |
| hstack | 1,024 elements | 2,474.5 | 545.6 | 4.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 1,300.0 | 4.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,910.1 | 2,180.1 | 4.55× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,830.0 | 620.0 | 4.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,700.0 | 3,000.0 | 4.57× faster |
| identity | 32 × 32 | 2,725.0 | 596.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.5 | 1,200.0 | 4.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.5 | 1,200.0 | 4.58× faster |
| Arguments: index range | 8 × 3, float64 | 3,165.1 | 690.0 | 4.59× faster |
| Arguments: var ddof | 512 × 3, float64 | 31,010.4 | 6,750.1 | 4.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 855.1 | 184.2 | 4.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.5 | 700.0 | 4.64× faster |
| unique: return index | 512 elements | 14,815.2 | 3,190.1 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.5 | 300.0 | 4.67× faster |
| Arguments: std dtype | 512 × 3, float64 | 32,180.4 | 6,880.1 | 4.68× faster |
| identity | 2 × 2 | 2,320.0 | 496.0 | 4.68× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,210.0 | 470.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 879.7 | 185.7 | 4.74× faster |
| 2D vector cross product | pre-existing rows | 515.2 | 108.7 | 4.74× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,900.0 | 400.5 | 4.74× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 30,201.0 | 6,300.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,490.1 | 720.0 | 4.85× faster |
| array | 1,024 elements | 28,374.4 | 5,843.3 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,400.0 | 700.0 | 4.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,330.0 | 685.0 | 4.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,815.1 | 990.0 | 4.86× faster |
| take | 3 elements | 1,320.0 | 270.0 | 4.89× faster |
| deg2rad | 1,024 elements | 1,856.9 | 379.4 | 4.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| full like | 3 elements | 1,162.0 | 237.0 | 4.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| Arguments: var correction | 512 × 3, float64 | 31,245.4 | 6,350.0 | 4.92× faster |
| zeros like: dtype=bool | 8 elements | 1,280.0 | 260.0 | 4.92× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,400.1 | 690.1 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 1,500.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 1,500.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,401.0 | 1,500.0 | 4.93× faster |
| Arguments: unique equal nan | 512 elements | 14,475.2 | 2,930.0 | 4.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 30,785.4 | 6,230.1 | 4.94× faster |
| expand dims | 1,024 elements | 2,087.5 | 421.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,950.0 | 1,400.0 | 4.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,960.1 | 1,400.0 | 4.97× faster |
| repeat | 3 elements | 1,140.5 | 229.0 | 4.98× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,345.0 | 470.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,500.0 | 1,500.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 4,000.0 | 800.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.5 | 600.0 | 5.00× faster |
| radians | 1,024 elements | 1,869.2 | 373.3 | 5.01× faster |
| expand dims | 3 elements | 2,128.0 | 421.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 1,500.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,400.0 | 5.07× faster |
| unique: return counts | 512 elements | 15,165.2 | 2,990.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| cross | 1,024 × 3 | 30,585.4 | 6,019.2 | 5.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,170.0 | 820.0 | 5.09× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,550.0 | 500.1 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,490.1 | 880.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,450.0 | 5.10× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,610.0 | 510.0 | 5.12× faster |
| broadcast to | 3 elements | 2,982.0 | 582.5 | 5.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 800.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,655.0 | 710.0 | 5.15× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,660.0 | 710.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.5 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,100.0 | 5.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,550.0 | 490.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 1,400.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 650.0 | 5.23× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,290.0 | 435.0 | 5.26× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,385.2 | 1,780.1 | 5.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,745.1 | 710.0 | 5.27× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,165.1 | 1,735.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 1,400.0 | 5.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,700.1 | 700.0 | 5.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 8,410.1 | 1,590.0 | 5.29× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 30,200.0 | 5,700.0 | 5.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 7,210.0 | 1,360.0 | 5.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,470.1 | 840.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| meshgrid | two 32-element vectors | 17,344.2 | 3,240.5 | 5.35× faster |
| inner | 3 elements | 843.5 | 157.5 | 5.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,500.0 | 1,400.0 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 800.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,800.0 | 700.0 | 5.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,800.0 | 700.0 | 5.43× faster |
| broadcast to | 1,024 elements | 3,076.5 | 566.0 | 5.44× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,595.0 | 660.0 | 5.45× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,701.0 | 4,900.0 | 5.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 15,525.2 | 2,840.1 | 5.47× faster |
| Arguments: std correction | 512 × 3, float64 | 37,740.5 | 6,880.1 | 5.49× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 1,320.0 | 240.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,300.0 | 600.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.5 | 600.0 | 5.50× faster |
| indices | 32 × 32 | 4,141.6 | 751.0 | 5.51× faster |
| determinant | 32 × 32 | 10,451.1 | 1,893.0 | 5.52× faster |
| linalg.det | 32 × 32 | 10,463.9 | 1,890.7 | 5.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,100.5 | 1,100.0 | 5.55× faster |
| Array method: all | 3 elements | 1,331.8 | 238.4 | 5.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 250.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,850.0 | 1,400.0 | 5.61× faster |
| zeros like: dtype=int | 8 elements | 1,350.0 | 240.0 | 5.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,690.0 | 300.0 | 5.63× faster |
| ones like | 1,024 elements | 1,940.0 | 344.0 | 5.64× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,625.1 | 640.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,700.0 | 300.0 | 5.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,540.0 | 800.0 | 5.67× faster |
| operator.matmul | 3 elements | 837.0 | 147.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,725.0 | 300.0 | 5.75× faster |
| Array method: mean | 1,024 elements | 3,445.5 | 599.0 | 5.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,300.0 | 920.0 | 5.76× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,765.1 | 1,520.0 | 5.77× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,645.1 | 1,320.0 | 5.79× faster |
| zeros like: dtype=bool | 512 elements | 1,480.0 | 255.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.5 | 1,100.0 | 5.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| outer | 3 elements | 1,994.0 | 342.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| ravel multi index | 1,024 elements | 4,960.1 | 839.0 | 5.91× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,550.0 | 600.0 | 5.92× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,015.1 | 1,350.1 | 5.94× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,350.9 | 11,310.2 | 5.95× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 600.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 200.0 | 6.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,530.9 | 11,165.1 | 6.05× faster |
| vector norm: ord=0, axis=0 | 512 elements | 6,130.1 | 1,010.0 | 6.07× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,250.0 | 370.0 | 6.08× faster |
| Output reuse: mean | 512 × 3, float64 | 13,610.2 | 2,230.0 | 6.10× faster |
| Output reuse: ptp | 512 × 3, float64 | 35,520.5 | 5,750.1 | 6.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,485.9 | 10,590.1 | 6.18× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 26,001.0 | 4,200.0 | 6.19× faster |
| random.uniform | 3 elements | 2,006.5 | 324.0 | 6.19× faster |
| dot | 3 elements | 656.5 | 106.0 | 6.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| zeros like: dtype=int | 512 elements | 1,650.0 | 265.0 | 6.23× faster |
| sum | 1,024 elements | 2,052.3 | 329.3 | 6.23× faster |
| linspace: dtype=float64 | 512 samples | 7,060.1 | 1,130.0 | 6.25× faster |
| zeros like: dtype=float | 512 elements | 1,635.0 | 260.0 | 6.29× faster |
| meshgrid | two 3-element vectors | 15,516.7 | 2,456.0 | 6.32× faster |
| std | 1,024 elements | 13,838.7 | 2,175.5 | 6.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| ptp | 3 elements | 2,623.0 | 407.5 | 6.44× faster |
| ones | 3 elements | 944.9 | 146.4 | 6.45× faster |
| Array protocol: contains | 1,024 int64 elements | 2,285.1 | 354.0 | 6.46× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,680.0 | 260.0 | 6.46× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,940.8 | 9,865.2 | 6.48× faster |
| 3D vector dot product | pre-existing rows | 686.4 | 105.3 | 6.52× faster |
| 2D vector dot product | pre-existing rows | 682.5 | 104.4 | 6.54× faster |
| Arguments: interp period | 8 elements | 11,415.2 | 1,740.0 | 6.56× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,405.3 | 3,089.0 | 6.61× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,005.1 | 1,040.1 | 6.74× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,985.3 | 2,810.0 | 6.76× faster |
| Output reuse: nansum | 512 × 3, float64 | 15,650.2 | 2,310.1 | 6.77× faster |
| Arguments: clip aliases | 8 × 3, float64 | 3,050.0 | 450.0 | 6.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,230.1 | 770.0 | 6.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| 3D vector squared length | pre-existing rows | 700.0 | 102.9 | 6.80× faster |
| 2D vector squared length | pre-existing rows | 700.3 | 102.6 | 6.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,920.3 | 2,915.0 | 6.83× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 7,120.1 | 1,040.0 | 6.85× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,470.0 | 360.0 | 6.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 12,400.0 | 1,800.0 | 6.89× faster |
| squared length | 3 elements | 714.7 | 103.6 | 6.90× faster |
| Output reuse: amax | 512 × 3, float64 | 17,470.3 | 2,520.1 | 6.93× faster |
| Array method: mean | 3 elements | 3,024.5 | 436.0 | 6.94× faster |
| linspace: dtype=bool | 512 samples | 7,840.1 | 1,130.0 | 6.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,205.1 | 750.0 | 6.94× faster |
| around | 3 elements | 1,472.0 | 211.0 | 6.98× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,400.0 | 200.0 | 7.00× faster |
| ones like | 3 elements | 1,524.0 | 217.5 | 7.01× faster |
| zeros like | 3 elements | 1,331.6 | 189.8 | 7.02× faster |
| isneginf | 3 elements | 1,495.0 | 213.0 | 7.02× faster |
| argsort | 3 elements, non-monotonic | 1,641.0 | 233.5 | 7.03× faster |
| argmin | 3 elements | 1,446.5 | 205.0 | 7.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,980.1 | 280.0 | 7.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 5,000.0 | 700.0 | 7.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,650.0 | 230.0 | 7.17× faster |
| argwhere | 1,024 elements | 6,384.8 | 886.9 | 7.20× faster |
| argmax | 3 elements | 1,447.0 | 200.5 | 7.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,900.0 | 400.0 | 7.25× faster |
| nansum | 1,024 elements, finite/NaN | 8,531.6 | 1,171.5 | 7.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 5,100.0 | 700.0 | 7.29× faster |
| Output reuse: amin | 512 × 3, float64 | 18,265.2 | 2,480.0 | 7.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,750.5 | 2,000.0 | 7.38× faster |
| diagflat | 32 elements | 4,723.6 | 638.5 | 7.40× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,410.0 | 730.0 | 7.41× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,520.3 | 2,630.0 | 7.42× faster |
| searchsorted | 3 elements | 1,265.5 | 169.0 | 7.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,050.5 | 400.0 | 7.63× faster |
| Output reuse: prod | 8 × 3, float64 | 2,220.0 | 290.0 | 7.66× faster |
| hstack | 3 elements | 1,811.0 | 236.1 | 7.67× faster |
| linspace: array endpoints, axis=1 | 512 samples | 28,625.4 | 3,730.1 | 7.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,520.1 | 715.0 | 7.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: sum | 8 × 3, float64 | 2,415.0 | 310.0 | 7.79× faster |
| Output reuse: prod | 512 × 3, float64 | 9,590.1 | 1,230.0 | 7.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 500.0 | 7.80× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,835.1 | 490.0 | 7.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,100.0 | 1,800.0 | 7.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,635.1 | 970.0 | 7.87× faster |
| Output reuse: amax | 8 × 3, float64 | 2,530.1 | 320.0 | 7.91× faster |
| round | 3 elements | 1,360.3 | 171.2 | 7.95× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,200.8 | 7,320.1 | 7.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,350.5 | 1,800.0 | 7.97× faster |
| linspace: endpoint=False | 512 samples | 5,665.1 | 710.0 | 7.98× faster |
| interp.periodic | 3 elements | 11,316.1 | 1,416.0 | 7.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.5 | 400.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,445.0 | 305.0 | 8.02× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,370.8 | 7,640.1 | 8.03× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,830.1 | 350.0 | 8.09× faster |
| zeros like | 1,024 elements | 2,125.2 | 262.5 | 8.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,055.8 | 7,520.1 | 8.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,660.9 | 7,590.1 | 8.12× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,880.8 | 7,355.1 | 8.14× faster |
| Output reuse: amin | 8 × 3, float64 | 2,530.0 | 310.0 | 8.16× faster |
| Output reuse: all | 8 × 3, float64 | 2,370.0 | 290.0 | 8.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| indices | 2 × 2 | 2,790.5 | 337.0 | 8.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,990.7 | 6,590.1 | 8.34× faster |
| Output reuse: any | 8 × 3, float64 | 2,420.0 | 290.0 | 8.34× faster |
| cumsum | 3 elements | 1,943.5 | 231.5 | 8.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 63,080.9 | 7,505.1 | 8.41× faster |
| isclose | 1,024 elements | 22,260.8 | 2,637.0 | 8.44× faster |
| prod | 3 elements | 1,922.5 | 227.5 | 8.45× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,595.9 | 7,350.1 | 8.52× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,960.0 | 230.0 | 8.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,260.1 | 725.0 | 8.63× faster |
| diagflat | 3 elements | 4,439.1 | 513.0 | 8.65× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,750.8 | 6,870.1 | 8.70× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,685.8 | 6,610.1 | 8.73× faster |
| linspace: retstep=True | 512 samples | 6,515.1 | 740.0 | 8.80× faster |
| linspace: dtype=int64 | 8 samples | 7,220.1 | 820.0 | 8.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,595.8 | 6,695.1 | 8.90× faster |
| linspace | 1,024 elements | 7,629.0 | 850.8 | 8.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 6,295.1 | 700.0 | 8.99× faster |
| tile | 1,024 elements | 4,573.1 | 507.0 | 9.02× faster |
| isposinf | 3 elements | 1,803.0 | 199.0 | 9.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,210.1 | 680.0 | 9.13× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,980.8 | 6,815.1 | 9.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,315.1 | 680.0 | 9.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 62,260.9 | 6,665.1 | 9.34× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,315.1 | 990.0 | 9.41× faster |
| Arguments: unique options | 512 elements | 36,000.5 | 3,810.0 | 9.45× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 62,965.8 | 6,650.1 | 9.47× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,385.8 | 6,740.1 | 9.55× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,985.4 | 3,550.0 | 9.57× faster |
| Output reuse: all | 512 × 3, float64 | 8,050.1 | 840.0 | 9.58× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,580.9 | 6,720.1 | 9.61× faster |
| clip | 3 elements | 2,451.1 | 254.8 | 9.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 12,010.2 | 1,225.0 | 9.80× faster |
| mean | 1,024 elements | 4,399.1 | 447.0 | 9.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,500.0 | 9.87× faster |
| squared distance | 3 elements | 1,130.5 | 114.0 | 9.92× faster |
| 2D vector squared distance | pre-existing rows | 1,127.1 | 112.6 | 10.01× faster |
| 3D vector squared distance | pre-existing rows | 1,137.5 | 112.2 | 10.14× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,450.0 | 240.0 | 10.21× faster |
| determinant | 3 × 3 | 3,169.3 | 310.1 | 10.22× faster |
| any | 3 elements | 2,880.5 | 281.0 | 10.25× faster |
| linalg.det | 3 × 3 | 3,196.4 | 311.5 | 10.26× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,570.1 | 250.0 | 10.28× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,500.0 | 1,400.0 | 10.36× faster |
| cumprod | 3 elements | 2,064.0 | 198.7 | 10.39× faster |
| Array protocol: repr | 1,024 int64 elements | 45,165.6 | 4,321.6 | 10.45× faster |
| unique: return index | 8 elements | 6,230.1 | 590.0 | 10.56× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,800.5 | 2,900.0 | 10.62× faster |
| amax | 3 elements | 1,745.5 | 163.3 | 10.69× faster |
| amin | 3 elements | 1,752.8 | 163.6 | 10.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.0 | 1,400.0 | 10.86× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,285.1 | 210.0 | 10.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,490.1 | 320.0 | 10.91× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,960.0 | 270.0 | 10.96× faster |
| linspace: endpoint=False | 8 samples | 5,070.1 | 460.0 | 11.02× faster |
| linspace: dtype=float64 | 8 samples | 6,530.1 | 590.0 | 11.07× faster |
| sum | 3 elements | 1,986.9 | 179.0 | 11.10× faster |
| linspace: dtype=bool | 8 samples | 6,840.1 | 610.0 | 11.21× faster |
| linspace: retstep=True | 8 samples | 5,640.0 | 500.0 | 11.28× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,610.1 | 320.0 | 11.28× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 27,125.4 | 2,280.0 | 11.90× faster |
| Output reuse: any | 512 × 3, float64 | 7,810.1 | 650.0 | 12.02× faster |
| any | 1,024 elements | 3,390.5 | 281.0 | 12.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 28,080.4 | 2,300.0 | 12.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 27,430.4 | 2,240.1 | 12.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,800.5 | 1,200.0 | 12.33× faster |
| allclose | 1,024 elements | 25,036.8 | 2,027.5 | 12.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,900.0 | 1,200.0 | 12.42× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,970.1 | 400.0 | 12.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,050.0 | 1,200.0 | 12.54× faster |
| distance | 3 elements | 2,181.9 | 171.7 | 12.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,650.0 | 1,150.0 | 12.74× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 28,300.5 | 2,200.0 | 12.86× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,020.0 | 390.0 | 12.87× faster |
| 2D vector length (norm) | pre-existing rows | 1,526.5 | 117.6 | 12.98× faster |
| linalg.norm | 3 elements | 1,571.9 | 120.5 | 13.04× faster |
| 3D vector length (norm) | pre-existing rows | 1,567.6 | 119.9 | 13.07× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,100.0 | 2,300.0 | 13.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,900.0 | 1,200.0 | 13.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,180.1 | 315.0 | 13.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,050.5 | 1,200.0 | 13.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,490.0 | 260.0 | 13.42× faster |
| nansum | 3 elements, finite/NaN | 4,505.6 | 331.5 | 13.59× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,550.0 | 260.0 | 13.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,400.0 | 1,200.0 | 13.67× faster |
| 3D vector distance | pre-existing rows | 2,328.6 | 168.7 | 13.80× faster |
| mean | 3 elements | 3,749.0 | 271.0 | 13.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 40,150.0 | 2,900.0 | 13.84× faster |
| all | 3 elements | 2,382.1 | 171.9 | 13.86× faster |
| 2D vector distance | pre-existing rows | 2,305.5 | 165.6 | 13.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,300.5 | 1,150.0 | 14.17× faster |
| unravel index | 1,024 elements | 15,052.2 | 1,052.5 | 14.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 22,990.3 | 1,475.0 | 15.59× faster |
| roll | 1,024 elements | 9,917.1 | 633.5 | 15.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 900.0 | 15.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,300.5 | 900.0 | 15.89× faster |
| Output reuse: mean | 8 × 3, float64 | 5,190.0 | 320.0 | 16.22× faster |
| normalize | 3 elements | 2,475.8 | 151.1 | 16.39× faster |
| argwhere | 3 elements | 3,045.2 | 184.9 | 16.47× faster |
| linspace | 3 elements | 5,574.8 | 338.4 | 16.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,000.0 | 900.0 | 16.67× faster |
| tile | 3 elements | 3,930.6 | 233.0 | 16.87× faster |
| 3D vector normalization | pre-existing rows | 2,536.8 | 150.1 | 16.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,400.0 | 900.0 | 17.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 900.0 | 17.11× faster |
| 2D vector normalization | pre-existing rows | 2,560.6 | 149.4 | 17.14× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 359,649.8 | 20,830.3 | 17.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 900.0 | 17.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,700.0 | 900.0 | 17.44× faster |
| Array protocol: contains | 3 int64 elements | 1,762.7 | 101.0 | 17.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,550.5 | 800.0 | 18.19× faster |
| Output reuse: std | 8 × 3, float64 | 11,660.1 | 640.0 | 18.22× faster |
| Output reuse: var | 8 × 3, float64 | 11,525.2 | 630.0 | 18.29× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,320.1 | 235.0 | 18.38× faster |
| roll | 3 elements | 9,095.1 | 493.0 | 18.45× faster |
| nanmax | 3 elements, finite/NaN | 3,389.5 | 182.0 | 18.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,101.0 | 700.0 | 18.72× faster |
| nanmin | 3 elements, finite/NaN | 3,345.0 | 176.5 | 18.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,210.1 | 320.0 | 19.41× faster |
| Arguments: var ddof | 8 × 3, float64 | 12,310.1 | 610.0 | 20.18× faster |
| random.randint | 3 elements | 6,773.1 | 332.0 | 20.40× faster |
| Arguments: unique equal nan | 8 elements | 11,940.1 | 560.0 | 21.32× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,755.1 | 590.0 | 21.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,001.0 | 600.0 | 21.67× faster |
| Arguments: var correction | 8 × 3, float64 | 12,030.1 | 550.0 | 21.87× faster |
| unique: axis=0, return counts | 512 × 2 | 237,253.1 | 10,670.2 | 22.24× faster |
| unique: axis=0, return index | 512 × 2 | 249,323.3 | 11,155.1 | 22.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,650.0 | 600.0 | 22.75× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 278,163.7 | 12,205.2 | 22.79× faster |
| Arguments: var dtype | 8 × 3, float64 | 12,225.1 | 530.0 | 23.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 20,345.3 | 880.0 | 23.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,901.0 | 600.0 | 23.17× faster |
| Arguments: std correction | 8 × 3, float64 | 12,520.1 | 530.0 | 23.62× faster |
| unique: return counts | 8 elements | 11,705.1 | 490.0 | 23.89× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,635.1 | 520.0 | 24.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,550.0 | 600.0 | 25.92× faster |
| Arguments: unique options | 8 elements | 23,250.3 | 890.1 | 26.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,750.0 | 600.0 | 26.25× faster |
| unique: return index, return counts, return inverse | 8 elements | 22,220.3 | 800.0 | 27.78× faster |
| unique with inverse indices | 8 elements, float64, reversed | 17,000.5 | 600.0 | 28.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,450.5 | 600.0 | 29.08× faster |
| unique | 3 elements | 11,200.0 | 361.8 | 30.96× faster |
| isclose | 3 elements | 17,603.7 | 551.5 | 31.92× faster |
| std | 3 elements | 11,656.7 | 327.0 | 35.65× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 58,200.8 | 1,080.0 | 53.89× faster |
| allclose | 3 elements | 20,335.3 | 357.0 | 56.96× faster |
| unique: axis=0, return index | 8 × 2 | 45,460.6 | 700.1 | 64.93× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 63,425.8 | 900.0 | 70.47× faster |
| unique: axis=0, return counts | 8 × 2 | 52,225.7 | 680.0 | 76.80× faster |
| cross | 3 elements | 22,417.3 | 157.1 | 142.69× faster |
| 3D vector cross product | pre-existing rows | 22,292.3 | 153.8 | 144.94× faster |
| Array protocol: repr | 3 int64 elements | 31,918.4 | 164.4 | 194.15× faster |
| coplanar | 4 points | 29,185.9 | 76.5 | 381.52× faster |
| coplanar | 1,024 points | 1,352,788.5 | 1,614.5 | 837.90× faster |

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
