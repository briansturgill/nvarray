# nvarray full benchmark (x86_64, linux)

**2026-12-16 04:45 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.12× faster** · Average nvarray vs NumPy: **5.12× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 82.7 | 87.1 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 83.0 | 87.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.5 | 87.6 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.7 | 87.4 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,005.1 | 10,198.2 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.2 | 47.4 | 1.00× slower |
| Output reuse: power | 512 × 3, float64 | 25,150.3 | 24,932.7 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 48.2 | 47.0 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,434.0 | 59,510.1 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,871.6 | 66,232.9 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,695.2 | 21,326.8 | 1.06× faster |
| Array method: tolist | 1,024 elements | 13,835.6 | 12,800.6 | 1.08× faster |
| in-place mod | 1,024 elements | 9,052.5 | 8,366.5 | 1.08× faster |
| Array method: tolist | 3 elements | 125.3 | 115.7 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 217.0 | 200.3 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,723.9 | 16,276.7 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,710.7 | 2,485.8 | 1.09× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.0 | 129.3 | 1.09× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,924.0 | 3,552.7 | 1.10× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.7 | 492.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.4 | 121.5 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 139.3 | 122.2 | 1.14× faster |
| mod | 1,024 elements | 8,060.9 | 7,051.2 | 1.14× faster |
| Array method: transpose | 3 elements | 234.4 | 204.9 | 1.14× faster |
| floor divide | 1,024 elements | 9,038.6 | 7,898.6 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.6 | 121.0 | 1.15× faster |
| power | 3 elements | 424.5 | 370.4 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 139.5 | 121.7 | 1.15× faster |
| remainder | 1,024 elements | 8,108.4 | 7,060.3 | 1.15× faster |
| Output reuse: arcsin | 8 × 3, float64 | 572.1 | 497.1 | 1.15× faster |
| pow | 3 elements | 424.4 | 368.3 | 1.15× faster |
| Array method: transpose | 1,024 elements | 236.1 | 204.7 | 1.15× faster |
| trunc | 3 elements | 376.9 | 326.1 | 1.16× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 887.0 | 767.0 | 1.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,751.5 | 1,503.0 | 1.17× faster |
| Array method: reshape | 1,024 elements | 208.2 | 178.6 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 292.6 | 250.7 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.3 | 151.3 | 1.17× faster |
| fmin.different | 1,024 elements | 696.9 | 591.9 | 1.18× faster |
| isnan | 1,024 elements | 564.1 | 472.8 | 1.19× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 896.5 | 747.5 | 1.20× faster |
| fmax | 1,024 elements | 763.2 | 635.2 | 1.20× faster |
| fmin | 1,024 elements | 762.2 | 627.2 | 1.22× faster |
| Array method: tobytes | 3 elements | 106.9 | 87.9 | 1.22× faster |
| remainder | 3 elements | 402.0 | 330.2 | 1.22× faster |
| mod | 3 elements | 403.0 | 328.7 | 1.23× faster |
| square | 3 elements | 377.0 | 307.3 | 1.23× faster |
| around.decimals | 1,024 elements | 3,598.3 | 2,893.0 | 1.24× faster |
| round.decimals | 1,024 elements | 3,587.4 | 2,876.6 | 1.25× faster |
| Array method: astype | 1,024 elements | 816.9 | 652.1 | 1.25× faster |
| subtract | 1,024 elements | 649.7 | 513.8 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,621.1 | 1,276.9 | 1.27× faster |
| multiply | 1,024 elements | 837.6 | 657.2 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,172.9 | 2,487.0 | 1.28× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.4 | 860.6 | 1.28× faster |
| logical not | 1,024 elements | 1,079.1 | 843.9 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,576.4 | 51,052.5 | 1.28× faster |
| floor divide | 3 elements | 400.1 | 310.9 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,299.2 | 45,204.4 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,680.8 | 9,763.1 | 1.30× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,455.2 | 1,115.2 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 435.4 | 332.0 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,671.3 | 9,621.7 | 1.32× faster |
| Array method: reshape | 3 elements | 208.0 | 157.4 | 1.32× faster |
| integer less equal | 1,024 elements, int64 | 661.0 | 499.3 | 1.32× faster |
| true divide | 1,024 elements | 951.6 | 715.5 | 1.33× faster |
| divide | 1,024 elements | 950.3 | 714.2 | 1.33× faster |
| integer maximum | 1,024 elements, int64 | 875.2 | 657.7 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 820.5 | 616.5 | 1.33× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,415.5 | 1,063.5 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,417.5 | 3,314.0 | 1.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,295.7 | 970.8 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.2 | 116.8 | 1.34× faster |
| where | 1,024 elements | 1,766.5 | 1,315.5 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.3 | 116.2 | 1.35× faster |
| integer minimum | 1,024 elements, int64 | 850.6 | 630.6 | 1.35× faster |
| isfinite | 1,024 elements | 594.8 | 435.7 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 935.0 | 683.5 | 1.37× faster |
| sign | 1,024 elements | 1,218.7 | 888.7 | 1.37× faster |
| square | 1,024 elements | 640.9 | 466.3 | 1.37× faster |
| sqrt | 1,024 elements | 1,180.3 | 857.6 | 1.38× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,581.6 | 9,080.8 | 1.39× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 949.5 | 684.5 | 1.39× faster |
| integer less | 1,024 elements, int64 | 656.4 | 468.2 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,116.9 | 795.5 | 1.40× faster |
| Array method: ravel | 1,024 elements | 140.1 | 99.7 | 1.41× faster |
| Array method: ravel | 3 elements | 140.0 | 99.4 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,650.5 | 1,171.0 | 1.41× faster |
| Output reuse: ceil | 512 × 3, float64 | 802.6 | 569.2 | 1.41× faster |
| hypot | 1,024 elements | 9,128.9 | 6,440.5 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,485.8 | 1,046.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,017.5 | 714.5 | 1.42× faster |
| integer subtract | 1,024 elements, int64 | 641.3 | 450.3 | 1.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,738.0 | 3,312.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,869.5 | 3,367.0 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,556.7 | 1,075.9 | 1.45× faster |
| frombuffer.writable | 3 elements | 247.0 | 170.5 | 1.45× faster |
| Output reuse: square | 512 × 3, float64 | 814.8 | 562.2 | 1.45× faster |
| Output reuse: sinh | 8 × 3, float64 | 740.8 | 510.2 | 1.45× faster |
| Output reuse: invert | 512 × 3, int64 | 764.5 | 525.4 | 1.46× faster |
| Output reuse: floor | 512 × 3, float64 | 835.2 | 573.3 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 974.5 | 667.0 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 249.0 | 170.4 | 1.46× faster |
| negative | 1,024 elements | 562.1 | 383.7 | 1.46× faster |
| Output reuse: square | 8 × 3, float64 | 421.5 | 287.7 | 1.47× faster |
| iterable | 3 elements | 124.4 | 84.5 | 1.47× faster |
| iterable | 1,024 elements | 125.1 | 84.8 | 1.48× faster |
| Output reuse: trunc | 8 × 3, float64 | 423.5 | 286.4 | 1.48× faster |
| float64 | scalar 1,024 | 134.5 | 90.9 | 1.48× faster |
| ceil | 1,024 elements | 627.4 | 424.0 | 1.48× faster |
| float64 | scalar 3 | 134.2 | 90.4 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 994.9 | 669.0 | 1.49× faster |
| atleast 1d | 1,024 elements | 242.8 | 163.2 | 1.49× faster |
| atleast 1d | 3 elements | 243.1 | 162.6 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 397.8 | 265.8 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 562.6 | 372.9 | 1.51× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,304.5 | 863.5 | 1.51× faster |
| zeros | 3 elements | 178.3 | 117.8 | 1.51× faster |
| floor | 1,024 elements | 636.5 | 418.5 | 1.52× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,127.0 | 740.0 | 1.52× faster |
| add | 1,024 elements | 755.6 | 490.9 | 1.54× faster |
| Output reuse: cos | 8 × 3, float64 | 567.7 | 367.5 | 1.54× faster |
| normalize | 1,024 elements | 2,685.6 | 1,737.6 | 1.55× faster |
| integer operator.add | 1,024 elements, int64 | 750.2 | 485.2 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,526.5 | 3,573.6 | 1.55× faster |
| sqrt out | 512 elements | 813.8 | 526.0 | 1.55× faster |
| Output reuse: power | 8 × 3, float64 | 1,063.3 | 686.6 | 1.55× faster |
| concatenate | 1,024 elements | 1,001.2 | 646.5 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 469.7 | 301.3 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 824.3 | 527.5 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 471.5 | 301.2 | 1.57× faster |
| integer divide | 1,024 elements, int64 | 2,438.5 | 1,548.2 | 1.58× faster |
| integer true divide | 1,024 elements, int64 | 2,443.4 | 1,550.5 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 579.8 | 367.9 | 1.58× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,474.5 | 933.5 | 1.58× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,863.0 | 1,174.5 | 1.59× faster |
| Output reuse: floor divide | 8 × 3, float64 | 874.3 | 550.8 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 890.8 | 556.0 | 1.60× faster |
| empty | 3 elements | 175.8 | 109.7 | 1.60× faster |
| where(condition): 1d | 8 elements | 381.0 | 237.5 | 1.60× faster |
| flip | 3 elements | 417.7 | 260.1 | 1.61× faster |
| integer operator.subtract | 1,024 elements, int64 | 717.2 | 446.5 | 1.61× faster |
| integer add | 1,024 elements, int64 | 638.7 | 397.5 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,464.2 | 1,532.6 | 1.61× faster |
| flip | 1,024 elements | 416.8 | 258.1 | 1.61× faster |
| repeat | 1,024 elements | 2,841.6 | 1,754.0 | 1.62× faster |
| Output reuse: sin | 8 × 3, float64 | 577.8 | 353.6 | 1.63× faster |
| trunc | 1,024 elements | 646.1 | 391.4 | 1.65× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,342.5 | 1,414.5 | 1.66× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,441.6 | 2,075.6 | 1.66× faster |
| log | 1,024 elements | 6,082.5 | 3,659.0 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,853.9 | 5,306.3 | 1.67× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 385.9 | 230.5 | 1.67× faster |
| greater | 1,024 elements | 541.5 | 323.0 | 1.68× faster |
| zeros | 1,024 elements | 329.8 | 195.4 | 1.69× faster |
| in-place floor divide | 1,024 elements | 2,013.5 | 1,189.0 | 1.69× faster |
| Arguments: empty like shape | 512 × 3, float64 | 449.7 | 265.3 | 1.70× faster |
| logical or | 1,024 elements | 1,634.3 | 964.0 | 1.70× faster |
| random.rand | 1,024 elements | 6,194.3 | 3,652.4 | 1.70× faster |
| diagonal | 1 × 3 | 618.8 | 363.9 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,176.5 | 10,086.0 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,331.0 | 781.5 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,230.5 | 1,308.1 | 1.71× faster |
| ndim | 3 elements | 181.2 | 105.9 | 1.71× faster |
| Output reuse: isnan | 512 × 3, float64 | 668.8 | 390.7 | 1.71× faster |
| ndim | 1,024 elements | 181.9 | 106.0 | 1.72× faster |
| nvarray | 3 elements | 178.4 | 103.9 | 1.72× faster |
| in-place power | 1,024 elements | 809.0 | 470.0 | 1.72× faster |
| Output reuse: remainder | 8 × 3, float64 | 855.6 | 496.7 | 1.72× faster |
| not equal | 1,024 elements | 539.8 | 313.3 | 1.72× faster |
| var | 1,024 elements | 10,548.7 | 6,113.9 | 1.73× faster |
| equal | 1,024 elements | 544.5 | 314.9 | 1.73× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 953.5 | 548.5 | 1.74× faster |
| add | 3 elements | 379.0 | 217.9 | 1.74× faster |
| exp | 1,024 elements | 5,992.8 | 3,441.7 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 8,697.6 | 4,972.6 | 1.75× faster |
| signbit | 1,024 elements | 532.4 | 303.9 | 1.75× faster |
| Array protocol: unpickle | 3 int64 elements | 2,840.0 | 1,617.4 | 1.76× faster |
| isinf | 1,024 elements | 602.0 | 342.3 | 1.76× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,294.1 | 734.9 | 1.76× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,928.5 | 9,602.5 | 1.76× faster |
| Output reuse: add | 512 × 3, float64 | 989.8 | 561.1 | 1.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,243.0 | 704.5 | 1.76× faster |
| greater equal | 1,024 elements | 558.4 | 316.2 | 1.77× faster |
| Output reuse: log | 8 × 3, float64 | 540.9 | 306.2 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 436.7 | 247.2 | 1.77× faster |
| empty | 1,024 elements | 226.0 | 127.9 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,149.3 | 650.4 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 737.0 | 416.8 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 445.7 | 251.6 | 1.77× faster |
| diagonal | 32 × 32 | 620.2 | 350.1 | 1.77× faster |
| Output reuse: trunc | 512 × 3, float64 | 796.2 | 449.3 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 2,592.1 | 1,459.9 | 1.78× faster |
| multiply | 3 elements | 378.9 | 213.0 | 1.78× faster |
| arcsinh | 3 elements | 403.5 | 226.8 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,021.0 | 2,820.0 | 1.78× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,847.7 | 2,160.8 | 1.78× faster |
| size | 3 elements | 217.1 | 121.9 | 1.78× faster |
| empty like | 3 elements | 280.4 | 157.3 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,395.5 | 1,901.5 | 1.79× faster |
| array | 3 elements | 329.3 | 183.8 | 1.79× faster |
| size | 1,024 elements | 218.0 | 121.3 | 1.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 918.3 | 510.9 | 1.80× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,017.3 | 565.5 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,248.5 | 692.0 | 1.80× faster |
| less | 1,024 elements | 567.8 | 314.2 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,065.5 | 2,799.0 | 1.81× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,627.0 | 899.0 | 1.81× faster |
| var | 3 elements | 8,650.9 | 4,775.5 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,687.5 | 3,128.5 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,637.5 | 900.0 | 1.82× faster |
| Array method: min | 1,024 elements | 759.9 | 417.2 | 1.82× faster |
| fmin | 3 elements | 429.3 | 235.3 | 1.82× faster |
| fmax | 3 elements | 429.5 | 235.4 | 1.82× faster |
| integer operator.negative | 1,024 elements, int64 | 585.7 | 320.9 | 1.83× faster |
| less equal | 1,024 elements | 580.8 | 318.2 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,015.0 | 556.0 | 1.83× faster |
| bincount | 3 elements | 352.9 | 193.2 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,995.5 | 2,178.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,341.0 | 1,815.0 | 1.84× faster |
| nvarray | 1,024 elements | 302.6 | 164.2 | 1.84× faster |
| Output reuse: exp | 8 × 3, float64 | 544.4 | 294.9 | 1.85× faster |
| indices | 32 × 32 | 3,397.5 | 1,838.9 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,482.0 | 801.0 | 1.85× faster |
| subtract | 3 elements | 381.4 | 205.5 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,129.5 | 607.5 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 980.0 | 525.5 | 1.86× faster |
| fabs | 3 elements | 366.2 | 196.3 | 1.87× faster |
| atleast 2d | 1,024 elements | 469.5 | 251.3 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,692.5 | 905.5 | 1.87× faster |
| sinh | 3 elements | 402.9 | 215.5 | 1.87× faster |
| Array method: all | 1,024 elements | 1,282.0 | 685.5 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,337.5 | 1,782.5 | 1.87× faster |
| atleast 2d | 3 elements | 471.6 | 251.5 | 1.88× faster |
| searchsorted | 1,024 elements | 13,575.6 | 7,231.5 | 1.88× faster |
| log10 | 3 elements | 384.3 | 204.5 | 1.88× faster |
| arctan | 3 elements | 375.5 | 199.8 | 1.88× faster |
| fromiter | 3 elements | 540.6 | 287.4 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,080.5 | 11,182.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,998.5 | 2,648.5 | 1.89× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,555.5 | 9,299.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,714.5 | 908.0 | 1.89× faster |
| invert | 1,024 elements | 582.8 | 308.3 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,263.0 | 1,194.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,554.0 | 2,403.0 | 1.90× faster |
| Array method: max | 1,024 elements | 755.4 | 398.4 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,100.0 | 11,125.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,165.5 | 11,679.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,507.5 | 794.0 | 1.90× faster |
| Output reuse: signbit | 512 × 3, float64 | 634.9 | 333.9 | 1.90× faster |
| squeeze | 1 × 16 × 64 | 282.8 | 148.7 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,212.5 | 11,146.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,453.0 | 762.5 | 1.91× faster |
| where(condition): 2d | 8 × 2 | 668.7 | 350.8 | 1.91× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,665.8 | 2,436.2 | 1.92× faster |
| Arguments: bincount weights | 8 elements | 533.3 | 278.0 | 1.92× faster |
| operator.divmod | 3 elements | 981.5 | 510.9 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,410.5 | 11,664.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,463.0 | 761.0 | 1.92× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,016.7 | 1,049.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,295.0 | 1,193.5 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,977.5 | 11,428.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,053.5 | 2,623.5 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,576.5 | 818.0 | 1.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,069.2 | 13,518.9 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,181.0 | 11,483.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,981.5 | 11,892.5 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,961.5 | 11,878.0 | 1.93× faster |
| arcsin | 3 elements | 388.8 | 201.1 | 1.93× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,476.5 | 762.0 | 1.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,245.8 | 13,534.1 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,529.0 | 787.0 | 1.94× faster |
| Output reuse: isinf | 512 × 3, float64 | 697.2 | 358.3 | 1.95× faster |
| Array method: copy | 3 elements | 259.1 | 132.9 | 1.95× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,865.5 | 1,982.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,264.5 | 11,414.5 | 1.95× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,099.5 | 563.5 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,825.5 | 1,447.0 | 1.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,804.8 | 13,716.8 | 1.95× faster |
| integer greater | 1,024 elements, int64 | 658.9 | 337.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,436.5 | 10,961.0 | 1.96× faster |
| log1p | 3 elements | 382.0 | 195.1 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,279.0 | 4,738.0 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,254.5 | 640.0 | 1.96× faster |
| fmin.different | 3 elements | 388.0 | 197.8 | 1.96× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 727.5 | 370.5 | 1.96× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,337.4 | 1,189.1 | 1.97× faster |
| expm1 | 3 elements | 377.9 | 192.2 | 1.97× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,175.0 | 597.5 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,738.5 | 3,424.5 | 1.97× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,385.0 | 703.5 | 1.97× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 733.0 | 372.0 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,708.5 | 2,385.5 | 1.97× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,939.0 | 1,995.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,523.0 | 11,395.5 | 1.98× faster |
| integer operator.invert | 1,024 elements, int64 | 564.9 | 285.5 | 1.98× faster |
| empty like | 1,024 elements | 312.9 | 158.1 | 1.98× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,479.5 | 747.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,604.5 | 4,850.5 | 1.98× faster |
| bitwise invert | 1,024 elements | 579.1 | 291.8 | 1.98× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,587.0 | 799.5 | 1.98× faster |
| logical xor | 3 elements | 379.2 | 191.0 | 1.99× faster |
| rint | 3 elements | 369.9 | 186.2 | 1.99× faster |
| column stack | 1,024 elements | 2,654.2 | 1,335.3 | 1.99× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,581.5 | 795.0 | 1.99× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,418.5 | 713.0 | 1.99× faster |
| 3D vector addition | pre-existing rows | 407.6 | 204.7 | 1.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,783.5 | 3,404.5 | 1.99× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.7 | 361.7 | 1.99× faster |
| Array method: flatten | 3 elements | 265.8 | 133.3 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 408.8 | 204.9 | 2.00× faster |
| rint | 1,024 elements | 667.8 | 334.6 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,674.0 | 2,341.0 | 2.00× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,395.1 | 2,701.7 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,277.0 | 2,642.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 421.5 | 211.0 | 2.00× faster |
| degrees | 3 elements | 335.7 | 167.9 | 2.00× faster |
| 2D vector addition | pre-existing rows | 406.9 | 203.5 | 2.00× faster |
| bitwise not | 1,024 elements | 584.8 | 291.9 | 2.00× faster |
| Output reuse: log1p | 8 × 3, float64 | 596.0 | 297.3 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 408.6 | 203.8 | 2.00× faster |
| log | 3 elements | 374.4 | 186.6 | 2.01× faster |
| abs | 1,024 elements | 604.0 | 300.7 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,519.5 | 755.5 | 2.01× faster |
| Arguments: fromiter count | 8 Python integers | 727.5 | 361.4 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,852.5 | 10,853.0 | 2.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,685.2 | 13,745.5 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,105.5 | 2,036.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,220.5 | 1,597.5 | 2.02× faster |
| Output reuse: log2 | 8 × 3, float64 | 572.0 | 283.7 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,720.5 | 2,341.0 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 682.4 | 337.2 | 2.02× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,269.1 | 1,121.2 | 2.02× faster |
| rad2deg | 3 elements | 337.1 | 166.5 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,270.5 | 2,602.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,248.5 | 10,983.5 | 2.03× faster |
| integer add | 3 elements, int64 | 372.7 | 183.6 | 2.03× faster |
| deg2rad | 3 elements | 334.9 | 164.9 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,019.7 | 501.7 | 2.03× faster |
| log2 | 3 elements | 378.3 | 186.1 | 2.03× faster |
| arctan2 | 3 elements | 410.3 | 201.8 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,132.5 | 2,032.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,886.5 | 3,383.0 | 2.04× faster |
| Output reuse: rint | 512 × 3, float64 | 780.3 | 383.3 | 2.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,864.5 | 5,822.9 | 2.04× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,401.5 | 687.5 | 2.04× faster |
| Array method: copy | 1,024 elements | 410.0 | 201.1 | 2.04× faster |
| integer multiply | 3 elements, int64 | 373.3 | 182.2 | 2.05× faster |
| 3D vector subtraction | pre-existing rows | 404.3 | 197.3 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,244.5 | 1,582.5 | 2.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,529.0 | 745.0 | 2.05× faster |
| integer divmod | 3 elements, int64 | 948.8 | 462.1 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,074.5 | 4,417.0 | 2.05× faster |
| exp | 3 elements | 375.4 | 182.6 | 2.06× faster |
| cumprod | 1,024 elements | 5,251.9 | 2,552.6 | 2.06× faster |
| radians | 3 elements | 337.3 | 163.8 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,594.6 | 2,716.5 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 802.6 | 389.6 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,577.0 | 765.0 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 404.0 | 195.8 | 2.06× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 718.5 | 348.0 | 2.06× faster |
| divide | 3 elements | 366.1 | 177.3 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.5 | 1,695.0 | 2.07× faster |
| interp.periodic | 1,024 elements | 38,125.7 | 18,457.7 | 2.07× faster |
| signbit | 3 elements | 363.9 | 176.1 | 2.07× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 403.0 | 195.0 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,359.5 | 657.5 | 2.07× faster |
| true divide | 3 elements | 366.4 | 177.2 | 2.07× faster |
| logical or | 3 elements | 385.7 | 186.3 | 2.07× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,063.0 | 513.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,696.5 | 1,782.0 | 2.07× faster |
| absolute | 1,024 elements | 627.1 | 301.7 | 2.08× faster |
| random.uniform | 1,024 elements | 7,770.9 | 3,737.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,034.5 | 1,459.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,089.0 | 2,444.0 | 2.08× faster |
| frombuffer | 3 elements | 249.8 | 119.9 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,216.5 | 582.5 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,032.5 | 1,449.0 | 2.09× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,567.5 | 748.5 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,630.0 | 778.0 | 2.10× faster |
| Output reuse: expm1 | 8 × 3, float64 | 583.3 | 278.1 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,458.5 | 694.5 | 2.10× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 414.0 | 197.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,602.5 | 762.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,093.5 | 1,470.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,059.0 | 1,453.0 | 2.11× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,476.2 | 700.8 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,438.0 | 4,480.5 | 2.11× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,653.9 | 6,002.5 | 2.11× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,115.5 | 2,423.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,028.0 | 2,372.0 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,548.0 | 1,673.0 | 2.12× faster |
| integer operator.less | 1,024 elements, int64 | 686.2 | 323.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,486.0 | 2,113.5 | 2.12× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,052.0 | 966.5 | 2.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 670.5 | 315.5 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,792.5 | 843.0 | 2.13× faster |
| frombuffer | 1,024 elements | 251.7 | 118.1 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,559.5 | 2,606.5 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,957.0 | 917.5 | 2.13× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 559.1 | 262.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,235.5 | 1,983.5 | 2.14× faster |
| copy | 3 elements | 437.0 | 204.3 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,147.5 | 1,470.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,617.0 | 2,156.5 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 691.5 | 322.8 | 2.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,523.0 | 1,643.0 | 2.14× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 547.8 | 255.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,652.5 | 2,630.5 | 2.15× faster |
| pow | 1,024 elements | 16,885.6 | 7,841.8 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,289.0 | 1,527.0 | 2.15× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 454.5 | 211.0 | 2.15× faster |
| isnan | 3 elements | 378.8 | 175.8 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,197.0 | 1,483.5 | 2.16× faster |
| sin out | 8 elements | 468.0 | 217.1 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,053.5 | 1,416.0 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,340.5 | 1,546.0 | 2.16× faster |
| take | 1,024 elements | 2,291.8 | 1,060.6 | 2.16× faster |
| power | 1,024 elements | 16,886.0 | 7,810.5 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,854.5 | 1,782.5 | 2.16× faster |
| isinf | 3 elements | 379.5 | 175.4 | 2.16× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,042.6 | 481.3 | 2.17× faster |
| Array method: astype | 3 elements | 323.2 | 149.2 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,419.5 | 2,037.0 | 2.17× faster |
| isfinite | 3 elements | 379.1 | 174.7 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,457.5 | 671.6 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,651.0 | 1,680.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,159.0 | 8,350.0 | 2.17× faster |
| Array method: flatten | 1,024 elements | 445.8 | 204.8 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,710.5 | 8,595.0 | 2.18× faster |
| right shift | 3 elements | 372.5 | 171.1 | 2.18× faster |
| integer subtract | 3 elements, int64 | 372.1 | 170.9 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,349.0 | 1,996.0 | 2.18× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,444.5 | 662.9 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 703.3 | 322.6 | 2.18× faster |
| integer equal | 1,024 elements, int64 | 589.4 | 270.2 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,394.5 | 8,887.0 | 2.18× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 417.0 | 191.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,197.5 | 8,790.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,085.5 | 3,701.5 | 2.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 879.9 | 402.7 | 2.19× faster |
| integer remainder | 3 elements, int64 | 393.2 | 179.9 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,304.0 | 1,510.0 | 2.19× faster |
| integer mod | 3 elements, int64 | 393.0 | 179.6 | 2.19× faster |
| integer operator.less equal | 1,024 elements, int64 | 709.7 | 324.3 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,732.5 | 2,159.5 | 2.19× faster |
| arcsinh | 1,024 elements | 16,995.1 | 7,746.8 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 394.1 | 179.2 | 2.20× faster |
| Arguments: take clip | 512 × 3, float64 | 2,464.8 | 1,120.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,460.5 | 8,387.5 | 2.20× faster |
| concatenate | 3 elements | 584.8 | 265.3 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,616.5 | 2,091.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,406.0 | 1,542.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,090.5 | 22,644.5 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,394.0 | 1,531.0 | 2.22× faster |
| Output reuse: greater | 512 × 3, float64 | 890.2 | 401.5 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,031.5 | 1,813.0 | 2.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 542.5 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,388.5 | 1,520.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,418.0 | 22,612.0 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.5 | 557.5 | 2.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 636.7 | 284.5 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,404.0 | 1,520.5 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,292.0 | 577.0 | 2.24× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,116.5 | 1,390.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,854.5 | 2,164.0 | 2.24× faster |
| integer multiply | 1,024 elements, int64 | 757.4 | 337.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.5 | 1,735.5 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,378.0 | 1,503.0 | 2.25× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 862.8 | 383.6 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,829.5 | 8,352.0 | 2.25× faster |
| Output reuse: divide | 8 × 3, float64 | 681.2 | 301.9 | 2.26× faster |
| hypot | 3 elements | 385.0 | 170.6 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,337.0 | 2,364.5 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,448.5 | 2,411.0 | 2.26× faster |
| left shift | 3 elements | 378.6 | 167.4 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 771.5 | 341.0 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,231.0 | 544.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,971.5 | 870.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,833.0 | 1,249.5 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,322.0 | 1,904.5 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 4,173.4 | 1,837.5 | 2.27× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 442.0 | 194.5 | 2.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,284.5 | 565.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,608.0 | 8,179.5 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,732.5 | 1,201.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,677.0 | 8,646.5 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,011.5 | 2,202.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,546.0 | 8,143.5 | 2.28× faster |
| bitwise or | 1,024 elements | 692.7 | 304.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,771.5 | 8,674.5 | 2.28× faster |
| Arguments: interp period | 512 elements | 16,811.4 | 7,365.4 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,461.5 | 1,516.5 | 2.28× faster |
| squared distance | 1,024 elements | 1,483.5 | 649.4 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,328.5 | 1,454.5 | 2.29× faster |
| integer not equal | 1,024 elements, int64 | 630.5 | 275.5 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,672.0 | 1,603.5 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,244.0 | 543.0 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.0 | 546.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,062.5 | 2,206.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,136.5 | 7,899.5 | 2.30× faster |
| full | 1,024 elements | 968.7 | 421.8 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,533.0 | 1,966.0 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 627.5 | 271.8 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,446.0 | 625.0 | 2.31× faster |
| copy | 1,024 elements | 647.3 | 279.7 | 2.31× faster |
| integer operator.equal | 1,024 elements, int64 | 617.0 | 266.5 | 2.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.0 | 690.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,370.5 | 8,353.0 | 2.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,935.5 | 1,697.0 | 2.32× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,989.0 | 1,717.9 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,897.5 | 7,706.5 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,561.5 | 1,964.0 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 545.5 | 2.32× faster |
| integer power | 3 elements, int64 | 372.8 | 160.2 | 2.33× faster |
| bitwise and | 3 elements | 371.7 | 159.7 | 2.33× faster |
| bitwise or | 3 elements | 373.8 | 160.6 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,851.0 | 1,224.5 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 575.4 | 247.1 | 2.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,289.0 | 1,411.4 | 2.33× faster |
| bitwise and | 1,024 elements | 708.5 | 304.0 | 2.33× faster |
| integer pow | 3 elements, int64 | 372.9 | 160.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,542.0 | 11,377.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,974.0 | 2,131.0 | 2.33× faster |
| Output reuse: vecdot | 8 × 3, float64 | 970.3 | 415.2 | 2.34× faster |
| Output reuse: radians | 8 × 3, float64 | 455.4 | 194.6 | 2.34× faster |
| bitwise xor | 3 elements | 376.1 | 160.7 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,614.0 | 7,946.5 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.5 | 543.5 | 2.34× faster |
| integer operator.multiply | 3 elements, int64 | 402.0 | 171.4 | 2.35× faster |
| copysign | 3 elements | 396.0 | 168.7 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,180.0 | 7,743.5 | 2.35× faster |
| bitwise xor | 1,024 elements | 714.2 | 303.9 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,173.0 | 10,285.0 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.5 | 530.0 | 2.35× faster |
| integer operator.add | 3 elements, int64 | 403.0 | 171.2 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,393.0 | 8,235.5 | 2.35× faster |
| maximum | 1,024 elements | 664.7 | 282.1 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,880.0 | 797.5 | 2.36× faster |
| vstack | 1,024 elements | 2,342.5 | 992.5 | 2.36× faster |
| cos | 3 elements | 350.6 | 148.2 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,924.5 | 1,235.5 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.5 | 564.0 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,308.5 | 1,397.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,209.5 | 510.5 | 2.37× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,482.5 | 1,890.0 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,392.0 | 586.5 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,223.5 | 10,619.5 | 2.38× faster |
| Output reuse: add | 8 × 3, float64 | 707.7 | 297.5 | 2.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 695.7 | 292.2 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,511.0 | 634.5 | 2.38× faster |
| sin | 3 elements | 350.4 | 147.1 | 2.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,583.6 | 1,083.0 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,260.0 | 528.0 | 2.39× faster |
| tan | 3 elements | 350.2 | 146.7 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,037.5 | 10,901.5 | 2.39× faster |
| argmax | 1,024 elements | 1,217.1 | 508.7 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 679.0 | 283.5 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,723.0 | 3,220.0 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,870.5 | 7,442.0 | 2.40× faster |
| Output reuse: equal | 512 × 3, float64 | 858.6 | 357.5 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,646.5 | 11,094.5 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,614.5 | 5,247.5 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,401.5 | 583.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,747.5 | 3,222.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,257.5 | 523.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 835.0 | 347.0 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,318.5 | 547.5 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 415.6 | 172.5 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,986.5 | 10,774.0 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 683.0 | 283.0 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,479.0 | 612.5 | 2.41× faster |
| Output reuse: not equal | 512 × 3, float64 | 865.2 | 358.3 | 2.41× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,408.0 | 583.0 | 2.42× faster |
| 3D vector component-wise division | pre-existing rows | 393.7 | 163.0 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,911.0 | 1,205.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,246.5 | 1,757.5 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 745.5 | 308.5 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,986.5 | 1,235.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,355.5 | 560.5 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,879.0 | 2,017.0 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 629.2 | 260.1 | 2.42× faster |
| invert | 3 elements | 338.6 | 139.9 | 2.42× faster |
| Output reuse: less | 512 × 3, float64 | 866.3 | 357.6 | 2.42× faster |
| right shift | 1,024 elements | 757.1 | 312.5 | 2.42× faster |
| bitwise not | 3 elements | 338.5 | 139.7 | 2.42× faster |
| logical and | 3 elements | 386.7 | 159.5 | 2.42× faster |
| minimum | 1,024 elements | 687.4 | 283.5 | 2.42× faster |
| arccos | 3 elements | 347.1 | 143.1 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,089.5 | 1,684.5 | 2.43× faster |
| Output reuse: subtract | 8 × 3, float64 | 711.0 | 292.8 | 2.43× faster |
| transpose | 1 × 3 | 370.0 | 152.3 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,352.5 | 556.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,201.0 | 10,368.0 | 2.43× faster |
| integer minimum | 3 elements, int64 | 413.0 | 169.8 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,864.5 | 1,177.5 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,879.5 | 772.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 937.0 | 385.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,789.0 | 11,000.5 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,368.0 | 561.5 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,299.0 | 532.5 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,946.0 | 2,027.5 | 2.44× faster |
| integer abs | 1,024 elements, int64 | 647.0 | 265.1 | 2.44× faster |
| shape | 3 elements | 203.1 | 83.2 | 2.44× faster |
| integer operator.subtract | 3 elements, int64 | 398.6 | 163.2 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,401.5 | 573.5 | 2.44× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.0 | 551.5 | 2.44× faster |
| floor | 3 elements | 369.1 | 151.0 | 2.44× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,323.8 | 949.2 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,081.5 | 1,258.5 | 2.45× faster |
| shape | 1,024 elements | 203.2 | 82.9 | 2.45× faster |
| transpose | 16 × 64 | 374.2 | 152.6 | 2.45× faster |
| nonzero | 3 elements | 518.4 | 211.4 | 2.45× faster |
| 2D vector component-wise division | pre-existing rows | 393.1 | 160.2 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 955.0 | 389.0 | 2.46× faster |
| isscalar | 1,024 elements | 671.8 | 273.4 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,155.5 | 10,642.0 | 2.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,327.0 | 539.5 | 2.46× faster |
| bitwise invert | 3 elements | 338.7 | 137.7 | 2.46× faster |
| isscalar | 3 elements | 673.5 | 273.6 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,012.0 | 2,036.0 | 2.46× faster |
| ceil | 3 elements | 369.1 | 149.9 | 2.46× faster |
| Output reuse: less equal | 512 × 3, float64 | 878.1 | 356.2 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,172.0 | 1,692.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 626.2 | 253.7 | 2.47× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,303.2 | 527.8 | 2.47× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 941.2 | 381.1 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,125.0 | 2,074.5 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,953.5 | 1,195.5 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 395.0 | 159.7 | 2.47× faster |
| operator.right shift | 3 elements | 401.8 | 162.3 | 2.48× faster |
| unique: return counts | 512 elements | 12,327.4 | 4,978.4 | 2.48× faster |
| arctan | 1,024 elements | 6,215.4 | 2,509.9 | 2.48× faster |
| full like | 1,024 elements | 1,145.4 | 461.9 | 2.48× faster |
| operator.floordiv | 3 elements | 423.1 | 170.6 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,280.5 | 516.0 | 2.48× faster |
| integer operator.not equal | 1,024 elements, int64 | 661.2 | 266.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 877.5 | 353.0 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,001.0 | 1,609.0 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,359.0 | 546.5 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,912.0 | 1,170.0 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,328.5 | 533.5 | 2.49× faster |
| in-place right shift | 1,024 elements | 1,330.0 | 534.0 | 2.49× faster |
| sqrt out | 8 elements | 399.7 | 160.0 | 2.50× faster |
| arcsin | 1,024 elements | 6,191.6 | 2,478.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 898.5 | 359.5 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| integer equal | 3 elements, int64 | 372.1 | 148.8 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 957.5 | 382.5 | 2.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,145.3 | 856.9 | 2.50× faster |
| Output reuse: logical not | 8 × 3, float64 | 431.7 | 172.2 | 2.51× faster |
| divmod | 3 elements | 962.5 | 383.8 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,332.0 | 1,726.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,205.5 | 3,269.0 | 2.51× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,409.5 | 561.5 | 2.51× faster |
| log1p | 1,024 elements | 8,370.8 | 3,329.9 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 940.0 | 373.5 | 2.52× faster |
| copysign | 1,024 elements | 1,250.5 | 496.4 | 2.52× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,018.0 | 1,991.5 | 2.52× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 706.7 | 280.3 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,340.5 | 531.0 | 2.52× faster |
| logical not | 3 elements | 348.5 | 137.8 | 2.53× faster |
| integer less | 3 elements, int64 | 374.9 | 148.2 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,271.5 | 9,589.5 | 2.53× faster |
| not equal | 3 elements | 386.5 | 152.6 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,350.0 | 3,293.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,563.5 | 8,894.0 | 2.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 824.8 | 325.1 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,031.0 | 1,982.5 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,957.7 | 3,529.5 | 2.54× faster |
| Arguments: tobytes order | 8 × 3, float64 | 386.4 | 152.2 | 2.54× faster |
| greater | 3 elements | 388.4 | 152.9 | 2.54× faster |
| integer not equal | 3 elements, int64 | 378.3 | 148.7 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,925.5 | 1,543.0 | 2.54× faster |
| logical and | 1,024 elements | 1,633.4 | 641.4 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 960.5 | 376.5 | 2.55× faster |
| result type | 3 elements | 183.7 | 72.0 | 2.55× faster |
| integer positive | 3 elements, int64 | 341.2 | 133.7 | 2.55× faster |
| equal | 3 elements | 391.5 | 153.4 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,360.5 | 1,708.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,220.5 | 1,261.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,794.5 | 702.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,396.0 | 2,110.5 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,735.0 | 1,459.0 | 2.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,187.5 | 463.5 | 2.56× faster |
| operator.xor | 1,024 elements | 714.9 | 278.9 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,892.5 | 737.5 | 2.57× faster |
| sign | 3 elements | 350.7 | 136.6 | 2.57× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 713.9 | 277.9 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 894.0 | 348.0 | 2.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,363.5 | 530.0 | 2.57× faster |
| integer maximum | 3 elements, int64 | 420.4 | 163.4 | 2.57× faster |
| positive | 3 elements | 343.7 | 133.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.0 | 1,229.5 | 2.58× faster |
| squeeze | 1 × 3 | 277.4 | 107.6 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 954.0 | 370.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,837.0 | 9,227.5 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,383.5 | 1,696.5 | 2.58× faster |
| operator.left shift | 3 elements | 412.0 | 159.3 | 2.59× faster |
| minimum | 3 elements | 389.7 | 150.5 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,045.5 | 1,562.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,274.0 | 1,263.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,574.0 | 2,145.0 | 2.60× faster |
| integer operator.power | 3 elements, int64 | 396.5 | 152.5 | 2.60× faster |
| less | 3 elements | 393.1 | 151.1 | 2.60× faster |
| integer absolute | 3 elements, int64 | 345.3 | 132.7 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,533.0 | 9,428.0 | 2.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,194.1 | 458.8 | 2.60× faster |
| random.randint | 1,024 elements | 11,645.6 | 4,471.2 | 2.60× faster |
| maximum | 3 elements | 390.5 | 149.9 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,065.5 | 6,934.5 | 2.61× faster |
| interp.unordered | 3 elements | 809.2 | 310.6 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.5 | 526.5 | 2.61× faster |
| operator.xor | 3 elements | 405.5 | 155.5 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,402.5 | 537.5 | 2.61× faster |
| integer negative | 3 elements, int64 | 377.7 | 144.7 | 2.61× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,076.5 | 795.5 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,426.5 | 1,312.5 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,366.5 | 1,671.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,408.5 | 2,069.5 | 2.61× faster |
| logical xor | 1,024 elements | 1,596.3 | 610.6 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,365.0 | 521.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,256.5 | 9,266.0 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,477.0 | 5,145.0 | 2.62× faster |
| integer operator.bitwise or | 3 elements, int64 | 402.2 | 153.5 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,843.5 | 9,098.0 | 2.62× faster |
| log2 | 1,024 elements | 7,394.6 | 2,820.3 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,441.0 | 8,938.5 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,533.0 | 584.5 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 909.5 | 346.5 | 2.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,360.0 | 9,650.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,211.5 | 1,220.5 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,913.0 | 9,467.0 | 2.63× faster |
| frombuffer.offset | 1,024 elements | 485.0 | 184.3 | 2.63× faster |
| integer operator.bitwise and | 3 elements, int64 | 404.0 | 153.4 | 2.63× faster |
| matmul | 1,024 elements | 868.8 | 329.8 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,373.0 | 521.0 | 2.64× faster |
| frombuffer.offset | 3 elements | 484.9 | 184.0 | 2.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,178.0 | 8,023.5 | 2.64× faster |
| isposinf | 1,024 elements | 2,137.8 | 809.2 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,343.5 | 508.5 | 2.64× faster |
| unravel index | 3 elements | 858.2 | 324.8 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,925.5 | 9,052.5 | 2.64× faster |
| operator.right shift | 1,024 elements | 801.9 | 303.4 | 2.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,032.0 | 6,442.5 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,444.5 | 2,058.5 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 402.5 | 152.1 | 2.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,096.5 | 6,460.5 | 2.65× faster |
| interp | 3 elements | 803.6 | 303.3 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,008.5 | 1,509.5 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,280.5 | 482.0 | 2.66× faster |
| Output reuse: sign | 8 × 3, float64 | 440.5 | 165.7 | 2.66× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,386.5 | 521.0 | 2.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,263.4 | 3,477.6 | 2.66× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 153.7 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,355.5 | 1,257.5 | 2.67× faster |
| reshape | 1,024 elements | 741.1 | 277.3 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,419.5 | 1,278.5 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,012.0 | 1,500.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,676.5 | 2,121.5 | 2.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,855.3 | 4,804.1 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,437.0 | 537.0 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,856.2 | 4,056.4 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 902.0 | 337.0 | 2.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,392.5 | 520.0 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,434.5 | 2,026.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,573.0 | 2,448.5 | 2.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,116.5 | 7,118.5 | 2.69× faster |
| less equal | 3 elements | 409.0 | 152.2 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,659.5 | 2,105.5 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,818.5 | 1,420.0 | 2.69× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,642.5 | 982.6 | 2.69× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,053.4 | 763.0 | 2.69× faster |
| round.decimals | 3 elements | 2,341.7 | 868.0 | 2.70× faster |
| greater equal | 3 elements | 409.1 | 151.6 | 2.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,234.0 | 457.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,415.0 | 523.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,078.0 | 6,312.0 | 2.71× faster |
| Output reuse: floor | 8 × 3, float64 | 422.9 | 156.3 | 2.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,788.5 | 6,943.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,426.0 | 526.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,494.0 | 2,025.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 357.7 | 131.8 | 2.71× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,004.3 | 737.2 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,420.5 | 1,257.5 | 2.72× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,189.6 | 1,906.7 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 17,192.5 | 6,312.5 | 2.72× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,444.5 | 530.0 | 2.73× faster |
| column stack | 3 elements | 1,628.3 | 597.2 | 2.73× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.9 | 150.7 | 2.73× faster |
| around.decimals | 3 elements | 2,373.8 | 870.6 | 2.73× faster |
| sqrt | 3 elements | 336.6 | 123.4 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,807.0 | 2,128.5 | 2.73× faster |
| in-place mod | 3 elements | 917.0 | 335.5 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,171.5 | 428.0 | 2.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,577.5 | 6,777.5 | 2.74× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,475.0 | 538.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,346.5 | 1,220.5 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,778.0 | 1,377.0 | 2.74× faster |
| Output reuse: sign | 512 × 3, float64 | 1,658.6 | 604.5 | 2.74× faster |
| result type | 1,024 elements | 196.7 | 71.6 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,387.5 | 505.0 | 2.75× faster |
| arange | 3 elements | 362.8 | 131.8 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,197.0 | 434.5 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,831.5 | 2,116.5 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,695.5 | 1,340.0 | 2.76× faster |
| integer operator.negative | 3 elements, int64 | 362.6 | 131.3 | 2.76× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,026.6 | 4,711.7 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,099.0 | 1,482.5 | 2.76× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 686.0 | 248.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,295.5 | 2,997.0 | 2.77× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,559.8 | 3,449.5 | 2.77× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,978.0 | 6,846.5 | 2.77× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,587.7 | 571.9 | 2.78× faster |
| Output reuse: hypot | 8 × 3, float64 | 834.8 | 300.7 | 2.78× faster |
| arccos | 1,024 elements | 6,357.0 | 2,289.4 | 2.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,334.5 | 480.0 | 2.78× faster |
| dot | 1,024 elements | 646.9 | 232.4 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,188.5 | 426.5 | 2.79× faster |
| fliplr | 1,024 elements | 344.8 | 123.7 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,392.5 | 499.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,606.0 | 1,292.0 | 2.79× faster |
| Output reuse: invert | 8 × 3, int64 | 412.2 | 147.6 | 2.79× faster |
| integer operator.absolute | 3 elements, int64 | 358.9 | 128.5 | 2.79× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,160.1 | 1,131.3 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,147.0 | 2,916.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,468.5 | 2,315.0 | 2.79× faster |
| sort | 3 elements, non-monotonic | 802.6 | 286.7 | 2.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 657.0 | 234.5 | 2.80× faster |
| fliplr | 3 elements | 345.6 | 123.3 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 351.6 | 125.4 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,465.5 | 1,592.5 | 2.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,029.0 | 723.5 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,169.5 | 417.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 400.1 | 142.6 | 2.81× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,440.0 | 5,502.5 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,607.0 | 2,352.5 | 2.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,954.0 | 1,407.0 | 2.81× faster |
| abs | 3 elements | 352.6 | 125.4 | 2.81× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,361.0 | 484.0 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,289.5 | 458.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,535.0 | 1,256.0 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 403.0 | 143.1 | 2.82× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 662.0 | 235.0 | 2.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 417.5 | 148.1 | 2.82× faster |
| integer operator.less equal | 3 elements, int64 | 403.5 | 143.0 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 403.8 | 143.1 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,488.0 | 2,298.0 | 2.82× faster |
| absolute | 3 elements | 352.0 | 124.6 | 2.83× faster |
| 3D vector absolute value | pre-existing rows | 353.0 | 124.8 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.5 | 1,614.5 | 2.83× faster |
| integer operator.greater | 3 elements, int64 | 403.9 | 142.5 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 404.4 | 142.5 | 2.84× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,913.5 | 1,379.0 | 2.84× faster |
| diag | 3 elements | 1,045.6 | 368.3 | 2.84× faster |
| linspace: dtype=bool | 512 samples | 6,273.9 | 2,208.7 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,344.0 | 473.0 | 2.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 446.6 | 157.0 | 2.84× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,567.3 | 549.5 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,189.0 | 416.5 | 2.85× faster |
| diff | 1,024 elements | 2,339.8 | 818.1 | 2.86× faster |
| Output reuse: positive | 8 × 3, float64 | 421.4 | 147.3 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,342.0 | 469.0 | 2.86× faster |
| linspace: dtype=float64 | 512 samples | 5,667.6 | 1,979.4 | 2.86× faster |
| left shift | 1,024 elements | 687.3 | 239.7 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,437.0 | 1,546.5 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,395.0 | 486.0 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,308.0 | 4,632.5 | 2.87× faster |
| 2D vector unary plus | pre-existing rows | 366.1 | 127.4 | 2.87× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,034.0 | 5,229.0 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,192.5 | 414.5 | 2.88× faster |
| Output reuse: abs | 8 × 3, float64 | 433.0 | 150.5 | 2.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,194.5 | 414.0 | 2.89× faster |
| arange | 1,024 elements | 677.8 | 234.9 | 2.89× faster |
| Output reuse: isnan | 8 × 3, float64 | 428.7 | 148.5 | 2.89× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,600.7 | 554.3 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,435.5 | 1,535.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,475.5 | 1,547.0 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,793.5 | 2,002.5 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,697.0 | 1,969.0 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,123.5 | 1,079.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,468.0 | 507.0 | 2.90× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,843.5 | 5,118.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,816.0 | 1,313.5 | 2.91× faster |
| integer operator.positive | 3 elements, int64 | 377.8 | 129.9 | 2.91× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,198.4 | 754.4 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,332.0 | 1,486.5 | 2.91× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 729.0 | 250.0 | 2.92× faster |
| array equiv | 1,024 elements | 1,937.2 | 663.6 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.5 | 433.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,452.5 | 496.5 | 2.93× faster |
| reshape | 3 elements | 749.1 | 255.7 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.5 | 456.5 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,938.0 | 1,344.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,317.5 | 1,473.0 | 2.93× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 793.0 | 270.5 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,469.5 | 1,524.5 | 2.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,403.0 | 478.5 | 2.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 431.3 | 146.9 | 2.94× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,171.0 | 398.5 | 2.94× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,180.0 | 401.5 | 2.94× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,215.9 | 753.2 | 2.94× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 719.5 | 244.5 | 2.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 999.3 | 339.1 | 2.95× faster |
| diag | 32 elements | 1,330.5 | 451.3 | 2.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,862.0 | 5,380.0 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,462.5 | 1,512.5 | 2.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,985.0 | 1,348.5 | 2.96× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,476.8 | 2,526.0 | 2.96× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,208.0 | 408.0 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,664.5 | 1,575.0 | 2.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,887.0 | 6,036.0 | 2.96× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,465.6 | 3,193.8 | 2.96× faster |
| Arguments: index range | 512 × 3, float64 | 26,898.8 | 9,072.4 | 2.96× faster |
| linspace: dtype=int64 | 512 samples | 7,061.8 | 2,379.1 | 2.97× faster |
| Output reuse: fabs | 8 × 3, float64 | 441.4 | 148.6 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,503.5 | 1,515.5 | 2.97× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,397.5 | 470.0 | 2.97× faster |
| random.rand | 3 elements | 523.7 | 176.1 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,640.0 | 1,559.5 | 2.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,943.5 | 6,023.5 | 2.98× faster |
| Arguments: take clip | 8 × 3, float64 | 1,000.2 | 335.7 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,073.8 | 360.4 | 2.98× faster |
| array equal | 1,024 elements | 1,652.6 | 554.5 | 2.98× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,623.0 | 1,550.5 | 2.98× faster |
| isneginf | 1,024 elements | 1,745.5 | 585.4 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,287.5 | 431.5 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,463.5 | 490.0 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,841.0 | 1,285.0 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,767.0 | 1,259.5 | 2.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,489.0 | 497.5 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,485.0 | 496.0 | 2.99× faster |
| count nonzero | 3 elements | 305.8 | 102.1 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,348.5 | 450.0 | 3.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 434.7 | 145.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,637.0 | 1,546.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,340.0 | 446.5 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,873.5 | 1,290.5 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 728.0 | 242.5 | 3.00× faster |
| integer operator.not equal | 3 elements, int64 | 428.9 | 142.8 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,597.5 | 1,530.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 613.6 | 204.0 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,801.0 | 1,261.5 | 3.01× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,087.8 | 5,007.3 | 3.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,662.0 | 1,879.0 | 3.01× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,591.0 | 1,523.0 | 3.01× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,502.5 | 1,492.0 | 3.02× faster |
| vstack | 3 elements | 1,826.9 | 605.2 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,318.5 | 436.5 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,406.5 | 465.5 | 3.02× faster |
| negative | 3 elements | 375.7 | 124.2 | 3.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,492.0 | 1,815.5 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.0 | 418.0 | 3.03× faster |
| 3D vector unary plus | pre-existing rows | 384.8 | 127.1 | 3.03× faster |
| integer negative | 1,024 elements, int64 | 1,326.0 | 437.0 | 3.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.0 | 384.5 | 3.04× faster |
| ptp | 1,024 elements | 2,409.7 | 793.8 | 3.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,170.5 | 385.5 | 3.04× faster |
| Output reuse: negative | 8 × 3, float64 | 452.8 | 149.0 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,597.0 | 1,512.5 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.5 | 2,202.0 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,884.5 | 1,275.5 | 3.05× faster |
| Output reuse: clip | 8 × 3, float64 | 1,928.7 | 632.9 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,223.0 | 1,057.0 | 3.05× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,667.0 | 1,202.5 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,427.5 | 468.0 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.0 | 382.5 | 3.05× faster |
| operator.divmod | 1,024 elements | 10,192.6 | 3,334.5 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,209.0 | 395.5 | 3.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,206.0 | 394.5 | 3.06× faster |
| bool | scalar 3 | 255.9 | 83.7 | 3.06× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.5 | 381.5 | 3.06× faster |
| bool | scalar 1,024 | 255.7 | 83.6 | 3.06× faster |
| expm1 | 1,024 elements | 7,478.7 | 2,440.7 | 3.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,664.5 | 7,045.5 | 3.07× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,187.5 | 386.0 | 3.08× faster |
| integer divide | 3 elements, int64 | 884.7 | 287.5 | 3.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,862.0 | 1,255.0 | 3.08× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,552.2 | 504.4 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,208.6 | 716.5 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,703.9 | 4,441.2 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 425.5 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,180.0 | 382.0 | 3.09× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,202.5 | 389.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,785.5 | 1,224.0 | 3.09× faster |
| stack | 1,024 elements | 2,699.4 | 872.8 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,645.0 | 2,146.0 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,271.5 | 410.5 | 3.10× faster |
| integer true divide | 3 elements, int64 | 891.0 | 287.5 | 3.10× faster |
| distance | 1,024 elements | 2,167.2 | 699.2 | 3.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,714.0 | 1,518.5 | 3.10× faster |
| integer divmod | 1,024 elements, int64 | 10,215.9 | 3,290.6 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,391.5 | 448.0 | 3.11× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,615.5 | 6,315.0 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,253.5 | 403.0 | 3.11× faster |
| integer floor divide | 1,024 elements, int64 | 8,294.7 | 2,665.1 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,037.0 | 1,296.5 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,340.5 | 430.5 | 3.11× faster |
| inner | 1,024 elements | 881.2 | 282.7 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,416.5 | 6,870.0 | 3.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,030.6 | 969.9 | 3.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,728.0 | 1,192.5 | 3.13× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 383.5 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,070.0 | 1,301.0 | 3.13× faster |
| broadcast arrays | 3 elements | 1,103.1 | 352.2 | 3.13× faster |
| operator.floordiv | 1,024 elements | 8,334.7 | 2,656.2 | 3.14× faster |
| in-place floor divide | 3 elements | 1,017.0 | 324.0 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,374.5 | 437.5 | 3.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 692.6 | 220.3 | 3.14× faster |
| argmin | 1,024 elements | 1,192.2 | 378.8 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,740.5 | 1,505.5 | 3.15× faster |
| moveaxis | 1 × 3 | 2,101.3 | 667.1 | 3.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.5 | 412.0 | 3.15× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,306.5 | 414.5 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,510.5 | 1,747.5 | 3.15× faster |
| 3D vector negation | pre-existing rows | 371.6 | 117.8 | 3.15× faster |
| vecdot | 1,024 elements | 873.0 | 276.5 | 3.16× faster |
| ix  | 1,024 elements | 1,898.2 | 600.8 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,031.5 | 1,275.0 | 3.16× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,519.6 | 480.3 | 3.16× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.0 | 116.6 | 3.16× faster |
| broadcast arrays | 1,024 elements | 1,114.9 | 352.2 | 3.17× faster |
| Output reuse: radians | 512 × 3, float64 | 2,453.8 | 775.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,039.0 | 1,274.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,124.5 | 1,300.5 | 3.17× faster |
| eye | 2 × 2 | 1,035.8 | 326.3 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,017.0 | 1,264.5 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,474.5 | 463.5 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,129.5 | 1,609.0 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,395.5 | 437.5 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.5 | 402.0 | 3.19× faster |
| linspace: retstep=True | 512 samples | 5,436.3 | 1,703.7 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,235.5 | 1,324.5 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,551.0 | 1,110.0 | 3.20× faster |
| Array protocol: contains | 1,024 int64 elements | 1,827.7 | 571.3 | 3.20× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 843.0 | 263.5 | 3.20× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,042.0 | 6,570.5 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,216.0 | 379.5 | 3.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 699.1 | 217.8 | 3.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,449.5 | 6,991.0 | 3.21× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,058.4 | 641.0 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,453.0 | 5,746.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,386.5 | 5,723.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,799.0 | 1,493.0 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,416.0 | 440.5 | 3.21× faster |
| array equiv | 3 elements | 1,522.0 | 472.9 | 3.22× faster |
| all | 1,024 elements | 2,036.5 | 632.7 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,186.5 | 1,300.5 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,685.0 | 1,454.0 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.5 | 426.5 | 3.23× faster |
| squared length | 1,024 elements | 732.4 | 226.9 | 3.23× faster |
| deg2rad | 1,024 elements | 1,762.8 | 546.0 | 3.23× faster |
| Arguments: unique equal nan | 512 elements | 11,058.5 | 3,425.0 | 3.23× faster |
| moveaxis | 16 × 64 | 2,084.4 | 645.1 | 3.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,046.0 | 1,251.0 | 3.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,471.0 | 454.5 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,406.5 | 434.5 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,080.0 | 1,260.0 | 3.24× faster |
| operator.left shift | 1,024 elements | 732.1 | 226.0 | 3.24× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,045.0 | 321.5 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,886.0 | 7,041.0 | 3.25× faster |
| flatnonzero | 3 elements | 975.7 | 299.5 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,166.0 | 357.5 | 3.26× faster |
| ix  | 3 elements | 1,907.9 | 584.4 | 3.26× faster |
| cumsum | 1,024 elements | 3,827.6 | 1,172.3 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,944.5 | 1,207.5 | 3.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,923.5 | 1,505.5 | 3.27× faster |
| radians | 1,024 elements | 1,772.4 | 541.9 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,548.5 | 1,694.5 | 3.27× faster |
| array equal | 3 elements | 1,240.0 | 378.4 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,943.5 | 1,202.0 | 3.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,951.4 | 594.6 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,029.5 | 1,227.0 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,672.5 | 1,422.0 | 3.29× faster |
| integer operator.true divide | 3 elements, int64 | 902.1 | 274.5 | 3.29× faster |
| Arguments: searchsorted right | 512 elements | 988.2 | 300.6 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,241.0 | 1,290.0 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,346.5 | 409.5 | 3.29× faster |
| Array method: sum | 1,024 elements | 807.1 | 245.2 | 3.29× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,122.0 | 1,859.0 | 3.29× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,147.0 | 1,866.5 | 3.29× faster |
| nanmin | 1,024 elements, finite/NaN | 2,943.2 | 893.6 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,824.0 | 1,161.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,161.0 | 1,566.0 | 3.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,662.8 | 807.2 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.5 | 425.0 | 3.30× faster |
| log10 | 1,024 elements | 9,381.9 | 2,837.2 | 3.31× faster |
| operator.matmul | 1,024 elements | 981.5 | 296.6 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,098.0 | 1,539.0 | 3.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,372.0 | 414.0 | 3.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.5 | 429.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,211.5 | 1,267.0 | 3.32× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,600.6 | 3,484.8 | 3.33× faster |
| Array method: prod | 1,024 elements | 1,748.6 | 524.7 | 3.33× faster |
| Output reuse: fmax | 8 × 3, float64 | 727.3 | 218.0 | 3.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,483.5 | 444.5 | 3.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,572.0 | 1,368.5 | 3.34× faster |
| 2D vector negation | pre-existing rows | 394.5 | 118.0 | 3.34× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,364.5 | 408.0 | 3.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,418.3 | 7,892.9 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,065.0 | 1,211.0 | 3.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,647.2 | 4,061.6 | 3.36× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,539.0 | 458.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,965.0 | 1,178.5 | 3.36× faster |
| integer operator.positive | 1,024 elements, int64 | 648.2 | 192.0 | 3.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,458.5 | 432.0 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 713.0 | 210.9 | 3.38× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,212.8 | 358.2 | 3.39× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,208.8 | 357.0 | 3.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,449.0 | 427.5 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,433.5 | 422.5 | 3.39× faster |
| in-place left shift | 1,024 elements | 1,201.5 | 354.0 | 3.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,731.5 | 1,393.0 | 3.40× faster |
| Output reuse: argmin | 8 × 3, float64 | 889.6 | 261.6 | 3.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,470.0 | 5,431.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,790.5 | 1,407.5 | 3.40× faster |
| diff | 3 elements | 1,765.3 | 517.0 | 3.41× faster |
| Output reuse: stack | 8 × 3, float64 | 2,243.1 | 656.6 | 3.42× faster |
| Array method: max | 3 elements | 565.3 | 165.4 | 3.42× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,263.0 | 368.5 | 3.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,898.9 | 553.8 | 3.43× faster |
| where(condition): 2d | 512 × 2 | 5,460.8 | 1,589.9 | 3.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,388.5 | 403.5 | 3.44× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,439.5 | 417.5 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 901.3 | 261.4 | 3.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,485.0 | 429.0 | 3.46× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,196.5 | 634.0 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,022.7 | 871.5 | 3.47× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,538.5 | 443.5 | 3.47× faster |
| hstack | 1,024 elements | 1,908.8 | 550.1 | 3.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,861.0 | 1,399.0 | 3.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,539.5 | 443.0 | 3.48× faster |
| Arguments: fromiter count | 512 Python integers | 10,309.9 | 2,964.5 | 3.48× faster |
| eye | 32 × 32 | 1,460.7 | 419.7 | 3.48× faster |
| in-place power | 3 elements | 480.5 | 138.0 | 3.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,627.5 | 1,328.5 | 3.48× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.0 | 405.5 | 3.48× faster |
| nanmax | 1,024 elements, finite/NaN | 2,918.2 | 837.1 | 3.49× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,065.0 | 305.5 | 3.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,052.7 | 873.8 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,749.0 | 1,358.5 | 3.50× faster |
| take | 3 elements | 876.6 | 250.6 | 3.50× faster |
| Array method: min | 3 elements | 568.3 | 162.4 | 3.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 729.5 | 207.2 | 3.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,988.0 | 1,416.0 | 3.52× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,401.2 | 397.5 | 3.53× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,288.0 | 365.0 | 3.53× faster |
| Output reuse: cos | 512 × 3, float64 | 10,737.2 | 3,041.2 | 3.53× faster |
| trace | 32 × 32 | 1,084.5 | 306.8 | 3.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,315.5 | 937.9 | 3.54× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,422.5 | 401.5 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,848.5 | 3,343.0 | 3.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,545.5 | 436.0 | 3.54× faster |
| Array method: prod | 3 elements | 702.4 | 198.1 | 3.55× faster |
| rollaxis | 16 × 64 | 616.5 | 173.8 | 3.55× faster |
| Output reuse: copysign | 8 × 3, float64 | 658.5 | 185.5 | 3.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,028.5 | 570.9 | 3.55× faster |
| Arguments: index range | 8 × 3, float64 | 2,201.7 | 619.6 | 3.55× faster |
| cross | 1,024 × 3 | 22,974.0 | 6,458.7 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,735.0 | 1,330.5 | 3.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,895.0 | 1,375.0 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,583.5 | 1,847.5 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,798.0 | 3,587.0 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,574.0 | 1,274.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,844.5 | 3,577.5 | 3.59× faster |
| rollaxis | 1 × 3 | 623.5 | 173.6 | 3.59× faster |
| degrees | 1,024 elements | 1,767.2 | 491.6 | 3.59× faster |
| sin out | 512 elements | 4,049.6 | 1,126.4 | 3.60× faster |
| rad2deg | 1,024 elements | 1,765.0 | 490.2 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,802.0 | 7,709.0 | 3.61× faster |
| sin | 1,024 elements | 6,814.6 | 1,887.5 | 3.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,017.0 | 5,532.0 | 3.62× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,614.5 | 5,971.5 | 3.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,481.0 | 409.0 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,290.5 | 3,390.0 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,158.0 | 5,281.0 | 3.63× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,075.5 | 6,075.5 | 3.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,209.9 | 332.5 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,106.5 | 3,599.5 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,808.0 | 1,868.0 | 3.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 1,278.0 | 3.65× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,441.3 | 667.7 | 3.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,693.0 | 1,282.5 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,939.5 | 1,076.0 | 3.66× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,327.1 | 908.2 | 3.66× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,487.5 | 406.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,820.5 | 1,310.5 | 3.68× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,466.2 | 398.6 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,752.5 | 1,292.0 | 3.68× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,918.6 | 521.4 | 3.68× faster |
| Output reuse: round | 512 × 3, float64 | 1,445.3 | 392.6 | 3.68× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,198.7 | 325.2 | 3.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,686.5 | 1,271.0 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,849.5 | 3,208.5 | 3.69× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,648.4 | 717.1 | 3.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,685.5 | 1,267.0 | 3.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,518.5 | 410.5 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,591.5 | 700.5 | 3.70× faster |
| stack | 3 elements | 1,884.0 | 509.2 | 3.70× faster |
| cos | 1,024 elements | 7,602.9 | 2,054.0 | 3.70× faster |
| fromiter | 1,024 elements | 19,979.7 | 5,390.3 | 3.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,819.8 | 1,029.8 | 3.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,731.0 | 1,545.0 | 3.71× faster |
| linspace: endpoint=False | 512 samples | 4,724.7 | 1,271.1 | 3.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,528.0 | 411.0 | 3.72× faster |
| Output reuse: minimum | 8 × 3, float64 | 693.9 | 186.6 | 3.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,372.5 | 906.8 | 3.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,425.8 | 382.6 | 3.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,008.5 | 1,075.5 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,072.5 | 3,233.5 | 3.73× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,215.9 | 325.4 | 3.74× faster |
| trace | 1 × 3 | 1,079.9 | 289.0 | 3.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,699.0 | 1,257.5 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,176.0 | 1,383.5 | 3.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,896.7 | 1,040.2 | 3.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,764.0 | 1,537.0 | 3.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,162.0 | 3,235.5 | 3.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,749.5 | 1,261.5 | 3.76× faster |
| Output reuse: sin | 512 × 3, float64 | 10,514.3 | 2,791.6 | 3.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,253.0 | 598.0 | 3.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,676.0 | 5,749.5 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,134.0 | 1,096.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,558.5 | 1,209.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,806.5 | 1,539.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,076.5 | 1,345.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,758.0 | 1,524.5 | 3.78× faster |
| linalg.norm | 1,024 elements | 1,179.3 | 312.2 | 3.78× faster |
| Array protocol: iter | 1,024 int64 elements | 29,235.9 | 7,730.2 | 3.78× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,768.0 | 1,524.5 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,284.5 | 603.5 | 3.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,219.0 | 3,490.0 | 3.79× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,703.0 | 1,241.5 | 3.79× faster |
| Output reuse: tan | 512 × 3, float64 | 11,200.5 | 2,936.4 | 3.81× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,228.6 | 321.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,567.0 | 3,023.5 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,018.0 | 3,135.0 | 3.83× faster |
| Output reuse: positive | 512 × 3, float64 | 1,048.5 | 273.5 | 3.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,802.0 | 5,161.0 | 3.84× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,344.7 | 610.5 | 3.84× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,469.8 | 382.3 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,407.0 | 2,959.5 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,302.0 | 3,181.5 | 3.87× faster |
| argwhere | 1,024 elements | 5,323.9 | 1,376.5 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,444.0 | 3,214.0 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,552.0 | 3,230.5 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,295.0 | 2,906.5 | 3.89× faster |
| Array method: any | 3 elements | 1,247.5 | 320.9 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,752.0 | 1,218.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,980.0 | 1,529.5 | 3.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,806.0 | 1,484.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,093.5 | 3,601.0 | 3.91× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,697.5 | 433.0 | 3.92× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,656.3 | 422.0 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 859.5 | 218.4 | 3.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,899.5 | 1,244.5 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 858.6 | 218.0 | 3.94× faster |
| intp | scalar 1,024 | 324.1 | 82.2 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,260.5 | 1,080.0 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 864.9 | 218.9 | 3.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,585.0 | 3,184.0 | 3.95× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,115.1 | 534.5 | 3.96× faster |
| Arguments: searchsorted right | 8 elements | 954.7 | 241.2 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,882.0 | 1,485.5 | 3.96× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,892.5 | 981.6 | 3.97× faster |
| outer | 1,024 elements | 12,359.2 | 3,115.6 | 3.97× faster |
| intp | scalar 3 | 325.2 | 81.9 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,608.5 | 2,912.5 | 3.99× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,395.5 | 601.0 | 3.99× faster |
| amin | 1,024 elements | 1,461.7 | 366.4 | 3.99× faster |
| Output reuse: greater | 8 × 3, float64 | 681.1 | 170.7 | 3.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,582.0 | 1,898.5 | 3.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,190.5 | 3,551.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,491.5 | 373.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,724.5 | 1,431.5 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,685.0 | 2,920.0 | 4.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,978.5 | 3,493.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,177.0 | 543.5 | 4.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 879.7 | 219.5 | 4.01× faster |
| identity | 2 × 2 | 1,415.7 | 353.2 | 4.01× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,011.0 | 2,497.6 | 4.01× faster |
| int64 | scalar 3 | 325.3 | 81.1 | 4.01× faster |
| int64 | scalar 1,024 | 324.3 | 80.8 | 4.01× faster |
| full like | 3 elements | 846.2 | 210.6 | 4.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,217.0 | 1,297.5 | 4.02× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,340.0 | 332.5 | 4.03× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,564.0 | 635.5 | 4.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,005.8 | 991.1 | 4.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,591.5 | 1,382.5 | 4.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,353.0 | 2,803.5 | 4.05× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,413.5 | 595.5 | 4.05× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,085.0 | 1,254.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,144.5 | 1,268.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 888.7 | 219.0 | 4.06× faster |
| Array protocol: iter | 3 int64 elements | 572.5 | 141.0 | 4.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,338.0 | 3,531.0 | 4.06× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 890.9 | 219.4 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 896.6 | 220.7 | 4.06× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,251.0 | 554.0 | 4.06× faster |
| Output reuse: not equal | 8 × 3, float64 | 699.3 | 172.1 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,325.5 | 326.0 | 4.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,918.4 | 963.1 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,708.0 | 1,647.5 | 4.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,853.0 | 4,868.0 | 4.08× faster |
| bincount | 1,024 elements | 1,277.8 | 313.2 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,779.5 | 1,659.5 | 4.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,563.5 | 627.0 | 4.09× faster |
| full | 3 elements | 689.5 | 168.6 | 4.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,599.5 | 1,367.0 | 4.10× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,232.0 | 300.1 | 4.11× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,224.7 | 298.3 | 4.11× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,183.0 | 531.5 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,517.0 | 369.0 | 4.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,587.5 | 628.5 | 4.12× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 883.5 | 214.6 | 4.12× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,528.4 | 370.3 | 4.13× faster |
| Output reuse: equal | 8 × 3, float64 | 699.3 | 169.3 | 4.13× faster |
| 3D vector addition | indexed row, tuple as left operand | 913.6 | 221.0 | 4.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,141.0 | 1,243.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,428.0 | 587.0 | 4.14× faster |
| Output reuse: maximum | 8 × 3, float64 | 767.7 | 185.6 | 4.14× faster |
| Output reuse: greater equal | 8 × 3, float64 | 685.9 | 165.7 | 4.14× faster |
| integer greater | 3 elements, int64 | 637.1 | 153.9 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 911.9 | 220.2 | 4.14× faster |
| 2D vector addition | indexed row, tuple as right operand | 907.2 | 218.9 | 4.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,735.0 | 1,383.5 | 4.15× faster |
| ravel multi index | 3 elements | 1,082.7 | 261.0 | 4.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.5 | 1,004.5 | 4.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,551.5 | 614.5 | 4.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,402.0 | 1,300.0 | 4.16× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 905.1 | 217.8 | 4.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,174.5 | 1,242.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,903.0 | 936.5 | 4.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,543.5 | 610.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,470.0 | 3,230.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,308.5 | 553.5 | 4.17× faster |
| amax | 1,024 elements | 1,452.5 | 347.6 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,286.5 | 547.0 | 4.18× faster |
| expand dims | 3 elements | 1,356.5 | 324.5 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,488.0 | 595.0 | 4.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,410.5 | 1,054.0 | 4.18× faster |
| positive | 1,024 elements | 837.6 | 199.9 | 4.19× faster |
| expand dims | 1,024 elements | 1,359.3 | 324.4 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,484.5 | 1,786.0 | 4.19× faster |
| tan | 1,024 elements | 8,132.7 | 1,935.6 | 4.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,412.5 | 3,180.5 | 4.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,567.5 | 608.5 | 4.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,509.5 | 593.5 | 4.23× faster |
| identity | 32 × 32 | 1,919.6 | 453.8 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,653.5 | 3,222.5 | 4.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,525.6 | 595.9 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,187.0 | 515.0 | 4.25× faster |
| 3D vector addition | indexed row, tuple as right operand | 934.2 | 219.9 | 4.25× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 894.2 | 210.0 | 4.26× faster |
| in-place bitwise and | 1,024 elements | 1,191.0 | 279.5 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,361.0 | 554.0 | 4.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,329.0 | 780.5 | 4.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,424.0 | 3,139.0 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,431.5 | 334.5 | 4.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,555.0 | 596.5 | 4.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,654.5 | 1,086.5 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,258.0 | 525.5 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,291.0 | 533.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,563.5 | 596.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,455.5 | 570.5 | 4.30× faster |
| in-place bitwise xor | 1,024 elements | 1,189.0 | 276.0 | 4.31× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,391.5 | 323.0 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,464.5 | 572.0 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,563.5 | 594.5 | 4.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,219.5 | 514.5 | 4.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,927.0 | 910.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,537.5 | 588.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,490.5 | 576.5 | 4.32× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,478.0 | 573.5 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,029.0 | 1,391.0 | 4.33× faster |
| broadcast shapes | 3 elements | 1,182.2 | 272.7 | 4.34× faster |
| Output reuse: less | 8 × 3, float64 | 725.5 | 167.3 | 4.34× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,487.0 | 342.0 | 4.35× faster |
| clip | 1,024 elements | 2,434.6 | 559.1 | 4.35× faster |
| ones | 1,024 elements | 1,167.7 | 268.1 | 4.36× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,010.1 | 690.3 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,623.0 | 601.5 | 4.36× faster |
| around | 1,024 elements | 1,396.5 | 319.8 | 4.37× faster |
| broadcast shapes | 1,024 elements | 1,194.2 | 273.2 | 4.37× faster |
| Output reuse: less equal | 8 × 3, float64 | 721.3 | 164.8 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,615.5 | 1,052.5 | 4.39× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,435.0 | 555.0 | 4.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 929.2 | 211.7 | 4.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,471.5 | 335.0 | 4.39× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,220.0 | 505.0 | 4.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,534.5 | 349.0 | 4.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,419.0 | 322.5 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,908.0 | 1,569.5 | 4.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,425.0 | 549.5 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,643.5 | 598.5 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,549.0 | 577.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,251.5 | 509.5 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,325.5 | 526.0 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,401.5 | 995.5 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,456.5 | 555.5 | 4.42× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,465.0 | 331.0 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,160.0 | 262.0 | 4.43× faster |
| meshgrid | two 32-element vectors | 12,065.8 | 2,722.6 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,577.0 | 581.0 | 4.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,501.0 | 337.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.5 | 562.0 | 4.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,353.5 | 528.5 | 4.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,433.0 | 321.5 | 4.46× faster |
| integer greater equal | 3 elements, int64 | 745.7 | 167.0 | 4.47× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 966.6 | 216.3 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,468.0 | 551.5 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,126.5 | 251.5 | 4.48× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,440.5 | 544.5 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,371.5 | 528.5 | 4.49× faster |
| Output reuse: std | 512 × 3, float64 | 29,925.1 | 6,667.7 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,144.5 | 255.0 | 4.49× faster |
| determinant | 32 × 32 | 9,825.3 | 2,188.9 | 4.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,957.0 | 881.5 | 4.49× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 812.5 | 181.0 | 4.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,835.5 | 1,299.5 | 4.49× faster |
| linalg.det | 32 × 32 | 9,789.3 | 2,178.8 | 4.49× faster |
| interp | 1,024 elements | 7,314.0 | 1,627.3 | 4.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,845.5 | 1,076.5 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,016.5 | 1,114.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,438.5 | 541.5 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,545.5 | 565.0 | 4.51× faster |
| in-place bitwise or | 1,024 elements | 1,191.0 | 264.0 | 4.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,691.5 | 1,260.5 | 4.52× faster |
| ones like | 1,024 elements | 1,341.9 | 296.8 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,531.5 | 559.5 | 4.52× faster |
| repeat | 3 elements | 891.6 | 196.9 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,591.0 | 571.0 | 4.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.0 | 262.0 | 4.55× faster |
| where | 3 elements | 804.2 | 176.8 | 4.55× faster |
| interp.unordered | 1,024 elements | 61,262.7 | 13,433.8 | 4.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,453.0 | 536.5 | 4.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,384.0 | 302.0 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,300.0 | 283.5 | 4.59× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,575.0 | 561.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,511.5 | 547.0 | 4.59× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,652.5 | 577.5 | 4.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,147.9 | 2,642.3 | 4.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,021.5 | 874.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,485.5 | 540.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,691.5 | 1,017.5 | 4.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,487.0 | 322.5 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,556.0 | 553.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,408.5 | 521.0 | 4.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,546.5 | 334.5 | 4.62× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 926.0 | 200.0 | 4.63× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,265.5 | 2,864.1 | 4.63× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 557.0 | 4.64× faster |
| integer pow | 1,024 elements, int64 | 2,377.5 | 512.5 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,061.5 | 5,828.0 | 4.64× faster |
| integer power | 1,024 elements, int64 | 2,360.6 | 507.9 | 4.65× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,589.5 | 557.0 | 4.65× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,608.5 | 560.5 | 4.65× faster |
| unique: return index | 512 elements | 14,955.5 | 3,210.5 | 4.66× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,278.0 | 488.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,686.5 | 574.5 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,708.0 | 1,220.5 | 4.68× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,503.5 | 535.0 | 4.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,610.0 | 557.5 | 4.68× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,487.5 | 531.0 | 4.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,466.9 | 526.4 | 4.69× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,874.0 | 399.6 | 4.69× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 933.5 | 199.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,630.5 | 1,200.0 | 4.69× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 952.5 | 203.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.5 | 559.5 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,592.5 | 5,874.5 | 4.70× faster |
| Output reuse: right shift | 8 × 3, int64 | 807.5 | 171.9 | 4.70× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,643.0 | 562.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,783.5 | 592.0 | 4.70× faster |
| integer operator.power | 1,024 elements, int64 | 2,386.7 | 507.5 | 4.70× faster |
| ravel multi index | 1,024 elements | 5,958.1 | 1,266.7 | 4.70× faster |
| fabs | 1,024 elements | 1,775.9 | 377.5 | 4.70× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,703.0 | 574.5 | 4.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,540.5 | 1,390.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,560.0 | 544.0 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,176.5 | 250.0 | 4.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,948.2 | 626.2 | 4.71× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,102.4 | 6,392.7 | 4.71× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,945.9 | 413.1 | 4.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,027.5 | 855.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,576.0 | 546.5 | 4.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,540.9 | 750.2 | 4.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,981.0 | 630.5 | 4.73× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,887.0 | 822.0 | 4.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,981.8 | 418.6 | 4.73× faster |
| Output reuse: stack | 512 × 3, float64 | 7,035.4 | 1,484.6 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,818.0 | 594.5 | 4.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,463.5 | 1,151.0 | 4.75× faster |
| round | 1,024 elements | 1,320.0 | 278.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,605.0 | 548.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,393.0 | 503.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,686.5 | 564.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,442.0 | 512.5 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 693.9 | 145.5 | 4.77× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 949.5 | 199.0 | 4.77× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,247.5 | 5,499.0 | 4.77× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,023.5 | 214.0 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,177.5 | 246.0 | 4.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 802.8 | 167.6 | 4.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,053.0 | 1,054.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,537.5 | 1,155.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,529.5 | 1,152.5 | 4.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,258.5 | 470.5 | 4.80× faster |
| Arguments: std correction | 512 × 3, float64 | 29,880.6 | 6,224.8 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,444.0 | 509.0 | 4.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,430.0 | 297.5 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,497.0 | 519.0 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,103.5 | 1,060.5 | 4.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,778.5 | 577.0 | 4.82× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,165.5 | 242.0 | 4.82× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,332.0 | 5,462.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,719.0 | 1,185.0 | 4.83× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,362.1 | 6,286.8 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,836.0 | 1,208.0 | 4.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,918.1 | 810.6 | 4.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,721.9 | 769.9 | 4.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.0 | 240.0 | 4.84× faster |
| broadcast to | 3 elements | 2,226.6 | 460.2 | 4.84× faster |
| matmul | 3 elements | 777.7 | 160.3 | 4.85× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,211.7 | 2,104.4 | 4.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,222.0 | 870.0 | 4.85× faster |
| count nonzero | 1,024 elements | 819.4 | 168.8 | 4.85× faster |
| broadcast to | 1,024 elements | 2,233.4 | 459.7 | 4.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,448.0 | 298.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,662.0 | 547.5 | 4.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,732.5 | 1,178.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,742.0 | 562.5 | 4.87× faster |
| Output reuse: left shift | 8 × 3, int64 | 808.5 | 165.8 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 720.9 | 147.8 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,573.5 | 1,142.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,501.5 | 512.5 | 4.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,973.4 | 2,040.1 | 4.89× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,195.5 | 244.5 | 4.89× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,499.0 | 511.0 | 4.89× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,433.5 | 497.5 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 703.5 | 143.7 | 4.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,533.5 | 517.0 | 4.90× faster |
| Output reuse: sum | 512 × 3, float64 | 8,959.4 | 1,828.3 | 4.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,284.0 | 1,075.5 | 4.91× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,553.2 | 722.7 | 4.92× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,196.5 | 243.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,627.5 | 533.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,704.0 | 548.5 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,467.5 | 500.5 | 4.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,154.0 | 234.0 | 4.93× faster |
| Array method: any | 1,024 elements | 1,573.7 | 318.8 | 4.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 813.6 | 164.8 | 4.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,942.5 | 1,203.5 | 4.94× faster |
| 2D vector addition | existing row, tuple as left operand | 715.2 | 144.7 | 4.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,644.5 | 534.0 | 4.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,169.0 | 235.5 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,510.0 | 505.5 | 4.97× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.0 | 244.0 | 4.97× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,530.5 | 508.5 | 4.98× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,284.0 | 258.0 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,590.5 | 520.5 | 4.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 715.5 | 143.6 | 4.98× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,464.0 | 494.5 | 4.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 715.1 | 143.5 | 4.98× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,807.0 | 1,165.0 | 4.98× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,084.5 | 1,220.0 | 4.99× faster |
| Output reuse: var | 512 × 3, float64 | 29,192.3 | 5,849.5 | 4.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,351.0 | 270.5 | 4.99× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,292.5 | 3,655.3 | 5.00× faster |
| 2D vector subtraction | existing row, tuple as right operand | 701.3 | 140.1 | 5.01× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,641.0 | 926.0 | 5.01× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,264.0 | 252.0 | 5.02× faster |
| 2D vector addition | existing row, tuple as right operand | 727.9 | 145.1 | 5.02× faster |
| array split | 1,024 elements | 5,796.0 | 1,153.4 | 5.03× faster |
| Array method: mean | 1,024 elements | 2,211.6 | 440.1 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,484.0 | 1,090.5 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,770.0 | 550.5 | 5.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,185.0 | 235.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,780.0 | 1,148.5 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,656.0 | 527.5 | 5.04× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,455.0 | 1,873.4 | 5.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,167.5 | 1,023.2 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,565.5 | 1,102.0 | 5.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 828.2 | 163.6 | 5.06× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,455.5 | 484.5 | 5.07× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,432.0 | 282.5 | 5.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,816.5 | 555.3 | 5.07× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,108.6 | 1,007.1 | 5.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,031.2 | 5,130.0 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as left operand | 738.4 | 145.5 | 5.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 735.4 | 144.9 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,654.5 | 1,113.0 | 5.08× faster |
| vecdot | 3 elements | 774.9 | 152.4 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,656.5 | 520.5 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,612.5 | 511.5 | 5.11× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,028.0 | 201.2 | 5.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,851.5 | 1,142.5 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,620.0 | 511.0 | 5.13× faster |
| Arguments: var correction | 512 × 3, float64 | 28,786.6 | 5,609.9 | 5.13× faster |
| 3D vector addition | existing row, tuple as left operand | 749.2 | 146.0 | 5.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,910.2 | 5,632.1 | 5.13× faster |
| split | 1,024 elements | 6,481.4 | 1,257.8 | 5.15× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,257.3 | 438.0 | 5.15× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,600.0 | 1,085.5 | 5.16× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,635.5 | 510.0 | 5.17× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,368.3 | 5,672.6 | 5.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 749.7 | 144.7 | 5.18× faster |
| flatnonzero | 1,024 elements | 3,445.1 | 664.4 | 5.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,665.7 | 704.3 | 5.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,187.0 | 228.0 | 5.21× faster |
| 3D vector addition | existing row, tuple as right operand | 761.1 | 146.1 | 5.21× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 718.5 | 137.2 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,716.0 | 518.0 | 5.24× faster |
| array split | 3 elements | 5,068.5 | 965.8 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,709.5 | 516.0 | 5.25× faster |
| array | 1,024 elements | 30,246.0 | 5,727.0 | 5.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,969.5 | 1,694.6 | 5.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,501.8 | 1,417.1 | 5.29× faster |
| prod | 1,024 elements | 2,432.9 | 459.4 | 5.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,887.0 | 921.5 | 5.30× faster |
| arctan2 | 1,024 elements | 16,661.7 | 3,137.5 | 5.31× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,060.5 | 199.5 | 5.32× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,058.5 | 1,139.0 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,223.5 | 417.0 | 5.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,540.5 | 1,226.5 | 5.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,734.3 | 511.7 | 5.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,285.0 | 7,722.0 | 5.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 475.0 | 5.35× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 742.3 | 138.7 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,584.5 | 481.5 | 5.37× faster |
| 3D vector subtraction | existing row, tuple as right operand | 761.7 | 141.9 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,051.0 | 1,125.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,631.5 | 486.0 | 5.41× faster |
| outer | 3 elements | 1,898.2 | 350.4 | 5.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,333.0 | 799.5 | 5.42× faster |
| sinh | 1,024 elements | 13,900.2 | 2,563.8 | 5.42× faster |
| integer operator.matmul | 3 elements, int64 | 751.7 | 138.6 | 5.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,774.0 | 880.1 | 5.42× faster |
| zeros like: dtype=bool | 8 elements | 1,077.0 | 198.2 | 5.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,875.5 | 894.5 | 5.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,481.5 | 454.5 | 5.46× faster |
| Array protocol: repr | 1,024 int64 elements | 30,085.3 | 5,504.3 | 5.47× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,521.0 | 461.0 | 5.47× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,253.7 | 412.0 | 5.47× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,664.5 | 484.5 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,589.5 | 470.0 | 5.51× faster |
| split | 3 elements | 5,672.4 | 1,028.7 | 5.51× faster |
| searchsorted | 3 elements | 926.0 | 167.8 | 5.52× faster |
| meshgrid | two 3-element vectors | 10,837.5 | 1,962.7 | 5.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,425.0 | 437.0 | 5.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,738.5 | 493.0 | 5.55× faster |
| Array method: sum | 3 elements | 573.3 | 103.2 | 5.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,592.0 | 466.5 | 5.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,987.5 | 896.5 | 5.56× faster |
| nonzero | 1,024 elements | 3,152.1 | 566.0 | 5.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,777.5 | 857.5 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,427.0 | 434.5 | 5.59× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,430.0 | 434.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,530.5 | 451.5 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,503.5 | 445.5 | 5.62× faster |
| around | 3 elements | 979.1 | 174.1 | 5.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,483.5 | 440.0 | 5.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,923.8 | 872.3 | 5.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,073.8 | 720.4 | 5.65× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,578.5 | 455.5 | 5.66× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,638.0 | 465.5 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,585.0 | 454.5 | 5.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,764.5 | 7,159.5 | 5.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,265.6 | 573.2 | 5.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,457.5 | 431.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,405.0 | 421.5 | 5.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,582.5 | 452.5 | 5.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,884.0 | 855.0 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,207.5 | 911.0 | 5.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,572.0 | 449.0 | 5.73× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,756.1 | 1,003.6 | 5.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,403.5 | 419.0 | 5.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,083.0 | 3,655.1 | 5.77× faster |
| zeros like: dtype=bool | 512 elements | 1,155.8 | 199.7 | 5.79× faster |
| argsort | 3 elements, non-monotonic | 1,184.1 | 204.4 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,552.5 | 440.0 | 5.80× faster |
| zeros like: dtype=int | 8 elements | 1,104.5 | 190.2 | 5.81× faster |
| Arguments: interp period | 8 elements | 9,703.7 | 1,670.0 | 5.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,460.0 | 422.5 | 5.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,638.0 | 452.0 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,285.0 | 905.5 | 5.84× faster |
| Array method: all | 3 elements | 1,005.9 | 170.9 | 5.89× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,192.5 | 3,939.8 | 5.89× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,311.1 | 390.8 | 5.91× faster |
| zeros like: dtype=float | 8 elements | 1,117.9 | 189.0 | 5.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,457.0 | 414.5 | 5.93× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,373.0 | 400.0 | 5.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,636.0 | 11,393.4 | 5.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,468.5 | 1,084.5 | 5.96× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,413.5 | 404.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,987.5 | 833.5 | 5.98× faster |
| sum | 1,024 elements | 1,519.6 | 253.4 | 6.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,955.2 | 492.3 | 6.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,431.0 | 237.7 | 6.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,182.0 | 860.0 | 6.03× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,528.0 | 419.5 | 6.03× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,608.1 | 11,372.8 | 6.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,011.5 | 829.5 | 6.04× faster |
| interp.periodic | 3 elements | 8,890.6 | 1,470.0 | 6.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,847.0 | 800.5 | 6.05× faster |
| integer less equal | 3 elements, int64 | 930.3 | 152.9 | 6.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,437.0 | 400.0 | 6.09× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,435.0 | 399.5 | 6.10× faster |
| Output reuse: round | 8 × 3, float64 | 980.9 | 160.6 | 6.11× faster |
| isclose | 1,024 elements | 17,147.4 | 2,805.1 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,595.0 | 424.0 | 6.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.5 | 424.5 | 6.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,057.5 | 824.0 | 6.14× faster |
| hstack | 3 elements | 1,202.7 | 195.5 | 6.15× faster |
| zeros like: dtype=float | 512 elements | 1,363.8 | 221.3 | 6.16× faster |
| zeros like: dtype=int | 512 elements | 1,366.9 | 221.3 | 6.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,464.5 | 1,359.5 | 6.23× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,973.8 | 2,080.5 | 6.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,485.5 | 1,039.5 | 6.24× faster |
| 2D vector cross product | pre-existing rows | 443.6 | 70.4 | 6.30× faster |
| Output reuse: mean | 512 × 3, float64 | 11,586.2 | 1,837.3 | 6.31× faster |
| Array method: mean | 3 elements | 1,903.7 | 300.2 | 6.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,380.5 | 1,321.5 | 6.34× faster |
| ones like | 3 elements | 1,034.0 | 162.6 | 6.36× faster |
| inner | 3 elements | 752.7 | 117.9 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,570.0 | 1,340.0 | 6.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,007.0 | 1,094.5 | 6.40× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,759.7 | 430.6 | 6.41× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,655.3 | 9,613.3 | 6.41× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,706.5 | 1,355.2 | 6.42× faster |
| Output reuse: take | 512 × 3, float64 | 3,635.6 | 562.9 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,697.0 | 1,342.5 | 6.48× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,773.9 | 9,622.7 | 6.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,795.5 | 428.5 | 6.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,807.5 | 1,348.5 | 6.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,504.0 | 383.0 | 6.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,749.5 | 1,337.5 | 6.54× faster |
| in-place bitwise and | 3 elements | 925.0 | 141.0 | 6.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,716.5 | 1,328.0 | 6.56× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,672.1 | 407.1 | 6.56× faster |
| argmax | 3 elements | 982.7 | 149.7 | 6.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,213.0 | 336.0 | 6.59× faster |
| in-place right shift | 3 elements | 938.0 | 142.0 | 6.61× faster |
| std | 1,024 elements | 11,040.0 | 1,667.0 | 6.62× faster |
| argmin | 3 elements | 978.8 | 147.3 | 6.64× faster |
| in-place bitwise xor | 3 elements | 937.0 | 141.0 | 6.65× faster |
| in-place bitwise or | 3 elements | 939.0 | 141.0 | 6.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,618.0 | 1,285.0 | 6.71× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,279.9 | 785.5 | 6.72× faster |
| in-place left shift | 3 elements | 950.0 | 141.0 | 6.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,431.5 | 1,694.0 | 6.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,001.5 | 591.5 | 6.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,083.0 | 1,042.5 | 6.79× faster |
| operator.matmul | 3 elements | 864.7 | 126.9 | 6.81× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,603.2 | 966.2 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,933.0 | 573.0 | 6.86× faster |
| round | 3 elements | 912.9 | 132.8 | 6.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,583.0 | 375.0 | 6.89× faster |
| ptp | 3 elements | 2,084.3 | 302.5 | 6.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,066.0 | 585.0 | 6.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,885.4 | 269.1 | 7.01× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,773.5 | 2,519.0 | 7.06× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,958.0 | 5,237.0 | 7.06× faster |
| zeros like | 1,024 elements | 1,280.5 | 180.9 | 7.08× faster |
| isneginf | 3 elements | 1,224.7 | 173.0 | 7.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,946.5 | 414.5 | 7.11× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,466.3 | 627.2 | 7.12× faster |
| ones | 3 elements | 828.7 | 115.8 | 7.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,980.0 | 414.0 | 7.20× faster |
| cumsum | 3 elements | 1,317.4 | 183.0 | 7.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,514.0 | 348.0 | 7.22× faster |
| Output reuse: sum | 8 × 3, float64 | 1,906.1 | 263.3 | 7.24× faster |
| linspace | 1,024 elements | 5,510.2 | 756.3 | 7.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,489.5 | 335.5 | 7.42× faster |
| tile | 1,024 elements | 3,017.0 | 400.9 | 7.53× faster |
| Arguments: unique options | 512 elements | 31,147.6 | 4,127.0 | 7.55× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,866.4 | 247.2 | 7.55× faster |
| random.uniform | 3 elements | 1,633.9 | 215.8 | 7.57× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,568.7 | 602.1 | 7.59× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,573.1 | 599.0 | 7.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,194.5 | 416.0 | 7.68× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,763.0 | 2,822.0 | 7.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,558.5 | 201.8 | 7.72× faster |
| Output reuse: prod | 8 × 3, float64 | 1,870.6 | 240.8 | 7.77× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,561.8 | 200.2 | 7.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,428.0 | 311.0 | 7.81× faster |
| Output reuse: all | 8 × 3, float64 | 1,884.2 | 240.9 | 7.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,582.2 | 582.3 | 7.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,653.5 | 337.0 | 7.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,780.0 | 4,157.5 | 7.88× faster |
| zeros like | 3 elements | 961.6 | 121.9 | 7.89× faster |
| 3D vector dot product | pre-existing rows | 558.4 | 70.6 | 7.91× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,598.5 | 3,484.5 | 7.92× faster |
| indices | 2 × 2 | 2,503.6 | 315.9 | 7.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.5 | 340.5 | 7.93× faster |
| mean | 1,024 elements | 2,577.2 | 323.9 | 7.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,478.0 | 310.5 | 7.98× faster |
| 2D vector dot product | pre-existing rows | 553.5 | 69.3 | 7.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,715.1 | 461.7 | 8.05× faster |
| nansum | 1,024 elements, finite/NaN | 7,143.3 | 886.0 | 8.06× faster |
| diagflat | 32 elements | 4,262.3 | 528.2 | 8.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,611.5 | 323.5 | 8.07× faster |
| Output reuse: amin | 8 × 3, float64 | 2,164.0 | 266.7 | 8.11× faster |
| dot | 3 elements | 561.5 | 69.0 | 8.14× faster |
| Output reuse: amax | 8 × 3, float64 | 2,127.4 | 261.4 | 8.14× faster |
| Output reuse: amin | 512 × 3, float64 | 18,946.2 | 2,326.7 | 8.14× faster |
| Output reuse: any | 8 × 3, float64 | 1,890.1 | 231.6 | 8.16× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,481.0 | 303.5 | 8.17× faster |
| clip | 3 elements | 1,826.6 | 223.3 | 8.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,938.6 | 2,435.0 | 8.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,790.6 | 218.6 | 8.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,458.0 | 298.0 | 8.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 305.0 | 8.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,374.0 | 283.5 | 8.37× faster |
| linspace: dtype=int64 | 8 samples | 5,859.4 | 697.2 | 8.40× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,799.2 | 213.9 | 8.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,388.5 | 282.5 | 8.45× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,293.6 | 151.6 | 8.53× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,497.5 | 292.5 | 8.54× faster |
| isposinf | 3 elements | 1,543.2 | 180.2 | 8.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,048.3 | 584.3 | 8.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,596.5 | 300.0 | 8.65× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,504.2 | 172.1 | 8.74× faster |
| diagflat | 3 elements | 3,804.4 | 434.1 | 8.76× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,002.7 | 563.9 | 8.87× faster |
| unique: return index | 8 elements | 5,040.5 | 562.9 | 8.95× faster |
| cumprod | 3 elements | 1,283.1 | 142.7 | 8.99× faster |
| prod | 3 elements | 1,358.3 | 150.5 | 9.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,684.5 | 1,737.5 | 9.03× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,668.3 | 184.5 | 9.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,756.4 | 193.5 | 9.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,987.9 | 987.9 | 9.10× faster |
| Output reuse: amax | 512 × 3, float64 | 18,941.0 | 2,081.0 | 9.10× faster |
| 3D vector squared length | pre-existing rows | 595.4 | 64.7 | 9.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,945.3 | 211.0 | 9.22× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,339.0 | 3,047.0 | 9.30× faster |
| linspace: dtype=float64 | 8 samples | 5,021.7 | 538.9 | 9.32× faster |
| 2D vector squared length | pre-existing rows | 598.0 | 63.7 | 9.39× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,360.0 | 1,627.5 | 9.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,451.5 | 1,632.0 | 9.47× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,301.1 | 559.0 | 9.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,043.5 | 1,584.5 | 9.49× faster |
| Output reuse: all | 512 × 3, float64 | 8,455.5 | 890.1 | 9.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,951.0 | 626.4 | 9.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,598.7 | 2,161.7 | 9.53× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,171.5 | 541.6 | 9.55× faster |
| linspace: dtype=bool | 8 samples | 5,366.0 | 561.9 | 9.55× faster |
| linalg.det | 3 × 3 | 2,552.0 | 266.7 | 9.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,845.9 | 2,175.7 | 9.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,595.8 | 2,253.3 | 9.58× faster |
| any | 3 elements | 2,009.7 | 208.6 | 9.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,112.5 | 3,113.0 | 9.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,384.5 | 1,587.0 | 9.69× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,165.5 | 2,078.3 | 9.70× faster |
| determinant | 3 × 3 | 2,593.0 | 267.0 | 9.71× faster |
| squared length | 3 elements | 621.1 | 63.5 | 9.78× faster |
| Output reuse: prod | 512 × 3, float64 | 8,636.3 | 875.5 | 9.86× faster |
| linspace: endpoint=False | 8 samples | 4,059.5 | 408.2 | 9.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,214.2 | 912.7 | 10.10× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,148.9 | 1,958.9 | 10.29× faster |
| allclose | 1,024 elements | 18,861.7 | 1,808.0 | 10.43× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,874.0 | 177.9 | 10.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,409.5 | 1,440.0 | 10.70× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,673.9 | 154.8 | 10.81× faster |
| linspace: retstep=True | 8 samples | 4,810.5 | 435.4 | 11.05× faster |
| amax | 3 elements | 1,242.0 | 112.4 | 11.05× faster |
| amin | 3 elements | 1,267.1 | 114.5 | 11.07× faster |
| any | 1,024 elements | 2,310.2 | 208.7 | 11.07× faster |
| sum | 3 elements | 1,252.1 | 111.6 | 11.22× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,846.8 | 342.1 | 11.24× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,871.4 | 339.6 | 11.40× faster |
| 2D vector squared distance | pre-existing rows | 1,028.6 | 89.0 | 11.56× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,795.7 | 584.3 | 11.63× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,236.0 | 191.0 | 11.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,244.3 | 271.5 | 11.95× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,133.8 | 259.6 | 12.07× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,214.8 | 266.0 | 12.09× faster |
| nansum | 3 elements, finite/NaN | 3,544.0 | 292.7 | 12.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,048.0 | 1,063.5 | 12.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,102.0 | 1,062.5 | 12.33× faster |
| mean | 3 elements | 2,273.9 | 182.9 | 12.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,290.0 | 2,192.0 | 12.45× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,722.0 | 2,329.5 | 12.76× faster |
| integer remainder | 1,024 elements, int64 | 8,392.9 | 656.4 | 12.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,921.0 | 994.0 | 13.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,284.6 | 1,250.9 | 13.02× faster |
| integer mod | 1,024 elements, int64 | 8,454.3 | 648.5 | 13.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,414.7 | 643.2 | 13.08× faster |
| tile | 3 elements | 2,531.5 | 193.4 | 13.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,846.1 | 4,643.2 | 13.10× faster |
| linalg.norm | 3 elements | 1,036.8 | 78.9 | 13.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,951.0 | 983.0 | 13.17× faster |
| 3D vector length (norm) | pre-existing rows | 1,041.2 | 79.0 | 13.18× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,978.3 | 4,622.7 | 13.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,914.0 | 1,048.5 | 13.27× faster |
| roll | 1,024 elements | 6,815.0 | 513.2 | 13.28× faster |
| Output reuse: any | 512 × 3, float64 | 7,547.5 | 564.3 | 13.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,698.9 | 4,590.2 | 13.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,064.0 | 1,045.5 | 13.45× faster |
| 2D vector length (norm) | pre-existing rows | 1,049.2 | 77.8 | 13.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,684.8 | 4,689.6 | 13.58× faster |
| 3D vector distance | pre-existing rows | 1,544.0 | 113.1 | 13.65× faster |
| distance | 3 elements | 1,552.2 | 113.1 | 13.72× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,949.7 | 4,656.0 | 13.73× faster |
| 2D vector distance | pre-existing rows | 1,550.1 | 112.5 | 13.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,326.3 | 4,660.3 | 13.80× faster |
| all | 3 elements | 1,700.9 | 121.7 | 13.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,297.9 | 4,598.7 | 13.98× faster |
| argwhere | 3 elements | 2,048.1 | 146.3 | 14.00× faster |
| 3D vector squared distance | pre-existing rows | 1,025.3 | 72.8 | 14.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,031.0 | 994.0 | 14.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 64,119.5 | 4,518.2 | 14.19× faster |
| normalize | 3 elements | 1,761.5 | 124.0 | 14.21× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,052.7 | 4,486.6 | 14.28× faster |
| 3D vector normalization | pre-existing rows | 1,767.3 | 123.5 | 14.31× faster |
| squared distance | 3 elements | 1,039.9 | 72.5 | 14.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,111.5 | 977.0 | 14.44× faster |
| 2D vector normalization | pre-existing rows | 1,779.4 | 121.7 | 14.62× faster |
| random.seed | seed value | 1,405.2 | 95.7 | 14.68× faster |
| unravel index | 1,024 elements | 15,518.4 | 1,053.4 | 14.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,105.0 | 342.5 | 14.91× faster |
| unique: axis=0, return counts | 512 × 2 | 225,085.4 | 14,947.3 | 15.06× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,905.0 | 1,891.0 | 15.29× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,924.0 | 1,892.0 | 15.29× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 69,837.2 | 4,547.3 | 15.36× faster |
| Output reuse: mean | 8 × 3, float64 | 4,132.0 | 267.6 | 15.44× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,065.2 | 196.6 | 15.59× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,785.2 | 4,472.7 | 15.60× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,622.6 | 165.4 | 15.86× faster |
| random.randint | 3 elements | 4,292.9 | 270.7 | 15.86× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 72,760.1 | 4,574.4 | 15.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,306.5 | 764.0 | 16.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,849.5 | 238.5 | 16.14× faster |
| unique: axis=0, return index | 512 × 2 | 240,914.9 | 14,818.4 | 16.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,540.0 | 770.0 | 16.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,903.5 | 297.5 | 16.48× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 309,052.4 | 18,711.3 | 16.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,165.0 | 734.5 | 16.56× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,143.3 | 3,706.4 | 16.77× faster |
| roll | 3 elements | 6,115.7 | 362.2 | 16.88× faster |
| mean method: out | 512 × 4 × 3, float64 | 62,283.5 | 3,684.3 | 16.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,259.2 | 3,668.9 | 16.97× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,123.4 | 184.0 | 16.98× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,918.7 | 3,658.7 | 17.20× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,506.7 | 842.3 | 17.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,454.5 | 723.0 | 17.23× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 264,913.7 | 15,344.0 | 17.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,413.0 | 776.0 | 17.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,344.5 | 770.0 | 17.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,931.0 | 225.5 | 17.43× faster |
| linspace | 3 elements | 4,361.8 | 249.5 | 17.48× faster |
| Output reuse: var | 8 × 3, float64 | 10,194.5 | 574.0 | 17.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,098.5 | 229.5 | 17.86× faster |
| unique: return counts | 8 elements | 8,965.3 | 501.5 | 17.88× faster |
| Output reuse: std | 8 × 3, float64 | 10,664.7 | 596.2 | 17.89× faster |
| unique | 1,024 elements | 10,415.9 | 576.7 | 18.06× faster |
| Arguments: unique equal nan | 8 elements | 8,430.1 | 463.4 | 18.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,201.0 | 719.5 | 18.35× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,832.2 | 262.7 | 18.39× faster |
| nanmin | 3 elements, finite/NaN | 2,519.8 | 136.6 | 18.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,549.0 | 720.5 | 18.80× faster |
| nanmax | 3 elements, finite/NaN | 2,548.3 | 135.2 | 18.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,915.5 | 2,988.7 | 19.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,320.0 | 1,210.5 | 20.09× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,551.1 | 505.5 | 20.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,350.0 | 531.5 | 21.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,022.5 | 562.5 | 21.37× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,020.5 | 1,161.0 | 21.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,194.9 | 500.8 | 22.35× faster |
| Arguments: var correction | 8 × 3, float64 | 10,184.6 | 451.6 | 22.55× faster |
| Array protocol: contains | 3 int64 elements | 1,515.6 | 66.9 | 22.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,723.0 | 514.0 | 22.81× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,537.4 | 808.7 | 22.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,197.5 | 484.0 | 23.14× faster |
| Arguments: std correction | 8 × 3, float64 | 10,738.7 | 450.6 | 23.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,351.7 | 430.0 | 24.07× faster |
| Arguments: unique options | 8 elements | 18,343.4 | 756.1 | 24.26× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,900.6 | 441.8 | 24.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,960.0 | 501.0 | 25.87× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,234.0 | 504.5 | 26.23× faster |
| isclose | 3 elements | 13,317.5 | 501.3 | 26.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,541.5 | 2,184.0 | 26.80× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,528.5 | 2,162.6 | 27.06× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,513.5 | 530.5 | 27.36× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,661.5 | 535.0 | 27.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,679.1 | 2,167.2 | 27.54× faster |
| unique | 3 elements | 7,670.0 | 273.7 | 28.02× faster |
| std | 3 elements | 9,360.3 | 288.6 | 32.43× faster |
| allclose | 3 elements | 15,389.0 | 351.4 | 43.79× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,032.8 | 876.3 | 47.97× faster |
| unique: axis=0, return index | 8 × 2 | 33,165.9 | 676.7 | 49.01× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,841.0 | 923.3 | 56.15× faster |
| unique: axis=0, return counts | 8 × 2 | 38,996.2 | 694.1 | 56.18× faster |
| 3D vector cross product | pre-existing rows | 15,180.4 | 128.4 | 118.23× faster |
| cross | 3 elements | 15,062.3 | 126.5 | 119.07× faster |
| Array protocol: repr | 3 int64 elements | 19,189.9 | 104.3 | 183.99× faster |
| coplanar | 4 points | 20,659.8 | 68.6 | 301.16× faster |
| coplanar | 1,024 points | 1,124,305.1 | 1,698.0 | 662.13× faster |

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
