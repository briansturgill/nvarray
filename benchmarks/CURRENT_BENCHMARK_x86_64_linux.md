# nvarray full benchmark (x86_64, linux)

**2026-12-16 04:26 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.97× faster** · Average nvarray vs NumPy: **4.80× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 82.6 | 87.1 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 83.0 | 87.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.3 | 87.2 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.2 | 49.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 84.1 | 86.8 | 1.03× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,029.6 | 1,050.2 | 1.02× slower |
| Output reuse: power | 512 × 3, float64 | 25,139.0 | 24,907.4 | 1.01× faster |
| trunc | 1,024 elements | 625.1 | 605.3 | 1.03× faster |
| divmod | 1,024 elements | 10,132.6 | 9,781.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,928.9 | 60,476.3 | 1.04× faster |
| Output reuse: arctan | 8 × 3, float64 | 511.9 | 490.8 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,613.3 | 21,393.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 215.5 | 202.2 | 1.07× faster |
| Output reuse: arcsin | 8 × 3, float64 | 529.8 | 497.0 | 1.07× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,802.6 | 3,541.9 | 1.07× faster |
| in-place mod | 1,024 elements | 9,068.0 | 8,387.0 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.0 | 127.5 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,489.3 | 64,602.0 | 1.09× faster |
| multiply | 1,024 elements | 707.5 | 648.1 | 1.09× faster |
| Array protocol: len | 1,024 int64 elements | 52.8 | 48.2 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,724.9 | 2,487.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,783.3 | 12,447.9 | 1.11× faster |
| Output reuse: trunc | 512 × 3, float64 | 768.8 | 691.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.6 | 122.2 | 1.12× faster |
| Array method: tolist | 3 elements | 125.2 | 112.0 | 1.12× faster |
| power | 3 elements | 417.6 | 372.6 | 1.12× faster |
| fmin | 1,024 elements | 712.8 | 635.0 | 1.12× faster |
| pow | 3 elements | 418.1 | 370.7 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 138.7 | 122.9 | 1.13× faster |
| Array method: transpose | 3 elements | 238.4 | 211.1 | 1.13× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 880.0 | 778.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 237.2 | 209.3 | 1.13× faster |
| fmax | 1,024 elements | 715.1 | 630.0 | 1.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,049.9 | 15,859.7 | 1.14× faster |
| remainder | 1,024 elements | 8,074.7 | 7,070.2 | 1.14× faster |
| floor divide | 1,024 elements | 9,037.7 | 7,895.6 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 866.0 | 756.5 | 1.14× faster |
| mod | 1,024 elements | 8,097.2 | 7,069.6 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 140.8 | 122.7 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 289.1 | 249.4 | 1.16× faster |
| fmin.different | 1,024 elements | 680.8 | 585.4 | 1.16× faster |
| Array method: reshape | 1,024 elements | 207.5 | 178.0 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 119.8 | 1.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,735.0 | 1,484.5 | 1.17× faster |
| isnan | 1,024 elements | 565.1 | 482.6 | 1.17× faster |
| remainder | 3 elements | 396.9 | 338.7 | 1.17× faster |
| mod | 3 elements | 397.0 | 336.5 | 1.18× faster |
| trunc | 3 elements | 372.0 | 313.8 | 1.19× faster |
| around.decimals | 1,024 elements | 3,518.6 | 2,948.6 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.0 | 145.3 | 1.20× faster |
| round.decimals | 1,024 elements | 3,603.0 | 2,940.5 | 1.23× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,056.0 | 857.3 | 1.23× faster |
| logical xor | 1,024 elements | 1,615.2 | 1,307.5 | 1.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 408.4 | 330.2 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,083.6 | 2,487.6 | 1.24× faster |
| Array method: tobytes | 3 elements | 109.3 | 88.0 | 1.24× faster |
| square | 3 elements | 385.3 | 309.4 | 1.25× faster |
| Array method: astype | 1,024 elements | 810.4 | 646.9 | 1.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,295.7 | 1,033.8 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,589.3 | 1,266.9 | 1.25× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 785.5 | 624.9 | 1.26× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,220.2 | 965.7 | 1.26× faster |
| floor divide | 3 elements | 399.0 | 315.3 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,210.0 | 51,478.0 | 1.27× faster |
| integer maximum | 1,024 elements, int64 | 731.4 | 575.0 | 1.27× faster |
| integer minimum | 1,024 elements, int64 | 727.9 | 570.6 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,472.7 | 45,441.7 | 1.29× faster |
| logical not | 1,024 elements | 1,082.2 | 841.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,820.5 | 2,968.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,544.5 | 9,741.0 | 1.29× faster |
| square | 1,024 elements | 631.5 | 487.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,387.0 | 2,606.5 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,520.3 | 9,615.9 | 1.30× faster |
| where | 1,024 elements | 1,716.3 | 1,316.5 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,421.5 | 3,388.0 | 1.31× faster |
| integer multiply | 1,024 elements, int64 | 724.2 | 552.1 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 917.0 | 699.0 | 1.31× faster |
| Output reuse: square | 512 × 3, float64 | 752.9 | 569.3 | 1.32× faster |
| Array method: reshape | 3 elements | 208.8 | 157.6 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 155.6 | 116.8 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,382.9 | 1,037.1 | 1.33× faster |
| Output reuse: square | 8 × 3, float64 | 384.4 | 287.8 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,965.0 | 2,961.5 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,655.0 | 2,718.5 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.5 | 116.4 | 1.34× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 920.5 | 683.0 | 1.35× faster |
| frombuffer.writable | 1,024 elements | 234.9 | 174.2 | 1.35× faster |
| divide | 1,024 elements | 965.3 | 715.3 | 1.35× faster |
| true divide | 1,024 elements | 964.6 | 714.5 | 1.35× faster |
| sign | 1,024 elements | 1,205.4 | 888.8 | 1.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,603.0 | 3,392.5 | 1.36× faster |
| atleast 2d | 3 elements | 477.7 | 351.4 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,592.0 | 1,171.0 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 765.3 | 562.8 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 767.8 | 563.5 | 1.36× faster |
| sqrt | 1,024 elements | 1,173.6 | 860.2 | 1.36× faster |
| frombuffer.writable | 3 elements | 234.2 | 170.3 | 1.38× faster |
| Array method: all | 1,024 elements | 1,279.6 | 927.8 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,572.4 | 9,028.1 | 1.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,745.0 | 3,407.0 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 394.0 | 282.4 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,468.6 | 1,051.2 | 1.40× faster |
| Array method: ravel | 1,024 elements | 140.1 | 99.9 | 1.40× faster |
| isfinite | 1,024 elements | 608.7 | 434.0 | 1.40× faster |
| Array method: ravel | 3 elements | 140.0 | 99.7 | 1.40× faster |
| hypot | 1,024 elements | 9,099.7 | 6,474.2 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,754.0 | 2,648.0 | 1.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,483.8 | 1,046.6 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,009.5 | 707.0 | 1.43× faster |
| add | 1,024 elements | 713.2 | 497.7 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 962.5 | 669.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,259.5 | 874.5 | 1.44× faster |
| ceil | 1,024 elements | 612.8 | 423.2 | 1.45× faster |
| floor | 1,024 elements | 615.8 | 425.0 | 1.45× faster |
| integer add | 1,024 elements, int64 | 724.4 | 498.3 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 531.6 | 365.5 | 1.45× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,089.5 | 747.0 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 530.8 | 362.8 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 726.5 | 492.3 | 1.48× faster |
| sqrt out | 512 elements | 782.1 | 527.0 | 1.48× faster |
| atleast 1d | 1,024 elements | 244.4 | 164.2 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,391.0 | 934.5 | 1.49× faster |
| subtract | 1,024 elements | 826.8 | 554.2 | 1.49× faster |
| atleast 1d | 3 elements | 244.4 | 163.8 | 1.49× faster |
| isinf | 3 elements | 377.6 | 252.7 | 1.49× faster |
| float64 | scalar 1,024 | 135.3 | 90.5 | 1.50× faster |
| float64 | scalar 3 | 135.9 | 90.9 | 1.50× faster |
| integer operator.multiply | 1,024 elements, int64 | 809.3 | 541.3 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,127.5 | 2,748.5 | 1.50× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 828.5 | 551.4 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 546.8 | 363.2 | 1.51× faster |
| iterable | 3 elements | 127.9 | 84.5 | 1.51× faster |
| Output reuse: power | 8 × 3, float64 | 1,032.4 | 679.9 | 1.52× faster |
| iterable | 1,024 elements | 128.4 | 84.1 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,373.7 | 1,550.6 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,164.4 | 2,066.0 | 1.53× faster |
| zeros | 1,024 elements | 286.1 | 186.7 | 1.53× faster |
| Output reuse: floor divide | 8 × 3, float64 | 849.0 | 554.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,052.0 | 2,643.5 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 465.1 | 302.6 | 1.54× faster |
| integer divide | 1,024 elements, int64 | 2,383.8 | 1,550.7 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,456.7 | 3,544.1 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,819.0 | 1,176.0 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,042.8 | 674.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 464.8 | 300.4 | 1.55× faster |
| Output reuse: sin | 8 × 3, float64 | 549.6 | 354.6 | 1.55× faster |
| integer subtract | 1,024 elements, int64 | 710.4 | 458.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,245.0 | 2,729.0 | 1.56× faster |
| normalize | 1,024 elements | 2,645.1 | 1,699.6 | 1.56× faster |
| abs | 1,024 elements | 593.4 | 379.3 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,405.6 | 894.9 | 1.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,415.6 | 1,535.2 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,120.7 | 711.5 | 1.58× faster |
| flip | 1,024 elements | 413.1 | 261.8 | 1.58× faster |
| flip | 3 elements | 412.6 | 261.1 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,709.0 | 2,975.5 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,678.0 | 2,949.5 | 1.59× faster |
| zeros | 3 elements | 169.3 | 106.4 | 1.59× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,570.5 | 984.0 | 1.60× faster |
| nvarray | 3 elements | 168.9 | 105.7 | 1.60× faster |
| integer operator.subtract | 1,024 elements, int64 | 722.9 | 451.0 | 1.60× faster |
| empty | 3 elements | 167.2 | 104.1 | 1.61× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,252.5 | 1,398.5 | 1.61× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,230.0 | 763.0 | 1.61× faster |
| absolute | 1,024 elements | 612.7 | 379.5 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.3 | 240.6 | 1.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 635.7 | 388.5 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,695.8 | 1,645.3 | 1.64× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,150.2 | 700.7 | 1.64× faster |
| where(condition): 1d | 8 elements | 374.3 | 227.5 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 693.2 | 421.3 | 1.65× faster |
| integer negative | 1,024 elements, int64 | 542.7 | 328.5 | 1.65× faster |
| fromiter | 3 elements | 528.0 | 319.6 | 1.65× faster |
| bitwise and | 1,024 elements | 694.2 | 420.0 | 1.65× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,098.7 | 1,269.6 | 1.65× faster |
| log | 1,024 elements | 6,053.4 | 3,660.3 | 1.65× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 701.4 | 423.2 | 1.66× faster |
| bitwise xor | 1,024 elements | 692.8 | 417.5 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 777.0 | 468.1 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 508.8 | 306.4 | 1.66× faster |
| Output reuse: remainder | 8 × 3, float64 | 819.7 | 493.3 | 1.66× faster |
| bitwise or | 1,024 elements | 692.6 | 416.1 | 1.66× faster |
| ndim | 3 elements | 180.7 | 108.3 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,809.7 | 5,263.5 | 1.67× faster |
| add | 3 elements | 369.0 | 220.4 | 1.67× faster |
| var | 1,024 elements | 10,078.7 | 6,008.9 | 1.68× faster |
| ndim | 1,024 elements | 180.3 | 107.4 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,760.0 | 2,824.5 | 1.69× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,077.7 | 638.3 | 1.69× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 932.0 | 552.0 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,131.0 | 10,098.5 | 1.70× faster |
| array | 3 elements | 318.6 | 187.3 | 1.70× faster |
| random.rand | 1,024 elements | 6,188.1 | 3,637.6 | 1.70× faster |
| Output reuse: invert | 512 × 3, int64 | 705.7 | 413.7 | 1.71× faster |
| logical or | 1,024 elements | 1,625.9 | 950.5 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 704.2 | 411.6 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 502.6 | 293.4 | 1.71× faster |
| isinf | 1,024 elements | 586.8 | 339.1 | 1.73× faster |
| diagonal | 1 × 3 | 618.1 | 357.0 | 1.73× faster |
| diagonal | 32 × 32 | 613.4 | 354.0 | 1.73× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,278.0 | 737.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,592.0 | 917.5 | 1.74× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,147.6 | 660.6 | 1.74× faster |
| in-place floor divide | 1,024 elements | 2,020.5 | 1,161.5 | 1.74× faster |
| indices | 32 × 32 | 3,232.3 | 1,855.2 | 1.74× faster |
| not equal | 1,024 elements | 552.0 | 315.9 | 1.75× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,771.2 | 2,154.8 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,218.0 | 695.5 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 8,677.4 | 4,953.0 | 1.75× faster |
| empty like | 3 elements | 278.5 | 158.7 | 1.75× faster |
| exp | 1,024 elements | 5,997.4 | 3,412.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,944.0 | 2,812.5 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,413.0 | 11,601.0 | 1.76× faster |
| Arguments: take clip | 512 × 3, float64 | 2,454.6 | 1,393.4 | 1.76× faster |
| less equal | 1,024 elements | 564.1 | 320.2 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,932.0 | 9,590.0 | 1.77× faster |
| in-place power | 1,024 elements | 817.5 | 463.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,635.5 | 925.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,081.0 | 2,871.0 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.5 | 804.5 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,869.0 | 1,053.3 | 1.77× faster |
| Output reuse: add | 512 × 3, float64 | 1,019.2 | 574.3 | 1.77× faster |
| less | 1,024 elements | 571.4 | 321.8 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,614.5 | 908.5 | 1.78× faster |
| operator.xor | 1,024 elements | 734.7 | 413.3 | 1.78× faster |
| bincount | 3 elements | 350.8 | 197.2 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 2,527.1 | 1,418.1 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.5 | 798.5 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,355.5 | 1,879.5 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 454.6 | 254.6 | 1.79× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 789.5 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.7 | 211.1 | 1.79× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,243.0 | 694.5 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,233.0 | 688.9 | 1.79× faster |
| Arguments: empty like shape | 512 × 3, float64 | 439.5 | 245.1 | 1.79× faster |
| Array method: min | 1,024 elements | 742.1 | 413.3 | 1.80× faster |
| fabs | 3 elements | 361.4 | 201.1 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 459.9 | 255.6 | 1.80× faster |
| signbit | 1,024 elements | 537.1 | 298.3 | 1.80× faster |
| size | 1,024 elements | 219.5 | 121.9 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,647.0 | 914.5 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,499.0 | 11,379.5 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,781.5 | 11,526.5 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,276.0 | 11,791.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,135.0 | 2,841.5 | 1.81× faster |
| greater equal | 1,024 elements | 575.3 | 318.1 | 1.81× faster |
| integer operator.negative | 1,024 elements, int64 | 581.9 | 321.5 | 1.81× faster |
| equal | 1,024 elements | 576.5 | 317.4 | 1.82× faster |
| size | 3 elements | 220.0 | 121.1 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 606.2 | 333.4 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,037.5 | 11,561.0 | 1.82× faster |
| subtract | 3 elements | 371.5 | 204.1 | 1.82× faster |
| negative | 1,024 elements | 549.1 | 301.6 | 1.82× faster |
| empty | 1,024 elements | 218.8 | 120.1 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,372.0 | 753.0 | 1.82× faster |
| fmax | 3 elements | 430.1 | 236.0 | 1.82× faster |
| multiply | 3 elements | 372.1 | 204.0 | 1.82× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,029.8 | 563.2 | 1.83× faster |
| rint | 1,024 elements | 610.9 | 334.0 | 1.83× faster |
| Arguments: bincount weights | 8 elements | 518.3 | 282.6 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,497.0 | 2,446.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,313.0 | 1,800.5 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,361.5 | 11,595.5 | 1.84× faster |
| greater | 1,024 elements | 584.9 | 317.4 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,867.0 | 11,854.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,415.5 | 11,592.5 | 1.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 942.7 | 510.2 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,160.0 | 1,168.0 | 1.85× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 945.5 | 511.0 | 1.85× faster |
| Output reuse: isinf | 512 × 3, float64 | 666.4 | 360.1 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,598.5 | 11,128.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,757.0 | 4,727.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,867.5 | 4,783.5 | 1.85× faster |
| Array method: max | 1,024 elements | 737.7 | 397.8 | 1.85× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 987.5 | 532.5 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.5 | 768.5 | 1.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,014.0 | 2,162.5 | 1.86× faster |
| fmin | 3 elements | 437.9 | 235.9 | 1.86× faster |
| Array method: copy | 3 elements | 243.1 | 130.9 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,038.0 | 558.5 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,875.5 | 11,222.5 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,522.5 | 2,429.5 | 1.86× faster |
| sinh | 3 elements | 395.4 | 212.3 | 1.86× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,221.5 | 1,192.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,343.5 | 1,794.5 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,443.0 | 774.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,431.5 | 11,489.5 | 1.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 24,890.6 | 13,334.2 | 1.87× faster |
| squeeze | 1 × 16 × 64 | 283.3 | 151.7 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,344.0 | 11,406.0 | 1.87× faster |
| Array method: flatten | 3 elements | 247.8 | 132.4 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,387.0 | 9,249.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,882.5 | 1,532.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,851.5 | 2,045.5 | 1.88× faster |
| arcsinh | 3 elements | 402.7 | 213.8 | 1.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,299.1 | 13,425.9 | 1.88× faster |
| nvarray | 1,024 elements | 327.2 | 173.2 | 1.89× faster |
| var | 3 elements | 8,834.4 | 4,675.8 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,959.5 | 1,564.0 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,791.9 | 13,625.1 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,825.5 | 2,016.5 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,463.5 | 771.0 | 1.90× faster |
| Arguments: fromiter count | 8 Python integers | 697.4 | 366.6 | 1.90× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,226.0 | 1,163.5 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,033.5 | 10,990.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 572.6 | 299.1 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,192.5 | 2,709.5 | 1.92× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,332.5 | 695.0 | 1.92× faster |
| radians | 3 elements | 331.7 | 172.8 | 1.92× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 505.0 | 262.3 | 1.93× faster |
| Output reuse: log2 | 8 × 3, float64 | 545.7 | 283.4 | 1.93× faster |
| deg2rad | 3 elements | 326.8 | 169.7 | 1.93× faster |
| atleast 2d | 1,024 elements | 498.9 | 259.0 | 1.93× faster |
| integer operator.add | 1,024 elements, int64 | 744.0 | 386.2 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,426.5 | 2,811.0 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,552.5 | 804.0 | 1.93× faster |
| rint | 3 elements | 359.2 | 185.8 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,602.7 | 2,379.2 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.5 | 758.0 | 1.94× faster |
| column stack | 1,024 elements | 2,641.1 | 1,361.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,010.0 | 1,551.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,497.0 | 2,832.0 | 1.94× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,125.0 | 579.5 | 1.94× faster |
| degrees | 3 elements | 341.0 | 175.0 | 1.95× faster |
| concatenate | 1,024 elements | 1,124.4 | 577.0 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,884.5 | 1,990.0 | 1.95× faster |
| 3D vector addition | pre-existing rows | 398.6 | 203.9 | 1.95× faster |
| expm1 | 3 elements | 375.9 | 192.2 | 1.96× faster |
| Output reuse: isfinite | 512 × 3, float64 | 723.2 | 369.6 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,002.0 | 2,556.0 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 763.3 | 389.8 | 1.96× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,571.0 | 801.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,663.0 | 2,377.5 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 498.6 | 254.1 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,898.5 | 1,986.0 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.1 | 387.1 | 1.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,984.1 | 13,739.2 | 1.96× faster |
| Output reuse: rint | 512 × 3, float64 | 746.7 | 380.1 | 1.96× faster |
| log10 | 3 elements | 381.6 | 194.2 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 990.4 | 503.8 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,569.0 | 10,962.0 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,449.6 | 736.5 | 1.97× faster |
| 2D vector addition | pre-existing rows | 399.9 | 203.1 | 1.97× faster |
| rad2deg | 3 elements | 341.3 | 173.3 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,226.0 | 622.5 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,722.5 | 2,397.5 | 1.97× faster |
| empty like | 1,024 elements | 313.5 | 158.8 | 1.97× faster |
| logical xor | 3 elements | 377.1 | 191.0 | 1.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,124.5 | 569.5 | 1.97× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,499.0 | 759.0 | 1.97× faster |
| arctan2 | 3 elements | 402.3 | 203.6 | 1.98× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,355.5 | 686.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,172.5 | 2,613.5 | 1.98× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,088.5 | 1,559.5 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,646.0 | 1,839.5 | 1.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,286.0 | 2,161.5 | 1.98× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,781.0 | 5,936.3 | 1.98× faster |
| log1p | 3 elements | 379.7 | 191.3 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,393.5 | 701.5 | 1.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 559.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,299.5 | 2,662.5 | 1.99× faster |
| sin out | 8 elements | 425.8 | 213.6 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,234.0 | 2,123.0 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,780.0 | 3,398.0 | 2.00× faster |
| integer less | 1,024 elements, int64 | 664.6 | 332.8 | 2.00× faster |
| 3D vector subtraction | pre-existing rows | 394.2 | 197.3 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,780.5 | 3,389.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,521.0 | 760.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,012.0 | 2,004.5 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,036.5 | 517.5 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,883.5 | 3,436.5 | 2.00× faster |
| logical or | 3 elements | 387.3 | 193.2 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 671.8 | 334.8 | 2.01× faster |
| integer greater | 1,024 elements, int64 | 668.8 | 333.1 | 2.01× faster |
| log | 3 elements | 371.1 | 184.8 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,069.5 | 2,026.5 | 2.01× faster |
| 3D vector component-wise multiplication | pre-existing rows | 398.6 | 198.4 | 2.01× faster |
| Array method: copy | 1,024 elements | 398.4 | 197.7 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,393.1 | 690.3 | 2.02× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.6 | 197.5 | 2.02× faster |
| 2D vector subtraction | pre-existing rows | 395.5 | 195.8 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 671.9 | 332.4 | 2.02× faster |
| Output reuse: radians | 8 × 3, float64 | 405.2 | 200.4 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 671.6 | 331.6 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,560.0 | 769.5 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,253.5 | 1,602.5 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,924.0 | 1,439.5 | 2.03× faster |
| arctan | 3 elements | 374.5 | 184.1 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,534.0 | 4,194.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,186.0 | 1,564.5 | 2.04× faster |
| operator.divmod | 3 elements | 954.9 | 468.6 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,344.0 | 659.0 | 2.04× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 433.5 | 212.5 | 2.04× faster |
| cumprod | 1,024 elements | 5,197.6 | 2,546.3 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,106.0 | 2,500.5 | 2.04× faster |
| fmin.different | 3 elements | 402.9 | 197.1 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,210.5 | 1,570.5 | 2.04× faster |
| log2 | 3 elements | 378.2 | 184.9 | 2.05× faster |
| true divide | 3 elements | 364.0 | 177.8 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,723.5 | 841.5 | 2.05× faster |
| divide | 3 elements | 364.8 | 178.1 | 2.05× faster |
| arcsin | 3 elements | 373.4 | 182.0 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,580.5 | 770.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,391.0 | 2,625.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,502.5 | 2,191.5 | 2.05× faster |
| interp.periodic | 1,024 elements | 38,123.7 | 18,555.2 | 2.05× faster |
| Output reuse: greater equal | 512 × 3, float64 | 829.6 | 403.5 | 2.06× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,541.0 | 749.5 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,310.6 | 1,122.6 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 827.4 | 401.2 | 2.06× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 723.0 | 350.5 | 2.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,392.8 | 5,998.5 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,493.5 | 1,690.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,815.5 | 4,264.5 | 2.07× faster |
| isfinite | 3 elements | 379.4 | 183.5 | 2.07× faster |
| frombuffer | 1,024 elements | 246.0 | 118.9 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,015.0 | 1,457.0 | 2.07× faster |
| random.uniform | 1,024 elements | 7,747.1 | 3,743.2 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,425.0 | 8,900.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 795.6 | 384.3 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,335.5 | 8,850.5 | 2.07× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 434.5 | 209.5 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,113.0 | 2,463.0 | 2.08× faster |
| Array method: astype | 3 elements | 309.6 | 149.1 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,599.5 | 2,213.0 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 727.0 | 349.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,676.0 | 1,767.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,664.0 | 8,472.5 | 2.08× faster |
| integer divmod | 3 elements, int64 | 933.9 | 447.3 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,038.0 | 1,451.5 | 2.09× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 755.0 | 360.6 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,282.0 | 1,567.5 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,002.5 | 8,583.5 | 2.10× faster |
| Output reuse: divide | 8 × 3, float64 | 634.2 | 301.8 | 2.10× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 426.0 | 202.5 | 2.10× faster |
| right shift | 3 elements | 362.2 | 172.1 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,001.0 | 950.5 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,175.5 | 558.0 | 2.11× faster |
| Output reuse: expm1 | 8 × 3, float64 | 583.4 | 276.6 | 2.11× faster |
| integer add | 3 elements, int64 | 389.3 | 184.5 | 2.11× faster |
| Output reuse: log10 | 8 × 3, float64 | 596.4 | 282.5 | 2.11× faster |
| copy | 3 elements | 425.7 | 201.4 | 2.11× faster |
| exp | 3 elements | 382.0 | 180.4 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,387.6 | 654.6 | 2.12× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,176.0 | 554.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,746.0 | 1,762.0 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 697.7 | 328.1 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,558.0 | 1,672.5 | 2.13× faster |
| frombuffer | 3 elements | 247.2 | 116.1 | 2.13× faster |
| integer subtract | 3 elements, int64 | 366.0 | 171.8 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,832.5 | 2,266.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,806.5 | 7,878.5 | 2.13× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 448.5 | 210.0 | 2.14× faster |
| argmax | 1,024 elements | 1,092.4 | 511.3 | 2.14× faster |
| take | 1,024 elements | 2,299.0 | 1,075.5 | 2.14× faster |
| integer remainder | 3 elements, int64 | 386.8 | 180.8 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,487.0 | 2,096.5 | 2.14× faster |
| integer mod | 3 elements, int64 | 387.3 | 180.9 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 697.4 | 325.7 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,267.0 | 1,523.5 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,247.0 | 581.5 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,273.5 | 1,526.0 | 2.15× faster |
| Array method: flatten | 1,024 elements | 423.9 | 197.6 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,822.5 | 2,247.5 | 2.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.5 | 534.5 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,017.5 | 1,405.0 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,399.5 | 651.5 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 698.0 | 324.6 | 2.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.0 | 529.0 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 557.5 | 2.15× faster |
| pow | 1,024 elements | 16,719.9 | 7,763.2 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,670.5 | 1,704.0 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 701.3 | 325.5 | 2.15× faster |
| integer multiply | 3 elements, int64 | 367.4 | 170.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,675.5 | 2,169.5 | 2.16× faster |
| power | 1,024 elements | 16,754.3 | 7,771.4 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 384.5 | 178.2 | 2.16× faster |
| integer equal | 1,024 elements, int64 | 590.9 | 273.8 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,297.5 | 1,527.0 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,039.8 | 481.5 | 2.16× faster |
| signbit | 3 elements | 380.1 | 176.0 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,447.0 | 1,592.5 | 2.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.5 | 513.0 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 730.0 | 337.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,288.5 | 1,517.5 | 2.17× faster |
| invert | 1,024 elements | 580.3 | 267.6 | 2.17× faster |
| column stack | 3 elements | 1,626.2 | 749.8 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,745.5 | 2,644.5 | 2.17× faster |
| left shift | 3 elements | 368.8 | 169.7 | 2.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,128.1 | 1,436.7 | 2.18× faster |
| concatenate | 3 elements | 579.7 | 266.2 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,692.5 | 2,154.5 | 2.18× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.0 | 160.2 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,766.5 | 1,269.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,892.5 | 8,669.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,940.5 | 889.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,683.5 | 8,558.0 | 2.18× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,369.0 | 2,459.1 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,188.0 | 543.5 | 2.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.5 | 518.5 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,179.5 | 539.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,357.0 | 1,533.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,494.5 | 8,441.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,592.0 | 8,029.0 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,184.5 | 540.5 | 2.19× faster |
| arcsinh | 1,024 elements | 16,996.8 | 7,744.9 | 2.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 48,870.5 | 22,254.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,197.5 | 543.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,388.0 | 8,328.5 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,745.0 | 7,576.0 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 546.0 | 2.21× faster |
| hypot | 3 elements | 376.3 | 170.1 | 2.21× faster |
| searchsorted | 1,024 elements | 13,590.7 | 6,141.2 | 2.21× faster |
| Arguments: interp period | 512 elements | 16,371.4 | 7,390.6 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,396.5 | 1,532.0 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.5 | 549.0 | 2.22× faster |
| bitwise xor | 3 elements | 363.6 | 163.5 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 661.9 | 297.3 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 649.1 | 291.3 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,963.0 | 880.5 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 868.0 | 389.0 | 2.23× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.0 | 523.0 | 2.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,709.0 | 3,447.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 822.9 | 367.8 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.5 | 548.0 | 2.24× faster |
| bitwise and | 3 elements | 362.9 | 162.1 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.5 | 567.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,806.5 | 7,941.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,027.5 | 8,038.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 49,904.5 | 22,251.0 | 2.24× faster |
| floor | 3 elements | 338.4 | 150.7 | 2.25× faster |
| ceil | 3 elements | 339.9 | 151.3 | 2.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 654.8 | 291.4 | 2.25× faster |
| Array protocol: pickle | 3 int64 elements | 4,135.8 | 1,838.6 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,903.0 | 1,733.5 | 2.25× faster |
| bitwise invert | 1,024 elements | 586.1 | 260.2 | 2.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,783.0 | 1,234.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,942.0 | 1,747.0 | 2.26× faster |
| bitwise or | 3 elements | 364.6 | 161.5 | 2.26× faster |
| bitwise not | 1,024 elements | 595.9 | 263.8 | 2.26× faster |
| integer not equal | 1,024 elements, int64 | 618.1 | 273.6 | 2.26× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 442.0 | 195.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,419.5 | 8,143.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,962.0 | 2,189.5 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,288.5 | 1,891.5 | 2.27× faster |
| unique: return counts | 512 elements | 12,137.4 | 5,346.8 | 2.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,552.1 | 2,445.7 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,387.0 | 8,092.0 | 2.27× faster |
| integer pow | 3 elements, int64 | 363.8 | 160.0 | 2.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,254.5 | 551.0 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 887.0 | 389.5 | 2.28× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,312.5 | 576.0 | 2.28× faster |
| integer power | 3 elements, int64 | 364.0 | 159.7 | 2.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 436.5 | 191.5 | 2.28× faster |
| repeat | 1,024 elements | 2,796.1 | 1,225.9 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,466.5 | 1,958.0 | 2.28× faster |
| all | 1,024 elements | 1,989.1 | 871.9 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,066.0 | 2,219.5 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,496.5 | 1,969.0 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 668.5 | 292.5 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,896.0 | 1,266.0 | 2.29× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,938.1 | 1,719.0 | 2.29× faster |
| Output reuse: equal | 512 × 3, float64 | 824.3 | 359.7 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 655.5 | 286.0 | 2.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.0 | 560.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,836.5 | 800.5 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,367.5 | 596.0 | 2.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,187.0 | 1,387.6 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 885.0 | 385.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,905.0 | 1,263.5 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,279.5 | 556.5 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,303.0 | 565.5 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,019.5 | 1,744.0 | 2.30× faster |
| Output reuse: less | 512 × 3, float64 | 826.7 | 358.6 | 2.31× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,294.0 | 561.0 | 2.31× faster |
| Output reuse: not equal | 512 × 3, float64 | 820.2 | 355.4 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,903.5 | 1,255.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,296.0 | 1,424.0 | 2.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.8 | 173.1 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 908.5 | 391.5 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,423.5 | 1,474.5 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,410.5 | 1,467.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,752.5 | 7,637.5 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,305.5 | 561.5 | 2.33× faster |
| integer operator.equal | 1,024 elements, int64 | 624.3 | 268.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 662.5 | 284.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,241.5 | 532.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,938.0 | 2,115.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,544.4 | 11,368.5 | 2.33× faster |
| integer operator.invert | 1,024 elements, int64 | 593.0 | 253.8 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,427.5 | 1,893.0 | 2.34× faster |
| reshape | 1,024 elements | 644.2 | 275.4 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,261.0 | 539.0 | 2.34× faster |
| sin | 3 elements | 347.5 | 148.2 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,304.5 | 5,247.0 | 2.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,902.0 | 1,236.5 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 385.4 | 164.1 | 2.35× faster |
| sqrt out | 8 elements | 376.9 | 160.1 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,810.0 | 3,317.0 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,287.0 | 546.5 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,864.5 | 2,065.5 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 553.5 | 2.36× faster |
| Output reuse: less equal | 512 × 3, float64 | 838.8 | 355.9 | 2.36× faster |
| copysign | 3 elements | 397.0 | 168.4 | 2.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,310.0 | 555.5 | 2.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,362.0 | 577.0 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 411.4 | 174.2 | 2.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,942.5 | 1,244.5 | 2.36× faster |
| nonzero | 3 elements | 502.3 | 212.4 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,281.0 | 541.5 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,006.0 | 1,692.0 | 2.37× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,114.5 | 470.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 844.5 | 356.5 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,475.5 | 10,750.0 | 2.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,955.5 | 1,247.0 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 666.0 | 281.0 | 2.37× faster |
| diff | 1,024 elements | 2,336.4 | 985.3 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,294.0 | 1,388.5 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,988.0 | 3,366.5 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,955.5 | 10,514.5 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,297.5 | 545.5 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,772.5 | 10,815.0 | 2.38× faster |
| 2D vector component-wise division | pre-existing rows | 385.9 | 161.9 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,885.0 | 1,628.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 914.5 | 383.0 | 2.39× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,625.0 | 680.5 | 2.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,913.5 | 1,638.5 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,447.5 | 606.0 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.5 | 460.5 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,313.2 | 967.8 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,266.0 | 529.5 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,751.0 | 7,417.5 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,783.0 | 1,997.5 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,716.5 | 3,220.5 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 394.1 | 164.4 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,828.5 | 762.5 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,093.5 | 1,706.5 | 2.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,486.7 | 1,036.4 | 2.40× faster |
| divmod | 3 elements | 935.3 | 389.3 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,290.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 674.5 | 280.5 | 2.40× faster |
| operator.floordiv | 3 elements | 415.1 | 172.6 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,315.0 | 10,517.5 | 2.41× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 597.9 | 248.4 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,167.5 | 10,453.5 | 2.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,386.0 | 575.0 | 2.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,911.5 | 1,622.5 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,301.5 | 539.5 | 2.41× faster |
| shape | 3 elements | 202.9 | 84.1 | 2.41× faster |
| operator.right shift | 3 elements | 395.6 | 163.8 | 2.42× faster |
| shape | 1,024 elements | 203.1 | 84.0 | 2.42× faster |
| vstack | 1,024 elements | 2,347.3 | 970.3 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,993.5 | 1,649.5 | 2.42× faster |
| integer not equal | 3 elements, int64 | 365.0 | 150.7 | 2.42× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 691.5 | 285.5 | 2.42× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 923.0 | 381.0 | 2.42× faster |
| copy | 1,024 elements | 660.5 | 272.6 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,388.9 | 985.9 | 2.42× faster |
| logical and | 3 elements | 384.8 | 158.6 | 2.43× faster |
| integer operator.multiply | 3 elements, int64 | 397.3 | 163.7 | 2.43× faster |
| transpose | 16 × 64 | 361.4 | 148.9 | 2.43× faster |
| integer greater | 3 elements, int64 | 366.4 | 150.9 | 2.43× faster |
| integer equal | 3 elements, int64 | 365.6 | 150.5 | 2.43× faster |
| unravel index | 3 elements | 772.6 | 317.8 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,280.5 | 526.5 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,532.5 | 630.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.5 | 525.5 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 367.1 | 150.7 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,223.5 | 10,352.5 | 2.44× faster |
| Output reuse: round | 8 × 3, float64 | 935.6 | 383.8 | 2.44× faster |
| integer operator.not equal | 1,024 elements, int64 | 649.4 | 266.2 | 2.44× faster |
| bitwise not | 3 elements | 329.6 | 135.1 | 2.44× faster |
| integer less | 3 elements, int64 | 366.7 | 150.3 | 2.44× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,308.7 | 536.1 | 2.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,371.0 | 561.5 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,112.5 | 1,684.0 | 2.44× faster |
| integer less equal | 3 elements, int64 | 369.5 | 151.3 | 2.44× faster |
| transpose | 1 × 3 | 362.7 | 148.4 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 748.0 | 306.0 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 632.7 | 258.7 | 2.45× faster |
| invert | 3 elements | 329.6 | 134.6 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,486.5 | 9,995.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,229.5 | 2,134.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 746.5 | 304.5 | 2.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,157.0 | 1,286.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 885.0 | 360.5 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 419.9 | 171.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,916.5 | 2,002.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,188.5 | 1,298.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,595.0 | 10,005.0 | 2.46× faster |
| Output reuse: sign | 8 × 3, float64 | 410.3 | 166.8 | 2.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,822.7 | 740.5 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 636.7 | 258.6 | 2.46× faster |
| arccos | 3 elements | 351.7 | 142.8 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,322.5 | 2,155.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,334.5 | 2,157.0 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 698.0 | 282.0 | 2.48× faster |
| operator.left shift | 3 elements | 399.7 | 161.4 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,496.0 | 1,814.0 | 2.48× faster |
| logical not | 3 elements | 341.7 | 137.8 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,049.5 | 9,688.5 | 2.48× faster |
| integer negative | 3 elements, int64 | 339.6 | 136.8 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,285.0 | 517.0 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,978.5 | 1,197.5 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,226.5 | 493.0 | 2.49× faster |
| less equal | 3 elements | 377.2 | 151.5 | 2.49× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,400.5 | 1,767.0 | 2.49× faster |
| isscalar | 1,024 elements | 675.8 | 271.3 | 2.49× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,131.5 | 454.1 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 377.6 | 151.5 | 2.49× faster |
| Output reuse: ceil | 8 × 3, float64 | 388.2 | 155.7 | 2.49× faster |
| arcsin | 1,024 elements | 6,206.4 | 2,488.5 | 2.49× faster |
| result type | 1,024 elements | 184.0 | 73.7 | 2.50× faster |
| integer maximum | 3 elements, int64 | 372.3 | 149.1 | 2.50× faster |
| integer positive | 3 elements, int64 | 333.1 | 133.4 | 2.50× faster |
| result type | 3 elements | 183.9 | 73.6 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,445.5 | 578.5 | 2.50× faster |
| arctan | 1,024 elements | 6,200.3 | 2,480.9 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,237.5 | 495.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,971.0 | 1,988.0 | 2.50× faster |
| isscalar | 3 elements | 676.6 | 270.5 | 2.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,090.5 | 835.4 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,604.0 | 5,034.5 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,979.0 | 1,987.5 | 2.51× faster |
| Output reuse: rint | 8 × 3, float64 | 382.1 | 152.5 | 2.51× faster |
| Output reuse: vecdot | 8 × 3, float64 | 936.3 | 373.4 | 2.51× faster |
| positive | 3 elements | 334.6 | 133.4 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 906.0 | 361.0 | 2.51× faster |
| equal | 3 elements | 383.0 | 152.6 | 2.51× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,791.0 | 713.0 | 2.51× faster |
| squared distance | 1,024 elements | 1,648.4 | 656.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,116.5 | 9,194.0 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,002.5 | 1,590.5 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,952.0 | 775.5 | 2.52× faster |
| log1p | 1,024 elements | 8,334.6 | 3,308.2 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,965.0 | 9,511.5 | 2.52× faster |
| logical and | 1,024 elements | 1,626.7 | 645.2 | 2.52× faster |
| not equal | 3 elements | 381.8 | 151.3 | 2.52× faster |
| integer operator.power | 3 elements, int64 | 386.6 | 153.1 | 2.53× faster |
| maximum | 1,024 elements | 693.2 | 274.5 | 2.53× faster |
| integer minimum | 3 elements, int64 | 371.5 | 147.1 | 2.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,474.5 | 1,375.5 | 2.53× faster |
| Output reuse: sqrt | 8 × 3, float64 | 383.0 | 151.2 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 762.5 | 301.0 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,317.5 | 519.0 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 642.1 | 252.6 | 2.54× faster |
| sign | 3 elements | 341.1 | 134.1 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.6 | 155.1 | 2.54× faster |
| minimum | 1,024 elements | 688.2 | 270.5 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 875.5 | 344.0 | 2.55× faster |
| less | 3 elements | 385.9 | 151.6 | 2.55× faster |
| operator.xor | 3 elements | 396.9 | 155.7 | 2.55× faster |
| greater | 3 elements | 385.7 | 151.3 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,308.0 | 1,297.0 | 2.55× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,428.5 | 560.0 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 508.5 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,358.5 | 1,314.5 | 2.55× faster |
| reshape | 3 elements | 646.8 | 253.1 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,563.5 | 9,211.0 | 2.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,918.1 | 3,485.2 | 2.56× faster |
| bitwise invert | 3 elements | 344.8 | 134.7 | 2.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,305.5 | 510.0 | 2.56× faster |
| greater equal | 3 elements | 385.8 | 150.7 | 2.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,345.0 | 1,696.5 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 867.0 | 338.5 | 2.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,392.5 | 543.5 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,285.0 | 1,282.0 | 2.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,095.0 | 816.0 | 2.57× faster |
| random.randint | 1,024 elements | 11,543.3 | 4,494.6 | 2.57× faster |
| integer absolute | 3 elements, int64 | 330.7 | 128.7 | 2.57× faster |
| interp.unordered | 3 elements | 797.6 | 310.2 | 2.57× faster |
| integer abs | 3 elements, int64 | 330.9 | 128.6 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,343.5 | 1,298.0 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.0 | 528.5 | 2.58× faster |
| Output reuse: invert | 8 × 3, int64 | 376.0 | 145.9 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,017.5 | 1,558.0 | 2.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.2 | 153.9 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,279.5 | 9,016.5 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,140.0 | 8,958.5 | 2.58× faster |
| minimum | 3 elements | 384.1 | 148.6 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,054.5 | 1,568.5 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,228.0 | 1,248.0 | 2.59× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,389.0 | 537.0 | 2.59× faster |
| cos | 3 elements | 376.4 | 145.5 | 2.59× faster |
| maximum | 3 elements | 384.0 | 148.4 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 867.5 | 335.0 | 2.59× faster |
| matmul | 1,024 elements | 857.3 | 331.0 | 2.59× faster |
| frombuffer.offset | 1,024 elements | 477.7 | 184.4 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,409.5 | 544.0 | 2.59× faster |
| Output reuse: floor | 8 × 3, float64 | 395.9 | 152.7 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,439.0 | 555.0 | 2.59× faster |
| copysign | 1,024 elements | 1,266.8 | 488.5 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,412.5 | 544.5 | 2.59× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,275.5 | 491.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,545.0 | 2,136.0 | 2.60× faster |
| frombuffer.offset | 3 elements | 477.6 | 183.7 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,358.5 | 522.5 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,640.0 | 2,168.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.0 | 420.5 | 2.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,020.0 | 6,540.0 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,319.5 | 507.0 | 2.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,088.0 | 6,942.5 | 2.61× faster |
| diag | 3 elements | 999.6 | 383.5 | 2.61× faster |
| round.decimals | 3 elements | 2,270.5 | 871.0 | 2.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,051.0 | 6,539.0 | 2.61× faster |
| in-place right shift | 1,024 elements | 1,317.0 | 504.0 | 2.61× faster |
| Output reuse: positive | 8 × 3, float64 | 386.9 | 147.9 | 2.62× faster |
| squeeze | 1 × 3 | 278.1 | 106.3 | 2.62× faster |
| log2 | 1,024 elements | 7,389.7 | 2,824.5 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,420.0 | 542.5 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.5 | 416.5 | 2.62× faster |
| Output reuse: signbit | 8 × 3, float64 | 388.5 | 148.3 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,371.5 | 1,668.0 | 2.62× faster |
| around.decimals | 3 elements | 2,273.0 | 865.9 | 2.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,104.5 | 8,035.0 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.5 | 414.5 | 2.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.5 | 538.5 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,563.5 | 2,116.5 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 698.0 | 265.5 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,963.0 | 9,489.0 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,368.5 | 1,660.5 | 2.63× faster |
| count nonzero | 3 elements | 270.1 | 102.6 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 397.6 | 150.9 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,253.5 | 9,582.0 | 2.64× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,637.0 | 7,067.0 | 2.64× faster |
| Output reuse: abs | 8 × 3, float64 | 391.0 | 148.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,385.5 | 2,416.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,752.0 | 2,174.0 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,416.5 | 534.5 | 2.65× faster |
| in-place mod | 3 elements | 904.0 | 340.5 | 2.65× faster |
| tan | 3 elements | 390.3 | 147.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,381.5 | 1,272.5 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,372.5 | 2,020.0 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,271.5 | 478.0 | 2.66× faster |
| interp | 3 elements | 812.2 | 305.3 | 2.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,066.0 | 6,411.0 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,233.3 | 3,463.2 | 2.67× faster |
| right shift | 1,024 elements | 751.7 | 281.6 | 2.67× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,991.2 | 745.9 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,074.5 | 402.5 | 2.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,841.5 | 4,060.2 | 2.67× faster |
| Output reuse: isnan | 8 × 3, float64 | 398.8 | 149.3 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.5 | 527.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,524.5 | 1,318.0 | 2.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,102.5 | 6,388.5 | 2.68× faster |
| isnan | 3 elements | 472.8 | 176.2 | 2.68× faster |
| Output reuse: negative | 8 × 3, float64 | 399.2 | 148.7 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 886.0 | 330.0 | 2.68× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,353.5 | 504.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,387.5 | 2,376.0 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,405.5 | 522.5 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 393.5 | 146.2 | 2.69× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,886.8 | 4,785.1 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,095.5 | 8,574.0 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,371.5 | 509.0 | 2.69× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,122.2 | 1,900.7 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.0 | 2,022.0 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.5 | 406.0 | 2.70× faster |
| argwhere | 1,024 elements | 5,064.5 | 1,872.7 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,154.0 | 426.5 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,549.0 | 6,855.0 | 2.71× faster |
| Output reuse: sign | 512 × 3, float64 | 1,629.6 | 601.7 | 2.71× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,033.5 | 7,026.5 | 2.71× faster |
| sqrt | 3 elements | 327.0 | 120.6 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,351.0 | 1,603.5 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,646.5 | 4,659.5 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.0 | 456.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,320.5 | 485.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,376.0 | 505.5 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,328.0 | 487.5 | 2.72× faster |
| integer operator.equal | 3 elements, int64 | 394.1 | 144.6 | 2.73× faster |
| Output reuse: hypot | 8 × 3, float64 | 819.3 | 300.6 | 2.73× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.5 | 397.5 | 2.73× faster |
| integer operator.greater equal | 3 elements, int64 | 395.3 | 144.8 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,291.0 | 8,527.0 | 2.73× faster |
| integer operator.less equal | 3 elements, int64 | 396.8 | 145.2 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,454.0 | 532.0 | 2.73× faster |
| integer operator.not equal | 3 elements, int64 | 393.6 | 144.0 | 2.73× faster |
| integer operator.greater | 3 elements, int64 | 394.9 | 144.4 | 2.73× faster |
| integer operator.less | 3 elements, int64 | 394.1 | 144.0 | 2.74× faster |
| Output reuse: fabs | 8 × 3, float64 | 399.6 | 146.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,682.5 | 2,801.5 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,393.5 | 507.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,201.5 | 2,254.0 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 719.0 | 261.0 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,493.5 | 542.0 | 2.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,065.5 | 386.0 | 2.76× faster |
| arccos | 1,024 elements | 6,339.6 | 2,296.5 | 2.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 408.8 | 147.7 | 2.77× faster |
| sort | 3 elements, non-monotonic | 798.0 | 288.2 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,088.0 | 2,918.5 | 2.77× faster |
| argmin | 1,024 elements | 1,090.4 | 393.2 | 2.77× faster |
| fliplr | 1,024 elements | 345.4 | 124.5 | 2.77× faster |
| integer divide | 3 elements, int64 | 807.6 | 291.1 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,976.0 | 2,874.5 | 2.77× faster |
| where(condition): 2d | 512 × 2 | 5,487.9 | 1,977.8 | 2.77× faster |
| integer true divide | 3 elements, int64 | 808.6 | 291.4 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.5 | 1,387.0 | 2.78× faster |
| operator.matmul | 1,024 elements | 820.7 | 295.1 | 2.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.5 | 400.0 | 2.78× faster |
| dot | 1,024 elements | 651.6 | 233.6 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,301.0 | 1,541.0 | 2.79× faster |
| vecdot | 1,024 elements | 761.2 | 272.7 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,302.0 | 1,539.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,582.5 | 2,355.5 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,876.5 | 1,387.0 | 2.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,968.0 | 702.5 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,592.0 | 1,995.5 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,132.0 | 403.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,652.0 | 2,368.0 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,580.0 | 1,630.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,781.5 | 1,343.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,641.0 | 1,293.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,532.5 | 1,609.5 | 2.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.5 | 397.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,582.0 | 1,271.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,513.0 | 1,598.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,452.0 | 2,284.0 | 2.82× faster |
| in-place floor divide | 3 elements | 946.5 | 335.0 | 2.83× faster |
| array equal | 1,024 elements | 1,595.5 | 564.2 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.5 | 429.0 | 2.83× faster |
| vstack | 3 elements | 1,747.3 | 617.7 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.0 | 404.0 | 2.83× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,061.5 | 6,735.5 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,325.5 | 1,528.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,346.0 | 1,533.5 | 2.83× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,564.7 | 3,374.8 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.5 | 389.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,597.5 | 1,971.5 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,181.7 | 416.2 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 342.8 | 120.6 | 2.84× faster |
| integer operator.invert | 3 elements, int64 | 365.0 | 128.4 | 2.84× faster |
| fliplr | 3 elements | 348.1 | 122.3 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,464.5 | 514.5 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,236.5 | 434.0 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.0 | 397.5 | 2.85× faster |
| isposinf | 1,024 elements | 2,189.4 | 767.1 | 2.85× faster |
| 2D vector absolute value | pre-existing rows | 342.8 | 120.1 | 2.85× faster |
| random.rand | 3 elements | 498.2 | 174.4 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,358.5 | 475.5 | 2.86× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,030.4 | 360.6 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,343.5 | 1,520.0 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,379.5 | 1,530.5 | 2.86× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,165.5 | 756.4 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,431.5 | 500.0 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 350.6 | 122.3 | 2.87× faster |
| arange | 3 elements | 373.3 | 130.1 | 2.87× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,480.0 | 4,348.1 | 2.87× faster |
| left shift | 1,024 elements | 690.6 | 240.6 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,108.5 | 1,082.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,402.0 | 1,530.5 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,716.5 | 1,987.5 | 2.88× faster |
| operator.right shift | 1,024 elements | 786.3 | 273.3 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,447.5 | 502.0 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.0 | 442.5 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,669.5 | 1,619.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,729.0 | 1,983.0 | 2.89× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.5 | 391.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,810.5 | 5,115.0 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.0 | 1,525.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,902.0 | 1,347.0 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 373.1 | 128.7 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,388.0 | 478.5 | 2.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,470.0 | 1,540.5 | 2.90× faster |
| integer positive | 1,024 elements, int64 | 591.0 | 203.3 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,643.5 | 1,596.5 | 2.91× faster |
| inner | 1,024 elements | 842.6 | 289.4 | 2.91× faster |
| 2D vector unary plus | pre-existing rows | 370.4 | 127.1 | 2.91× faster |
| abs | 3 elements | 352.0 | 120.7 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.0 | 384.0 | 2.92× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,377.1 | 3,213.0 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 370.5 | 126.9 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,288.0 | 441.0 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,230.5 | 1,106.0 | 2.92× faster |
| arange | 1,024 elements | 684.2 | 233.7 | 2.93× faster |
| array equiv | 1,024 elements | 1,967.4 | 671.1 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,458.5 | 497.5 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 366.0 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 376.5 | 2.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,816.5 | 6,074.0 | 2.93× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,466.1 | 499.6 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,542.0 | 1,888.5 | 2.93× faster |
| squared length | 1,024 elements | 672.6 | 228.8 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,885.5 | 5,403.5 | 2.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,910.0 | 6,087.5 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,051.0 | 1,376.0 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.0 | 374.5 | 2.95× faster |
| Arguments: index range | 512 × 3, float64 | 26,884.3 | 9,124.8 | 2.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,629.0 | 1,570.5 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,318.0 | 447.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.5 | 424.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,392.0 | 471.5 | 2.95× faster |
| diag | 32 elements | 1,318.5 | 446.0 | 2.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,899.5 | 1,316.5 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,740.5 | 1,261.5 | 2.97× faster |
| absolute | 3 elements | 356.9 | 120.3 | 2.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 992.9 | 334.6 | 2.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,569.5 | 1,539.5 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,245.0 | 1,428.5 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.0 | 408.5 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,438.0 | 483.5 | 2.97× faster |
| expm1 | 1,024 elements | 7,446.7 | 2,503.1 | 2.97× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,522.0 | 1,519.5 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,974.5 | 1,335.0 | 2.98× faster |
| negative | 3 elements | 362.3 | 121.6 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,255.5 | 421.0 | 2.98× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,834.5 | 1,619.5 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.5 | 411.0 | 2.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,856.6 | 621.5 | 2.99× faster |
| Arguments: take clip | 8 × 3, float64 | 981.0 | 327.9 | 2.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,320.0 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.0 | 446.5 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.5 | 415.5 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,390.0 | 464.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 599.6 | 200.1 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.0 | 437.5 | 3.00× faster |
| integer operator.true divide | 3 elements, int64 | 830.1 | 276.3 | 3.00× faster |
| flatnonzero | 3 elements | 915.2 | 304.3 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.5 | 413.5 | 3.01× faster |
| broadcast arrays | 3 elements | 1,077.6 | 357.0 | 3.02× faster |
| Output reuse: fmax | 8 × 3, float64 | 665.0 | 220.0 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,763.0 | 1,243.5 | 3.03× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 666.7 | 220.3 | 3.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,415.0 | 7,071.5 | 3.03× faster |
| isneginf | 1,024 elements | 1,749.0 | 576.7 | 3.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,453.4 | 8,722.2 | 3.03× faster |
| array equal | 3 elements | 1,241.7 | 409.3 | 3.03× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,751.5 | 1,236.5 | 3.03× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,922.9 | 633.7 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,034.0 | 1,658.5 | 3.04× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,457.3 | 480.0 | 3.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,501.6 | 823.0 | 3.04× faster |
| linspace: dtype=int64 | 512 samples | 6,787.7 | 2,232.6 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,769.0 | 1,238.5 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,970.5 | 1,630.0 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.5 | 423.5 | 3.05× faster |
| linspace: dtype=bool | 512 samples | 6,074.0 | 1,989.8 | 3.05× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 747.0 | 244.5 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,777.5 | 1,562.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,159.1 | 705.9 | 3.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,989.0 | 1,304.0 | 3.06× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,882.3 | 4,865.0 | 3.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.5 | 425.5 | 3.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,859.0 | 1,259.5 | 3.06× faster |
| Output reuse: radians | 512 × 3, float64 | 2,392.0 | 780.7 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,752.0 | 1,224.0 | 3.07× faster |
| broadcast arrays | 1,024 elements | 1,095.1 | 356.8 | 3.07× faster |
| integer operator.positive | 3 elements, int64 | 389.4 | 126.8 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,656.0 | 4,444.1 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.5 | 428.5 | 3.07× faster |
| ix  | 1,024 elements | 1,852.4 | 602.2 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.0 | 403.0 | 3.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,994.0 | 1,296.5 | 3.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,596.0 | 1,167.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,460.0 | 473.5 | 3.08× faster |
| operator.divmod | 1,024 elements | 10,180.0 | 3,300.9 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,269.0 | 411.0 | 3.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,546.5 | 6,978.0 | 3.09× faster |
| integer divmod | 1,024 elements, int64 | 10,130.7 | 3,279.9 | 3.09× faster |
| tan | 1,024 elements | 8,146.7 | 2,636.1 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,445.5 | 467.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,831.1 | 591.5 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,934.5 | 7,074.5 | 3.10× faster |
| integer floor divide | 1,024 elements, int64 | 8,275.4 | 2,667.6 | 3.10× faster |
| eye | 2 × 2 | 1,022.1 | 329.2 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,519.0 | 1,133.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,188.4 | 703.3 | 3.11× faster |
| linspace: dtype=float64 | 512 samples | 5,418.3 | 1,740.5 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,429.0 | 459.0 | 3.11× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,793.0 | 4,751.0 | 3.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,491.0 | 1,439.5 | 3.12× faster |
| bool | scalar 3 | 262.9 | 84.2 | 3.12× faster |
| Array method: prod | 3 elements | 623.9 | 199.5 | 3.13× faster |
| Arguments: unique equal nan | 512 elements | 10,886.7 | 3,477.5 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,002.0 | 1,277.0 | 3.13× faster |
| operator.floordiv | 1,024 elements | 8,356.5 | 2,661.3 | 3.14× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,951.5 | 1,258.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,124.5 | 1,627.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,335.5 | 5,816.0 | 3.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,399.0 | 1,712.5 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.0 | 427.0 | 3.16× faster |
| bool | scalar 1,024 | 262.9 | 83.2 | 3.16× faster |
| Arguments: searchsorted right | 512 elements | 946.4 | 299.4 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,547.5 | 1,435.5 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,284.0 | 5,768.5 | 3.17× faster |
| 3D vector negation | pre-existing rows | 363.3 | 114.6 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,088.0 | 1,287.0 | 3.18× faster |
| moveaxis | 16 × 64 | 2,114.4 | 664.9 | 3.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,480.6 | 465.5 | 3.18× faster |
| array equiv | 3 elements | 1,510.9 | 475.0 | 3.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,977.3 | 935.5 | 3.18× faster |
| radians | 1,024 elements | 1,744.7 | 547.7 | 3.19× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,701.5 | 4,928.5 | 3.19× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 666.3 | 209.1 | 3.19× faster |
| ix  | 3 elements | 1,859.4 | 582.8 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,430.5 | 1,388.5 | 3.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,472.7 | 461.3 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,413.0 | 1,693.5 | 3.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,882.9 | 588.9 | 3.20× faster |
| deg2rad | 1,024 elements | 1,754.8 | 548.8 | 3.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,651.5 | 1,454.5 | 3.20× faster |
| Array protocol: contains | 1,024 int64 elements | 1,760.3 | 549.6 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,438.0 | 1,383.0 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,939.5 | 1,227.5 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,344.5 | 1,662.5 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,431.0 | 445.0 | 3.22× faster |
| Array method: sum | 1,024 elements | 788.6 | 244.9 | 3.22× faster |
| integer operator.positive | 1,024 elements, int64 | 617.4 | 191.7 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,972.0 | 1,232.5 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,382.0 | 428.5 | 3.23× faster |
| nanmin | 1,024 elements, finite/NaN | 2,881.5 | 891.0 | 3.23× faster |
| Output reuse: stack | 8 × 3, float64 | 2,213.2 | 683.7 | 3.24× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,363.0 | 421.0 | 3.24× faster |
| stack | 1,024 elements | 2,660.6 | 821.1 | 3.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,827.0 | 872.2 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,760.5 | 1,160.0 | 3.24× faster |
| Output reuse: fmin | 8 × 3, float64 | 668.4 | 206.0 | 3.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,452.5 | 447.5 | 3.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,875.7 | 885.1 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,346.0 | 414.0 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,375.5 | 423.0 | 3.25× faster |
| full | 1,024 elements | 986.0 | 303.2 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.0 | 414.0 | 3.26× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,248.9 | 2,225.4 | 3.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,490.2 | 457.4 | 3.26× faster |
| hstack | 1,024 elements | 1,794.0 | 550.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,423.0 | 436.0 | 3.26× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,928.0 | 1,199.0 | 3.28× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,678.0 | 1,120.0 | 3.28× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 381.2 | 116.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,535.5 | 1,380.0 | 3.29× faster |
| Array method: prod | 1,024 elements | 1,693.9 | 514.4 | 3.29× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,190.5 | 361.0 | 3.30× faster |
| operator.left shift | 1,024 elements | 737.4 | 223.6 | 3.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,455.0 | 441.0 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.5 | 407.0 | 3.30× faster |
| Array protocol: iter | 1,024 int64 elements | 28,365.7 | 8,592.0 | 3.30× faster |
| moveaxis | 1 × 3 | 2,088.8 | 631.2 | 3.31× faster |
| 2D vector negation | pre-existing rows | 377.6 | 114.1 | 3.31× faster |
| full like | 1,024 elements | 1,156.3 | 349.4 | 3.31× faster |
| trace | 32 × 32 | 1,037.7 | 313.5 | 3.31× faster |
| Arguments: index range | 8 × 3, float64 | 2,182.2 | 659.1 | 3.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,464.0 | 442.0 | 3.31× faster |
| in-place bitwise and | 1,024 elements | 1,170.0 | 353.0 | 3.31× faster |
| diff | 3 elements | 1,741.7 | 522.7 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,074.5 | 622.0 | 3.34× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 722.9 | 216.6 | 3.34× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,643.1 | 4,083.9 | 3.34× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,006.5 | 301.0 | 3.34× faster |
| ptp | 1,024 elements | 6,301.4 | 1,882.9 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,905.5 | 1,166.5 | 3.35× faster |
| log10 | 1,024 elements | 9,414.6 | 2,809.5 | 3.35× faster |
| cumsum | 1,024 elements | 3,942.8 | 1,176.5 | 3.35× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,403.9 | 417.7 | 3.36× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,358.5 | 404.0 | 3.36× faster |
| take | 3 elements | 856.3 | 254.6 | 3.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,443.5 | 428.5 | 3.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 22,431.5 | 6,655.5 | 3.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,472.0 | 436.5 | 3.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,348.0 | 399.5 | 3.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,188.5 | 944.4 | 3.38× faster |
| rollaxis | 16 × 64 | 620.8 | 183.8 | 3.38× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 784.5 | 232.0 | 3.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,499.3 | 443.1 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,432.0 | 423.0 | 3.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,104.0 | 1,803.0 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,046.5 | 309.0 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,572.5 | 1,350.0 | 3.39× faster |
| rollaxis | 1 × 3 | 624.8 | 184.3 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,493.5 | 440.5 | 3.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,845.4 | 543.6 | 3.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,197.5 | 352.5 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,224.5 | 3,303.0 | 3.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,080.0 | 1,789.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,959.5 | 1,164.0 | 3.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,478.5 | 5,428.5 | 3.40× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,414.8 | 415.5 | 3.41× faster |
| in-place power | 3 elements | 468.0 | 137.0 | 3.42× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,450.8 | 715.1 | 3.43× faster |
| in-place left shift | 1,024 elements | 1,177.5 | 343.5 | 3.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,269.5 | 1,243.5 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,574.0 | 3,368.0 | 3.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,111.6 | 904.7 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,779.5 | 1,388.5 | 3.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,155.0 | 1,787.0 | 3.44× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,452.0 | 421.5 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,344.0 | 3,570.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,348.5 | 3,277.0 | 3.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,544.5 | 1,309.5 | 3.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 667.1 | 191.9 | 3.48× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,188.5 | 629.5 | 3.48× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,406.3 | 404.5 | 3.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,603.5 | 1,034.1 | 3.48× faster |
| eye | 32 × 32 | 1,476.2 | 423.0 | 3.49× faster |
| distance | 1,024 elements | 2,456.8 | 703.7 | 3.49× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,721.0 | 1,352.0 | 3.49× faster |
| Output reuse: argmax | 8 × 3, float64 | 934.8 | 267.6 | 3.49× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,496.0 | 714.5 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,799.0 | 1,087.0 | 3.49× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,415.5 | 404.5 | 3.50× faster |
| Output reuse: cos | 512 × 3, float64 | 10,702.4 | 3,058.1 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,408.0 | 1,830.0 | 3.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,989.0 | 5,988.5 | 3.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 645.8 | 184.2 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,294.5 | 3,220.0 | 3.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,560.5 | 5,568.0 | 3.51× faster |
| linspace: retstep=True | 512 samples | 5,085.3 | 1,445.7 | 3.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,914.5 | 1,394.5 | 3.52× faster |
| sin out | 512 elements | 4,089.7 | 1,160.3 | 3.52× faster |
| Array method: any | 3 elements | 1,132.9 | 321.3 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,715.0 | 1,336.0 | 3.53× faster |
| Output reuse: sin | 512 × 3, float64 | 10,338.4 | 2,929.0 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,341.5 | 3,496.5 | 3.53× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,460.5 | 413.5 | 3.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,278.1 | 927.5 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,169.5 | 3,436.5 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,528.5 | 3,253.0 | 3.54× faster |
| degrees | 1,024 elements | 1,748.0 | 493.2 | 3.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,908.5 | 1,102.0 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,664.5 | 1,315.0 | 3.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 658.0 | 185.5 | 3.55× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,400.4 | 676.5 | 3.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,199.5 | 619.5 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 923.4 | 260.0 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,477.0 | 6,046.5 | 3.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,580.5 | 3,541.5 | 3.55× faster |
| rad2deg | 1,024 elements | 1,750.4 | 492.4 | 3.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,242.0 | 630.0 | 3.56× faster |
| ravel multi index | 3 elements | 928.6 | 260.9 | 3.56× faster |
| in-place bitwise or | 1,024 elements | 1,185.5 | 333.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,991.5 | 1,402.0 | 3.56× faster |
| outer | 1,024 elements | 12,336.2 | 3,464.1 | 3.56× faster |
| nanmax | 1,024 elements, finite/NaN | 2,885.8 | 810.3 | 3.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,633.5 | 1,300.5 | 3.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,770.5 | 3,303.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,351.0 | 3,184.5 | 3.56× faster |
| intp | scalar 1,024 | 290.6 | 81.5 | 3.57× faster |
| in-place bitwise xor | 1,024 elements | 1,177.0 | 330.0 | 3.57× faster |
| int64 | scalar 3 | 290.8 | 81.5 | 3.57× faster |
| trace | 1 × 3 | 1,024.9 | 287.0 | 3.57× faster |
| cross | 1,024 × 3 | 22,831.5 | 6,389.1 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,697.0 | 7,744.0 | 3.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,872.0 | 5,555.5 | 3.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,748.6 | 1,047.8 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,186.5 | 331.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,553.5 | 3,208.0 | 3.60× faster |
| linspace: endpoint=False | 512 samples | 4,536.6 | 1,259.4 | 3.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,966.0 | 6,094.0 | 3.60× faster |
| sin | 1,024 elements | 6,809.7 | 1,887.1 | 3.61× faster |
| Array method: min | 3 elements | 579.7 | 160.6 | 3.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,563.0 | 1,540.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,001.5 | 3,040.0 | 3.62× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,475.5 | 407.5 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,262.5 | 624.0 | 3.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,366.5 | 652.0 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,122.5 | 5,262.0 | 3.63× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,226.5 | 612.5 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,563.0 | 3,179.5 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.0 | 1,245.5 | 3.64× faster |
| Array method: max | 3 elements | 578.7 | 158.8 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,677.5 | 2,929.5 | 3.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,613.3 | 990.0 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 10,384.8 | 2,845.2 | 3.65× faster |
| stack | 3 elements | 1,792.6 | 490.5 | 3.65× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,914.2 | 523.0 | 3.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,656.5 | 1,545.0 | 3.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,644.0 | 1,541.0 | 3.66× faster |
| cos | 1,024 elements | 7,604.0 | 2,074.9 | 3.66× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,324.0 | 361.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,625.5 | 3,166.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,870.5 | 1,326.0 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.0 | 1,242.0 | 3.68× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,349.0 | 637.0 | 3.69× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,366.0 | 641.0 | 3.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.5 | 1,242.0 | 3.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,391.0 | 646.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,972.0 | 2,962.0 | 3.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,618.5 | 1,244.0 | 3.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,752.5 | 1,279.0 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,676.5 | 1,523.5 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,330.5 | 3,572.5 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,394.0 | 641.5 | 3.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,271.5 | 608.5 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.5 | 616.0 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,795.0 | 2,882.5 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,233.0 | 329.0 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,660.0 | 1,242.5 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,811.5 | 1,549.5 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,728.5 | 1,526.5 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,914.0 | 1,575.0 | 3.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,802.5 | 5,805.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,180.5 | 1,378.0 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,660.0 | 1,239.0 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 1,011.2 | 268.8 | 3.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,152.5 | 572.0 | 3.76× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,489.0 | 661.0 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,673.5 | 1,241.0 | 3.77× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,348.5 | 623.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,083.0 | 1,348.0 | 3.77× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,462.5 | 653.0 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,422.0 | 3,559.0 | 3.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,807.0 | 1,538.5 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,691.0 | 2,832.0 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 821.9 | 217.5 | 3.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,632.0 | 5,179.0 | 3.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 830.6 | 219.0 | 3.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,426.0 | 639.5 | 3.79× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,208.0 | 318.2 | 3.80× faster |
| Output reuse: tan | 512 × 3, float64 | 11,011.3 | 2,899.3 | 3.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,495.5 | 1,710.0 | 3.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,362.1 | 621.8 | 3.80× faster |
| fabs | 1,024 elements | 1,755.6 | 462.1 | 3.80× faster |
| intp | scalar 3 | 308.5 | 81.2 | 3.80× faster |
| Output reuse: sum | 512 × 3, float64 | 8,935.4 | 2,351.7 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,216.0 | 1,109.5 | 3.80× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,005.0 | 527.4 | 3.80× faster |
| int64 | scalar 1,024 | 307.2 | 80.8 | 3.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,395.5 | 630.0 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,210.2 | 317.6 | 3.81× faster |
| Output reuse: expm1 | 512 × 3, float64 | 13,270.2 | 3,478.2 | 3.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,323.5 | 608.5 | 3.82× faster |
| Arguments: searchsorted right | 8 elements | 915.4 | 239.6 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,220.0 | 3,457.5 | 3.82× faster |
| fromiter | 1,024 elements | 20,025.4 | 5,236.6 | 3.82× faster |
| Output reuse: equal | 8 × 3, float64 | 651.7 | 170.3 | 3.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,212.5 | 578.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,250.5 | 3,460.0 | 3.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,031.1 | 3,395.3 | 3.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,711.0 | 966.5 | 3.84× faster |
| Output reuse: not equal | 8 × 3, float64 | 647.3 | 168.5 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,245.5 | 1,104.5 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,550.5 | 3,264.5 | 3.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,165.5 | 563.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,137.5 | 1,335.5 | 3.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 835.6 | 217.2 | 3.85× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,691.9 | 439.2 | 3.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,377.0 | 617.0 | 3.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,342.0 | 606.5 | 3.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,021.5 | 1,300.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,476.5 | 641.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,369.5 | 612.5 | 3.87× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 832.3 | 215.1 | 3.87× faster |
| linalg.norm | 1,024 elements | 1,218.4 | 314.5 | 3.87× faster |
| Output reuse: greater | 8 × 3, float64 | 651.3 | 168.1 | 3.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,425.5 | 1,657.5 | 3.88× faster |
| Output reuse: less | 8 × 3, float64 | 648.0 | 167.1 | 3.88× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,736.5 | 2,509.6 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,627.5 | 3,252.5 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,474.5 | 637.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,438.0 | 627.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,098.5 | 1,310.5 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,571.5 | 1,431.5 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,797.0 | 1,232.5 | 3.89× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,374.5 | 608.5 | 3.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,808.5 | 5,075.5 | 3.90× faster |
| Output reuse: less equal | 8 × 3, float64 | 643.0 | 164.1 | 3.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,516.5 | 641.5 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,441.5 | 3,167.0 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,321.0 | 1,863.5 | 3.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,292.0 | 1,346.0 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,074.5 | 1,798.0 | 3.93× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,308.5 | 586.0 | 3.94× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,579.0 | 654.0 | 3.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,589.0 | 656.0 | 3.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,495.0 | 632.0 | 3.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,542.5 | 644.0 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 859.5 | 217.4 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 861.2 | 217.5 | 3.96× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,518.0 | 634.0 | 3.97× faster |
| bincount | 1,024 elements | 1,291.2 | 325.0 | 3.97× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,501.5 | 629.5 | 3.97× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,483.0 | 624.5 | 3.98× faster |
| Output reuse: greater equal | 8 × 3, float64 | 650.6 | 163.6 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 871.9 | 219.2 | 3.98× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,675.8 | 421.1 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 851.5 | 213.9 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,120.5 | 1,285.0 | 3.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,585.0 | 648.5 | 3.99× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,170.0 | 544.0 | 3.99× faster |
| identity | 2 × 2 | 1,418.3 | 355.4 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,505.5 | 627.5 | 3.99× faster |
| expand dims | 3 elements | 1,295.1 | 324.3 | 3.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 854.5 | 213.4 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,233.5 | 308.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,615.0 | 3,145.0 | 4.01× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,269.0 | 565.5 | 4.01× faster |
| 3D vector addition | indexed row, tuple as left operand | 886.3 | 220.7 | 4.02× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,544.0 | 633.0 | 4.02× faster |
| expand dims | 1,024 elements | 1,305.7 | 324.6 | 4.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,882.5 | 2,705.0 | 4.02× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,422.0 | 600.5 | 4.03× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,047.0 | 1,251.0 | 4.03× faster |
| Array protocol: iter | 3 int64 elements | 570.6 | 141.4 | 4.04× faster |
| identity | 32 × 32 | 1,887.4 | 467.4 | 4.04× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,178.1 | 291.7 | 4.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,715.5 | 917.5 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 869.9 | 214.7 | 4.05× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 845.6 | 208.2 | 4.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,654.0 | 1,391.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,936.0 | 1,210.5 | 4.08× faster |
| amin | 1,024 elements | 1,471.0 | 360.7 | 4.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,317.0 | 567.5 | 4.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,223.0 | 544.0 | 4.09× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,550.5 | 623.0 | 4.09× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,567.5 | 626.0 | 4.10× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,163.0 | 283.1 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,601.0 | 633.0 | 4.11× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,155.5 | 280.8 | 4.12× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 902.5 | 219.3 | 4.12× faster |
| 3D vector addition | indexed row, tuple as right operand | 898.5 | 218.3 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,262.0 | 549.0 | 4.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,546.0 | 1,102.0 | 4.13× faster |
| repeat | 3 elements | 813.5 | 197.1 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,340.0 | 566.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,171.0 | 1,250.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 4,998.5 | 1,208.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,367.5 | 572.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,412.0 | 582.5 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 894.0 | 215.7 | 4.14× faster |
| around | 1,024 elements | 1,340.0 | 323.3 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 572.0 | 4.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,904.0 | 699.3 | 4.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,439.0 | 586.5 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,288.0 | 549.5 | 4.16× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,466.5 | 592.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,141.5 | 1,234.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,446.5 | 587.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,361.5 | 566.5 | 4.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,634.5 | 631.5 | 4.17× faster |
| clip | 1,024 elements | 2,333.2 | 558.2 | 4.18× faster |
| positive | 1,024 elements | 824.7 | 197.3 | 4.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,259.5 | 540.5 | 4.18× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,296.5 | 549.0 | 4.18× faster |
| meshgrid | two 32-element vectors | 11,629.8 | 2,774.6 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,332.0 | 1,271.5 | 4.19× faster |
| full like | 3 elements | 890.5 | 212.1 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 4,939.5 | 1,176.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,346.5 | 558.0 | 4.21× faster |
| ones | 1,024 elements | 1,091.8 | 259.6 | 4.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,479.5 | 589.5 | 4.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,717.0 | 1,359.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,513.5 | 596.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,440.0 | 579.0 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,330.0 | 552.5 | 4.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,414.5 | 572.0 | 4.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,468.5 | 583.5 | 4.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,894.5 | 920.5 | 4.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,365.0 | 1,268.0 | 4.23× faster |
| full | 3 elements | 721.0 | 170.1 | 4.24× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,491.5 | 587.5 | 4.24× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 890.6 | 209.9 | 4.24× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,526.5 | 595.0 | 4.25× faster |
| broadcast shapes | 3 elements | 1,168.3 | 275.0 | 4.25× faster |
| broadcast shapes | 1,024 elements | 1,176.8 | 277.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,313.5 | 544.5 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,514.0 | 591.5 | 4.25× faster |
| Array method: any | 1,024 elements | 1,396.6 | 328.3 | 4.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,697.6 | 399.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,441.0 | 571.5 | 4.27× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,079.9 | 5,867.8 | 4.27× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,934.5 | 920.5 | 4.27× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,442.5 | 571.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,078.5 | 1,186.5 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,741.0 | 1,574.0 | 4.28× faster |
| amax | 1,024 elements | 1,482.5 | 346.1 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,091.0 | 1,186.5 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,341.0 | 545.5 | 4.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 747.0 | 174.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,499.0 | 582.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,726.5 | 1,100.5 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,739.5 | 1,332.0 | 4.31× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,328.5 | 308.0 | 4.31× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,523.5 | 584.5 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,342.0 | 310.5 | 4.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,482.0 | 1,035.5 | 4.33× faster |
| where | 3 elements | 764.8 | 176.2 | 4.34× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,576.2 | 1,745.3 | 4.34× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,097.8 | 482.8 | 4.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,732.5 | 628.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,398.5 | 1,240.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,130.0 | 1,177.5 | 4.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,415.5 | 1,243.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,992.5 | 6,413.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,315.5 | 1,217.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,420.0 | 554.0 | 4.37× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,592.0 | 6,310.0 | 4.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,423.0 | 554.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,620.5 | 598.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,398.0 | 547.0 | 4.38× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,964.3 | 2,269.7 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,293.0 | 1,205.0 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,438.5 | 555.0 | 4.39× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,683.5 | 609.5 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,858.0 | 1,330.5 | 4.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,464.0 | 559.0 | 4.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,774.5 | 628.5 | 4.41× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,609.0 | 591.0 | 4.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,351.0 | 985.5 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,528.0 | 571.5 | 4.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,066.5 | 1,370.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,095.5 | 1,149.5 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,547.5 | 574.5 | 4.43× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,435.1 | 548.8 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,489.0 | 560.5 | 4.44× faster |
| Output reuse: std | 512 × 3, float64 | 28,864.2 | 6,488.0 | 4.45× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,579.0 | 579.5 | 4.45× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,532.5 | 568.5 | 4.45× faster |
| broadcast to | 3 elements | 2,104.9 | 472.4 | 4.46× faster |
| broadcast to | 1,024 elements | 2,087.7 | 468.4 | 4.46× faster |
| any | 1,024 elements | 2,347.4 | 526.6 | 4.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,352.3 | 751.9 | 4.46× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,353.0 | 303.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,372.0 | 1,201.0 | 4.47× faster |
| unique: return index | 512 elements | 14,472.5 | 3,234.9 | 4.47× faster |
| round | 1,024 elements | 1,239.8 | 277.0 | 4.48× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,849.0 | 411.9 | 4.49× faster |
| Output reuse: right shift | 8 × 3, int64 | 751.7 | 167.4 | 4.49× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,866.3 | 415.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,456.5 | 1,213.0 | 4.50× faster |
| ones like | 1,024 elements | 1,365.5 | 302.9 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,571.0 | 570.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,460.5 | 545.0 | 4.51× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,546.5 | 563.5 | 4.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,463.6 | 766.1 | 4.52× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,990.0 | 1,103.5 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 570.5 | 4.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,110.4 | 2,674.7 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,605.0 | 575.0 | 4.53× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,352.0 | 519.0 | 4.53× faster |
| interp | 1,024 elements | 7,403.3 | 1,632.7 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,509.0 | 553.0 | 4.54× faster |
| linalg.det | 32 × 32 | 9,580.1 | 2,109.9 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.5 | 568.0 | 4.55× faster |
| determinant | 32 × 32 | 9,585.5 | 2,104.8 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,603.5 | 570.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,619.5 | 573.5 | 4.57× faster |
| vecdot | 3 elements | 704.9 | 154.2 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,637.5 | 575.5 | 4.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,561.5 | 557.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,455.0 | 533.5 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,206.5 | 913.0 | 4.61× faster |
| matmul | 3 elements | 761.6 | 165.1 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,387.0 | 300.0 | 4.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,037.5 | 872.6 | 4.63× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,605.7 | 2,074.6 | 4.63× faster |
| integer power | 1,024 elements, int64 | 2,389.2 | 515.1 | 4.64× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 978.0 | 210.5 | 4.65× faster |
| integer pow | 1,024 elements, int64 | 2,388.1 | 512.8 | 4.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,465.8 | 743.3 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,335.5 | 500.5 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,349.5 | 502.5 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,590.0 | 553.0 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,186.5 | 1,107.0 | 4.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,359.5 | 290.0 | 4.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,333.0 | 284.0 | 4.69× faster |
| Output reuse: mean | 512 × 3, float64 | 11,102.0 | 2,362.7 | 4.70× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,471.5 | 1,375.0 | 4.71× faster |
| Output reuse: left shift | 8 × 3, int64 | 759.6 | 160.9 | 4.72× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 679.0 | 143.7 | 4.73× faster |
| integer operator.power | 1,024 elements, int64 | 2,415.6 | 510.7 | 4.73× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 953.2 | 201.3 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,629.5 | 554.5 | 4.74× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,245.5 | 6,165.2 | 4.74× faster |
| count nonzero | 1,024 elements | 783.5 | 164.6 | 4.76× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,524.0 | 529.0 | 4.77× faster |
| 2D vector addition | existing row, tuple as left operand | 699.0 | 146.5 | 4.77× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,046.5 | 1,267.0 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,474.5 | 517.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,263.0 | 472.5 | 4.79× faster |
| 2D vector addition | existing row, tuple as right operand | 691.2 | 144.0 | 4.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,521.0 | 525.0 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,322.0 | 483.5 | 4.80× faster |
| interp.unordered | 1,024 elements | 61,220.4 | 12,733.2 | 4.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 698.3 | 145.2 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as left operand | 696.7 | 144.8 | 4.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,307.5 | 479.0 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,339.5 | 278.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,387.0 | 495.0 | 4.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,878.5 | 1,218.0 | 4.83× faster |
| flatnonzero | 1,024 elements | 3,345.9 | 692.6 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,391.5 | 494.0 | 4.84× faster |
| outer | 3 elements | 1,680.5 | 346.3 | 4.85× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,005.0 | 207.0 | 4.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,478.8 | 716.4 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,577.0 | 530.5 | 4.86× faster |
| array split | 1,024 elements | 5,756.2 | 1,183.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,466.5 | 507.0 | 4.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 712.3 | 146.3 | 4.87× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,783.3 | 571.5 | 4.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,585.5 | 530.0 | 4.88× faster |
| Output reuse: var | 512 × 3, float64 | 27,678.6 | 5,672.7 | 4.88× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,384.5 | 1,922.6 | 4.88× faster |
| Arguments: std correction | 512 × 3, float64 | 29,207.2 | 5,980.6 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,621.5 | 536.5 | 4.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,171.5 | 853.5 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 528.5 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,738.5 | 969.0 | 4.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,707.0 | 1,371.0 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 691.5 | 141.2 | 4.90× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,615.3 | 6,043.6 | 4.90× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,274.0 | 464.0 | 4.90× faster |
| nonzero | 1,024 elements | 2,891.8 | 590.0 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,198.5 | 244.5 | 4.90× faster |
| Output reuse: stack | 512 × 3, float64 | 7,267.7 | 1,482.5 | 4.90× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 937.5 | 191.0 | 4.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 694.9 | 141.3 | 4.92× faster |
| 3D vector addition | existing row, tuple as left operand | 731.2 | 147.9 | 4.94× faster |
| prod | 1,024 elements | 5,241.9 | 1,060.2 | 4.94× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,202.0 | 243.0 | 4.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,478.5 | 500.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,742.0 | 956.5 | 4.96× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,284.0 | 459.5 | 4.97× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,858.5 | 977.0 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 732.8 | 147.2 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as left operand | 729.6 | 146.4 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,620.5 | 525.0 | 4.99× faster |
| mean | 1,024 elements | 3,987.4 | 798.0 | 5.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 683.2 | 136.7 | 5.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,044.1 | 1,007.5 | 5.01× faster |
| 3D vector addition | existing row, tuple as right operand | 728.2 | 145.3 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,489.5 | 496.5 | 5.01× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,911.0 | 1,178.5 | 5.02× faster |
| split | 1,024 elements | 6,327.4 | 1,261.5 | 5.02× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,434.0 | 485.0 | 5.02× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,640.0 | 525.5 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 726.1 | 144.4 | 5.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,737.0 | 942.0 | 5.03× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,036.5 | 206.0 | 5.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,364.3 | 3,648.3 | 5.03× faster |
| Array protocol: repr | 1,024 int64 elements | 29,580.2 | 5,873.7 | 5.04× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 942.0 | 187.0 | 5.04× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,378.5 | 472.0 | 5.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,097.1 | 1,010.0 | 5.05× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,433.0 | 481.5 | 5.05× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,573.0 | 509.0 | 5.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,561.5 | 506.5 | 5.06× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,593.0 | 512.5 | 5.06× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 936.5 | 185.0 | 5.06× faster |
| meshgrid | two 3-element vectors | 10,463.6 | 2,062.7 | 5.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,258.0 | 839.0 | 5.08× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,355.5 | 267.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,613.5 | 908.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,546.5 | 890.5 | 5.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 729.5 | 142.7 | 5.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,320.0 | 453.5 | 5.12× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,930.5 | 963.0 | 5.12× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,227.0 | 239.5 | 5.12× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,215.5 | 237.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,501.0 | 487.5 | 5.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 717.1 | 139.7 | 5.13× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,198.8 | 427.2 | 5.15× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,364.5 | 265.0 | 5.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,066.0 | 1,176.0 | 5.16× faster |
| integer operator.matmul | 3 elements, int64 | 740.3 | 143.5 | 5.16× faster |
| array split | 3 elements | 5,056.6 | 979.3 | 5.16× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,092.2 | 791.7 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,598.0 | 502.5 | 5.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,905.0 | 945.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,396.5 | 461.5 | 5.19× faster |
| zeros like: dtype=bool | 8 elements | 1,055.5 | 202.7 | 5.21× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,866.2 | 5,541.7 | 5.21× faster |
| Arguments: var correction | 512 × 3, float64 | 28,221.8 | 5,411.8 | 5.21× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,223.5 | 234.0 | 5.23× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,203.0 | 230.0 | 5.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,313.5 | 250.5 | 5.24× faster |
| split | 3 elements | 5,604.3 | 1,068.5 | 5.25× faster |
| linspace | 1,024 elements | 5,258.3 | 1,001.9 | 5.25× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,878.3 | 1,690.5 | 5.25× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,338.5 | 5,391.6 | 5.26× faster |
| searchsorted | 3 elements | 870.9 | 165.5 | 5.26× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,293.5 | 435.0 | 5.27× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,234.0 | 233.0 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,077.5 | 1,143.5 | 5.31× faster |
| arctan2 | 1,024 elements | 16,657.7 | 3,129.5 | 5.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,192.5 | 7,696.5 | 5.35× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,225.0 | 228.5 | 5.36× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,241.5 | 231.0 | 5.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,378.3 | 992.8 | 5.42× faster |
| sinh | 1,024 elements | 13,887.2 | 2,561.3 | 5.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,831.5 | 889.5 | 5.43× faster |
| Array method: mean | 1,024 elements | 2,409.2 | 443.2 | 5.44× faster |
| around | 3 elements | 962.5 | 176.5 | 5.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,254.0 | 412.5 | 5.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,653.0 | 851.0 | 5.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,340.5 | 244.5 | 5.48× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,869.5 | 887.5 | 5.49× faster |
| argmin | 3 elements | 883.0 | 160.8 | 5.49× faster |
| Array method: sum | 3 elements | 566.4 | 102.9 | 5.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,774.5 | 503.7 | 5.51× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,129.1 | 748.2 | 5.52× faster |
| zeros like: dtype=float | 8 elements | 1,060.1 | 191.7 | 5.53× faster |
| zeros like: dtype=bool | 512 elements | 1,114.8 | 201.1 | 5.54× faster |
| in-place bitwise or | 3 elements | 868.0 | 155.5 | 5.58× faster |
| Arguments: interp period | 8 elements | 9,327.6 | 1,670.8 | 5.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,536.0 | 4,752.5 | 5.58× faster |
| zeros like: dtype=int | 8 elements | 1,061.2 | 189.0 | 5.61× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,311.0 | 233.2 | 5.62× faster |
| array | 1,024 elements | 30,163.1 | 5,356.4 | 5.63× faster |
| in-place right shift | 3 elements | 898.5 | 159.0 | 5.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,775.0 | 4,725.0 | 5.67× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,771.4 | 836.4 | 5.70× faster |
| Array method: all | 3 elements | 985.5 | 172.6 | 5.71× faster |
| argsort | 3 elements, non-monotonic | 1,156.2 | 202.2 | 5.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,404.0 | 419.4 | 5.73× faster |
| zeros like: dtype=int | 512 elements | 1,279.4 | 222.5 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,428.0 | 1,110.0 | 5.79× faster |
| in-place left shift | 3 elements | 915.0 | 158.0 | 5.79× faster |
| operator.matmul | 3 elements | 755.1 | 130.3 | 5.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,312.7 | 570.1 | 5.81× faster |
| argmax | 3 elements | 877.1 | 150.7 | 5.82× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,707.5 | 3,897.7 | 5.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,967.0 | 851.5 | 5.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,410.5 | 1,096.5 | 5.85× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 42,179.0 | 7,177.5 | 5.88× faster |
| zeros like: dtype=float | 512 elements | 1,289.5 | 218.9 | 5.89× faster |
| inner | 3 elements | 728.4 | 122.1 | 5.97× faster |
| interp.periodic | 3 elements | 9,032.6 | 1,507.8 | 5.99× faster |
| in-place bitwise xor | 3 elements | 836.0 | 139.0 | 6.01× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 68,188.4 | 11,318.0 | 6.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,639.2 | 437.0 | 6.04× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,629.3 | 435.1 | 6.04× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,009.2 | 828.5 | 6.05× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,664.0 | 605.0 | 6.06× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,932.9 | 11,362.3 | 6.07× faster |
| isclose | 1,024 elements | 17,373.0 | 2,854.6 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,254.5 | 1,355.0 | 6.09× faster |
| Output reuse: sinh | 512 × 3, float64 | 22,006.3 | 3,611.1 | 6.09× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,978.4 | 483.4 | 6.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,367.0 | 1,355.0 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,160.5 | 1,321.0 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,357.5 | 1,344.5 | 6.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 7,964.5 | 1,281.0 | 6.22× faster |
| hstack | 3 elements | 1,193.3 | 191.8 | 6.22× faster |
| sum | 1,024 elements | 1,578.3 | 253.4 | 6.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,187.1 | 350.5 | 6.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,676.5 | 588.5 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,389.0 | 1,328.0 | 6.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,391.0 | 376.5 | 6.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,049.2 | 637.6 | 6.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,983.0 | 1,098.0 | 6.36× faster |
| in-place bitwise and | 3 elements | 892.0 | 139.5 | 6.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,484.4 | 9,602.2 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,255.5 | 1,287.0 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,975.5 | 1,086.5 | 6.42× faster |
| 2D vector cross product | pre-existing rows | 444.6 | 69.2 | 6.42× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,149.7 | 956.5 | 6.43× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,620.9 | 407.6 | 6.43× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,671.7 | 1,348.5 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,636.0 | 1,336.0 | 6.46× faster |
| Output reuse: take | 512 × 3, float64 | 3,615.7 | 555.8 | 6.51× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,606.9 | 1,928.9 | 6.54× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,837.3 | 5,615.7 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,616.0 | 551.0 | 6.56× faster |
| ones like | 3 elements | 1,069.0 | 162.0 | 6.60× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,795.1 | 272.0 | 6.60× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,106.5 | 769.2 | 6.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,233.5 | 336.0 | 6.65× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,952.1 | 9,537.1 | 6.71× faster |
| zeros like | 1,024 elements | 1,236.3 | 182.6 | 6.77× faster |
| Array method: mean | 3 elements | 2,014.5 | 297.4 | 6.77× faster |
| Output reuse: all | 512 × 3, float64 | 8,390.7 | 1,235.7 | 6.79× faster |
| tile | 1,024 elements | 2,919.9 | 429.2 | 6.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,227.5 | 620.2 | 6.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,229.8 | 618.3 | 6.84× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,617.5 | 528.3 | 6.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,449.0 | 356.0 | 6.88× faster |
| std | 1,024 elements | 10,810.4 | 1,559.4 | 6.93× faster |
| Output reuse: sum | 8 × 3, float64 | 1,862.7 | 268.6 | 6.93× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,794.5 | 3,852.0 | 6.96× faster |
| Output reuse: all | 8 × 3, float64 | 1,876.2 | 269.4 | 6.96× faster |
| cumsum | 3 elements | 1,283.0 | 183.6 | 6.99× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,613.5 | 2,510.5 | 7.02× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,850.0 | 406.0 | 7.02× faster |
| round | 3 elements | 932.5 | 132.8 | 7.02× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,469.0 | 350.5 | 7.04× faster |
| isneginf | 3 elements | 1,210.7 | 171.2 | 7.07× faster |
| ravel multi index | 1,024 elements | 5,988.8 | 844.5 | 7.09× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,404.5 | 337.0 | 7.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,891.5 | 405.0 | 7.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,423.5 | 199.2 | 7.15× faster |
| indices | 2 × 2 | 2,274.4 | 316.0 | 7.20× faster |
| ones | 3 elements | 804.6 | 109.8 | 7.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,198.0 | 572.2 | 7.34× faster |
| Output reuse: amin | 512 × 3, float64 | 18,937.1 | 2,576.6 | 7.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,798.6 | 244.3 | 7.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,618.0 | 354.5 | 7.39× faster |
| random.uniform | 3 elements | 1,628.1 | 219.2 | 7.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,340.0 | 314.5 | 7.44× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,659.7 | 4,254.7 | 7.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,939.0 | 394.5 | 7.45× faster |
| Output reuse: take | 8 × 3, float64 | 1,546.3 | 206.4 | 7.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,406.0 | 320.5 | 7.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,551.5 | 1,538.5 | 7.51× faster |
| nansum | 1,024 elements, finite/NaN | 8,642.8 | 1,149.4 | 7.52× faster |
| Arguments: unique options | 512 elements | 31,313.6 | 4,158.6 | 7.53× faster |
| Output reuse: prod | 8 × 3, float64 | 1,823.3 | 242.0 | 7.53× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,816.7 | 2,626.0 | 7.55× faster |
| diagflat | 32 elements | 4,300.8 | 569.1 | 7.56× faster |
| Output reuse: amin | 8 × 3, float64 | 2,079.3 | 273.9 | 7.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,318.0 | 303.5 | 7.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,338.5 | 305.0 | 7.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,675.5 | 347.5 | 7.70× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,676.5 | 217.1 | 7.72× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,974.8 | 2,583.7 | 7.73× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,505.5 | 2,769.5 | 7.77× faster |
| dot | 3 elements | 543.0 | 69.7 | 7.79× faster |
| 2D vector dot product | pre-existing rows | 541.5 | 69.3 | 7.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.5 | 320.0 | 7.81× faster |
| 3D vector dot product | pre-existing rows | 541.9 | 69.3 | 7.82× faster |
| clip | 3 elements | 1,748.0 | 223.4 | 7.82× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,655.2 | 211.1 | 7.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,715.9 | 600.0 | 7.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,601.0 | 328.5 | 7.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,489.0 | 312.5 | 7.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,290.0 | 287.0 | 7.98× faster |
| Output reuse: amax | 8 × 3, float64 | 2,106.9 | 262.8 | 8.02× faster |
| zeros like | 3 elements | 947.8 | 118.2 | 8.02× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,271.5 | 283.0 | 8.03× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,374.8 | 170.5 | 8.06× faster |
| unique: return index | 8 elements | 4,594.0 | 568.3 | 8.08× faster |
| Output reuse: any | 8 × 3, float64 | 1,896.5 | 233.5 | 8.12× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,837.1 | 594.2 | 8.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,747.1 | 576.3 | 8.24× faster |
| Output reuse: amax | 512 × 3, float64 | 18,882.2 | 2,285.4 | 8.26× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,233.4 | 148.9 | 8.28× faster |
| diagflat | 3 elements | 3,805.3 | 459.3 | 8.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,421.5 | 291.0 | 8.32× faster |
| linspace: dtype=int64 | 8 samples | 5,456.5 | 655.5 | 8.32× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,376.1 | 2,433.9 | 8.37× faster |
| ptp | 3 elements | 5,357.4 | 639.4 | 8.38× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,634.3 | 195.0 | 8.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,978.0 | 473.0 | 8.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,585.5 | 1,851.0 | 8.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,011.0 | 467.5 | 8.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,080.5 | 3,299.5 | 8.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,389.0 | 1,737.5 | 8.86× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,464.3 | 614.4 | 8.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,134.8 | 2,261.6 | 8.90× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,800.1 | 200.8 | 8.96× faster |
| 3D vector squared length | pre-existing rows | 585.5 | 65.3 | 8.97× faster |
| cumprod | 3 elements | 1,241.5 | 138.0 | 9.00× faster |
| determinant | 3 × 3 | 2,372.6 | 263.5 | 9.00× faster |
| 2D vector squared length | pre-existing rows | 587.3 | 65.2 | 9.01× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,744.9 | 525.0 | 9.04× faster |
| linalg.det | 3 × 3 | 2,383.1 | 263.6 | 9.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,414.4 | 2,146.2 | 9.05× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,943.7 | 982.4 | 9.10× faster |
| squared length | 3 elements | 594.9 | 65.3 | 9.11× faster |
| isposinf | 3 elements | 1,566.2 | 171.7 | 9.12× faster |
| linspace: dtype=float64 | 8 samples | 4,738.1 | 518.0 | 9.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,933.8 | 2,159.9 | 9.23× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,734.8 | 187.8 | 9.24× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,188.5 | 3,037.5 | 9.28× faster |
| linspace: dtype=bool | 8 samples | 5,170.1 | 547.8 | 9.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,260.5 | 447.5 | 9.52× faster |
| Output reuse: prod | 512 × 3, float64 | 8,578.7 | 897.0 | 9.56× faster |
| linspace: endpoint=False | 8 samples | 3,871.7 | 395.8 | 9.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,057.3 | 907.2 | 9.98× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,779.1 | 176.7 | 10.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,347.0 | 5,918.1 | 10.20× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,471.2 | 5,876.5 | 10.29× faster |
| linspace: retstep=True | 8 samples | 4,332.8 | 417.7 | 10.37× faster |
| allclose | 1,024 elements | 19,347.6 | 1,865.1 | 10.37× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,593.8 | 152.6 | 10.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,988.9 | 189.6 | 10.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,128.9 | 5,934.2 | 10.64× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,375.9 | 5,941.1 | 10.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,763.6 | 5,866.8 | 10.70× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,717.7 | 346.4 | 10.73× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,946.0 | 273.4 | 10.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,921.1 | 271.0 | 10.78× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,739.7 | 342.7 | 10.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,819.5 | 258.3 | 10.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,668.3 | 5,903.2 | 10.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,871.7 | 5,896.8 | 11.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,057.0 | 1,087.0 | 11.09× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,309.2 | 567.6 | 11.12× faster |
| any | 3 elements | 2,403.8 | 216.0 | 11.13× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,067.3 | 5,665.8 | 11.13× faster |
| unravel index | 1,024 elements | 15,413.5 | 1,368.9 | 11.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,406.0 | 1,087.5 | 11.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,245.0 | 1,070.0 | 11.44× faster |
| nansum | 3 elements, finite/NaN | 8,410.8 | 727.8 | 11.56× faster |
| sum | 3 elements | 1,291.9 | 111.5 | 11.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,331.0 | 1,312.0 | 11.69× faster |
| amax | 3 elements | 1,258.6 | 107.5 | 11.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,343.5 | 1,302.5 | 11.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 66,318.4 | 5,617.0 | 11.81× faster |
| prod | 3 elements | 3,759.0 | 317.7 | 11.83× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,979.5 | 2,364.5 | 11.83× faster |
| amin | 3 elements | 1,271.5 | 107.1 | 11.87× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,129.0 | 2,196.0 | 11.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,149.5 | 1,019.0 | 11.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,539.0 | 5,670.6 | 12.09× faster |
| roll | 1,024 elements | 6,550.3 | 537.1 | 12.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,131.5 | 1,069.5 | 12.28× faster |
| tile | 3 elements | 2,367.4 | 191.3 | 12.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,222.0 | 1,055.5 | 12.53× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 70,475.3 | 5,623.5 | 12.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,743.0 | 1,241.9 | 12.68× faster |
| integer remainder | 1,024 elements, int64 | 8,379.9 | 658.8 | 12.72× faster |
| integer mod | 1,024 elements, int64 | 8,397.9 | 659.6 | 12.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 75,725.0 | 5,852.3 | 12.94× faster |
| argwhere | 3 elements | 1,901.1 | 146.1 | 13.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,165.5 | 1,007.5 | 13.07× faster |
| unique: axis=0, return counts | 512 × 2 | 197,574.5 | 15,015.5 | 13.16× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,513.4 | 645.6 | 13.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,181.0 | 991.0 | 13.30× faster |
| 3D vector length (norm) | pre-existing rows | 1,047.4 | 78.6 | 13.33× faster |
| Output reuse: any | 512 × 3, float64 | 7,589.5 | 567.5 | 13.37× faster |
| linalg.norm | 3 elements | 1,067.5 | 78.5 | 13.60× faster |
| 2D vector length (norm) | pre-existing rows | 1,066.5 | 77.3 | 13.80× faster |
| Output reuse: mean | 8 × 3, float64 | 3,786.4 | 274.1 | 13.81× faster |
| all | 3 elements | 1,667.7 | 120.4 | 13.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,869.0 | 350.0 | 13.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,002.5 | 1,071.0 | 14.01× faster |
| 3D vector distance | pre-existing rows | 1,591.8 | 113.5 | 14.02× faster |
| 2D vector distance | pre-existing rows | 1,583.5 | 112.9 | 14.03× faster |
| random.seed | seed value | 1,371.1 | 97.7 | 14.03× faster |
| 2D vector squared distance | pre-existing rows | 1,020.6 | 72.7 | 14.04× faster |
| 3D vector squared distance | pre-existing rows | 1,028.5 | 73.0 | 14.09× faster |
| unique: axis=0, return index | 512 × 2 | 210,328.9 | 14,916.5 | 14.10× faster |
| squared distance | 3 elements | 1,033.0 | 72.8 | 14.19× faster |
| distance | 3 elements | 1,619.0 | 113.8 | 14.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,424.0 | 1,062.5 | 14.52× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,399.9 | 163.5 | 14.68× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 278,154.5 | 18,913.9 | 14.71× faster |
| random.randint | 3 elements | 4,074.0 | 272.9 | 14.93× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,915.4 | 15,368.3 | 14.96× faster |
| normalize | 3 elements | 1,792.0 | 119.5 | 15.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,535.0 | 302.0 | 15.02× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,727.0 | 1,906.5 | 15.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,006.6 | 198.9 | 15.12× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,740.0 | 1,894.0 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,770.5 | 774.5 | 15.20× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,538.3 | 4,046.7 | 15.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,318.0 | 738.5 | 15.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,762.9 | 4,002.0 | 15.43× faster |
| 3D vector normalization | pre-existing rows | 1,845.3 | 118.2 | 15.61× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,663.9 | 3,991.9 | 15.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,872.5 | 3,976.4 | 15.81× faster |
| 2D vector normalization | pre-existing rows | 1,841.1 | 116.3 | 15.83× faster |
| linspace | 3 elements | 4,064.3 | 253.4 | 16.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,567.0 | 717.0 | 16.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,672.5 | 715.0 | 16.33× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,018.5 | 184.5 | 16.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,457.0 | 727.5 | 17.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,417.5 | 723.5 | 17.16× faster |
| Output reuse: var | 8 × 3, float64 | 9,534.5 | 554.0 | 17.21× faster |
| Output reuse: std | 8 × 3, float64 | 10,042.9 | 581.5 | 17.27× faster |
| roll | 3 elements | 6,362.4 | 367.0 | 17.34× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,572.0 | 263.0 | 17.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,680.0 | 729.0 | 17.39× faster |
| unique: return counts | 8 elements | 8,728.9 | 501.8 | 17.40× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,580.7 | 833.0 | 17.50× faster |
| unique | 1,024 elements | 10,062.7 | 569.4 | 17.67× faster |
| Arguments: unique equal nan | 8 elements | 8,537.1 | 479.8 | 17.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,717.5 | 703.0 | 18.09× faster |
| nanmax | 3 elements, finite/NaN | 2,481.5 | 136.7 | 18.15× faster |
| nanmin | 3 elements, finite/NaN | 2,512.7 | 133.6 | 18.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 60,058.9 | 3,067.7 | 19.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,979.5 | 556.5 | 19.73× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,314.5 | 1,157.5 | 21.01× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,972.0 | 1,165.5 | 21.43× faster |
| Array protocol: contains | 3 int64 elements | 1,449.8 | 67.1 | 21.61× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,070.5 | 464.2 | 21.69× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,541.2 | 803.4 | 21.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,356.5 | 513.5 | 22.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,597.0 | 471.0 | 22.50× faster |
| Arguments: var correction | 8 × 3, float64 | 9,837.4 | 436.5 | 22.54× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,745.6 | 475.3 | 22.61× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,360.0 | 538.0 | 22.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,230.5 | 488.5 | 22.99× faster |
| Arguments: unique options | 8 elements | 17,924.3 | 779.2 | 23.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,174.0 | 527.0 | 23.10× faster |
| Arguments: std correction | 8 × 3, float64 | 10,149.9 | 429.0 | 23.66× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,829.4 | 413.2 | 23.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,242.3 | 422.2 | 24.26× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,515.0 | 539.5 | 25.05× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,982.0 | 552.5 | 25.31× faster |
| unique | 3 elements | 7,110.0 | 278.5 | 25.53× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,240.5 | 2,157.5 | 26.53× faster |
| isclose | 3 elements | 13,481.0 | 504.3 | 26.73× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,507.1 | 2,129.1 | 27.01× faster |
| mean | 3 elements | 6,163.8 | 212.8 | 28.97× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 60,110.3 | 2,070.4 | 29.03× faster |
| std | 3 elements | 9,200.6 | 284.7 | 32.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,519.5 | 1,019.9 | 40.71× faster |
| unique: axis=0, return index | 8 × 2 | 31,886.3 | 780.7 | 40.84× faster |
| allclose | 3 elements | 15,469.9 | 349.5 | 44.26× faster |
| unique: axis=0, return counts | 8 × 2 | 38,591.9 | 826.9 | 46.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,791.9 | 1,066.7 | 47.62× faster |
| 3D vector cross product | pre-existing rows | 14,892.2 | 123.4 | 120.68× faster |
| cross | 3 elements | 14,987.5 | 123.3 | 121.55× faster |
| Array protocol: repr | 3 int64 elements | 19,087.8 | 102.0 | 187.14× faster |
| coplanar | 4 points | 20,517.2 | 67.4 | 304.41× faster |
| coplanar | 1,024 points | 1,137,444.1 | 2,324.9 | 489.24× faster |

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
