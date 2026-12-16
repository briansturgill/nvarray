# nvarray full benchmark (x86_64, linux)

**2026-12-16 04:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1994/1997**
Median nvarray vs NumPy: **3.16× faster** · Average nvarray vs NumPy: **5.19× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.1 | 52.1 | 1.11× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 87.2 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.2 | 86.0 | 1.05× slower |
| Output reuse: power | 512 × 3, float64 | 25,268.7 | 25,217.5 | 1.00× faster |
| integer maximum | 1,024 elements, int64 | 683.0 | 678.4 | 1.01× faster |
| ascontiguousarray | 3 elements | 89.9 | 87.5 | 1.03× faster |
| integer minimum | 1,024 elements, int64 | 705.5 | 678.3 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,147.4 | 60,711.5 | 1.04× faster |
| divmod | 1,024 elements | 10,230.8 | 9,782.5 | 1.05× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.9 | 134.6 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,932.0 | 66,946.0 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,668.4 | 21,323.4 | 1.06× faster |
| Array protocol: len | 1,024 int64 elements | 50.4 | 47.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 214.6 | 200.0 | 1.07× faster |
| in-place mod | 1,024 elements | 9,047.0 | 8,379.5 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,806.6 | 12,721.5 | 1.09× faster |
| ascontiguousarray | 1,024 elements | 95.7 | 87.8 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,719.9 | 2,485.6 | 1.09× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,880.1 | 3,534.1 | 1.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,710.3 | 16,112.4 | 1.10× faster |
| Array method: tolist | 3 elements | 125.5 | 113.1 | 1.11× faster |
| remainder | 1,024 elements | 8,057.3 | 7,228.4 | 1.11× faster |
| mod | 1,024 elements | 8,076.7 | 7,220.9 | 1.12× faster |
| power | 3 elements | 413.8 | 369.9 | 1.12× faster |
| pow | 3 elements | 415.4 | 369.5 | 1.12× faster |
| add | 1,024 elements | 742.7 | 660.6 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 139.5 | 123.6 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.8 | 120.8 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.4 | 120.4 | 1.13× faster |
| floor divide | 1,024 elements | 8,933.3 | 7,882.0 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 869.0 | 766.0 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.3 | 121.8 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 286.5 | 249.8 | 1.15× faster |
| Array method: reshape | 1,024 elements | 208.3 | 180.8 | 1.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,761.0 | 1,512.0 | 1.16× faster |
| remainder | 3 elements | 388.6 | 333.6 | 1.16× faster |
| mod | 3 elements | 389.0 | 333.3 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.8 | 151.7 | 1.18× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 886.5 | 751.0 | 1.18× faster |
| fmin.different | 1,024 elements | 705.7 | 594.1 | 1.19× faster |
| trunc | 3 elements | 374.1 | 313.7 | 1.19× faster |
| isnan | 1,024 elements | 569.1 | 472.3 | 1.20× faster |
| Output reuse: degrees | 8 × 3, float64 | 402.3 | 333.7 | 1.21× faster |
| square | 3 elements | 371.2 | 306.8 | 1.21× faster |
| fmax | 1,024 elements | 773.1 | 638.9 | 1.21× faster |
| fmin | 1,024 elements | 772.1 | 637.3 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.2 | 88.2 | 1.22× faster |
| round.decimals | 1,024 elements | 3,657.9 | 3,004.1 | 1.22× faster |
| around.decimals | 1,024 elements | 3,621.8 | 2,948.4 | 1.23× faster |
| multiply | 1,024 elements | 655.9 | 532.8 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,581.6 | 1,268.4 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,123.1 | 2,491.8 | 1.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,051.2 | 836.8 | 1.26× faster |
| subtract | 1,024 elements | 697.2 | 550.9 | 1.27× faster |
| floor divide | 3 elements | 391.8 | 309.1 | 1.27× faster |
| Array method: astype | 1,024 elements | 817.9 | 644.8 | 1.27× faster |
| logical not | 1,024 elements | 1,062.3 | 836.7 | 1.27× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,416.7 | 1,114.6 | 1.27× faster |
| Array method: transpose | 3 elements | 268.3 | 210.1 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,218.5 | 50,884.3 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,478.5 | 45,600.8 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,814.7 | 9,927.9 | 1.29× faster |
| Array method: transpose | 1,024 elements | 267.4 | 205.6 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,776.6 | 9,803.2 | 1.30× faster |
| Array method: reshape | 3 elements | 208.6 | 159.5 | 1.31× faster |
| divide | 1,024 elements | 942.2 | 716.8 | 1.31× faster |
| square | 1,024 elements | 624.7 | 474.1 | 1.32× faster |
| true divide | 1,024 elements | 949.9 | 716.7 | 1.33× faster |
| Arguments: bincount weights | 512 elements | 1,052.0 | 793.7 | 1.33× faster |
| Output reuse: ceil | 512 × 3, float64 | 754.2 | 569.0 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 386.3 | 291.2 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 894.5 | 674.0 | 1.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,259.8 | 946.5 | 1.33× faster |
| sign | 1,024 elements | 1,193.9 | 893.7 | 1.34× faster |
| sqrt | 1,024 elements | 1,153.3 | 861.6 | 1.34× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 961.5 | 717.5 | 1.34× faster |
| where | 1,024 elements | 1,711.1 | 1,275.9 | 1.34× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 899.0 | 668.5 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 155.9 | 115.6 | 1.35× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,558.0 | 1,155.0 | 1.35× faster |
| Output reuse: trunc | 8 × 3, float64 | 388.6 | 287.8 | 1.35× faster |
| Output reuse: floor | 512 × 3, float64 | 771.5 | 570.3 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.8 | 115.8 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 738.0 | 1.36× faster |
| integer divide | 1,024 elements, int64 | 2,433.3 | 1,788.8 | 1.36× faster |
| integer true divide | 1,024 elements, int64 | 2,437.3 | 1,789.4 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,382.7 | 1,008.0 | 1.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,446.9 | 1,776.7 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,451.9 | 1,049.5 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,563.6 | 9,063.0 | 1.39× faster |
| Output reuse: square | 512 × 3, float64 | 762.9 | 550.1 | 1.39× faster |
| isfinite | 1,024 elements | 605.9 | 433.4 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,217.5 | 866.5 | 1.41× faster |
| Output reuse: arccos | 8 × 3, float64 | 528.3 | 375.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,074.0 | 761.5 | 1.41× faster |
| Array method: ravel | 1,024 elements | 140.0 | 99.1 | 1.41× faster |
| ceil | 1,024 elements | 602.9 | 426.4 | 1.41× faster |
| hypot | 1,024 elements | 9,084.7 | 6,410.0 | 1.42× faster |
| Output reuse: cos | 8 × 3, float64 | 524.9 | 370.3 | 1.42× faster |
| Array method: ravel | 3 elements | 140.3 | 98.9 | 1.42× faster |
| Array method: all | 1,024 elements | 1,313.7 | 926.0 | 1.42× faster |
| Output reuse: negative | 512 × 3, float64 | 753.3 | 530.2 | 1.42× faster |
| floor | 1,024 elements | 606.0 | 425.7 | 1.42× faster |
| frombuffer.writable | 3 elements | 238.5 | 167.0 | 1.43× faster |
| Output reuse: sinh | 8 × 3, float64 | 719.7 | 503.8 | 1.43× faster |
| log | 1,024 elements | 6,080.6 | 4,230.1 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,376.0 | 952.0 | 1.45× faster |
| float64 | scalar 3 | 131.8 | 90.2 | 1.46× faster |
| float64 | scalar 1,024 | 132.1 | 90.2 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 245.5 | 166.9 | 1.47× faster |
| atleast 1d | 1,024 elements | 243.5 | 165.5 | 1.47× faster |
| atleast 1d | 3 elements | 243.9 | 165.6 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,563.2 | 1,060.7 | 1.47× faster |
| sqrt out | 512 elements | 774.8 | 523.4 | 1.48× faster |
| integer negative | 1,024 elements, int64 | 513.4 | 346.5 | 1.48× faster |
| Output reuse: tan | 8 × 3, float64 | 548.1 | 369.9 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,510.6 | 3,711.0 | 1.48× faster |
| iterable | 3 elements | 124.3 | 83.7 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,002.4 | 669.3 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 546.9 | 363.0 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 842.0 | 557.4 | 1.51× faster |
| abs | 1,024 elements | 579.7 | 383.0 | 1.51× faster |
| exp | 1,024 elements | 6,065.1 | 4,000.9 | 1.52× faster |
| iterable | 1,024 elements | 126.6 | 83.5 | 1.52× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,161.0 | 1,423.0 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,056.3 | 694.9 | 1.52× faster |
| not equal | 1,024 elements | 526.9 | 344.5 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.9 | 305.3 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 386.5 | 250.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,805.5 | 1,167.5 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.8 | 302.6 | 1.55× faster |
| normalize | 1,024 elements | 2,663.4 | 1,707.0 | 1.56× faster |
| absolute | 1,024 elements | 602.7 | 382.6 | 1.58× faster |
| zeros | 3 elements | 169.1 | 107.1 | 1.58× faster |
| Output reuse: invert | 512 × 3, int64 | 659.2 | 417.1 | 1.58× faster |
| integer add | 1,024 elements, int64 | 627.8 | 397.0 | 1.58× faster |
| nvarray | 3 elements | 169.0 | 105.5 | 1.60× faster |
| empty | 3 elements | 166.9 | 104.1 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 687.4 | 427.5 | 1.61× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,211.0 | 753.0 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,174.5 | 2,570.5 | 1.62× faster |
| Array method: min | 1,024 elements | 726.4 | 446.0 | 1.63× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 880.2 | 539.2 | 1.63× faster |
| integer operator.subtract | 1,024 elements, int64 | 705.9 | 431.5 | 1.64× faster |
| ndim | 1,024 elements | 180.2 | 109.6 | 1.64× faster |
| empty | 1,024 elements | 200.3 | 121.8 | 1.64× faster |
| indices | 32 × 32 | 3,280.5 | 1,992.3 | 1.65× faster |
| Output reuse: isnan | 512 × 3, float64 | 634.1 | 384.8 | 1.65× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 927.0 | 562.0 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 775.5 | 469.8 | 1.65× faster |
| var | 1,024 elements | 10,609.1 | 6,425.6 | 1.65× faster |
| ndim | 3 elements | 181.1 | 109.6 | 1.65× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,507.6 | 2,113.6 | 1.66× faster |
| less equal | 1,024 elements | 531.2 | 320.0 | 1.66× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,713.9 | 2,220.7 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,828.0 | 5,244.2 | 1.68× faster |
| zeros | 1,024 elements | 322.6 | 190.8 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,144.0 | 10,134.0 | 1.69× faster |
| less | 1,024 elements | 535.9 | 316.6 | 1.69× faster |
| in-place power | 1,024 elements | 785.5 | 464.0 | 1.69× faster |
| Output reuse: remainder | 8 × 3, float64 | 829.8 | 489.9 | 1.69× faster |
| Output reuse: log | 8 × 3, float64 | 522.2 | 307.0 | 1.70× faster |
| Arguments: take clip | 512 × 3, float64 | 2,452.3 | 1,439.9 | 1.70× faster |
| add | 3 elements | 369.1 | 216.6 | 1.70× faster |
| multiply | 3 elements | 368.6 | 215.5 | 1.71× faster |
| trunc | 1,024 elements | 632.9 | 370.0 | 1.71× faster |
| array | 3 elements | 322.8 | 188.5 | 1.71× faster |
| logical or | 1,024 elements | 1,595.8 | 930.3 | 1.72× faster |
| greater equal | 1,024 elements | 540.0 | 314.7 | 1.72× faster |
| Output reuse: trunc | 512 × 3, float64 | 761.5 | 443.4 | 1.72× faster |
| Output reuse: subtract | 512 × 3, float64 | 997.3 | 579.2 | 1.72× faster |
| isinf | 1,024 elements | 591.9 | 341.7 | 1.73× faster |
| greater | 1,024 elements | 552.2 | 317.2 | 1.74× faster |
| random.rand | 1,024 elements | 6,200.1 | 3,561.5 | 1.74× faster |
| Output reuse: exp | 8 × 3, float64 | 522.9 | 300.3 | 1.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,218.0 | 1,272.0 | 1.74× faster |
| equal | 1,024 elements | 552.5 | 316.7 | 1.74× faster |
| in-place floor divide | 1,024 elements | 2,047.5 | 1,169.5 | 1.75× faster |
| nvarray | 1,024 elements | 294.0 | 167.1 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,922.5 | 9,615.5 | 1.76× faster |
| Output reuse: add | 512 × 3, float64 | 995.9 | 565.2 | 1.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 944.7 | 535.1 | 1.77× faster |
| integer operator.negative | 1,024 elements, int64 | 573.0 | 323.9 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,613.0 | 909.0 | 1.77× faster |
| signbit | 1,024 elements | 537.3 | 302.4 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,689.7 | 4,887.6 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,345.0 | 1,878.5 | 1.78× faster |
| flip | 3 elements | 469.1 | 263.4 | 1.78× faster |
| empty like | 3 elements | 280.6 | 157.4 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 600.6 | 336.1 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,243.0 | 693.1 | 1.79× faster |
| var | 3 elements | 9,159.1 | 5,103.3 | 1.79× faster |
| Array method: max | 1,024 elements | 720.7 | 401.5 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,238.0 | 689.5 | 1.80× faster |
| where(condition): 1d | 8 elements | 399.5 | 222.5 | 1.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,078.0 | 599.5 | 1.80× faster |
| subtract | 3 elements | 369.4 | 205.3 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,101.0 | 2,833.5 | 1.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.3 | 209.4 | 1.80× faster |
| size | 3 elements | 219.7 | 121.8 | 1.80× faster |
| fabs | 3 elements | 364.4 | 201.7 | 1.81× faster |
| fmin | 3 elements | 433.6 | 240.0 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 514.4 | 284.7 | 1.81× faster |
| concatenate | 1,024 elements | 989.4 | 547.2 | 1.81× faster |
| flip | 1,024 elements | 475.2 | 262.8 | 1.81× faster |
| bincount | 3 elements | 352.0 | 194.2 | 1.81× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,241.5 | 684.5 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,651.0 | 907.0 | 1.82× faster |
| size | 1,024 elements | 222.3 | 121.9 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 444.2 | 243.4 | 1.82× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,174.0 | 1,189.5 | 1.83× faster |
| fmax | 3 elements | 434.9 | 236.7 | 1.84× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,398.5 | 9,443.0 | 1.84× faster |
| arcsinh | 3 elements | 407.8 | 221.1 | 1.84× faster |
| sinh | 3 elements | 398.3 | 215.8 | 1.85× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,436.0 | 777.5 | 1.85× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,282.0 | 694.0 | 1.85× faster |
| Output reuse: arcsin | 8 × 3, float64 | 525.1 | 283.9 | 1.85× faster |
| Output reuse: isinf | 512 × 3, float64 | 663.4 | 358.2 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,360.5 | 1,814.0 | 1.85× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,302.0 | 702.0 | 1.85× faster |
| Output reuse: log1p | 8 × 3, float64 | 565.9 | 304.9 | 1.86× faster |
| Arguments: fromiter count | 8 Python integers | 691.6 | 372.4 | 1.86× faster |
| Array method: copy | 3 elements | 243.3 | 130.9 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,696.0 | 912.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,502.5 | 805.5 | 1.87× faster |
| fromiter | 3 elements | 545.8 | 292.6 | 1.87× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,169.3 | 624.5 | 1.87× faster |
| negative | 1,024 elements | 566.6 | 302.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,271.0 | 677.0 | 1.88× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,249.1 | 1,197.5 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,253.5 | 2,793.5 | 1.88× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,974.4 | 1,048.4 | 1.88× faster |
| Array method: flatten | 3 elements | 248.5 | 131.6 | 1.89× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,090.5 | 577.5 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 551.2 | 291.4 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,716.5 | 907.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,531.5 | 808.0 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 535.8 | 282.0 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 3,030.3 | 1,593.0 | 1.90× faster |
| rint | 3 elements | 359.5 | 188.6 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,920.0 | 11,486.5 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 687.1 | 360.0 | 1.91× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 784.5 | 410.7 | 1.91× faster |
| Output reuse: clip | 512 × 3, float64 | 2,677.2 | 1,400.5 | 1.91× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,245.6 | 651.1 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,451.5 | 758.0 | 1.91× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 992.0 | 518.0 | 1.92× faster |
| rad2deg | 3 elements | 328.4 | 171.4 | 1.92× faster |
| integer operator.add | 1,024 elements, int64 | 714.2 | 372.6 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,190.5 | 1,142.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.0 | 767.5 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,086.0 | 11,475.5 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,702.2 | 2,437.1 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 473.7 | 245.3 | 1.93× faster |
| Output reuse: expm1 | 8 × 3, float64 | 549.6 | 284.5 | 1.93× faster |
| logical xor | 3 elements | 369.8 | 191.4 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,468.5 | 758.0 | 1.94× faster |
| atleast 2d | 3 elements | 493.8 | 254.0 | 1.94× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 983.5 | 505.5 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,896.0 | 11,254.0 | 1.95× faster |
| deg2rad | 3 elements | 326.1 | 167.6 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 287.6 | 147.6 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,423.0 | 1,756.5 | 1.95× faster |
| degrees | 3 elements | 326.6 | 167.5 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,177.5 | 11,885.5 | 1.95× faster |
| radians | 3 elements | 328.3 | 168.3 | 1.95× faster |
| sin out | 8 elements | 426.4 | 218.5 | 1.95× faster |
| atleast 2d | 1,024 elements | 499.4 | 255.6 | 1.95× faster |
| column stack | 1,024 elements | 2,605.7 | 1,332.2 | 1.96× faster |
| searchsorted | 1,024 elements | 13,638.2 | 6,966.9 | 1.96× faster |
| log10 | 3 elements | 383.6 | 195.9 | 1.96× faster |
| integer greater | 1,024 elements, int64 | 649.2 | 331.5 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,006.0 | 2,043.5 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,650.0 | 11,042.5 | 1.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,912.5 | 1,994.5 | 1.96× faster |
| integer less equal | 1,024 elements, int64 | 653.3 | 332.7 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 398.5 | 202.7 | 1.97× faster |
| fmin.different | 3 elements | 390.6 | 198.6 | 1.97× faster |
| integer less | 1,024 elements, int64 | 651.3 | 331.1 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,895.5 | 1,980.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,366.0 | 11,876.0 | 1.97× faster |
| log2 | 3 elements | 382.4 | 194.3 | 1.97× faster |
| log1p | 3 elements | 382.6 | 194.3 | 1.97× faster |
| 3D vector addition | pre-existing rows | 399.0 | 202.6 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,203.0 | 2,641.0 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,607.0 | 815.0 | 1.97× faster |
| Output reuse: radians | 8 × 3, float64 | 400.3 | 202.9 | 1.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,450.9 | 13,399.7 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,832.5 | 3,458.5 | 1.98× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,028.5 | 520.5 | 1.98× faster |
| integer greater equal | 1,024 elements, int64 | 654.7 | 331.3 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.4 | 201.6 | 1.98× faster |
| 2D vector addition | pre-existing rows | 398.4 | 201.5 | 1.98× faster |
| empty like | 1,024 elements | 312.8 | 158.2 | 1.98× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,526.0 | 771.5 | 1.98× faster |
| integer add | 3 elements, int64 | 363.9 | 183.8 | 1.98× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 993.8 | 501.6 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,401.5 | 10,797.5 | 1.98× faster |
| rint | 1,024 elements | 666.4 | 336.2 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,604.5 | 11,402.5 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,488.0 | 750.5 | 1.98× faster |
| logical or | 3 elements | 373.1 | 188.1 | 1.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,599.8 | 13,398.6 | 1.99× faster |
| expm1 | 3 elements | 380.6 | 191.7 | 1.99× faster |
| log | 3 elements | 372.8 | 187.6 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,178.0 | 2,603.5 | 1.99× faster |
| arctan2 | 3 elements | 402.5 | 202.2 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 508.7 | 255.4 | 1.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,607.0 | 4,818.0 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,859.0 | 3,432.0 | 2.00× faster |
| arctan | 3 elements | 375.5 | 187.6 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,965.5 | 10,963.5 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,558.5 | 14,226.9 | 2.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,285.1 | 13,553.0 | 2.01× faster |
| true divide | 3 elements | 356.9 | 177.1 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,646.5 | 817.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,416.0 | 11,122.5 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,806.5 | 2,383.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,650.0 | 2,305.5 | 2.02× faster |
| 3D vector subtraction | pre-existing rows | 396.1 | 196.2 | 2.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,096.5 | 542.5 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 395.3 | 195.5 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,629.0 | 805.5 | 2.02× faster |
| Output reuse: rint | 512 × 3, float64 | 777.8 | 384.4 | 2.02× faster |
| divide | 3 elements | 356.8 | 176.2 | 2.02× faster |
| arcsin | 3 elements | 374.6 | 184.8 | 2.03× faster |
| where(condition): 1d | 512 elements | 1,502.4 | 740.9 | 2.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,415.5 | 698.0 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.6 | 246.8 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,312.0 | 10,939.5 | 2.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,546.5 | 758.0 | 2.04× faster |
| Output reuse: greater equal | 512 × 3, float64 | 821.2 | 402.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,892.5 | 4,840.0 | 2.04× faster |
| Array method: copy | 1,024 elements | 420.8 | 205.8 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,135.5 | 2,014.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,977.5 | 3,395.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,944.5 | 1,432.5 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,176.0 | 2,031.5 | 2.06× faster |
| integer multiply | 3 elements, int64 | 370.8 | 180.0 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,691.5 | 821.0 | 2.06× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,620.0 | 785.5 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,916.0 | 929.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,797.5 | 2,325.5 | 2.06× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 541.9 | 262.1 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,995.0 | 1,448.5 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,041.0 | 1,470.5 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,053.5 | 10,663.5 | 2.07× faster |
| exp | 3 elements | 382.7 | 184.9 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,389.5 | 2,601.0 | 2.07× faster |
| signbit | 3 elements | 363.9 | 175.6 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,653.0 | 2,239.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,696.5 | 10,921.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,079.0 | 1,962.5 | 2.08× faster |
| cumprod | 1,024 elements | 5,305.1 | 2,547.2 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,195.5 | 2,494.5 | 2.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,558.0 | 748.0 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 763.5 | 365.0 | 2.09× faster |
| operator.divmod | 3 elements | 983.7 | 469.2 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,402.9 | 667.3 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,962.5 | 10,446.0 | 2.10× faster |
| Array method: flatten | 1,024 elements | 443.9 | 211.1 | 2.10× faster |
| frombuffer | 3 elements | 250.9 | 119.0 | 2.11× faster |
| Output reuse: log10 | 8 × 3, float64 | 613.8 | 290.9 | 2.11× faster |
| Output reuse: greater | 512 × 3, float64 | 849.6 | 402.6 | 2.11× faster |
| frombuffer | 1,024 elements | 251.2 | 119.0 | 2.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 691.9 | 327.6 | 2.11× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,368.1 | 1,120.2 | 2.11× faster |
| Array method: astype | 3 elements | 310.2 | 146.7 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 646.9 | 305.8 | 2.12× faster |
| integer equal | 1,024 elements, int64 | 578.6 | 273.2 | 2.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 691.1 | 326.3 | 2.12× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,376.5 | 2,536.5 | 2.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,499.0 | 2,592.5 | 2.12× faster |
| interp.periodic | 1,024 elements | 38,696.2 | 18,233.9 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,597.0 | 752.0 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,553.5 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 689.4 | 324.5 | 2.12× faster |
| copy | 3 elements | 429.3 | 201.9 | 2.13× faster |
| random.uniform | 1,024 elements | 7,821.3 | 3,674.8 | 2.13× faster |
| where(condition): 2d | 8 × 2 | 708.4 | 332.7 | 2.13× faster |
| right shift | 3 elements | 366.2 | 171.7 | 2.13× faster |
| integer divmod | 3 elements, int64 | 963.4 | 451.4 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 775.0 | 363.0 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,004.0 | 937.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,006.0 | 1,403.5 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,580.5 | 1,671.0 | 2.14× faster |
| power | 1,024 elements | 16,730.3 | 7,807.9 | 2.14× faster |
| pow | 1,024 elements | 16,728.4 | 7,801.8 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,900.0 | 3,683.5 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 710.8 | 329.9 | 2.15× faster |
| invert | 1,024 elements | 568.6 | 263.8 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,289.0 | 1,524.5 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,004.5 | 928.5 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,253.5 | 1,506.5 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,039.9 | 481.0 | 2.16× faster |
| integer remainder | 3 elements, int64 | 391.2 | 180.9 | 2.16× faster |
| take | 1,024 elements | 2,280.8 | 1,054.4 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 388.8 | 179.7 | 2.16× faster |
| integer mod | 3 elements, int64 | 391.4 | 180.8 | 2.16× faster |
| integer subtract | 3 elements, int64 | 370.4 | 171.0 | 2.17× faster |
| isnan | 3 elements | 379.0 | 174.8 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,280.0 | 1,512.5 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,282.5 | 1,513.5 | 2.17× faster |
| bitwise invert | 1,024 elements | 576.9 | 265.8 | 2.17× faster |
| isinf | 3 elements | 381.5 | 175.6 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,412.0 | 649.5 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,593.0 | 1,652.0 | 2.17× faster |
| isfinite | 3 elements | 377.8 | 173.6 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,183.0 | 1,461.0 | 2.18× faster |
| bitwise not | 1,024 elements | 576.6 | 264.1 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,808.5 | 828.0 | 2.18× faster |
| Output reuse: add | 8 × 3, float64 | 656.3 | 300.2 | 2.19× faster |
| left shift | 3 elements | 371.3 | 169.6 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 785.5 | 358.0 | 2.19× faster |
| Output reuse: concatenate | 8 × 3, float64 | 847.5 | 384.5 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,354.0 | 1,520.5 | 2.21× faster |
| integer not equal | 1,024 elements, int64 | 602.1 | 272.9 | 2.21× faster |
| concatenate | 3 elements | 585.8 | 265.2 | 2.21× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 470.5 | 213.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,361.5 | 1,521.5 | 2.21× faster |
| arcsinh | 1,024 elements | 17,014.6 | 7,694.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,452.0 | 2,013.0 | 2.21× faster |
| hypot | 3 elements | 375.6 | 169.8 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,772.0 | 2,606.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,490.0 | 8,798.5 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,144.0 | 22,616.5 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,493.5 | 673.5 | 2.22× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,446.2 | 2,454.6 | 2.22× faster |
| Output reuse: subtract | 8 × 3, float64 | 653.1 | 294.0 | 2.22× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,496.0 | 5,621.2 | 2.22× faster |
| argmax | 1,024 elements | 1,138.2 | 511.6 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,333.5 | 8,685.0 | 2.23× faster |
| ceil | 3 elements | 338.1 | 151.8 | 2.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,389.0 | 1,521.0 | 2.23× faster |
| floor | 3 elements | 338.3 | 151.8 | 2.23× faster |
| bitwise or | 3 elements | 363.1 | 162.7 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,546.0 | 4,273.0 | 2.23× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,173.6 | 5,448.3 | 2.23× faster |
| copy | 1,024 elements | 631.3 | 282.4 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,763.0 | 2,130.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,497.0 | 8,265.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,866.5 | 2,619.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,516.5 | 22,539.5 | 2.24× faster |
| bitwise and | 3 elements | 362.8 | 161.8 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,905.0 | 1,739.5 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 547.0 | 2.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,238.6 | 1,441.2 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 599.1 | 266.3 | 2.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 655.5 | 291.3 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,287.0 | 1,903.0 | 2.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 484.5 | 214.5 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,774.0 | 4,325.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,242.0 | 1,434.5 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 478.0 | 211.5 | 2.26× faster |
| integer pow | 3 elements, int64 | 363.5 | 160.5 | 2.26× faster |
| bitwise xor | 3 elements | 367.3 | 162.1 | 2.27× faster |
| integer power | 3 elements, int64 | 363.7 | 160.5 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,610.5 | 8,212.5 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,912.5 | 2,165.0 | 2.27× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.5 | 551.0 | 2.28× faster |
| integer operator.invert | 1,024 elements, int64 | 577.2 | 253.3 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,646.5 | 2,039.0 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.5 | 535.5 | 2.28× faster |
| cos | 3 elements | 341.6 | 149.7 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.0 | 544.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,005.0 | 2,189.5 | 2.29× faster |
| tan | 3 elements | 341.0 | 149.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,434.0 | 2,371.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,998.5 | 1,743.5 | 2.29× faster |
| Output reuse: less | 512 × 3, float64 | 829.8 | 361.8 | 2.29× faster |
| full | 1,024 elements | 971.3 | 423.4 | 2.29× faster |
| Output reuse: not equal | 512 × 3, float64 | 822.2 | 358.1 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,978.5 | 1,732.5 | 2.30× faster |
| Arguments: interp period | 512 elements | 17,029.4 | 7,415.3 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,160.5 | 1,375.5 | 2.30× faster |
| sin | 3 elements | 341.1 | 148.4 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,965.5 | 2,159.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,797.5 | 2,085.5 | 2.30× faster |
| Arguments: astype dtype | 8 × 3, float64 | 365.5 | 158.6 | 2.30× faster |
| Output reuse: equal | 512 × 3, float64 | 827.0 | 358.7 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,340.0 | 1,447.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,019.5 | 1,740.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,379.0 | 597.0 | 2.31× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,281.0 | 554.5 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 611.5 | 264.4 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,054.0 | 2,182.5 | 2.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,585.5 | 684.5 | 2.32× faster |
| Array protocol: pickle | 3 int64 elements | 4,262.6 | 1,839.3 | 2.32× faster |
| integer operator.add | 3 elements, int64 | 393.6 | 169.6 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,482.0 | 2,361.5 | 2.32× faster |
| Output reuse: less equal | 512 × 3, float64 | 829.3 | 357.2 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 456.5 | 196.5 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,288.5 | 554.5 | 2.32× faster |
| integer operator.equal | 1,024 elements, int64 | 621.3 | 267.3 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 539.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,931.0 | 2,118.5 | 2.33× faster |
| right shift | 1,024 elements | 740.0 | 317.5 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,468.5 | 630.0 | 2.33× faster |
| sqrt out | 8 elements | 369.0 | 158.3 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.5 | 546.5 | 2.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 402.3 | 172.4 | 2.33× faster |
| bitwise and | 1,024 elements | 677.2 | 290.2 | 2.33× faster |
| logical and | 3 elements | 372.7 | 159.6 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,681.0 | 8,426.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,000.5 | 8,113.0 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,476.6 | 11,297.0 | 2.34× faster |
| 3D vector component-wise division | pre-existing rows | 385.6 | 164.4 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,059.0 | 8,123.5 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.0 | 549.5 | 2.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,792.5 | 2,466.3 | 2.35× faster |
| arccos | 3 elements | 336.7 | 143.3 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,106.0 | 2,173.0 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,445.0 | 1,466.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,358.0 | 1,428.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,166.5 | 2,195.5 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.5 | 546.5 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.5 | 297.5 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,242.0 | 7,737.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,635.5 | 1,965.0 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,306.5 | 553.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,647.0 | 2,391.0 | 2.36× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 864.7 | 366.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,878.5 | 795.0 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,950.5 | 1,248.5 | 2.36× faster |
| Output reuse: sign | 8 × 3, float64 | 405.4 | 171.5 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,648.5 | 1,966.0 | 2.36× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.0 | 564.0 | 2.37× faster |
| bitwise xor | 1,024 elements | 689.8 | 291.5 | 2.37× faster |
| squared distance | 1,024 elements | 1,538.6 | 649.9 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 943.0 | 398.0 | 2.37× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 468.5 | 197.5 | 2.37× faster |
| divmod | 3 elements | 919.5 | 387.3 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,432.0 | 7,763.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,439.0 | 606.0 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 385.3 | 162.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,679.0 | 2,387.5 | 2.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,720.5 | 723.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,437.0 | 1,444.0 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 552.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,467.5 | 1,455.0 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 454.0 | 190.5 | 2.38× faster |
| copysign | 3 elements | 401.6 | 168.5 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.5 | 539.0 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,104.9 | 1,719.4 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,291.5 | 2,215.5 | 2.39× faster |
| repeat | 1,024 elements | 2,937.6 | 1,229.5 | 2.39× faster |
| integer operator.multiply | 3 elements, int64 | 402.4 | 168.4 | 2.39× faster |
| unique: return counts | 512 elements | 12,972.8 | 5,427.4 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,909.5 | 7,491.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,896.5 | 8,314.5 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,336.0 | 558.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,588.5 | 1,496.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,413.5 | 589.0 | 2.40× faster |
| bitwise or | 1,024 elements | 687.2 | 286.0 | 2.40× faster |
| integer operator.remainder | 3 elements, int64 | 415.0 | 172.7 | 2.40× faster |
| operator.right shift | 3 elements | 391.9 | 163.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,754.0 | 5,304.0 | 2.40× faster |
| integer greater | 3 elements, int64 | 366.5 | 152.4 | 2.40× faster |
| integer equal | 3 elements, int64 | 364.6 | 151.6 | 2.41× faster |
| transpose | 16 × 64 | 358.2 | 148.8 | 2.41× faster |
| operator.floordiv | 3 elements | 414.5 | 172.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,104.0 | 1,702.0 | 2.41× faster |
| integer not equal | 3 elements, int64 | 363.9 | 150.9 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,270.5 | 1,353.5 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,240.5 | 1,340.0 | 2.42× faster |
| integer less | 3 elements, int64 | 365.2 | 150.9 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 875.0 | 361.5 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,272.0 | 2,177.5 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,574.5 | 1,889.0 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,303.0 | 538.0 | 2.42× faster |
| integer less equal | 3 elements, int64 | 364.8 | 150.6 | 2.42× faster |
| integer greater equal | 3 elements, int64 | 366.1 | 150.7 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,134.5 | 1,701.0 | 2.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,807.0 | 3,210.5 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,443.2 | 1,004.6 | 2.43× faster |
| shape | 3 elements | 203.2 | 83.3 | 2.44× faster |
| integer operator.subtract | 3 elements, int64 | 398.8 | 163.4 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,898.5 | 2,007.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,655.0 | 7,642.0 | 2.44× faster |
| invert | 3 elements | 329.8 | 135.1 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,357.5 | 556.0 | 2.44× faster |
| bitwise not | 3 elements | 329.6 | 134.9 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.5 | 538.0 | 2.44× faster |
| logical not | 3 elements | 336.2 | 137.6 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,905.0 | 2,006.0 | 2.45× faster |
| Output reuse: floor | 8 × 3, float64 | 387.4 | 158.4 | 2.45× faster |
| shape | 1,024 elements | 203.0 | 83.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,914.0 | 782.5 | 2.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.0 | 463.5 | 2.45× faster |
| bitwise invert | 3 elements | 329.5 | 134.6 | 2.45× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 602.0 | 245.9 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,483.0 | 605.5 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,345.0 | 549.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,977.5 | 1,623.5 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,815.5 | 3,189.0 | 2.45× faster |
| Output reuse: ceil | 8 × 3, float64 | 388.6 | 158.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,784.5 | 10,923.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,900.5 | 10,970.0 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,355.5 | 552.5 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,986.0 | 1,624.5 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,331.5 | 7,875.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,945.0 | 7,706.0 | 2.46× faster |
| isscalar | 1,024 elements | 671.5 | 272.5 | 2.46× faster |
| integer minimum | 3 elements, int64 | 371.5 | 150.7 | 2.47× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 693.9 | 281.4 | 2.47× faster |
| integer positive | 3 elements, int64 | 332.1 | 134.6 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,201.0 | 1,702.0 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 884.0 | 358.0 | 2.47× faster |
| logical and | 1,024 elements | 1,588.8 | 643.4 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,331.0 | 539.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,735.5 | 7,178.5 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,442.0 | 1,393.0 | 2.47× faster |
| transpose | 1 × 3 | 367.0 | 148.5 | 2.47× faster |
| isscalar | 3 elements | 673.7 | 272.4 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,510.0 | 7,885.5 | 2.47× faster |
| integer negative | 3 elements, int64 | 337.5 | 136.4 | 2.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,568.8 | 1,037.4 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,307.5 | 528.0 | 2.48× faster |
| positive | 3 elements | 334.8 | 135.2 | 2.48× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,911.0 | 1,175.5 | 2.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,901.0 | 767.5 | 2.48× faster |
| equal | 3 elements | 378.6 | 152.8 | 2.48× faster |
| all | 1,024 elements | 2,169.0 | 875.3 | 2.48× faster |
| operator.xor | 1,024 elements | 729.8 | 293.9 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,320.0 | 531.5 | 2.48× faster |
| full like | 1,024 elements | 1,157.9 | 466.2 | 2.48× faster |
| less | 3 elements | 380.1 | 153.0 | 2.48× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,484.5 | 1,400.9 | 2.49× faster |
| Output reuse: sqrt | 8 × 3, float64 | 377.3 | 151.6 | 2.49× faster |
| copysign | 1,024 elements | 1,250.8 | 502.4 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 972.5 | 390.5 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,195.9 | 881.7 | 2.49× faster |
| integer maximum | 3 elements, int64 | 371.4 | 148.9 | 2.49× faster |
| arctan | 1,024 elements | 6,160.6 | 2,469.0 | 2.50× faster |
| sign | 3 elements | 341.4 | 136.8 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,400.5 | 561.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,457.0 | 1,383.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 955.0 | 382.0 | 2.50× faster |
| integer multiply | 1,024 elements, int64 | 784.4 | 313.7 | 2.50× faster |
| greater equal | 3 elements | 377.4 | 150.9 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,420.0 | 567.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,337.5 | 10,515.5 | 2.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 641.2 | 256.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,508.0 | 10,569.5 | 2.51× faster |
| less equal | 3 elements | 377.6 | 150.5 | 2.51× faster |
| round.decimals | 3 elements | 2,290.3 | 912.8 | 2.51× faster |
| operator.left shift | 3 elements | 402.9 | 160.5 | 2.51× faster |
| integer operator.multiply | 1,024 elements, int64 | 826.5 | 329.2 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,152.0 | 7,226.5 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 955.0 | 380.0 | 2.51× faster |
| not equal | 3 elements | 380.3 | 151.3 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,209.0 | 10,423.0 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,312.5 | 521.5 | 2.52× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,001.5 | 6,753.5 | 2.52× faster |
| around.decimals | 3 elements | 2,286.0 | 907.5 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 805.0 | 319.5 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 962.5 | 382.0 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,191.0 | 1,663.0 | 2.52× faster |
| integer operator.not equal | 1,024 elements, int64 | 672.0 | 266.5 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 899.0 | 356.5 | 2.52× faster |
| result type | 1,024 elements | 183.6 | 72.8 | 2.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,039.5 | 6,753.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 956.5 | 379.0 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 710.5 | 281.5 | 2.52× faster |
| greater | 3 elements | 384.7 | 152.3 | 2.53× faster |
| Output reuse: rint | 8 × 3, float64 | 392.0 | 155.0 | 2.53× faster |
| integer abs | 3 elements, int64 | 330.5 | 130.6 | 2.53× faster |
| arcsin | 1,024 elements | 6,178.8 | 2,441.3 | 2.53× faster |
| integer operator.power | 3 elements, int64 | 388.1 | 153.3 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,441.0 | 569.0 | 2.53× faster |
| integer absolute | 3 elements, int64 | 330.9 | 130.6 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 811.0 | 320.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,333.5 | 9,995.5 | 2.53× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,281.0 | 505.0 | 2.54× faster |
| result type | 3 elements | 183.4 | 72.3 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 892.0 | 351.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,286.5 | 2,083.0 | 2.54× faster |
| vstack | 1,024 elements | 2,471.2 | 973.3 | 2.54× faster |
| interp.unordered | 3 elements | 788.2 | 310.3 | 2.54× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,169.2 | 460.1 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 931.5 | 366.5 | 2.54× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.8 | 154.9 | 2.54× faster |
| diagonal | 32 × 32 | 615.9 | 242.1 | 2.54× faster |
| maximum | 3 elements | 380.3 | 149.4 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,001.5 | 1,178.5 | 2.55× faster |
| operator.xor | 3 elements | 400.4 | 157.2 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,319.0 | 517.5 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,345.0 | 527.5 | 2.55× faster |
| diagonal | 1 × 3 | 618.0 | 242.3 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,097.5 | 9,836.5 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 728.5 | 285.5 | 2.55× faster |
| Output reuse: vecdot | 8 × 3, float64 | 958.9 | 375.6 | 2.55× faster |
| Output reuse: invert | 8 × 3, int64 | 378.2 | 148.0 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,077.5 | 1,986.0 | 2.56× faster |
| minimum | 3 elements | 381.0 | 149.0 | 2.56× faster |
| reshape | 1,024 elements | 702.6 | 274.6 | 2.56× faster |
| minimum | 1,024 elements | 687.9 | 268.8 | 2.56× faster |
| log1p | 1,024 elements | 8,374.3 | 3,270.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 890.0 | 347.5 | 2.56× faster |
| matmul | 1,024 elements | 847.4 | 330.5 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,890.5 | 3,467.3 | 2.56× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,964.5 | 6,998.0 | 2.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 397.5 | 154.8 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.5 | 522.5 | 2.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,362.5 | 530.0 | 2.57× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,036.0 | 791.5 | 2.57× faster |
| arange | 1,024 elements | 681.7 | 265.0 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,439.0 | 1,725.5 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,336.0 | 519.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,590.0 | 10,321.5 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,561.0 | 1,770.0 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 795.5 | 308.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,197.0 | 2,012.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,112.5 | 1,978.5 | 2.58× faster |
| Output reuse: signbit | 8 × 3, float64 | 382.5 | 148.0 | 2.58× faster |
| logical xor | 1,024 elements | 1,590.7 | 615.4 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,961.0 | 1,144.0 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,054.5 | 1,179.5 | 2.59× faster |
| unravel index | 3 elements | 821.9 | 317.1 | 2.59× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,377.5 | 1,686.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,345.0 | 517.0 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,073.0 | 1,181.0 | 2.60× faster |
| interp | 3 elements | 791.5 | 304.0 | 2.60× faster |
| maximum | 1,024 elements | 686.1 | 263.4 | 2.60× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 981.7 | 376.6 | 2.61× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,397.7 | 919.8 | 2.61× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 706.1 | 270.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,651.0 | 3,304.5 | 2.62× faster |
| in-place right shift | 1,024 elements | 1,337.0 | 510.5 | 2.62× faster |
| Output reuse: abs | 8 × 3, float64 | 391.1 | 149.3 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,187.5 | 453.0 | 2.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,318.0 | 9,651.0 | 2.62× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,117.5 | 7,287.0 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,473.5 | 1,704.5 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,109.0 | 6,510.5 | 2.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,026.0 | 7,991.5 | 2.63× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.8 | 150.0 | 2.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,713.5 | 7,105.5 | 2.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,105.5 | 6,487.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,373.0 | 520.5 | 2.64× faster |
| Output reuse: positive | 8 × 3, float64 | 390.5 | 147.6 | 2.65× faster |
| log2 | 1,024 elements | 7,408.4 | 2,795.4 | 2.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,153.0 | 1,189.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,547.5 | 2,092.5 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,313.5 | 1,249.0 | 2.65× faster |
| nonzero | 3 elements | 556.3 | 209.4 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,093.5 | 9,442.5 | 2.66× faster |
| Output reuse: sign | 512 × 3, float64 | 1,617.8 | 608.3 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,347.0 | 9,529.0 | 2.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,094.5 | 1,162.5 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,540.0 | 2,080.0 | 2.66× faster |
| sqrt | 3 elements | 326.8 | 122.6 | 2.67× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,007.8 | 752.2 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,397.0 | 522.5 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,586.0 | 6,941.0 | 2.68× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,922.0 | 9,301.0 | 2.68× faster |
| dot | 1,024 elements | 630.6 | 234.6 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,649.5 | 2,101.0 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 401.8 | 149.3 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 396.7 | 147.4 | 2.69× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,989.7 | 738.6 | 2.69× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,230.0 | 3,426.2 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 402.5 | 149.3 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,292.0 | 8,994.0 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,364.0 | 505.0 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.7 | 148.7 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,194.5 | 1,551.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,917.5 | 3,298.0 | 2.70× faster |
| Output reuse: negative | 8 × 3, float64 | 408.0 | 150.4 | 2.71× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,097.5 | 7,037.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,328.5 | 489.5 | 2.71× faster |
| squeeze | 1 × 3 | 287.3 | 105.8 | 2.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,808.0 | 3,974.1 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,501.0 | 2,021.5 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,598.0 | 4,993.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,687.0 | 9,064.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,766.0 | 2,116.5 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,261.5 | 1,563.0 | 2.73× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.2 | 150.4 | 2.73× faster |
| Output reuse: hypot | 8 × 3, float64 | 816.9 | 299.5 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,531.5 | 2,028.0 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,359.0 | 498.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,593.5 | 1,682.5 | 2.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,141.5 | 1,150.5 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,663.5 | 9,022.0 | 2.73× faster |
| diff | 1,024 elements | 2,306.5 | 842.6 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 729.0 | 266.0 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,103.0 | 1,497.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,170.0 | 1,519.5 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,328.5 | 484.0 | 2.74× faster |
| frombuffer.offset | 3 elements | 500.1 | 182.1 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,368.0 | 497.5 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,854.2 | 4,664.5 | 2.76× faster |
| frombuffer.offset | 1,024 elements | 498.7 | 180.9 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,860.5 | 1,399.0 | 2.76× faster |
| integer operator.negative | 3 elements, int64 | 357.0 | 129.3 | 2.76× faster |
| operator.matmul | 1,024 elements | 835.5 | 302.1 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.5 | 399.0 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,217.0 | 440.0 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 343.1 | 124.0 | 2.77× faster |
| argmin | 1,024 elements | 1,147.6 | 414.4 | 2.77× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,340.5 | 484.0 | 2.77× faster |
| in-place mod | 3 elements | 911.5 | 329.0 | 2.77× faster |
| 3D vector unary plus | pre-existing rows | 354.9 | 128.0 | 2.77× faster |
| count nonzero | 3 elements | 275.7 | 99.4 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,158.0 | 417.5 | 2.77× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,934.0 | 697.0 | 2.77× faster |
| integer operator.positive | 3 elements, int64 | 351.9 | 126.7 | 2.78× faster |
| arccos | 1,024 elements | 6,338.9 | 2,281.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,582.0 | 8,839.0 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,128.5 | 405.5 | 2.78× faster |
| column stack | 3 elements | 1,631.6 | 585.8 | 2.79× faster |
| 2D vector unary plus | pre-existing rows | 354.3 | 127.2 | 2.79× faster |
| reshape | 3 elements | 708.6 | 254.0 | 2.79× faster |
| integer operator.equal | 3 elements, int64 | 404.1 | 144.8 | 2.79× faster |
| negative | 3 elements | 343.6 | 123.0 | 2.79× faster |
| arange | 3 elements | 372.5 | 133.3 | 2.79× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,462.5 | 523.0 | 2.80× faster |
| integer operator.greater | 3 elements, int64 | 403.7 | 144.2 | 2.80× faster |
| integer operator.greater equal | 3 elements, int64 | 404.8 | 144.5 | 2.80× faster |
| integer operator.not equal | 3 elements, int64 | 403.6 | 144.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.5 | 399.5 | 2.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,362.5 | 485.5 | 2.81× faster |
| array equal | 1,024 elements | 1,671.7 | 595.3 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,700.0 | 8,433.0 | 2.81× faster |
| in-place floor divide | 3 elements | 944.5 | 336.0 | 2.81× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,396.0 | 496.5 | 2.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,546.3 | 549.9 | 2.81× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,365.0 | 485.0 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 2,006.5 | 2.82× faster |
| integer operator.absolute | 3 elements, int64 | 350.6 | 124.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,546.5 | 2,324.5 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 407.7 | 144.7 | 2.82× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 760.0 | 269.5 | 2.82× faster |
| sort | 3 elements, non-monotonic | 807.4 | 286.3 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 342.7 | 121.5 | 2.82× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,294.9 | 1,875.3 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 408.6 | 144.7 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,591.0 | 1,625.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,686.0 | 2,011.5 | 2.83× faster |
| integer operator.invert | 3 elements, int64 | 360.5 | 127.5 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,719.5 | 2,021.5 | 2.83× faster |
| absolute | 3 elements | 343.2 | 121.3 | 2.83× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 569.6 | 201.3 | 2.83× faster |
| abs | 3 elements | 343.8 | 121.4 | 2.83× faster |
| array equiv | 1,024 elements | 1,976.5 | 697.5 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 763.0 | 269.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.0 | 398.5 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,369.5 | 482.5 | 2.84× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,538.8 | 541.7 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,133.5 | 399.0 | 2.84× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,330.0 | 1,171.0 | 2.84× faster |
| fliplr | 1,024 elements | 354.7 | 124.7 | 2.84× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,531.5 | 538.1 | 2.85× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,575.5 | 5,468.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,379.5 | 1,186.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,455.5 | 509.5 | 2.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,512.0 | 1,579.0 | 2.86× faster |
| integer positive | 1,024 elements, int64 | 577.0 | 201.9 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,379.0 | 482.5 | 2.86× faster |
| random.randint | 1,024 elements | 11,717.1 | 4,090.0 | 2.86× faster |
| vecdot | 1,024 elements | 780.4 | 272.3 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.5 | 1,535.0 | 2.87× faster |
| diff | 3 elements | 1,811.7 | 630.7 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,768.0 | 2,355.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,387.5 | 1,526.0 | 2.88× faster |
| ptp | 1,024 elements | 2,363.5 | 822.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,747.0 | 2,346.0 | 2.88× faster |
| isposinf | 1,024 elements | 2,212.2 | 769.1 | 2.88× faster |
| operator.right shift | 1,024 elements | 794.8 | 276.3 | 2.88× faster |
| integer true divide | 3 elements, int64 | 828.8 | 287.8 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,001.0 | 5,209.0 | 2.88× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,557.0 | 3,318.2 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,409.5 | 489.0 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,399.0 | 1,526.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,590.0 | 1,243.0 | 2.89× faster |
| Arguments: index range | 512 × 3, float64 | 26,848.8 | 9,296.1 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,618.0 | 1,944.5 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,371.5 | 1,512.5 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.0 | 392.5 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,410.0 | 1,525.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,730.5 | 1,289.0 | 2.89× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 770.5 | 266.0 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,979.5 | 1,373.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,655.5 | 2,296.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,178.5 | 8,340.5 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,354.0 | 465.5 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,184.0 | 407.0 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,328.5 | 456.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,476.5 | 1,536.0 | 2.91× faster |
| inner | 1,024 elements | 823.9 | 282.1 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,898.0 | 2,017.0 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,126.0 | 385.0 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.0 | 1,522.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,477.0 | 1,187.0 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,284.5 | 438.0 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,909.5 | 2,014.0 | 2.93× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,876.0 | 5,409.0 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.5 | 435.5 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.0 | 386.0 | 2.94× faster |
| fliplr | 3 elements | 361.4 | 122.7 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,458.5 | 495.0 | 2.95× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,947.4 | 659.5 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,631.0 | 1,565.0 | 2.96× faster |
| integer divide | 3 elements, int64 | 851.1 | 287.6 | 2.96× faster |
| Arguments: unique equal nan | 512 elements | 11,912.0 | 4,025.2 | 2.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,901.5 | 6,046.5 | 2.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,622.0 | 1,223.0 | 2.96× faster |
| left shift | 1,024 elements | 711.3 | 239.3 | 2.97× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,177.0 | 732.3 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,612.5 | 1,549.5 | 2.98× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,032.0 | 1,352.5 | 2.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,959.0 | 6,023.0 | 2.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,580.5 | 4,554.0 | 2.98× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,920.7 | 5,002.4 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,978.0 | 5,012.5 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,518.0 | 508.0 | 2.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.5 | 385.0 | 2.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.0 | 384.5 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,575.5 | 1,526.0 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,300.2 | 767.1 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,669.0 | 1,890.5 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,439.0 | 479.5 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,541.0 | 1,510.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 749.0 | 249.0 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,419.0 | 1,468.0 | 3.01× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.0 | 377.5 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,260.4 | 417.4 | 3.02× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,521.4 | 503.8 | 3.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,251.0 | 1,074.0 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,624.5 | 1,525.0 | 3.03× faster |
| random.rand | 3 elements | 533.7 | 175.9 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.0 | 377.0 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,329.5 | 1,426.0 | 3.04× faster |
| vstack | 3 elements | 1,921.4 | 632.5 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.5 | 410.0 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,355.5 | 445.5 | 3.04× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,374.0 | 451.0 | 3.05× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,649.8 | 4,479.5 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,198.5 | 1,049.5 | 3.05× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,101.5 | 361.2 | 3.05× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,683.0 | 1,207.5 | 3.05× faster |
| bool | scalar 1,024 | 255.3 | 83.7 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,153.0 | 378.0 | 3.05× faster |
| diag | 3 elements | 1,084.3 | 355.3 | 3.05× faster |
| Arguments: take clip | 8 × 3, float64 | 1,024.1 | 335.5 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 376.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,884.5 | 1,269.5 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,721.5 | 1,216.0 | 3.06× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.5 | 245.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,768.0 | 2,208.5 | 3.06× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,753.5 | 1,224.0 | 3.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,969.6 | 4,546.5 | 3.07× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 787.0 | 256.0 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,452.0 | 472.0 | 3.08× faster |
| operator.divmod | 1,024 elements | 10,179.4 | 3,307.7 | 3.08× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,768.1 | 3,172.8 | 3.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,781.0 | 1,228.0 | 3.08× faster |
| array equal | 3 elements | 1,280.9 | 416.0 | 3.08× faster |
| expm1 | 1,024 elements | 7,442.4 | 2,415.2 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.0 | 416.0 | 3.08× faster |
| integer divmod | 1,024 elements, int64 | 10,123.7 | 3,281.2 | 3.09× faster |
| Output reuse: radians | 512 × 3, float64 | 2,411.3 | 781.3 | 3.09× faster |
| linspace: dtype=bool | 512 samples | 6,194.7 | 2,006.1 | 3.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,597.0 | 1,164.5 | 3.09× faster |
| distance | 1,024 elements | 2,144.3 | 694.0 | 3.09× faster |
| isneginf | 1,024 elements | 1,782.8 | 577.0 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.0 | 408.0 | 3.09× faster |
| bool | scalar 3 | 255.5 | 82.6 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.0 | 369.0 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,334.0 | 431.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,248.1 | 726.3 | 3.10× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,057.9 | 341.6 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.0 | 402.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,623.5 | 2,782.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.5 | 1,226.0 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,579.0 | 6,958.5 | 3.10× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,813.5 | 1,229.0 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,824.0 | 1,229.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,858.5 | 2,843.5 | 3.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,817.0 | 1,224.0 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,813.5 | 1,222.5 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,664.0 | 1,495.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,826.0 | 1,546.5 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 420.0 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,121.0 | 2,280.0 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,834.5 | 1,225.5 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,277.0 | 408.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.0 | 1,424.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,996.5 | 1,595.0 | 3.13× faster |
| operator.floordiv | 1,024 elements | 8,338.6 | 2,661.2 | 3.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,445.0 | 6,844.0 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,872.5 | 1,235.0 | 3.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,902.0 | 605.8 | 3.14× faster |
| 3D vector negation | pre-existing rows | 362.9 | 115.5 | 3.14× faster |
| integer floor divide | 1,024 elements, int64 | 8,383.3 | 2,666.7 | 3.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,924.5 | 1,247.0 | 3.15× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.5 | 371.0 | 3.16× faster |
| radians | 1,024 elements | 1,746.0 | 552.5 | 3.16× faster |
| ix  | 1,024 elements | 1,912.7 | 605.1 | 3.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,476.5 | 467.0 | 3.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 670.0 | 211.7 | 3.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 676.1 | 213.6 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,998.5 | 1,263.0 | 3.17× faster |
| linspace: dtype=int64 | 512 samples | 6,908.6 | 2,181.7 | 3.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,638.0 | 1,146.5 | 3.17× faster |
| 2D vector negation | pre-existing rows | 362.8 | 114.2 | 3.18× faster |
| integer operator.true divide | 3 elements, int64 | 874.9 | 275.1 | 3.18× faster |
| deg2rad | 1,024 elements | 1,735.5 | 545.4 | 3.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,448.5 | 455.0 | 3.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,348.0 | 5,761.5 | 3.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,354.0 | 425.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,992.0 | 1,253.0 | 3.19× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.0 | 431.5 | 3.19× faster |
| operator.left shift | 1,024 elements | 735.1 | 230.4 | 3.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,373.5 | 7,010.5 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.5 | 420.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,509.5 | 1,724.0 | 3.20× faster |
| squared length | 1,024 elements | 726.5 | 227.3 | 3.20× faster |
| Output reuse: fmax | 8 × 3, float64 | 672.9 | 210.5 | 3.20× faster |
| diag | 32 elements | 1,414.7 | 442.3 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,432.0 | 5,760.5 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.0 | 402.5 | 3.20× faster |
| stack | 1,024 elements | 2,672.8 | 834.2 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,383.5 | 431.5 | 3.21× faster |
| Array method: sum | 1,024 elements | 772.4 | 240.8 | 3.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,654.3 | 826.9 | 3.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,487.0 | 1,709.0 | 3.21× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,352.5 | 421.0 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,498.0 | 1,711.0 | 3.21× faster |
| flatnonzero | 3 elements | 952.4 | 296.1 | 3.22× faster |
| nanmin | 1,024 elements, finite/NaN | 2,874.4 | 893.2 | 3.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 438.0 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,615.5 | 1,433.0 | 3.22× faster |
| ix  | 3 elements | 1,873.4 | 581.5 | 3.22× faster |
| moveaxis | 16 × 64 | 2,063.4 | 639.4 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 979.5 | 303.4 | 3.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,506.0 | 466.0 | 3.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,540.5 | 1,404.5 | 3.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,359.5 | 420.5 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,537.0 | 1,401.5 | 3.24× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 370.6 | 114.4 | 3.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,499.0 | 1,386.5 | 3.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,438.0 | 443.0 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.5 | 1,168.5 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.5 | 424.5 | 3.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 679.9 | 209.0 | 3.25× faster |
| in-place power | 3 elements | 449.0 | 138.0 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,374.0 | 422.0 | 3.26× faster |
| moveaxis | 1 × 3 | 2,041.2 | 626.6 | 3.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,463.0 | 449.0 | 3.26× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,315.0 | 403.5 | 3.26× faster |
| broadcast arrays | 1,024 elements | 1,202.2 | 368.5 | 3.26× faster |
| eye | 2 × 2 | 1,084.9 | 332.2 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,135.0 | 347.5 | 3.27× faster |
| broadcast arrays | 3 elements | 1,201.3 | 367.7 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,922.6 | 588.2 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 5,659.2 | 1,730.0 | 3.27× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 772.5 | 236.0 | 3.27× faster |
| Output reuse: fmin | 8 × 3, float64 | 685.0 | 208.8 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,847.5 | 6,962.5 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,277.5 | 1,303.0 | 3.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,453.5 | 441.5 | 3.29× faster |
| sin out | 512 elements | 4,010.7 | 1,218.1 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 418.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,320.5 | 1,310.0 | 3.30× faster |
| log10 | 1,024 elements | 9,305.0 | 2,820.2 | 3.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,114.5 | 1,549.5 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,151.5 | 348.5 | 3.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,640.5 | 5,640.5 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,040.5 | 1,222.0 | 3.31× faster |
| Array protocol: contains | 1,024 int64 elements | 1,819.1 | 550.1 | 3.31× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 408.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,261.5 | 1,588.0 | 3.31× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,280.0 | 386.0 | 3.32× faster |
| integer operator.positive | 1,024 elements, int64 | 620.4 | 186.9 | 3.32× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,478.0 | 7,975.9 | 3.32× faster |
| Array method: prod | 3 elements | 680.4 | 204.8 | 3.32× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,111.0 | 935.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,959.0 | 1,189.5 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,567.5 | 470.0 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,313.5 | 1,293.0 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,223.0 | 1,263.5 | 3.34× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,094.9 | 327.1 | 3.35× faster |
| Array method: min | 3 elements | 550.5 | 164.4 | 3.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,537.0 | 459.0 | 3.35× faster |
| array equiv | 3 elements | 1,625.2 | 485.3 | 3.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,162.0 | 1,838.0 | 3.35× faster |
| cumsum | 1,024 elements | 3,933.4 | 1,171.5 | 3.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,463.5 | 435.0 | 3.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,959.5 | 1,175.5 | 3.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,489.1 | 441.5 | 3.37× faster |
| Output reuse: argmin | 8 × 3, float64 | 898.3 | 266.3 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,841.0 | 1,428.5 | 3.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,571.5 | 1,348.5 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,351.5 | 1,570.5 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,024.0 | 300.5 | 3.41× faster |
| Array method: prod | 1,024 elements | 1,756.1 | 515.1 | 3.41× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,554.2 | 3,388.7 | 3.41× faster |
| trace | 32 × 32 | 1,073.5 | 314.7 | 3.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,207.5 | 1,232.0 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,171.5 | 1,807.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,299.5 | 1,257.0 | 3.42× faster |
| Array method: max | 3 elements | 552.1 | 161.1 | 3.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,523.0 | 443.5 | 3.43× faster |
| Output reuse: copysign | 8 × 3, float64 | 646.0 | 188.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,919.5 | 1,140.5 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,493.5 | 434.0 | 3.44× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,296.7 | 2,117.3 | 3.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,173.5 | 1,211.0 | 3.45× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,058.5 | 307.0 | 3.45× faster |
| in-place left shift | 1,024 elements | 1,186.5 | 344.0 | 3.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,857.6 | 538.5 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,050.5 | 1,463.5 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,851.5 | 1,405.0 | 3.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,687.3 | 3,963.3 | 3.45× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,163.7 | 336.7 | 3.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.0 | 403.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,229.0 | 1,221.0 | 3.46× faster |
| rad2deg | 1,024 elements | 1,733.7 | 500.4 | 3.46× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,255.0 | 1,228.0 | 3.46× faster |
| rollaxis | 16 × 64 | 612.0 | 176.6 | 3.47× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,302.0 | 375.5 | 3.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 911.6 | 262.9 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,802.0 | 1,384.5 | 3.47× faster |
| Output reuse: sin | 512 × 3, float64 | 10,397.1 | 2,994.9 | 3.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,180.2 | 627.8 | 3.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,017.1 | 580.4 | 3.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,464.5 | 421.0 | 3.48× faster |
| where(condition): 2d | 512 × 2 | 5,515.3 | 1,582.9 | 3.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,387.0 | 397.5 | 3.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,636.5 | 5,611.0 | 3.50× faster |
| degrees | 1,024 elements | 1,742.2 | 497.3 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,463.5 | 1,273.5 | 3.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,067.5 | 6,008.0 | 3.51× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,403.9 | 399.9 | 3.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,155.4 | 328.6 | 3.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,406.5 | 400.0 | 3.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,452.5 | 1,265.0 | 3.52× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,407.8 | 399.6 | 3.52× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,225.0 | 5,453.0 | 3.53× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,569.0 | 6,113.5 | 3.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,423.5 | 1,252.0 | 3.53× faster |
| eye | 32 × 32 | 1,504.4 | 425.3 | 3.54× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,010.5 | 6,209.5 | 3.54× faster |
| sin | 1,024 elements | 6,805.8 | 1,918.7 | 3.55× faster |
| rollaxis | 1 × 3 | 614.5 | 173.1 | 3.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,991.0 | 5,624.5 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,359.0 | 1,224.0 | 3.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,439.0 | 403.5 | 3.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,930.5 | 1,381.5 | 3.57× faster |
| nanmax | 1,024 elements, finite/NaN | 2,894.6 | 809.7 | 3.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,068.5 | 1,136.5 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,542.0 | 1,548.0 | 3.58× faster |
| intp | scalar 3 | 296.5 | 82.7 | 3.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 669.0 | 186.4 | 3.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,888.5 | 525.9 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,791.0 | 5,510.5 | 3.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,480.5 | 411.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,230.5 | 619.0 | 3.60× faster |
| stack | 3 elements | 1,894.7 | 524.5 | 3.61× faster |
| take | 3 elements | 902.8 | 249.8 | 3.61× faster |
| linspace: retstep=True | 512 samples | 5,176.3 | 1,432.1 | 3.61× faster |
| Output reuse: maximum | 8 × 3, float64 | 671.4 | 185.7 | 3.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,160.6 | 872.0 | 3.62× faster |
| Output reuse: stack | 8 × 3, float64 | 2,389.4 | 658.8 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,551.5 | 427.5 | 3.63× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,355.8 | 923.7 | 3.63× faster |
| intp | scalar 1,024 | 300.7 | 82.6 | 3.64× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,576.5 | 433.0 | 3.64× faster |
| Output reuse: round | 512 × 3, float64 | 1,437.8 | 393.9 | 3.65× faster |
| Output reuse: cos | 512 × 3, float64 | 10,669.6 | 2,922.6 | 3.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,407.0 | 384.9 | 3.66× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,410.7 | 385.8 | 3.66× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,706.0 | 7,573.5 | 3.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,215.8 | 879.0 | 3.66× faster |
| Arguments: fromiter count | 512 Python integers | 10,415.5 | 2,841.2 | 3.67× faster |
| trace | 1 × 3 | 1,054.7 | 287.7 | 3.67× faster |
| hstack | 1,024 elements | 1,964.6 | 535.4 | 3.67× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,321.6 | 905.1 | 3.67× faster |
| Array protocol: iter | 1,024 int64 elements | 28,788.2 | 7,810.4 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,060.0 | 3,268.5 | 3.69× faster |
| Output reuse: sum | 512 × 3, float64 | 8,995.7 | 2,437.2 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,595.5 | 702.5 | 3.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,472.0 | 398.0 | 3.70× faster |
| Output reuse: positive | 512 × 3, float64 | 1,007.1 | 272.2 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,332.0 | 3,331.5 | 3.70× faster |
| linspace: endpoint=False | 512 samples | 4,669.1 | 1,260.8 | 3.70× faster |
| cross | 1,024 × 3 | 23,833.4 | 6,431.2 | 3.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,464.0 | 395.0 | 3.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,706.5 | 1,539.0 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,305.5 | 3,586.5 | 3.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,803.5 | 5,874.0 | 3.71× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,387.2 | 642.8 | 3.71× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,646.5 | 1,519.0 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,303.5 | 3,308.5 | 3.72× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,218.5 | 327.5 | 3.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,733.0 | 1,540.0 | 3.72× faster |
| outer | 1,024 elements | 11,540.7 | 3,099.6 | 3.72× faster |
| ravel multi index | 3 elements | 982.8 | 262.6 | 3.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,610.0 | 1,231.0 | 3.74× faster |
| linalg.norm | 1,024 elements | 1,191.8 | 318.2 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,694.0 | 1,518.5 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.5 | 1,225.5 | 3.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,544.5 | 411.0 | 3.76× faster |
| cos | 1,024 elements | 7,587.8 | 2,018.6 | 3.76× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,218.5 | 322.2 | 3.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,655.5 | 1,230.5 | 3.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,657.5 | 1,230.5 | 3.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,218.6 | 321.9 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,678.0 | 1,235.5 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,963.5 | 3,157.5 | 3.79× faster |
| expand dims | 3 elements | 1,241.0 | 327.0 | 3.80× faster |
| amin | 1,024 elements | 1,494.2 | 393.4 | 3.80× faster |
| expand dims | 1,024 elements | 1,242.0 | 326.7 | 3.80× faster |
| argwhere | 1,024 elements | 5,264.2 | 1,381.6 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,058.5 | 3,162.5 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,315.0 | 3,229.5 | 3.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,682.5 | 1,227.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,955.5 | 1,298.5 | 3.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,941.0 | 1,294.5 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,970.0 | 1,300.5 | 3.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,198.5 | 3,452.5 | 3.82× faster |
| Array method: any | 3 elements | 1,257.8 | 328.6 | 3.83× faster |
| fabs | 1,024 elements | 1,774.1 | 463.4 | 3.83× faster |
| int64 | scalar 3 | 310.5 | 81.1 | 3.83× faster |
| int64 | scalar 1,024 | 310.3 | 81.0 | 3.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,718.5 | 3,581.0 | 3.83× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,950.5 | 1,031.0 | 3.83× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,616.0 | 421.0 | 3.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,917.5 | 5,183.0 | 3.84× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,372.5 | 356.5 | 3.85× faster |
| fromiter | 1,024 elements | 20,058.6 | 5,206.3 | 3.85× faster |
| Output reuse: equal | 8 × 3, float64 | 659.4 | 170.4 | 3.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,468.0 | 3,480.0 | 3.87× faster |
| Arguments: searchsorted right | 8 elements | 938.2 | 242.4 | 3.87× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,030.0 | 1,039.8 | 3.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 658.5 | 169.4 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,769.0 | 1,225.0 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,580.0 | 1,432.0 | 3.90× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,804.2 | 719.3 | 3.90× faster |
| Output reuse: not equal | 8 × 3, float64 | 664.0 | 169.3 | 3.92× faster |
| Output reuse: less equal | 8 × 3, float64 | 662.9 | 169.0 | 3.92× faster |
| Output reuse: less | 8 × 3, float64 | 660.8 | 168.1 | 3.93× faster |
| Output reuse: tan | 512 × 3, float64 | 11,111.7 | 2,825.4 | 3.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,798.5 | 2,999.5 | 3.93× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,210.5 | 816.0 | 3.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,766.0 | 1,211.0 | 3.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,054.0 | 1,283.5 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,966.0 | 1,260.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,933.5 | 1,246.5 | 3.96× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,379.5 | 348.0 | 3.96× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,138.1 | 2,557.4 | 3.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,181.5 | 1,809.5 | 3.97× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,973.0 | 1,752.5 | 3.98× faster |
| meshgrid | two 32-element vectors | 11,511.0 | 2,891.6 | 3.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,945.5 | 1,238.0 | 3.99× faster |
| bincount | 1,024 elements | 1,282.3 | 320.5 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,654.0 | 2,912.0 | 4.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,079.4 | 517.8 | 4.02× faster |
| full | 3 elements | 679.8 | 169.2 | 4.02× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,896.0 | 1,217.5 | 4.02× faster |
| Output reuse: greater | 8 × 3, float64 | 684.7 | 170.1 | 4.03× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,169.0 | 1,035.0 | 4.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,322.0 | 3,555.5 | 4.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,708.5 | 3,154.0 | 4.03× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,963.0 | 1,469.5 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,325.0 | 326.5 | 4.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,477.5 | 3,566.5 | 4.06× faster |
| full like | 3 elements | 871.1 | 214.1 | 4.07× faster |
| tan | 1,024 elements | 8,108.8 | 1,991.5 | 4.07× faster |
| Array protocol: iter | 3 int64 elements | 570.4 | 140.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,596.0 | 2,846.0 | 4.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,183.5 | 1,025.0 | 4.08× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,582.5 | 877.7 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,610.0 | 3,088.0 | 4.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 889.9 | 217.7 | 4.09× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,970.5 | 481.9 | 4.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,158.0 | 1,261.0 | 4.09× faster |
| positive | 1,024 elements | 810.7 | 198.1 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,687.5 | 1,389.5 | 4.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,059.0 | 990.4 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,874.0 | 1,432.5 | 4.10× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,733.4 | 422.4 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 888.1 | 216.4 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,332.5 | 1,055.5 | 4.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,738.6 | 423.4 | 4.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,395.5 | 3,504.0 | 4.11× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,429.0 | 590.9 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 878.5 | 213.4 | 4.12× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,203.0 | 292.2 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,331.0 | 323.0 | 4.12× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,200.8 | 291.2 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,204.0 | 1,501.0 | 4.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,024.6 | 973.6 | 4.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,296.5 | 3,454.5 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 903.6 | 218.2 | 4.14× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 896.4 | 216.4 | 4.14× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 877.0 | 211.5 | 4.15× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 903.2 | 217.8 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,700.0 | 2,819.5 | 4.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,194.0 | 1,250.0 | 4.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,459.5 | 1,313.5 | 4.16× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,189.7 | 285.9 | 4.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,989.0 | 2,879.5 | 4.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,441.0 | 1,066.5 | 4.16× faster |
| amax | 1,024 elements | 1,460.4 | 350.2 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,063.5 | 1,454.0 | 4.17× faster |
| 2D vector addition | indexed row, tuple as right operand | 901.2 | 215.9 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,698.5 | 1,364.5 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 866.2 | 207.1 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,408.5 | 1,293.0 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,064.5 | 3,121.5 | 4.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,436.0 | 3,209.0 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,562.5 | 6,343.0 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 917.7 | 219.0 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 918.2 | 218.8 | 4.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,013.5 | 1,669.5 | 4.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 905.9 | 215.2 | 4.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,486.0 | 1,302.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 26,890.0 | 6,370.5 | 4.22× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 756.0 | 179.0 | 4.22× faster |
| unique: return index | 512 elements | 14,846.4 | 3,506.3 | 4.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 917.9 | 216.7 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 917.5 | 216.4 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,238.5 | 999.5 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,468.5 | 346.0 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,397.0 | 564.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,783.5 | 2,770.5 | 4.25× faster |
| Output reuse: right shift | 8 × 3, int64 | 740.7 | 173.3 | 4.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,777.0 | 1,351.5 | 4.27× faster |
| Output reuse: std | 512 × 3, float64 | 29,956.7 | 7,002.0 | 4.28× faster |
| around | 1,024 elements | 1,396.3 | 326.3 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,455.0 | 338.0 | 4.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,757.6 | 3,195.3 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,544.5 | 590.5 | 4.31× faster |
| clip | 1,024 elements | 2,411.7 | 558.7 | 4.32× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,652.5 | 1,308.5 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,817.5 | 883.0 | 4.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,958.5 | 1,839.5 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,022.0 | 1,621.0 | 4.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,504.0 | 3,112.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,608.5 | 600.5 | 4.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,328.5 | 1,226.5 | 4.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,952.0 | 909.5 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,493.5 | 1,261.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,789.0 | 1,556.5 | 4.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,039.0 | 1,381.5 | 4.37× faster |
| ones | 1,024 elements | 1,144.7 | 261.7 | 4.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,845.0 | 3,162.0 | 4.38× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 935.9 | 213.5 | 4.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,446.5 | 329.5 | 4.39× faster |
| broadcast to | 3 elements | 2,038.3 | 462.6 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,739.0 | 621.0 | 4.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,966.5 | 3,164.0 | 4.41× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 926.3 | 208.9 | 4.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,680.5 | 1,727.0 | 4.45× faster |
| identity | 2 × 2 | 1,573.2 | 353.3 | 4.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,143.2 | 6,756.7 | 4.46× faster |
| matmul | 3 elements | 734.4 | 164.6 | 4.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 738.9 | 165.5 | 4.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,572.5 | 351.0 | 4.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,360.5 | 526.5 | 4.48× faster |
| Output reuse: mean | 512 × 3, float64 | 11,489.5 | 2,561.7 | 4.49× faster |
| broadcast to | 1,024 elements | 2,078.1 | 463.2 | 4.49× faster |
| interp | 1,024 elements | 7,306.9 | 1,628.1 | 4.49× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,780.0 | 3,069.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,810.0 | 625.5 | 4.49× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,730.0 | 607.0 | 4.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,928.0 | 872.5 | 4.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 736.6 | 163.5 | 4.51× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,476.5 | 327.0 | 4.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,468.0 | 325.0 | 4.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,124.0 | 2,682.2 | 4.52× faster |
| identity | 32 × 32 | 2,024.1 | 447.7 | 4.52× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,558.5 | 565.5 | 4.52× faster |
| Arguments: std correction | 512 × 3, float64 | 29,729.2 | 6,567.9 | 4.53× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,166.0 | 699.1 | 4.53× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,529.0 | 557.5 | 4.54× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,449.5 | 319.5 | 4.54× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,566.0 | 565.5 | 4.54× faster |
| in-place bitwise and | 1,024 elements | 1,155.0 | 254.5 | 4.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,453.5 | 320.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,756.5 | 606.5 | 4.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,524.7 | 5,829.0 | 4.55× faster |
| vecdot | 3 elements | 706.3 | 155.2 | 4.55× faster |
| Output reuse: left shift | 8 × 3, int64 | 770.0 | 169.0 | 4.56× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 750.5 | 164.6 | 4.56× faster |
| repeat | 3 elements | 899.8 | 197.3 | 4.56× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,494.3 | 546.9 | 4.56× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,228.3 | 6,609.8 | 4.57× faster |
| Array protocol: repr | 1,024 int64 elements | 29,900.0 | 6,537.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,737.5 | 598.5 | 4.57× faster |
| determinant | 32 × 32 | 9,745.2 | 2,124.0 | 4.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,216.5 | 919.0 | 4.59× faster |
| linalg.det | 32 × 32 | 9,777.3 | 2,129.8 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,713.0 | 588.5 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,721.5 | 590.0 | 4.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,568.0 | 556.5 | 4.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,227.0 | 482.1 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,474.0 | 535.5 | 4.62× faster |
| integer power | 1,024 elements, int64 | 2,358.7 | 510.2 | 4.62× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,251.0 | 270.5 | 4.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,454.5 | 314.5 | 4.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,469.0 | 317.5 | 4.63× faster |
| Output reuse: var | 512 × 3, float64 | 29,125.3 | 6,292.3 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,778.0 | 597.5 | 4.65× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,419.5 | 519.5 | 4.66× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,556.0 | 334.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,792.0 | 599.0 | 4.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,440.5 | 309.0 | 4.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,626.5 | 992.0 | 4.66× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,139.5 | 244.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,425.5 | 305.0 | 4.67× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,846.7 | 394.5 | 4.68× faster |
| 2D vector addition | existing row, tuple as left operand | 693.6 | 148.1 | 4.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,029.0 | 1,286.5 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,151.5 | 1,312.0 | 4.69× faster |
| integer pow | 1,024 elements, int64 | 2,376.6 | 506.6 | 4.69× faster |
| round | 1,024 elements | 1,307.4 | 278.6 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,952.5 | 1,055.0 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 691.0 | 146.6 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,691.5 | 570.5 | 4.72× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,983.2 | 419.6 | 4.73× faster |
| ones like | 1,024 elements | 1,395.3 | 295.2 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 690.6 | 146.1 | 4.73× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,306.0 | 487.0 | 4.74× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 966.0 | 204.0 | 4.74× faster |
| Array method: any | 1,024 elements | 1,535.7 | 324.3 | 4.74× faster |
| integer operator.power | 1,024 elements, int64 | 2,430.0 | 513.0 | 4.74× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 686.8 | 144.9 | 4.74× faster |
| count nonzero | 1,024 elements | 789.5 | 166.5 | 4.74× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,675.5 | 562.0 | 4.76× faster |
| 2D vector addition | existing row, tuple as right operand | 690.8 | 145.0 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,702.5 | 567.0 | 4.77× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 988.0 | 207.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,406.5 | 504.0 | 4.77× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,299.0 | 272.0 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,402.5 | 503.0 | 4.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,908.5 | 1,027.0 | 4.78× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,817.7 | 6,028.4 | 4.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 585.5 | 4.78× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 961.3 | 200.7 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,589.0 | 1,375.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,521.5 | 526.0 | 4.79× faster |
| interp.unordered | 1,024 elements | 61,684.7 | 12,861.7 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,833.5 | 590.5 | 4.80× faster |
| broadcast shapes | 1,024 elements | 1,320.9 | 275.2 | 4.80× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,191.2 | 6,081.4 | 4.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 894.0 | 186.0 | 4.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,178.5 | 245.0 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 685.1 | 142.4 | 4.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,781.0 | 578.0 | 4.81× faster |
| where | 3 elements | 821.3 | 170.6 | 4.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,160.5 | 241.0 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,168.0 | 242.5 | 4.82× faster |
| broadcast shapes | 3 elements | 1,326.0 | 275.2 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,441.5 | 506.5 | 4.82× faster |
| Arguments: var correction | 512 × 3, float64 | 29,191.5 | 6,050.8 | 4.82× faster |
| in-place bitwise xor | 1,024 elements | 1,196.5 | 248.0 | 4.82× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.5 | 244.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,329.5 | 274.5 | 4.84× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,019.2 | 829.2 | 4.85× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 897.0 | 185.0 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 705.8 | 145.5 | 4.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,473.0 | 921.5 | 4.85× faster |
| in-place bitwise or | 1,024 elements | 1,208.0 | 248.5 | 4.86× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 700.5 | 144.0 | 4.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,170.0 | 240.5 | 4.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,060.6 | 629.0 | 4.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,173.0 | 241.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,622.0 | 538.5 | 4.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,003.0 | 822.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,672.5 | 548.5 | 4.87× faster |
| integer operator.matmul | 3 elements, int64 | 698.9 | 143.4 | 4.87× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,102.4 | 636.4 | 4.87× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,010.6 | 412.4 | 4.88× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,416.5 | 290.5 | 4.88× faster |
| 3D vector addition | existing row, tuple as left operand | 727.1 | 149.0 | 4.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,787.0 | 571.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,698.5 | 962.0 | 4.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,462.5 | 504.0 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 725.3 | 148.3 | 4.89× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,822.0 | 577.0 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as left operand | 721.5 | 147.5 | 4.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,482.5 | 507.5 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,145.5 | 234.0 | 4.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,317.5 | 473.0 | 4.90× faster |
| 3D vector addition | existing row, tuple as right operand | 720.8 | 147.0 | 4.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,766.4 | 767.8 | 4.91× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,202.0 | 245.0 | 4.91× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,185.0 | 241.5 | 4.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 720.9 | 146.8 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,572.0 | 523.0 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 675.9 | 137.4 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,156.5 | 235.0 | 4.92× faster |
| Output reuse: stack | 512 × 3, float64 | 7,231.2 | 1,467.9 | 4.93× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 911.5 | 185.0 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,175.5 | 238.5 | 4.93× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,007.5 | 204.0 | 4.94× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,687.5 | 544.0 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,176.0 | 238.0 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,518.5 | 509.5 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,759.0 | 557.5 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,760.5 | 557.5 | 4.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,653.0 | 535.5 | 4.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,256.5 | 859.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,531.5 | 510.0 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,191.5 | 240.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,683.0 | 539.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,708.0 | 544.0 | 4.98× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,528.5 | 507.5 | 4.98× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,758.5 | 553.0 | 4.99× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,758.1 | 753.2 | 4.99× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,651.5 | 2,134.6 | 4.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,159.0 | 231.5 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 720.9 | 143.4 | 5.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,023.8 | 1,992.3 | 5.03× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,514.0 | 499.5 | 5.03× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,320.9 | 1,056.4 | 5.04× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,714.0 | 537.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,717.5 | 1,127.5 | 5.07× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,474.0 | 290.5 | 5.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,009.0 | 1,182.5 | 5.08× faster |
| nonzero | 1,024 elements | 2,948.6 | 580.1 | 5.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,327.2 | 1,045.9 | 5.09× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,677.7 | 1,703.2 | 5.09× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,725.5 | 534.5 | 5.10× faster |
| flatnonzero | 1,024 elements | 3,451.0 | 676.5 | 5.10× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,954.5 | 578.5 | 5.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.5 | 861.5 | 5.11× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,434.0 | 280.5 | 5.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,406.5 | 470.5 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,499.0 | 488.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,971.0 | 1,163.0 | 5.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,721.3 | 724.1 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,809.0 | 545.5 | 5.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,485.0 | 1,064.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,945.5 | 1,152.5 | 5.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,828.0 | 547.5 | 5.17× faster |
| Array method: mean | 1,024 elements | 2,276.7 | 440.6 | 5.17× faster |
| meshgrid | two 3-element vectors | 10,416.7 | 2,015.1 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,021.5 | 583.5 | 5.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,378.5 | 1,037.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,855.5 | 550.5 | 5.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,978.5 | 1,152.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,980.5 | 1,151.5 | 5.19× faster |
| prod | 1,024 elements | 2,403.5 | 462.0 | 5.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,796.0 | 537.0 | 5.21× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,772.0 | 531.0 | 5.22× faster |
| zeros like: dtype=bool | 8 elements | 1,069.9 | 204.6 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,006.5 | 1,148.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,840.5 | 543.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,862.0 | 1,120.0 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,821.5 | 539.0 | 5.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,048.0 | 961.5 | 5.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,958.6 | 563.4 | 5.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,857.5 | 543.5 | 5.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,642.5 | 502.0 | 5.26× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 730.4 | 138.7 | 5.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,118.5 | 969.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,212.5 | 1,176.0 | 5.28× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,295.0 | 245.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,746.5 | 519.5 | 5.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,706.0 | 511.5 | 5.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,695.0 | 509.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,107.5 | 1,153.0 | 5.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,835.0 | 535.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,908.0 | 1,113.5 | 5.31× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,181.7 | 787.9 | 5.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,753.5 | 518.5 | 5.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,550.0 | 480.0 | 5.31× faster |
| arctan2 | 1,024 elements | 16,648.8 | 3,132.7 | 5.31× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,534.8 | 1,414.8 | 5.33× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,708.6 | 1,821.3 | 5.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,455.0 | 4,763.0 | 5.34× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,734.5 | 511.5 | 5.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,535.5 | 1,222.0 | 5.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,238.0 | 7,706.5 | 5.35× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,510.0 | 468.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,857.0 | 1,090.5 | 5.37× faster |
| searchsorted | 3 elements | 909.7 | 169.1 | 5.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,739.0 | 509.0 | 5.38× faster |
| linspace | 1,024 elements | 5,384.6 | 999.9 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,842.0 | 527.5 | 5.39× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,785.5 | 517.0 | 5.39× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,688.5 | 4,765.5 | 5.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,777.0 | 514.5 | 5.40× faster |
| Array method: sum | 3 elements | 546.6 | 101.1 | 5.41× faster |
| array split | 1,024 elements | 6,119.7 | 1,131.9 | 5.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,961.0 | 547.5 | 5.41× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,651.5 | 490.0 | 5.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,917.0 | 539.0 | 5.41× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,726.0 | 503.5 | 5.41× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,881.0 | 900.5 | 5.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,061.5 | 933.0 | 5.42× faster |
| around | 3 elements | 965.7 | 178.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,240.0 | 1,148.5 | 5.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,685.0 | 493.5 | 5.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,933.5 | 538.0 | 5.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,895.0 | 712.6 | 5.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,323.5 | 790.5 | 5.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,964.5 | 1,090.0 | 5.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,928.5 | 900.5 | 5.47× faster |
| sinh | 1,024 elements | 13,887.0 | 2,531.7 | 5.49× faster |
| outer | 3 elements | 1,872.6 | 341.1 | 5.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,054.5 | 1,102.5 | 5.49× faster |
| split | 1,024 elements | 6,690.0 | 1,217.9 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,824.0 | 513.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,824.5 | 513.0 | 5.51× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,341.0 | 243.5 | 5.51× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,613.5 | 474.5 | 5.51× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,714.5 | 492.5 | 5.51× faster |
| array | 1,024 elements | 29,910.3 | 5,419.5 | 5.52× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,716.5 | 492.0 | 5.52× faster |
| zeros like: dtype=bool | 512 elements | 1,112.0 | 201.3 | 5.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,722.0 | 492.0 | 5.53× faster |
| operator.matmul | 3 elements | 751.2 | 135.6 | 5.54× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,878.0 | 519.0 | 5.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,300.5 | 1,136.0 | 5.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,746.5 | 494.0 | 5.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,649.5 | 476.5 | 5.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,810.0 | 503.5 | 5.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,645.5 | 473.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,833.5 | 506.0 | 5.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,933.5 | 881.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,194.5 | 1,103.0 | 5.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,769.5 | 7,251.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,402.5 | 1,135.0 | 5.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,733.0 | 838.7 | 5.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,742.5 | 485.5 | 5.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,924.4 | 869.8 | 5.66× faster |
| zeros like: dtype=float | 8 elements | 1,088.2 | 192.2 | 5.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,054.0 | 1,068.5 | 5.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,993.5 | 879.5 | 5.68× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,043.5 | 536.0 | 5.68× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,853.5 | 502.5 | 5.68× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,797.2 | 492.4 | 5.68× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,034.0 | 533.5 | 5.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,047.0 | 1,059.5 | 5.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,847.0 | 498.0 | 5.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,875.0 | 502.5 | 5.72× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,814.0 | 491.0 | 5.73× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,768.5 | 483.0 | 5.73× faster |
| zeros like: dtype=int | 8 elements | 1,083.0 | 188.7 | 5.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,977.0 | 867.0 | 5.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,785.5 | 485.0 | 5.74× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,682.0 | 466.5 | 5.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,711.0 | 471.5 | 5.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,353.2 | 756.4 | 5.76× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 486.5 | 5.76× faster |
| split | 3 elements | 5,936.7 | 1,027.1 | 5.78× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,387.9 | 412.1 | 5.79× faster |
| array split | 3 elements | 5,424.7 | 935.8 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,622.5 | 452.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,702.5 | 465.5 | 5.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,686.0 | 461.0 | 5.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,652.5 | 452.5 | 5.86× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,082.4 | 3,583.4 | 5.88× faster |
| zeros like: dtype=float | 512 elements | 1,302.6 | 221.3 | 5.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,166.0 | 877.5 | 5.89× faster |
| zeros like: dtype=int | 512 elements | 1,293.7 | 219.7 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,399.5 | 916.0 | 5.89× faster |
| Array method: all | 3 elements | 1,036.3 | 175.7 | 5.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,619.0 | 443.5 | 5.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,599.0 | 440.0 | 5.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,536.0 | 428.5 | 5.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,135.5 | 867.5 | 5.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,694.5 | 454.0 | 5.94× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,941.5 | 11,414.0 | 5.95× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,730.5 | 458.5 | 5.96× faster |
| Output reuse: round | 8 × 3, float64 | 957.5 | 160.7 | 5.96× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,546.5 | 426.4 | 5.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,792.5 | 1,135.5 | 5.98× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,729.0 | 455.0 | 6.00× faster |
| Arguments: interp period | 8 elements | 9,715.2 | 1,619.6 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,834.0 | 472.0 | 6.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,013.5 | 834.5 | 6.01× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,391.7 | 231.0 | 6.02× faster |
| argmin | 3 elements | 917.4 | 152.2 | 6.03× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,534.0 | 918.0 | 6.03× faster |
| interp.periodic | 3 elements | 9,397.0 | 1,557.8 | 6.03× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,662.0 | 441.0 | 6.04× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,929.8 | 981.0 | 6.04× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,637.5 | 434.5 | 6.07× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,800.6 | 11,333.1 | 6.07× faster |
| argsort | 3 elements, non-monotonic | 1,234.8 | 203.4 | 6.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,957.5 | 487.0 | 6.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,996.5 | 491.5 | 6.10× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,535.5 | 415.5 | 6.10× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,631.5 | 1,413.4 | 6.11× faster |
| argmax | 3 elements | 919.0 | 150.4 | 6.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,780.5 | 455.0 | 6.11× faster |
| isclose | 1,024 elements | 17,249.3 | 2,819.5 | 6.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,593.5 | 421.0 | 6.16× faster |
| sum | 1,024 elements | 1,552.5 | 252.0 | 6.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,085.7 | 3,257.8 | 6.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,312.5 | 861.5 | 6.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,859.5 | 3,868.5 | 6.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,660.5 | 430.5 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,160.5 | 832.5 | 6.20× faster |
| Output reuse: ptp | 512 × 3, float64 | 37,035.1 | 5,969.1 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,529.0 | 405.0 | 6.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,628.0 | 420.5 | 6.25× faster |
| in-place bitwise xor | 3 elements | 885.5 | 141.5 | 6.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,502.5 | 399.5 | 6.26× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,596.5 | 414.0 | 6.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,493.5 | 397.5 | 6.27× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,532.5 | 403.0 | 6.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,867.0 | 454.5 | 6.31× faster |
| in-place bitwise or | 3 elements | 883.5 | 140.0 | 6.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,720.0 | 430.5 | 6.32× faster |
| in-place bitwise and | 3 elements | 891.5 | 141.0 | 6.32× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,279.4 | 2,891.0 | 6.32× faster |
| inner | 3 elements | 738.1 | 116.6 | 6.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,686.0 | 1,056.0 | 6.33× faster |
| in-place right shift | 3 elements | 900.5 | 142.0 | 6.34× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,564.5 | 404.0 | 6.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,652.0 | 417.5 | 6.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,696.0 | 422.0 | 6.39× faster |
| hstack | 3 elements | 1,246.0 | 194.9 | 6.39× faster |
| Array method: mean | 3 elements | 1,932.6 | 301.6 | 6.41× faster |
| ptp | 3 elements | 1,953.1 | 303.3 | 6.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,944.0 | 455.0 | 6.47× faster |
| Output reuse: take | 512 × 3, float64 | 3,632.8 | 560.5 | 6.48× faster |
| 2D vector cross product | pre-existing rows | 460.7 | 71.0 | 6.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,203.5 | 801.5 | 6.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,593.5 | 398.0 | 6.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,617.1 | 553.7 | 6.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,057.3 | 9,498.3 | 6.53× faster |
| in-place left shift | 3 elements | 929.5 | 142.0 | 6.55× faster |
| ones like | 3 elements | 1,084.6 | 163.3 | 6.64× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,314.8 | 348.3 | 6.65× faster |
| Output reuse: amin | 512 × 3, float64 | 19,022.3 | 2,853.6 | 6.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,604.0 | 390.5 | 6.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,247.0 | 1,386.0 | 6.67× faster |
| std | 1,024 elements | 11,077.3 | 1,655.6 | 6.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,243.5 | 1,377.5 | 6.71× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,021.8 | 447.2 | 6.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,878.0 | 1,311.5 | 6.77× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,280.3 | 9,337.9 | 6.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,050.5 | 596.0 | 6.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,421.5 | 1,091.5 | 6.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,151.0 | 1,340.5 | 6.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,323.8 | 632.2 | 6.84× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,224.9 | 470.9 | 6.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,229.5 | 1,347.0 | 6.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,248.0 | 1,056.0 | 6.86× faster |
| nansum | 1,024 elements, finite/NaN | 6,939.0 | 1,010.3 | 6.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,971.5 | 1,305.0 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,090.0 | 592.0 | 6.91× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,049.7 | 440.7 | 6.92× faster |
| indices | 2 × 2 | 2,325.3 | 335.4 | 6.93× faster |
| round | 3 elements | 927.8 | 133.8 | 6.93× faster |
| ravel multi index | 1,024 elements | 5,842.6 | 842.5 | 6.93× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,346.1 | 1,924.3 | 6.94× faster |
| Output reuse: prod | 512 × 3, float64 | 8,719.5 | 1,251.3 | 6.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,701.7 | 529.5 | 6.99× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,051.0 | 1,292.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,030.0 | 574.5 | 7.01× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,651.0 | 2,514.5 | 7.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,895.0 | 1,258.5 | 7.07× faster |
| zeros like | 1,024 elements | 1,328.9 | 187.8 | 7.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,682.5 | 937.1 | 7.13× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,910.3 | 405.5 | 7.18× faster |
| Arguments: unique options | 512 elements | 32,375.4 | 4,494.8 | 7.20× faster |
| isneginf | 3 elements | 1,240.4 | 171.8 | 7.22× faster |
| tile | 1,024 elements | 3,010.8 | 416.7 | 7.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,914.5 | 402.0 | 7.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,966.5 | 409.0 | 7.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,534.0 | 348.5 | 7.27× faster |
| dot | 3 elements | 529.2 | 71.1 | 7.44× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,498.5 | 201.3 | 7.44× faster |
| 2D vector dot product | pre-existing rows | 535.6 | 71.8 | 7.46× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,800.2 | 776.1 | 7.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,041.3 | 272.5 | 7.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,896.0 | 1,587.5 | 7.49× faster |
| ones | 3 elements | 840.3 | 112.1 | 7.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,852.6 | 246.0 | 7.53× faster |
| Output reuse: sum | 8 × 3, float64 | 2,016.8 | 267.4 | 7.54× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,341.2 | 4,403.2 | 7.57× faster |
| random.uniform | 3 elements | 1,669.7 | 219.7 | 7.60× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,454.6 | 583.9 | 7.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,646.5 | 2,827.0 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,210.5 | 418.5 | 7.67× faster |
| 3D vector dot product | pre-existing rows | 550.7 | 71.3 | 7.72× faster |
| clip | 3 elements | 1,746.6 | 225.6 | 7.74× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,481.5 | 317.5 | 7.82× faster |
| cumsum | 3 elements | 1,407.4 | 179.9 | 7.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,735.6 | 604.0 | 7.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,655.0 | 337.5 | 7.87× faster |
| mean | 1,024 elements | 2,549.6 | 323.8 | 7.87× faster |
| Output reuse: amax | 512 × 3, float64 | 18,982.1 | 2,406.2 | 7.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,849.5 | 361.0 | 7.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,577.0 | 199.0 | 7.92× faster |
| Output reuse: prod | 8 × 3, float64 | 1,952.1 | 243.9 | 8.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,480.1 | 559.2 | 8.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,664.0 | 332.0 | 8.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,765.2 | 591.9 | 8.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,213.2 | 149.1 | 8.14× faster |
| zeros like | 3 elements | 996.3 | 120.8 | 8.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,669.5 | 323.5 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,745.0 | 330.0 | 8.32× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,951.0 | 2,378.8 | 8.39× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,806.0 | 334.5 | 8.39× faster |
| diagflat | 32 elements | 4,405.2 | 524.9 | 8.39× faster |
| prod | 3 elements | 1,292.6 | 153.9 | 8.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,815.8 | 214.9 | 8.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,578.5 | 305.0 | 8.45× faster |
| linspace: dtype=int64 | 8 samples | 5,514.1 | 651.2 | 8.47× faster |
| Output reuse: amax | 8 × 3, float64 | 2,237.6 | 263.8 | 8.48× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,473.6 | 173.1 | 8.51× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,809.5 | 212.2 | 8.53× faster |
| Output reuse: amin | 8 × 3, float64 | 2,305.1 | 268.1 | 8.60× faster |
| Output reuse: all | 8 × 3, float64 | 2,062.5 | 239.5 | 8.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 9,049.3 | 1,048.6 | 8.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,985.5 | 2,314.0 | 8.64× faster |
| unique: return index | 8 elements | 4,879.1 | 558.1 | 8.74× faster |
| any | 3 elements | 1,887.6 | 215.8 | 8.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,693.5 | 306.5 | 8.79× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,201.5 | 3,433.5 | 8.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,547.5 | 289.5 | 8.80× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,634.2 | 185.2 | 8.82× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,714.5 | 306.5 | 8.86× faster |
| Output reuse: any | 8 × 3, float64 | 2,072.3 | 233.3 | 8.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,823.0 | 315.5 | 8.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,620.0 | 292.5 | 8.96× faster |
| 3D vector squared length | pre-existing rows | 608.3 | 67.4 | 9.03× faster |
| diagflat | 3 elements | 3,899.9 | 431.0 | 9.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,751.5 | 304.0 | 9.05× faster |
| squared length | 3 elements | 591.9 | 65.3 | 9.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,660.5 | 1,725.5 | 9.08× faster |
| linspace: dtype=float64 | 8 samples | 4,756.9 | 523.9 | 9.08× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,753.4 | 193.1 | 9.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,209.5 | 3,074.0 | 9.18× faster |
| isposinf | 3 elements | 1,572.4 | 170.7 | 9.21× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,016.7 | 540.8 | 9.28× faster |
| linalg.det | 3 × 3 | 2,427.2 | 261.3 | 9.29× faster |
| cumprod | 3 elements | 1,289.5 | 138.4 | 9.32× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,326.0 | 1,641.5 | 9.34× faster |
| linspace: dtype=bool | 8 samples | 5,210.9 | 557.7 | 9.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,315.5 | 1,638.5 | 9.35× faster |
| determinant | 3 × 3 | 2,451.6 | 261.8 | 9.36× faster |
| 2D vector squared length | pre-existing rows | 607.5 | 64.5 | 9.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,990.0 | 1,591.5 | 9.42× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,358.1 | 566.3 | 9.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,686.0 | 283.5 | 9.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,289.0 | 1,596.5 | 9.58× faster |
| Output reuse: all | 512 × 3, float64 | 8,567.9 | 885.1 | 9.68× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,840.8 | 2,152.7 | 9.68× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,604.7 | 2,228.8 | 9.69× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,985.9 | 2,161.4 | 9.71× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,613.0 | 2,822.0 | 9.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,257.1 | 937.5 | 9.87× faster |
| linspace: endpoint=False | 8 samples | 3,920.5 | 395.1 | 9.92× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,185.8 | 517.3 | 10.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,036.3 | 598.8 | 10.08× faster |
| allclose | 1,024 elements | 19,114.9 | 1,870.1 | 10.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,854.8 | 179.2 | 10.35× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,597.1 | 153.5 | 10.40× faster |
| Output reuse: any | 512 × 3, float64 | 7,711.2 | 734.2 | 10.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,346.5 | 1,442.0 | 10.64× faster |
| any | 1,024 elements | 2,289.0 | 214.7 | 10.66× faster |
| linspace: retstep=True | 8 samples | 4,507.5 | 422.0 | 10.68× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,085.0 | 191.4 | 10.89× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,965.2 | 269.8 | 10.99× faster |
| amax | 3 elements | 1,240.6 | 111.7 | 11.11× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,803.5 | 341.2 | 11.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,570.4 | 5,396.0 | 11.23× faster |
| amin | 3 elements | 1,258.5 | 112.1 | 11.23× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,033.5 | 268.7 | 11.29× faster |
| unravel index | 1,024 elements | 15,423.2 | 1,365.8 | 11.29× faster |
| sum | 3 elements | 1,259.6 | 111.4 | 11.31× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,987.5 | 5,368.3 | 11.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,860.4 | 338.1 | 11.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,705.3 | 5,349.6 | 11.53× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,471.1 | 5,451.5 | 11.64× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,026.1 | 5,411.2 | 11.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,037.9 | 5,399.1 | 11.86× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,352.6 | 5,381.8 | 11.96× faster |
| mean | 3 elements | 2,216.3 | 184.9 | 11.99× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,343.1 | 192.6 | 12.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,821.7 | 558.3 | 12.22× faster |
| nansum | 3 elements, finite/NaN | 3,572.8 | 291.0 | 12.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,249.4 | 256.0 | 12.69× faster |
| tile | 3 elements | 2,417.3 | 189.6 | 12.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,294.8 | 21,318.5 | 12.82× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,414.2 | 652.2 | 12.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,270.5 | 1,028.5 | 12.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,226.5 | 1,025.0 | 12.90× faster |
| argwhere | 3 elements | 1,948.2 | 150.7 | 12.93× faster |
| integer remainder | 1,024 elements, int64 | 8,459.2 | 653.0 | 12.95× faster |
| integer mod | 1,024 elements, int64 | 8,465.8 | 651.7 | 12.99× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,412.0 | 2,247.0 | 13.09× faster |
| roll | 1,024 elements | 6,846.3 | 513.3 | 13.34× faster |
| 3D vector distance | pre-existing rows | 1,539.2 | 115.4 | 13.34× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,364.4 | 4,742.8 | 13.36× faster |
| random.seed | seed value | 1,369.7 | 102.2 | 13.40× faster |
| 3D vector squared distance | pre-existing rows | 1,000.5 | 74.4 | 13.45× faster |
| 2D vector squared distance | pre-existing rows | 993.0 | 73.8 | 13.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,018.5 | 966.0 | 13.48× faster |
| squared distance | 3 elements | 987.1 | 73.2 | 13.48× faster |
| linalg.norm | 3 elements | 1,066.9 | 79.0 | 13.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,371.5 | 982.5 | 13.61× faster |
| 2D vector distance | pre-existing rows | 1,542.2 | 112.8 | 13.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,328.5 | 1,038.5 | 13.80× faster |
| distance | 3 elements | 1,572.3 | 113.5 | 13.85× faster |
| unique: axis=0, return counts | 512 × 2 | 198,249.7 | 14,276.4 | 13.89× faster |
| 3D vector length (norm) | pre-existing rows | 1,090.3 | 78.1 | 13.96× faster |
| 2D vector length (norm) | pre-existing rows | 1,095.6 | 78.1 | 14.03× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,785.4 | 5,321.4 | 14.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,768.0 | 4,579.9 | 14.14× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,448.5 | 1,939.5 | 14.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,991.0 | 986.0 | 14.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,123.1 | 1,194.3 | 14.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,123.0 | 981.0 | 14.40× faster |
| 3D vector normalization | pre-existing rows | 1,799.8 | 123.7 | 14.55× faster |
| normalize | 3 elements | 1,761.8 | 120.4 | 14.63× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,123.0 | 4,720.6 | 14.64× faster |
| all | 3 elements | 1,828.9 | 124.5 | 14.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,359.0 | 364.5 | 14.70× faster |
| unique: axis=0, return index | 512 × 2 | 207,337.6 | 14,023.2 | 14.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,798.5 | 1,936.0 | 14.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,191.0 | 951.5 | 14.91× faster |
| 2D vector normalization | pre-existing rows | 1,856.7 | 124.1 | 14.96× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,830.0 | 1,917.0 | 15.04× faster |
| Output reuse: mean | 8 × 3, float64 | 4,119.7 | 272.8 | 15.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,671.3 | 4,607.5 | 15.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,037.5 | 197.8 | 15.36× faster |
| random.randint | 3 elements | 4,234.1 | 270.3 | 15.66× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 231,790.3 | 14,712.4 | 15.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,599.2 | 164.8 | 15.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,883.0 | 238.5 | 16.28× faster |
| linspace | 3 elements | 4,100.7 | 251.2 | 16.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,840.5 | 766.0 | 16.76× faster |
| roll | 3 elements | 6,152.3 | 366.3 | 16.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,544.0 | 745.5 | 16.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,993.5 | 235.0 | 16.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,831.7 | 3,626.0 | 17.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,147.5 | 299.5 | 17.19× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,194.4 | 184.1 | 17.35× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,080.2 | 3,550.6 | 17.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,567.0 | 714.0 | 17.60× faster |
| unique | 1,024 elements | 10,606.3 | 597.6 | 17.75× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,458.9 | 3,494.9 | 17.87× faster |
| unique: return counts | 8 elements | 9,603.8 | 535.4 | 17.94× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,403.2 | 3,460.8 | 18.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,119.5 | 228.0 | 18.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,716.0 | 703.0 | 18.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,374.0 | 735.5 | 18.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,579.0 | 727.0 | 18.68× faster |
| nanmax | 3 elements, finite/NaN | 2,535.9 | 135.4 | 18.73× faster |
| nanmin | 3 elements, finite/NaN | 2,555.3 | 136.0 | 18.79× faster |
| Output reuse: std | 8 × 3, float64 | 11,057.9 | 585.4 | 18.89× faster |
| Output reuse: var | 8 × 3, float64 | 10,552.7 | 554.0 | 19.05× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,526.7 | 810.0 | 19.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,349.5 | 688.0 | 19.40× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,082.1 | 261.7 | 19.42× faster |
| Arguments: unique equal nan | 8 elements | 9,336.6 | 464.9 | 20.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,844.5 | 685.0 | 20.21× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,382.4 | 2,884.5 | 20.24× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,299.5 | 1,195.5 | 20.33× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,904.0 | 1,218.0 | 20.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,414.5 | 528.5 | 21.60× faster |
| Array protocol: contains | 3 int64 elements | 1,498.8 | 67.5 | 22.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,919.5 | 528.5 | 22.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,944.0 | 478.2 | 22.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,479.5 | 489.0 | 23.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,931.0 | 505.0 | 23.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,009.1 | 799.1 | 23.79× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,371.6 | 469.6 | 24.22× faster |
| Arguments: var correction | 8 × 3, float64 | 10,659.1 | 436.1 | 24.44× faster |
| Arguments: unique options | 8 elements | 18,957.2 | 754.5 | 25.13× faster |
| Arguments: std correction | 8 × 3, float64 | 11,067.9 | 432.5 | 25.59× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,698.6 | 414.8 | 25.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,072.2 | 427.7 | 25.89× faster |
| isclose | 3 elements | 13,518.7 | 504.3 | 26.81× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,533.0 | 491.5 | 27.53× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,166.5 | 477.5 | 27.57× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,561.0 | 2,039.2 | 28.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,671.0 | 517.5 | 28.35× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,814.1 | 2,000.4 | 28.90× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,860.5 | 506.0 | 29.37× faster |
| unique | 3 elements | 7,997.0 | 271.4 | 29.47× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,001.5 | 1,962.2 | 30.07× faster |
| std | 3 elements | 9,711.9 | 287.8 | 33.75× faster |
| allclose | 3 elements | 15,330.5 | 351.6 | 43.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,047.7 | 868.7 | 50.71× faster |
| unique: axis=0, return index | 8 × 2 | 34,361.4 | 650.9 | 52.79× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,862.1 | 890.0 | 59.40× faster |
| unique: axis=0, return counts | 8 × 2 | 40,143.0 | 667.5 | 60.14× faster |
| 3D vector cross product | pre-existing rows | 14,938.1 | 127.0 | 117.62× faster |
| cross | 3 elements | 15,152.4 | 125.2 | 121.03× faster |
| Array protocol: repr | 3 int64 elements | 18,998.7 | 103.8 | 183.03× faster |
| coplanar | 4 points | 21,282.8 | 67.4 | 315.77× faster |
| coplanar | 1,024 points | 1,104,976.3 | 1,691.9 | 653.10× faster |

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
