# nvarray full benchmark (x86_64, linux)

**2026-12-16 02:05 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1973/1997**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.67× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 502.2 | 558.0 | 1.11× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,889.0 | 28,748.5 | 1.11× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 509.1 | 553.1 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,195.5 | 28,435.0 | 1.09× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 3,963.5 | 4,273.0 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,016.5 | 29,032.0 | 1.07× slower |
| unique **NumPy wins** | 1,024 elements | 10,008.2 | 10,585.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 84.0 | 88.7 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.6 | 87.2 | 1.06× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,492.0 | 28,900.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,506.0 | 20,502.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 87.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 84.5 | 88.3 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,837.5 | 18,591.0 | 1.04× slower |
| vecdot **NumPy wins** | 1,024 elements | 800.3 | 832.7 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,891.0 | 20,683.0 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,891.5 | 18,596.5 | 1.04× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 615.9 | 630.8 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 518.2 | 529.5 | 1.02× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 617.7 | 631.0 | 1.02× slower |
| minimum **NumPy wins** | 1,024 elements | 707.8 | 722.9 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,195.5 | 18,522.0 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,246.0 | 18,519.5 | 1.01× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 524.0 | 524.7 | 1.00× slower |
| divmod | 1,024 elements | 10,180.0 | 10,159.3 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.2 | 47.0 | 1.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 541.2 | 531.6 | 1.02× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,913.2 | 3,838.5 | 1.02× faster |
| power | 1,024 elements | 16,718.5 | 16,382.8 | 1.02× faster |
| pow | 1,024 elements | 16,733.9 | 16,379.4 | 1.02× faster |
| fmin | 1,024 elements | 744.2 | 727.2 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,092.5 | 24,516.4 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,662.4 | 22,057.7 | 1.03× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,970.5 | 3,864.0 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,660.5 | 17,043.0 | 1.04× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,420.0 | 8,091.0 | 1.04× faster |
| integer operator.multiply | 1,024 elements, int64 | 792.5 | 760.9 | 1.04× faster |
| fmin.different | 1,024 elements | 701.8 | 673.3 | 1.04× faster |
| integer mod | 1,024 elements, int64 | 8,475.3 | 8,121.9 | 1.04× faster |
| integer remainder | 1,024 elements, int64 | 8,473.1 | 8,103.2 | 1.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 546.3 | 522.2 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 49.1 | 46.9 | 1.05× faster |
| linalg.norm | 1,024 elements | 1,181.7 | 1,127.3 | 1.05× faster |
| normalize | 1,024 elements | 2,615.1 | 2,493.0 | 1.05× faster |
| Output reuse: log1p | 8 × 3, float64 | 569.7 | 541.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,541.5 | 59,075.8 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,349.1 | 66,401.9 | 1.06× faster |
| integer operator.absolute | 1,024 elements, int64 | 663.1 | 624.6 | 1.06× faster |
| in-place mod | 1,024 elements | 9,028.0 | 8,434.0 | 1.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,132.0 | 3,859.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,731.5 | 12,734.6 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,572.5 | 19,999.5 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,272.5 | 26,151.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,607.7 | 16,241.4 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,718.0 | 2,503.8 | 1.09× faster |
| Output reuse: trunc | 512 × 3, float64 | 782.5 | 719.9 | 1.09× faster |
| trunc | 1,024 elements | 638.1 | 583.1 | 1.09× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 881.5 | 800.0 | 1.10× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.1 | 536.9 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 628.9 | 569.1 | 1.11× faster |
| Array method: tolist | 3 elements | 126.6 | 114.5 | 1.11× faster |
| pow | 3 elements | 412.3 | 371.9 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.4 | 126.6 | 1.11× faster |
| power | 3 elements | 413.6 | 372.1 | 1.11× faster |
| square | 1,024 elements | 623.8 | 559.6 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.8 | 122.2 | 1.12× faster |
| remainder | 1,024 elements | 8,112.5 | 7,220.7 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.7 | 121.8 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 139.6 | 123.1 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 872.5 | 769.0 | 1.13× faster |
| Array method: tobytes | 1,024 elements | 226.1 | 199.2 | 1.14× faster |
| floor divide | 1,024 elements | 9,006.3 | 7,904.8 | 1.14× faster |
| round.decimals | 1,024 elements | 3,552.8 | 3,111.6 | 1.14× faster |
| Array method: transpose | 1,024 elements | 239.0 | 209.0 | 1.14× faster |
| Array method: transpose | 3 elements | 240.5 | 210.2 | 1.14× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,144.4 | 1,866.9 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 121.8 | 1.15× faster |
| around.decimals | 1,024 elements | 3,603.4 | 3,132.6 | 1.15× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,402.9 | 2,087.6 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 397.8 | 344.9 | 1.15× faster |
| remainder | 3 elements | 388.7 | 337.0 | 1.15× faster |
| mod | 3 elements | 388.5 | 336.4 | 1.15× faster |
| logical and | 1,024 elements | 1,610.4 | 1,391.4 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 289.3 | 248.6 | 1.16× faster |
| mod | 1,024 elements | 8,458.5 | 7,229.0 | 1.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,742.5 | 1,483.5 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.2 | 150.0 | 1.18× faster |
| fmax | 1,024 elements | 772.9 | 651.6 | 1.19× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,157.0 | 5,188.5 | 1.19× faster |
| Output reuse: signbit | 512 × 3, float64 | 595.8 | 499.9 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,345.0 | 3,628.5 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,118.5 | 5,096.5 | 1.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.6 | 647.4 | 1.21× faster |
| integer add | 1,024 elements, int64 | 672.0 | 551.5 | 1.22× faster |
| trunc | 3 elements | 380.8 | 311.9 | 1.22× faster |
| Array method: tobytes | 3 elements | 108.3 | 88.7 | 1.22× faster |
| Array method: astype | 1,024 elements | 786.0 | 643.6 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 501.8 | 410.2 | 1.22× faster |
| maximum | 1,024 elements | 709.4 | 578.7 | 1.23× faster |
| add | 1,024 elements | 800.6 | 651.5 | 1.23× faster |
| integer subtract | 1,024 elements, int64 | 677.0 | 550.4 | 1.23× faster |
| logical xor | 1,024 elements | 1,616.5 | 1,307.5 | 1.24× faster |
| square | 3 elements | 371.2 | 300.0 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 383.5 | 309.3 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,670.8 | 1,347.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,101.7 | 2,499.4 | 1.24× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,699.0 | 3,784.0 | 1.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,941.0 | 3,169.5 | 1.24× faster |
| Output reuse: rint | 512 × 3, float64 | 741.1 | 596.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,065.5 | 6,484.0 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,043.4 | 836.5 | 1.25× faster |
| isnan | 1,024 elements | 562.6 | 450.9 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,790.0 | 3,829.0 | 1.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,314.5 | 1,050.3 | 1.25× faster |
| floor divide | 3 elements | 391.5 | 312.7 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,399.0 | 6,706.0 | 1.25× faster |
| Output reuse: square | 512 × 3, float64 | 749.5 | 597.0 | 1.26× faster |
| integer operator.subtract | 1,024 elements, int64 | 683.9 | 542.4 | 1.26× faster |
| Output reuse: stack | 512 × 3, float64 | 6,953.5 | 5,498.3 | 1.26× faster |
| in-place power | 1,024 elements | 826.0 | 648.0 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,531.9 | 9,815.1 | 1.28× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,374.7 | 1,075.8 | 1.28× faster |
| count nonzero | 1,024 elements | 782.8 | 612.4 | 1.28× faster |
| Output reuse: sign | 512 × 3, float64 | 1,623.5 | 1,268.7 | 1.28× faster |
| Output reuse: ceil | 512 × 3, float64 | 759.0 | 592.5 | 1.28× faster |
| logical not | 1,024 elements | 1,084.1 | 845.7 | 1.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.7 | 271.7 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,001.0 | 3,896.5 | 1.28× faster |
| Arguments: bincount weights | 512 elements | 1,010.4 | 787.1 | 1.28× faster |
| integer operator.add | 1,024 elements, int64 | 696.2 | 541.6 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,167.1 | 50,684.6 | 1.29× faster |
| Output reuse: round | 512 × 3, float64 | 1,390.4 | 1,081.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,674.3 | 9,844.5 | 1.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,217.3 | 944.0 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,640.1 | 45,356.9 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,026.5 | 3,887.5 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,523.0 | 2,718.0 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 905.5 | 696.5 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 913.0 | 700.0 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 767.3 | 587.5 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,300.5 | 6,351.5 | 1.31× faster |
| signbit | 1,024 elements | 537.9 | 409.1 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,624.9 | 9,595.9 | 1.32× faster |
| true divide | 1,024 elements | 942.1 | 714.0 | 1.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.3 | 310.4 | 1.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,672.5 | 2,768.5 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,674.0 | 2,767.5 | 1.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,202.5 | 3,159.5 | 1.33× faster |
| Array method: reshape | 1,024 elements | 209.0 | 157.0 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,467.2 | 1,849.1 | 1.33× faster |
| sqrt | 1,024 elements | 1,152.5 | 861.0 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,739.5 | 4,271.0 | 1.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,764.0 | 2,799.0 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,740.5 | 4,265.0 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.9 | 116.5 | 1.35× faster |
| divide | 1,024 elements | 964.4 | 714.6 | 1.35× faster |
| Output reuse: arccos | 8 × 3, float64 | 526.8 | 390.2 | 1.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 711.2 | 526.4 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 157.2 | 116.2 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,429.0 | 2,533.0 | 1.35× faster |
| integer floor divide | 1,024 elements, int64 | 8,312.6 | 6,137.5 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,303.5 | 6,110.0 | 1.36× faster |
| operator.floordiv | 1,024 elements | 8,345.9 | 6,118.1 | 1.36× faster |
| rint | 1,024 elements | 629.4 | 460.2 | 1.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,505.5 | 2,549.0 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 1,483.0 | 1,077.3 | 1.38× faster |
| Array method: ravel | 1,024 elements | 139.5 | 101.2 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 729.5 | 1.38× faster |
| Output reuse: multiply | 512 × 3, float64 | 965.8 | 697.8 | 1.38× faster |
| squeeze | 1 × 3 | 280.1 | 202.3 | 1.38× faster |
| Array method: ravel | 3 elements | 139.9 | 101.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,577.5 | 1,138.0 | 1.39× faster |
| Output reuse: cos | 8 × 3, float64 | 530.8 | 382.9 | 1.39× faster |
| isfinite | 1,024 elements | 601.3 | 432.6 | 1.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 524.0 | 376.8 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,470.9 | 1,057.6 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,605.0 | 2,592.0 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 966.0 | 691.5 | 1.40× faster |
| hypot | 1,024 elements | 9,113.9 | 6,484.9 | 1.41× faster |
| integer multiply | 1,024 elements, int64 | 775.5 | 549.6 | 1.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,555.0 | 3,217.5 | 1.42× faster |
| frombuffer.writable | 3 elements | 238.1 | 168.0 | 1.42× faster |
| sign | 1,024 elements | 1,211.9 | 852.8 | 1.42× faster |
| float64 | scalar 3 | 131.6 | 92.6 | 1.42× faster |
| Output reuse: tan | 8 × 3, float64 | 547.6 | 385.3 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,093.5 | 765.5 | 1.43× faster |
| Array method: prod | 1,024 elements | 1,728.0 | 1,207.7 | 1.43× faster |
| Output reuse: floor divide | 8 × 3, float64 | 845.7 | 590.1 | 1.43× faster |
| Arguments: take clip | 8 × 3, float64 | 973.9 | 679.1 | 1.43× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,935.3 | 1,348.9 | 1.43× faster |
| Output reuse: sin | 8 × 3, float64 | 548.5 | 381.1 | 1.44× faster |
| take | 1,024 elements | 2,258.0 | 1,568.1 | 1.44× faster |
| ceil | 1,024 elements | 611.5 | 423.7 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,236.5 | 855.5 | 1.45× faster |
| frombuffer.writable | 1,024 elements | 243.7 | 168.1 | 1.45× faster |
| float64 | scalar 1,024 | 132.4 | 91.1 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,693.0 | 3,224.0 | 1.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,658.0 | 2,504.0 | 1.46× faster |
| floor | 1,024 elements | 617.1 | 421.8 | 1.46× faster |
| atleast 1d | 1,024 elements | 242.8 | 165.7 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,705.5 | 3,202.5 | 1.47× faster |
| subtract | 1,024 elements | 765.9 | 519.3 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,388.0 | 940.5 | 1.48× faster |
| atleast 1d | 3 elements | 244.0 | 165.2 | 1.48× faster |
| sqrt out | 512 elements | 781.9 | 529.3 | 1.48× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,003.4 | 678.3 | 1.48× faster |
| fromiter | 1,024 elements | 19,679.4 | 13,252.0 | 1.49× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 809.7 | 542.8 | 1.49× faster |
| Array method: reshape | 3 elements | 208.5 | 139.1 | 1.50× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.5 | 705.0 | 1.50× faster |
| iterable | 3 elements | 125.4 | 83.2 | 1.51× faster |
| zeros | 3 elements | 169.0 | 111.7 | 1.51× faster |
| Arguments: fromiter count | 512 Python integers | 10,394.6 | 6,848.3 | 1.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,599.4 | 16,805.5 | 1.52× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,818.0 | 1,193.0 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,365.7 | 1,551.0 | 1.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,619.8 | 16,795.6 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,902.0 | 13,696.5 | 1.53× faster |
| bitwise or | 1,024 elements | 679.7 | 444.6 | 1.53× faster |
| Output reuse: remainder | 8 × 3, float64 | 815.6 | 533.3 | 1.53× faster |
| integer minimum | 1,024 elements, int64 | 788.7 | 515.4 | 1.53× faster |
| bitwise and | 1,024 elements | 678.7 | 443.2 | 1.53× faster |
| iterable | 1,024 elements | 126.0 | 82.2 | 1.53× faster |
| concatenate | 1,024 elements | 1,061.7 | 692.1 | 1.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,302.9 | 17,060.2 | 1.54× faster |
| frombuffer | 3 elements | 255.5 | 165.7 | 1.54× faster |
| frombuffer | 1,024 elements | 256.1 | 165.9 | 1.54× faster |
| integer divide | 1,024 elements, int64 | 2,396.4 | 1,551.8 | 1.54× faster |
| concatenate | 3 elements | 577.5 | 372.9 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,788.5 | 2,445.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,011.0 | 5,157.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,856.0 | 3,121.5 | 1.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,673.9 | 2,360.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.7 | 299.5 | 1.56× faster |
| empty | 3 elements | 167.2 | 107.2 | 1.56× faster |
| diagonal | 1 × 3 | 605.9 | 388.0 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,391.2 | 3,450.0 | 1.56× faster |
| Output reuse: invert | 512 × 3, int64 | 693.7 | 443.9 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 469.3 | 299.3 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,899.0 | 2,480.5 | 1.57× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,537.4 | 2,245.8 | 1.58× faster |
| in-place floor divide | 1,024 elements | 2,017.5 | 1,280.0 | 1.58× faster |
| negative | 1,024 elements | 547.8 | 347.2 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,995.5 | 2,530.5 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,364.0 | 5,294.5 | 1.58× faster |
| bitwise xor | 1,024 elements | 702.8 | 444.8 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,132.5 | 2,615.0 | 1.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,052.0 | 2,561.5 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 961.2 | 607.4 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 387.4 | 244.8 | 1.58× faster |
| flip | 3 elements | 413.6 | 261.0 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,443.3 | 1,540.9 | 1.59× faster |
| empty | 1,024 elements | 197.9 | 124.7 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,251.5 | 13,354.0 | 1.59× faster |
| integer maximum | 1,024 elements, int64 | 825.7 | 517.0 | 1.60× faster |
| less | 1,024 elements | 548.8 | 343.5 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,819.5 | 13,020.0 | 1.60× faster |
| flip | 1,024 elements | 417.8 | 261.1 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 405.4 | 252.8 | 1.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,234.8 | 769.9 | 1.60× faster |
| isinf | 1,024 elements | 589.9 | 367.5 | 1.61× faster |
| Output reuse: subtract | 512 × 3, float64 | 961.9 | 598.9 | 1.61× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,590.5 | 989.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,855.5 | 12,966.5 | 1.61× faster |
| nvarray | 3 elements | 169.1 | 104.7 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,613.0 | 5,323.0 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,448.9 | 2,125.1 | 1.62× faster |
| repeat | 1,024 elements | 2,874.7 | 1,769.7 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,248.5 | 767.0 | 1.63× faster |
| where(condition): 1d | 8 elements | 373.1 | 229.2 | 1.63× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,105.6 | 678.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,885.5 | 5,429.0 | 1.64× faster |
| var | 1,024 elements | 10,163.4 | 6,197.9 | 1.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 672.7 | 410.0 | 1.64× faster |
| indices | 32 × 32 | 3,114.2 | 1,891.0 | 1.65× faster |
| Output reuse: log | 512 × 3, float64 | 8,823.1 | 5,355.2 | 1.65× faster |
| log | 1,024 elements | 6,053.9 | 3,673.7 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,182.5 | 2,538.0 | 1.65× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,108.7 | 672.5 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,229.5 | 2,564.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,019.0 | 11,415.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,310.0 | 10,988.5 | 1.67× faster |
| Arguments: take clip | 512 × 3, float64 | 2,412.6 | 1,447.4 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,171.5 | 10,298.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,233.5 | 2,538.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,636.5 | 2,778.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,560.0 | 2,727.0 | 1.67× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,164.0 | 1,294.1 | 1.67× faster |
| greater equal | 1,024 elements | 575.6 | 343.5 | 1.68× faster |
| atleast 2d | 1,024 elements | 462.4 | 275.4 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,973.5 | 11,298.0 | 1.68× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,221.0 | 724.5 | 1.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,103.9 | 654.4 | 1.69× faster |
| ndim | 3 elements | 179.9 | 106.5 | 1.69× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,150.7 | 3,046.7 | 1.69× faster |
| ndim | 1,024 elements | 179.8 | 106.3 | 1.69× faster |
| zeros | 1,024 elements | 321.8 | 190.2 | 1.69× faster |
| multiply | 1,024 elements | 819.2 | 484.0 | 1.69× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,708.2 | 2,779.2 | 1.69× faster |
| logical or | 1,024 elements | 1,611.8 | 948.8 | 1.70× faster |
| Output reuse: isinf | 512 × 3, float64 | 664.2 | 390.9 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,904.0 | 2,884.5 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,583.5 | 930.5 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 942.0 | 550.0 | 1.71× faster |
| copysign | 3 elements | 396.4 | 231.3 | 1.71× faster |
| bincount | 3 elements | 351.1 | 204.7 | 1.72× faster |
| fromiter | 3 elements | 540.1 | 314.5 | 1.72× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,277.5 | 1,896.5 | 1.73× faster |
| Output reuse: exp | 512 × 3, float64 | 8,654.7 | 5,007.7 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,194.0 | 1,848.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,836.5 | 10,886.5 | 1.73× faster |
| random.rand | 1,024 elements | 6,177.9 | 3,558.7 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 441.0 | 254.0 | 1.74× faster |
| empty like | 3 elements | 279.2 | 160.8 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,036.0 | 12,109.0 | 1.74× faster |
| diagonal | 32 × 32 | 613.5 | 353.1 | 1.74× faster |
| array | 3 elements | 323.3 | 185.4 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,481.6 | 1,422.7 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 452.0 | 258.5 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,409.5 | 11,662.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,793.0 | 3,874.5 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,614.0 | 920.5 | 1.75× faster |
| less equal | 1,024 elements | 551.2 | 313.9 | 1.76× faster |
| Output reuse: isfinite | 512 × 3, float64 | 683.2 | 387.8 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,798.0 | 3,857.0 | 1.76× faster |
| not equal | 1,024 elements | 554.6 | 314.5 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,986.0 | 2,827.0 | 1.76× faster |
| var | 3 elements | 8,479.1 | 4,803.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,306.5 | 4,698.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,599.5 | 2,036.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,638.5 | 926.5 | 1.77× faster |
| integer negative | 1,024 elements, int64 | 579.1 | 327.3 | 1.77× faster |
| operator.xor | 1,024 elements | 724.9 | 409.6 | 1.77× faster |
| Array method: min | 1,024 elements | 735.8 | 415.5 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 441.8 | 249.4 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,643.0 | 3,182.0 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,891.5 | 9,519.0 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,614.0 | 3,154.5 | 1.78× faster |
| greater | 1,024 elements | 612.1 | 343.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,426.5 | 4,728.5 | 1.78× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 949.0 | 532.0 | 1.78× faster |
| column stack | 1,024 elements | 2,584.3 | 1,448.6 | 1.78× faster |
| exp | 1,024 elements | 6,057.7 | 3,394.9 | 1.78× faster |
| size | 3 elements | 217.7 | 121.9 | 1.79× faster |
| add | 3 elements | 369.6 | 206.7 | 1.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,751.5 | 2,098.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,462.5 | 817.5 | 1.79× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,408.5 | 787.0 | 1.79× faster |
| equal | 1,024 elements | 562.0 | 313.9 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 753.5 | 420.8 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,662.0 | 928.0 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 450.0 | 251.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,235.5 | 11,839.0 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 436.0 | 243.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,827.0 | 11,606.5 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 776.9 | 432.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.7 | 243.0 | 1.80× faster |
| subtract | 3 elements | 368.3 | 204.3 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,661.0 | 12,003.5 | 1.80× faster |
| multiply | 3 elements | 369.1 | 204.4 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,623.5 | 2,559.0 | 1.81× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,292.5 | 715.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,951.0 | 2,735.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 456.5 | 251.9 | 1.81× faster |
| fmax | 3 elements | 428.6 | 236.4 | 1.81× faster |
| Output reuse: radians | 8 × 3, float64 | 397.1 | 218.9 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,120.2 | 617.2 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,347.0 | 11,741.5 | 1.82× faster |
| atleast 2d | 3 elements | 462.5 | 254.1 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,405.5 | 772.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,893.5 | 4,883.0 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 499.6 | 274.2 | 1.82× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 985.0 | 540.5 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,392.5 | 764.0 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.3 | 208.1 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 457.0 | 250.0 | 1.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 947.6 | 518.2 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 981.5 | 536.4 | 1.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,578.8 | 862.2 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,195.5 | 1,198.5 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,033.5 | 564.0 | 1.83× faster |
| size | 1,024 elements | 222.0 | 121.1 | 1.83× faster |
| fabs | 3 elements | 360.0 | 196.2 | 1.83× faster |
| fmin | 3 elements | 439.4 | 238.8 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,919.5 | 4,843.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,483.5 | 9,482.5 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,457.5 | 790.5 | 1.84× faster |
| sinh | 3 elements | 396.7 | 214.8 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 441.5 | 239.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,287.0 | 1,779.0 | 1.85× faster |
| log2 | 3 elements | 380.8 | 205.6 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,820.0 | 2,601.5 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,078.0 | 2,739.5 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,259.0 | 1,218.5 | 1.85× faster |
| integer operator.negative | 1,024 elements, int64 | 593.5 | 320.1 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,166.0 | 2,783.5 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,426.0 | 766.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,082.5 | 3,792.5 | 1.87× faster |
| arcsinh | 3 elements | 404.1 | 216.1 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,880.0 | 2,609.0 | 1.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,072.5 | 573.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,798.0 | 2,024.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,350.5 | 3,918.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,310.5 | 698.5 | 1.88× faster |
| Array method: max | 1,024 elements | 745.8 | 397.4 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 3,024.0 | 1,609.4 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,422.5 | 9,267.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,474.5 | 782.5 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,031.5 | 547.0 | 1.89× faster |
| Array method: flatten | 3 elements | 248.7 | 131.7 | 1.89× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,266.4 | 14,419.5 | 1.89× faster |
| searchsorted | 1,024 elements | 13,695.6 | 7,232.9 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,652.0 | 2,455.0 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,846.5 | 2,029.0 | 1.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,303.5 | 687.5 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,259.0 | 2,245.5 | 1.90× faster |
| Array method: copy | 3 elements | 242.7 | 127.8 | 1.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,814.5 | 2,008.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 817.6 | 429.7 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,718.0 | 2,478.0 | 1.90× faster |
| invert | 1,024 elements | 575.9 | 301.5 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,833.0 | 2,006.0 | 1.91× faster |
| sin out | 8 elements | 433.0 | 226.4 | 1.91× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,331.5 | 696.0 | 1.91× faster |
| expm1 | 3 elements | 376.5 | 196.8 | 1.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,175.5 | 614.0 | 1.91× faster |
| Array method: all | 1,024 elements | 1,306.5 | 681.9 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,511.5 | 788.5 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,465.5 | 764.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,586.5 | 2,389.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,009.0 | 2,609.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,880.5 | 2,019.5 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,267.0 | 8,982.0 | 1.92× faster |
| bitwise invert | 1,024 elements | 584.6 | 304.0 | 1.92× faster |
| absolute | 1,024 elements | 594.9 | 309.1 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,041.0 | 2,617.5 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,562.0 | 2,366.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,174.0 | 2,682.5 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,552.5 | 803.0 | 1.93× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.5 | 362.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,069.0 | 2,614.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,891.5 | 2,520.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,880.0 | 2,513.0 | 1.94× faster |
| empty like | 1,024 elements | 311.6 | 160.2 | 1.95× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,795.6 | 2,464.2 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,488.0 | 764.0 | 1.95× faster |
| logical xor | 3 elements | 369.2 | 189.4 | 1.95× faster |
| bitwise not | 1,024 elements | 588.8 | 302.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,053.0 | 2,590.5 | 1.95× faster |
| log1p | 3 elements | 381.2 | 195.4 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,545.0 | 791.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,256.0 | 9,341.5 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,555.0 | 2,324.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,003.0 | 2,552.0 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,281.0 | 1,163.5 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,459.0 | 2,782.5 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,881.0 | 1,467.5 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,322.5 | 8,818.0 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,269.5 | 646.0 | 1.97× faster |
| log10 | 3 elements | 383.6 | 195.0 | 1.97× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,585.0 | 805.5 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,338.0 | 679.5 | 1.97× faster |
| arctan2 | 3 elements | 402.2 | 204.1 | 1.97× faster |
| Output reuse: greater | 512 × 3, float64 | 842.0 | 427.1 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,229.5 | 2,652.5 | 1.97× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 708.5 | 358.5 | 1.98× faster |
| Output reuse: divide | 8 × 3, float64 | 653.7 | 330.4 | 1.98× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,493.5 | 754.5 | 1.98× faster |
| rint | 3 elements | 366.7 | 185.1 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 655.8 | 330.6 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,135.5 | 2,586.5 | 1.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,374.0 | 2,703.5 | 1.99× faster |
| log | 3 elements | 372.9 | 187.4 | 1.99× faster |
| integer less equal | 1,024 elements, int64 | 657.3 | 330.3 | 1.99× faster |
| logical or | 3 elements | 373.4 | 187.6 | 1.99× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,397.7 | 2,710.8 | 1.99× faster |
| Output reuse: concatenate | 8 × 3, float64 | 790.3 | 396.7 | 1.99× faster |
| integer less | 1,024 elements, int64 | 655.4 | 328.9 | 1.99× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,741.5 | 1,877.5 | 1.99× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,051.5 | 527.5 | 1.99× faster |
| Output reuse: abs | 512 × 3, float64 | 1,000.3 | 501.7 | 1.99× faster |
| nvarray | 1,024 elements | 328.0 | 164.4 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,518.0 | 760.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,167.0 | 1,583.5 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,158.5 | 2,078.0 | 2.00× faster |
| rad2deg | 3 elements | 326.3 | 162.8 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,158.0 | 577.5 | 2.01× faster |
| Output reuse: add | 8 × 3, float64 | 648.2 | 323.1 | 2.01× faster |
| fmin.different | 3 elements | 403.0 | 200.8 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 301.1 | 149.9 | 2.01× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,879.0 | 1,432.5 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,813.5 | 3,886.0 | 2.01× faster |
| degrees | 3 elements | 327.0 | 162.6 | 2.01× faster |
| abs | 1,024 elements | 596.8 | 296.7 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,086.5 | 2,029.0 | 2.01× faster |
| where(condition): 2d | 8 × 2 | 667.0 | 331.1 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,752.5 | 11,773.5 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,328.0 | 1,649.0 | 2.02× faster |
| 3D vector subtraction | pre-existing rows | 396.5 | 196.4 | 2.02× faster |
| divide | 3 elements | 357.0 | 176.8 | 2.02× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,134.5 | 561.6 | 2.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,879.5 | 3,403.0 | 2.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,536.5 | 11,638.0 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,694.0 | 2,320.5 | 2.02× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,322.5 | 653.5 | 2.02× faster |
| arcsin | 3 elements | 375.1 | 185.3 | 2.02× faster |
| true divide | 3 elements | 357.1 | 176.4 | 2.02× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,019.3 | 503.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,648.0 | 2,294.5 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,617.0 | 2,277.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,883.5 | 10,298.5 | 2.03× faster |
| 2D vector subtraction | pre-existing rows | 396.0 | 195.1 | 2.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,406.0 | 692.7 | 2.03× faster |
| 3D vector addition | pre-existing rows | 399.8 | 196.9 | 2.03× faster |
| arctan | 3 elements | 375.6 | 184.9 | 2.03× faster |
| cumprod | 1,024 elements | 5,177.3 | 2,546.8 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,440.5 | 1,692.0 | 2.03× faster |
| exp | 3 elements | 373.8 | 183.8 | 2.03× faster |
| 2D vector addition | pre-existing rows | 399.2 | 196.0 | 2.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,994.6 | 1,960.8 | 2.04× faster |
| 3D vector component-wise multiplication | pre-existing rows | 400.0 | 196.2 | 2.04× faster |
| radians | 3 elements | 326.6 | 160.1 | 2.04× faster |
| Output reuse: multiply | 8 × 3, float64 | 646.2 | 316.7 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,028.0 | 1,971.6 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,943.5 | 2,419.5 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,121.0 | 10,824.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,218.0 | 1,574.0 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.7 | 195.3 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,051.0 | 12,238.0 | 2.05× faster |
| Output reuse: subtract | 8 × 3, float64 | 645.2 | 315.1 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,408.5 | 1,664.5 | 2.05× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,923.5 | 1,427.5 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,680.5 | 3,740.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,304.0 | 2,575.5 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,269.0 | 10,808.5 | 2.06× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,176.0 | 570.5 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 681.8 | 330.4 | 2.06× faster |
| interp.periodic | 1,024 elements | 38,094.9 | 18,451.6 | 2.06× faster |
| Array method: copy | 1,024 elements | 424.6 | 205.4 | 2.07× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,196.5 | 578.5 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,427.0 | 10,358.5 | 2.07× faster |
| deg2rad | 3 elements | 331.0 | 159.6 | 2.07× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 716.0 | 345.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,853.5 | 1,374.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,183.0 | 1,533.0 | 2.08× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,446.5 | 2,623.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,394.0 | 2,596.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,669.5 | 2,726.5 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 534.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,477.0 | 2,149.5 | 2.08× faster |
| integer operator.greater | 1,024 elements, int64 | 682.7 | 327.3 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,893.5 | 1,386.5 | 2.09× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 745.3 | 356.8 | 2.09× faster |
| integer operator.invert | 1,024 elements, int64 | 619.0 | 296.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,499.0 | 2,151.0 | 2.09× faster |
| integer operator.less | 1,024 elements, int64 | 681.8 | 325.5 | 2.09× faster |
| signbit | 3 elements | 364.9 | 174.2 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,197.0 | 1,526.0 | 2.10× faster |
| operator.divmod | 3 elements | 977.3 | 466.0 | 2.10× faster |
| integer operator.less equal | 1,024 elements, int64 | 685.8 | 326.8 | 2.10× faster |
| integer divmod | 3 elements, int64 | 935.5 | 445.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,107.0 | 1,479.0 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,311.5 | 624.0 | 2.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,216.0 | 1,530.0 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,916.0 | 1,862.5 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 634.0 | 301.5 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,816.0 | 2,765.0 | 2.10× faster |
| Output reuse: fabs | 8 × 3, float64 | 397.5 | 188.9 | 2.10× faster |
| integer add | 3 elements, int64 | 364.3 | 173.0 | 2.11× faster |
| Array method: flatten | 1,024 elements | 428.7 | 203.5 | 2.11× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,983.5 | 941.5 | 2.11× faster |
| prod | 1,024 elements | 2,405.8 | 1,140.1 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.5 | 552.5 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,138.5 | 1,484.0 | 2.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 754.2 | 356.6 | 2.11× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 756.7 | 357.6 | 2.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 688.4 | 325.3 | 2.12× faster |
| integer subtract | 3 elements, int64 | 362.9 | 171.4 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,655.0 | 12,110.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,908.0 | 900.5 | 2.12× faster |
| arange | 1,024 elements | 713.3 | 336.6 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,392.8 | 656.8 | 2.12× faster |
| copy | 3 elements | 428.8 | 202.1 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,734.0 | 817.0 | 2.12× faster |
| Output reuse: less | 512 × 3, float64 | 816.7 | 384.5 | 2.12× faster |
| random.uniform | 1,024 elements | 7,804.2 | 3,673.6 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,580.5 | 1,683.0 | 2.13× faster |
| integer multiply | 3 elements, int64 | 363.4 | 170.6 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,598.5 | 8,731.0 | 2.13× faster |
| Output reuse: not equal | 512 × 3, float64 | 811.0 | 380.7 | 2.13× faster |
| Output reuse: equal | 512 × 3, float64 | 817.0 | 382.8 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,213.5 | 1,504.5 | 2.14× faster |
| integer equal | 1,024 elements, int64 | 581.5 | 271.9 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.5 | 575.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,299.0 | 1,539.5 | 2.14× faster |
| Array method: astype | 3 elements | 308.3 | 143.8 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 21,958.0 | 10,236.5 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,996.0 | 1,396.5 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,020.0 | 2,339.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,474.5 | 2,084.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 384.7 | 179.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,354.5 | 2,026.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,287.5 | 1,994.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,640.5 | 1,693.0 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,191.5 | 554.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,722.0 | 2,194.0 | 2.15× faster |
| Output reuse: rint | 8 × 3, float64 | 373.4 | 173.4 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,137.5 | 1,455.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,512.5 | 2,091.5 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.5 | 561.5 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,275.5 | 1,517.0 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.5 | 560.5 | 2.16× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,477.0 | 5,776.7 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,137.0 | 10,702.5 | 2.16× faster |
| Output reuse: less equal | 512 × 3, float64 | 826.7 | 381.8 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,101.5 | 1,892.5 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,704.0 | 786.0 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,332.5 | 614.5 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,942.5 | 895.5 | 2.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,105.5 | 1,430.8 | 2.17× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 667.5 | 307.5 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,057.0 | 23,023.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,309.5 | 1,521.0 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,280.0 | 587.5 | 2.18× faster |
| integer remainder | 3 elements, int64 | 384.2 | 176.3 | 2.18× faster |
| isinf | 3 elements | 378.2 | 173.5 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,107.0 | 10,133.0 | 2.18× faster |
| Output reuse: sqrt | 8 × 3, float64 | 378.2 | 173.3 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,655.5 | 1,673.0 | 2.18× faster |
| integer mod | 3 elements, int64 | 386.9 | 176.9 | 2.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,636.0 | 2,118.5 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,138.5 | 520.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,616.0 | 8,495.5 | 2.19× faster |
| copy | 1,024 elements | 629.5 | 287.1 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.5 | 526.5 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,452.0 | 662.0 | 2.19× faster |
| arcsinh | 1,024 elements | 16,989.7 | 7,744.8 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,962.5 | 8,187.5 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 643.0 | 293.0 | 2.19× faster |
| isnan | 3 elements | 377.6 | 172.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,224.0 | 557.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,186.5 | 539.0 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,363.5 | 1,526.5 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,113.0 | 8,217.0 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,082.9 | 1,398.1 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,269.0 | 575.0 | 2.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,834.3 | 5,361.2 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,942.0 | 1,332.5 | 2.21× faster |
| Output reuse: sign | 8 × 3, float64 | 411.0 | 186.0 | 2.21× faster |
| Arguments: interp period | 512 elements | 16,467.9 | 7,436.3 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,637.0 | 2,093.5 | 2.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.0 | 516.0 | 2.22× faster |
| right shift | 1,024 elements | 766.7 | 345.5 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,732.0 | 1,680.5 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,975.5 | 8,090.5 | 2.22× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 809.9 | 363.3 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 653.0 | 292.5 | 2.23× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 681.0 | 305.0 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.0 | 541.0 | 2.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,326.5 | 1,936.5 | 2.23× faster |
| isfinite | 3 elements | 381.7 | 170.8 | 2.23× faster |
| hypot | 3 elements | 382.3 | 170.9 | 2.24× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 715.0 | 319.5 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,184.5 | 529.0 | 2.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.0 | 488.5 | 2.24× faster |
| copysign | 1,024 elements | 1,250.8 | 558.4 | 2.24× faster |
| bitwise and | 3 elements | 363.4 | 162.0 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,252.5 | 558.0 | 2.24× faster |
| bitwise or | 3 elements | 364.0 | 162.1 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,237.5 | 550.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,892.5 | 1,285.5 | 2.25× faster |
| right shift | 3 elements | 365.7 | 162.5 | 2.25× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,903.3 | 2,177.9 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,295.5 | 1,906.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.5 | 551.5 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 380.6 | 168.6 | 2.26× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,520.7 | 2,444.3 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,841.5 | 1,700.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,928.0 | 10,580.5 | 2.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 492.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,778.0 | 2,112.0 | 2.26× faster |
| Output reuse: ceil | 8 × 3, float64 | 403.3 | 178.2 | 2.26× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,159.9 | 954.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,821.0 | 2,129.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,252.5 | 22,628.0 | 2.27× faster |
| bitwise xor | 3 elements | 367.9 | 162.4 | 2.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,630.0 | 2,043.5 | 2.27× faster |
| integer operator.equal | 1,024 elements, int64 | 605.3 | 267.1 | 2.27× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,221.0 | 538.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,826.5 | 1,245.0 | 2.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,626.5 | 716.0 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 878.5 | 386.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,328.0 | 8,051.5 | 2.28× faster |
| argmax | 1,024 elements | 1,167.1 | 512.7 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,963.0 | 2,179.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.1 | 166.0 | 2.28× faster |
| sqrt out | 8 elements | 375.4 | 164.7 | 2.28× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 725.5 | 318.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,182.5 | 5,335.0 | 2.28× faster |
| Output reuse: abs | 8 × 3, float64 | 393.7 | 172.4 | 2.28× faster |
| tan | 3 elements | 340.9 | 149.2 | 2.28× faster |
| integer not equal | 1,024 elements, int64 | 623.4 | 272.7 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 749.5 | 327.5 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.0 | 573.5 | 2.29× faster |
| integer pow | 3 elements, int64 | 363.9 | 158.9 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,366.5 | 1,906.0 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 388.9 | 169.7 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,285.0 | 560.5 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 23,993.0 | 10,460.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,514.0 | 1,967.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,862.5 | 1,247.0 | 2.30× faster |
| integer power | 3 elements, int64 | 364.4 | 158.7 | 2.30× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 719.0 | 312.5 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,243.5 | 539.5 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,692.5 | 1,167.5 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,309.5 | 1,434.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,763.0 | 1,630.5 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,456.5 | 1,930.0 | 2.31× faster |
| Output reuse: floor | 8 × 3, float64 | 407.4 | 176.4 | 2.31× faster |
| left shift | 3 elements | 372.2 | 161.1 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,270.0 | 1,415.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,357.5 | 1,882.5 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,535.0 | 1,959.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,282.5 | 2,713.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,302.5 | 10,928.0 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.5 | 555.5 | 2.32× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,478.5 | 11,433.0 | 2.32× faster |
| cos | 3 elements | 341.8 | 147.2 | 2.32× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.5 | 545.5 | 2.32× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,206.5 | 518.5 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,325.0 | 568.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,004.5 | 2,146.5 | 2.33× faster |
| minimum | 3 elements | 381.0 | 163.4 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,000.5 | 7,717.5 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.0 | 482.0 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,871.0 | 1,228.5 | 2.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 693.0 | 296.5 | 2.34× faster |
| logical and | 3 elements | 373.0 | 159.5 | 2.34× faster |
| Output reuse: isnan | 8 × 3, float64 | 391.5 | 167.4 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 548.0 | 2.34× faster |
| Output reuse: isfinite | 8 × 3, float64 | 394.0 | 168.4 | 2.34× faster |
| sin | 3 elements | 341.3 | 145.8 | 2.34× faster |
| integer operator.power | 1,024 elements, int64 | 2,414.4 | 1,031.1 | 2.34× faster |
| Array protocol: pickle | 3 int64 elements | 4,241.3 | 1,811.0 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,326.0 | 566.0 | 2.34× faster |
| arange | 3 elements | 398.1 | 169.9 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 888.5 | 379.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,294.5 | 10,768.5 | 2.35× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,341.5 | 571.0 | 2.35× faster |
| integer operator.subtract | 3 elements, int64 | 391.0 | 166.4 | 2.35× faster |
| ceil | 3 elements | 356.3 | 151.3 | 2.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,853.0 | 1,211.5 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.5 | 556.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,337.5 | 2,688.5 | 2.36× faster |
| left shift | 1,024 elements | 690.1 | 291.8 | 2.36× faster |
| maximum | 3 elements | 381.0 | 161.1 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 386.6 | 163.3 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,124.0 | 474.5 | 2.37× faster |
| arccos | 3 elements | 336.7 | 141.9 | 2.37× faster |
| Output reuse: isinf | 8 × 3, float64 | 394.3 | 166.1 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 870.5 | 366.5 | 2.38× faster |
| unravel index | 3 elements | 766.3 | 322.6 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,259.5 | 530.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,139.5 | 7,626.5 | 2.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,314.5 | 552.0 | 2.38× faster |
| floor | 3 elements | 356.5 | 149.7 | 2.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 726.5 | 305.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,792.0 | 752.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,776.0 | 7,449.0 | 2.39× faster |
| integer equal | 3 elements, int64 | 365.4 | 153.1 | 2.39× faster |
| nonzero | 3 elements | 505.3 | 211.5 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 385.5 | 161.3 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,065.0 | 1,699.5 | 2.39× faster |
| integer pow | 1,024 elements, int64 | 2,369.2 | 990.3 | 2.39× faster |
| integer greater equal | 3 elements, int64 | 370.3 | 154.7 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 834.5 | 348.5 | 2.39× faster |
| Output reuse: negative | 8 × 3, float64 | 408.1 | 170.4 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 394.5 | 164.4 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,862.5 | 2,025.0 | 2.40× faster |
| integer power | 1,024 elements, int64 | 2,378.6 | 990.4 | 2.40× faster |
| transpose | 16 × 64 | 366.2 | 152.4 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,840.5 | 1,598.0 | 2.40× faster |
| divmod | 3 elements | 926.7 | 385.2 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,055.7 | 854.2 | 2.41× faster |
| vstack | 1,024 elements | 2,257.6 | 938.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,962.5 | 3,306.5 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 737.0 | 306.0 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 406.6 | 168.6 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,804.0 | 747.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,143.0 | 3,370.5 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,232.5 | 10,441.5 | 2.42× faster |
| transpose | 1 × 3 | 359.5 | 148.7 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,121.0 | 463.5 | 2.42× faster |
| integer operator.multiply | 3 elements, int64 | 393.7 | 162.7 | 2.42× faster |
| in-place right shift | 1,024 elements | 1,278.0 | 528.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 899.5 | 371.5 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,344.5 | 555.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 837.0 | 345.0 | 2.43× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,886.9 | 3,657.6 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,201.5 | 494.5 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,130.0 | 9,505.0 | 2.43× faster |
| logical not | 3 elements | 335.7 | 137.9 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,303.0 | 535.0 | 2.44× faster |
| Output reuse: round | 8 × 3, float64 | 925.9 | 379.9 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 883.5 | 362.5 | 2.44× faster |
| not equal | 3 elements | 376.9 | 154.6 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,980.0 | 1,221.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,902.5 | 1,189.5 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,117.5 | 1,686.0 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,324.5 | 542.0 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,859.0 | 1,576.5 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.5 | 523.5 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,105.0 | 1,675.0 | 2.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,257.5 | 513.0 | 2.45× faster |
| integer greater | 3 elements, int64 | 370.0 | 150.9 | 2.45× faster |
| integer operator.not equal | 1,024 elements, int64 | 652.6 | 266.0 | 2.45× faster |
| isscalar | 1,024 elements | 685.1 | 279.2 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,820.0 | 1,556.0 | 2.46× faster |
| equal | 3 elements | 379.2 | 154.4 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 846.5 | 344.5 | 2.46× faster |
| shape | 1,024 elements | 205.5 | 83.6 | 2.46× faster |
| integer less equal | 3 elements, int64 | 368.0 | 149.7 | 2.46× faster |
| isscalar | 3 elements | 685.0 | 278.5 | 2.46× faster |
| shape | 3 elements | 206.2 | 83.7 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,934.0 | 2,000.5 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,982.5 | 1,209.0 | 2.47× faster |
| Output reuse: hypot | 8 × 3, float64 | 818.5 | 331.6 | 2.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,401.0 | 567.5 | 2.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,289.5 | 521.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,944.0 | 1,997.5 | 2.48× faster |
| integer less | 3 elements, int64 | 371.1 | 149.9 | 2.48× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,322.5 | 534.0 | 2.48× faster |
| Output reuse: take | 512 × 3, float64 | 3,532.0 | 1,424.9 | 2.48× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,786.5 | 720.0 | 2.48× faster |
| arctan | 1,024 elements | 6,199.2 | 2,498.1 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.0 | 528.5 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 848.0 | 341.5 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 868.0 | 349.5 | 2.48× faster |
| around.decimals | 3 elements | 2,335.1 | 940.1 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,405.0 | 9,420.5 | 2.48× faster |
| interp.unordered | 3 elements | 776.2 | 312.4 | 2.48× faster |
| less | 3 elements | 378.6 | 152.2 | 2.49× faster |
| bitwise not | 3 elements | 333.1 | 133.8 | 2.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,998.0 | 2,007.5 | 2.49× faster |
| invert | 3 elements | 333.5 | 133.8 | 2.49× faster |
| integer positive | 3 elements, int64 | 328.4 | 131.6 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,143.0 | 1,660.0 | 2.50× faster |
| bitwise invert | 3 elements | 333.2 | 133.5 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,987.5 | 1,995.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,315.0 | 526.0 | 2.50× faster |
| log1p | 1,024 elements | 8,348.7 | 3,338.5 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,303.0 | 520.5 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,255.5 | 1,299.5 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,675.5 | 9,037.0 | 2.51× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,342.0 | 534.5 | 2.51× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,334.7 | 530.7 | 2.51× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 578.6 | 229.8 | 2.52× faster |
| where | 1,024 elements | 1,696.1 | 673.5 | 2.52× faster |
| interp | 3 elements | 779.5 | 308.9 | 2.52× faster |
| positive | 3 elements | 334.0 | 132.3 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,228.5 | 486.0 | 2.53× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,357.5 | 536.5 | 2.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,364.0 | 539.0 | 2.53× faster |
| integer not equal | 3 elements, int64 | 386.9 | 152.8 | 2.53× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,875.1 | 740.3 | 2.53× faster |
| squared distance | 1,024 elements | 1,675.3 | 661.4 | 2.53× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,335.0 | 527.0 | 2.53× faster |
| arcsin | 1,024 elements | 6,174.6 | 2,435.5 | 2.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,238.5 | 488.5 | 2.54× faster |
| integer minimum | 3 elements, int64 | 371.7 | 146.6 | 2.54× faster |
| count nonzero | 3 elements | 268.7 | 105.8 | 2.54× faster |
| sign | 3 elements | 341.5 | 134.4 | 2.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,099.0 | 825.0 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 386.6 | 151.9 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 853.0 | 335.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,323.5 | 1,694.0 | 2.55× faster |
| reshape | 1,024 elements | 631.2 | 247.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,213.0 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,361.0 | 532.5 | 2.56× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,973.7 | 772.2 | 2.56× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.5 | 153.6 | 2.56× faster |
| greater | 3 elements | 391.9 | 152.7 | 2.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,105.0 | 3,157.5 | 2.57× faster |
| integer negative | 3 elements, int64 | 349.1 | 136.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,404.5 | 547.0 | 2.57× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 955.0 | 371.7 | 2.57× faster |
| integer maximum | 3 elements, int64 | 372.6 | 145.0 | 2.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 395.3 | 153.8 | 2.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.0 | 585.0 | 2.57× faster |
| operator.left shift | 1,024 elements | 730.2 | 283.9 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,553.3 | 991.1 | 2.58× faster |
| operator.floordiv | 3 elements | 442.5 | 171.7 | 2.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,285.5 | 9,805.5 | 2.58× faster |
| Output reuse: negative | 512 × 3, float64 | 1,147.5 | 444.7 | 2.58× faster |
| operator.right shift | 1,024 elements | 823.8 | 318.7 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,142.0 | 1,215.5 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,169.5 | 1,226.0 | 2.59× faster |
| operator.xor | 3 elements | 399.6 | 154.5 | 2.59× faster |
| Output reuse: vecdot | 8 × 3, float64 | 941.1 | 363.6 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,193.0 | 1,233.5 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,332.0 | 9,007.0 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,324.0 | 511.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,451.0 | 2,103.5 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,282.0 | 2,038.0 | 2.59× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,166.0 | 8,162.0 | 2.59× faster |
| log2 | 1,024 elements | 7,399.0 | 2,852.6 | 2.59× faster |
| array equiv | 1,024 elements | 1,906.4 | 734.4 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,340.5 | 2,055.5 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,903.5 | 1,502.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,828.5 | 1,470.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 876.5 | 336.5 | 2.60× faster |
| integer abs | 3 elements, int64 | 330.8 | 126.9 | 2.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,788.0 | 2,986.5 | 2.61× faster |
| integer absolute | 3 elements, int64 | 330.9 | 126.8 | 2.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 540.0 | 2.61× faster |
| Arguments: tobytes order | 8 × 3, float64 | 398.6 | 152.2 | 2.62× faster |
| operator.left shift | 3 elements | 402.4 | 153.6 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,327.0 | 1,650.5 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,239.5 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 569.8 | 217.3 | 2.62× faster |
| result type | 1,024 elements | 194.0 | 73.9 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,795.0 | 2,968.0 | 2.63× faster |
| result type | 3 elements | 193.3 | 73.6 | 2.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,896.0 | 9,471.0 | 2.63× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,412.5 | 536.5 | 2.63× faster |
| greater equal | 3 elements | 398.9 | 151.5 | 2.63× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,234.1 | 3,505.7 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,359.0 | 515.5 | 2.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,340.5 | 508.0 | 2.64× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,808.3 | 4,094.2 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,494.5 | 2,081.0 | 2.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.5 | 534.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,907.0 | 1,857.5 | 2.64× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,419.5 | 537.0 | 2.64× faster |
| array equal | 1,024 elements | 1,533.8 | 579.7 | 2.65× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,431.5 | 541.0 | 2.65× faster |
| less equal | 3 elements | 400.1 | 151.2 | 2.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,958.5 | 6,405.5 | 2.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,851.8 | 4,852.9 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,233.0 | 465.5 | 2.65× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,653.0 | 7,039.5 | 2.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,521.5 | 574.0 | 2.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,991.5 | 2,636.5 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 420.0 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.0 | 526.5 | 2.66× faster |
| sqrt | 3 elements | 327.1 | 123.0 | 2.66× faster |
| operator.right shift | 3 elements | 416.9 | 156.7 | 2.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,946.5 | 2,608.5 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,426.5 | 535.5 | 2.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,072.0 | 6,406.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,124.0 | 421.5 | 2.67× faster |
| unique: return counts | 512 elements | 12,437.8 | 4,657.3 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,707.5 | 6,998.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,386.5 | 518.5 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,412.0 | 528.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,308.0 | 489.0 | 2.67× faster |
| matmul | 1,024 elements | 878.1 | 328.1 | 2.68× faster |
| integer operator.greater equal | 3 elements, int64 | 398.5 | 148.7 | 2.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,766.5 | 6,255.0 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,069.0 | 398.5 | 2.68× faster |
| round.decimals | 3 elements | 2,338.5 | 870.7 | 2.69× faster |
| linspace: dtype=bool | 512 samples | 6,040.5 | 2,248.7 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,388.5 | 1,633.5 | 2.69× faster |
| nonzero | 1,024 elements | 2,909.4 | 1,081.3 | 2.69× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,028.5 | 7,072.0 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.5 | 526.0 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,429.0 | 531.0 | 2.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,809.5 | 6,241.5 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,453.0 | 2,024.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,760.0 | 1,395.5 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,518.0 | 6,868.5 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.5 | 410.5 | 2.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.5 | 401.0 | 2.70× faster |
| frombuffer.offset | 3 elements | 482.5 | 178.5 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,289.5 | 476.5 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,379.0 | 509.0 | 2.71× faster |
| frombuffer.offset | 1,024 elements | 483.6 | 178.5 | 2.71× faster |
| integer operator.equal | 3 elements, int64 | 394.3 | 145.3 | 2.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,985.5 | 731.5 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,132.5 | 1,153.8 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,548.5 | 2,043.5 | 2.72× faster |
| vstack | 3 elements | 1,742.0 | 640.0 | 2.72× faster |
| linspace: dtype=float64 | 512 samples | 5,480.7 | 2,007.4 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.5 | 415.5 | 2.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,428.0 | 522.0 | 2.74× faster |
| integer operator.greater | 3 elements, int64 | 398.9 | 145.7 | 2.74× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 406.5 | 148.3 | 2.74× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,546.8 | 3,482.7 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.0 | 407.0 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.0 | 411.5 | 2.74× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,390.0 | 506.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,352.5 | 1,220.5 | 2.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,342.0 | 488.5 | 2.75× faster |
| integer operator.less | 3 elements, int64 | 397.2 | 144.4 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,420.0 | 1,241.5 | 2.75× faster |
| diff | 1,024 elements | 2,293.2 | 832.4 | 2.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,328.5 | 481.5 | 2.76× faster |
| dot | 1,024 elements | 642.4 | 232.8 | 2.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,258.5 | 3,346.6 | 2.77× faster |
| integer operator.less equal | 3 elements, int64 | 397.6 | 143.6 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,569.0 | 2,370.5 | 2.77× faster |
| linspace: dtype=int64 | 512 samples | 6,888.4 | 2,485.3 | 2.77× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,536.0 | 914.9 | 2.77× faster |
| 3D vector negation | pre-existing rows | 364.0 | 131.3 | 2.77× faster |
| arccos | 1,024 elements | 6,339.7 | 2,286.7 | 2.77× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,963.5 | 6,838.5 | 2.77× faster |
| negative | 3 elements | 343.7 | 123.6 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 342.9 | 123.3 | 2.78× faster |
| in-place mod | 3 elements | 917.0 | 329.5 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,876.0 | 1,392.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,353.0 | 2,281.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,376.0 | 2,289.5 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,334.0 | 479.0 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.0 | 407.5 | 2.79× faster |
| reshape | 3 elements | 641.1 | 229.9 | 2.79× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,669.8 | 4,541.2 | 2.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.5 | 388.5 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.5 | 390.5 | 2.79× faster |
| column stack | 3 elements | 1,593.5 | 570.1 | 2.80× faster |
| integer divide | 3 elements, int64 | 822.3 | 293.9 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,572.5 | 1,991.5 | 2.80× faster |
| fliplr | 3 elements | 345.1 | 123.3 | 2.80× faster |
| fliplr | 1,024 elements | 345.1 | 123.3 | 2.80× faster |
| where(condition): 2d | 512 × 2 | 5,473.7 | 1,953.5 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,309.0 | 466.0 | 2.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,625.5 | 1,999.5 | 2.81× faster |
| stack | 1,024 elements | 2,568.7 | 912.3 | 2.82× faster |
| abs | 3 elements | 342.4 | 121.6 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,203.0 | 427.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,294.5 | 1,523.5 | 2.82× faster |
| sort | 3 elements, non-monotonic | 796.1 | 282.4 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,642.0 | 2,000.5 | 2.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.0 | 400.0 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,315.5 | 466.0 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,351.0 | 478.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,562.0 | 2,324.0 | 2.82× faster |
| absolute | 3 elements | 342.8 | 121.4 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.5 | 387.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,580.5 | 1,974.5 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,798.5 | 5,235.5 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,816.0 | 4,533.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,608.0 | 5,510.0 | 2.83× faster |
| random.rand | 3 elements | 494.8 | 174.6 | 2.83× faster |
| diag | 3 elements | 997.5 | 351.9 | 2.83× faster |
| integer true divide | 3 elements, int64 | 829.9 | 292.5 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,429.5 | 2,265.5 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,395.0 | 491.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,443.5 | 1,212.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,233.5 | 2,193.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 420.0 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,357.0 | 1,532.0 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 346.0 | 121.5 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,329.5 | 1,518.0 | 2.85× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.5 | 392.5 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,369.5 | 1,530.0 | 2.86× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,167.4 | 758.9 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,352.5 | 473.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,254.5 | 438.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,360.5 | 475.0 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.5 | 395.0 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 369.0 | 128.5 | 2.87× faster |
| integer positive | 1,024 elements, int64 | 579.4 | 201.5 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,367.5 | 1,518.0 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,378.0 | 1,521.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,370.0 | 1,517.5 | 2.88× faster |
| in-place floor divide | 3 elements | 901.5 | 313.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,918.0 | 4,473.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,833.0 | 5,134.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,412.5 | 1,180.0 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,223.1 | 422.9 | 2.89× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,589.5 | 5,387.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,326.0 | 458.0 | 2.90× faster |
| flatnonzero | 1,024 elements | 3,397.3 | 1,171.2 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,114.0 | 383.5 | 2.90× faster |
| diag | 32 elements | 1,298.0 | 446.7 | 2.91× faster |
| integer operator.not equal | 3 elements, int64 | 416.9 | 143.3 | 2.91× faster |
| random.randint | 1,024 elements | 11,504.0 | 3,949.7 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,128.0 | 386.5 | 2.92× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.0 | 372.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,402.0 | 1,504.5 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,260.0 | 430.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,307.5 | 446.5 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.5 | 407.0 | 2.93× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,926.9 | 653.6 | 2.95× faster |
| linspace: retstep=True | 512 samples | 5,052.0 | 1,711.1 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,205.5 | 1,423.5 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,562.0 | 1,882.5 | 2.95× faster |
| Arguments: index range | 512 × 3, float64 | 26,910.2 | 9,105.2 | 2.96× faster |
| broadcast arrays | 1,024 elements | 1,059.0 | 358.3 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.5 | 435.0 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,289.0 | 435.5 | 2.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,630.0 | 1,226.0 | 2.96× faster |
| broadcast arrays | 3 elements | 1,061.3 | 358.3 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,646.5 | 1,229.0 | 2.97× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,892.8 | 5,016.5 | 2.97× faster |
| argmin | 1,024 elements | 1,132.7 | 381.5 | 2.97× faster |
| squared length | 1,024 elements | 679.0 | 228.5 | 2.97× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.0 | 410.5 | 2.97× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,645.5 | 1,226.5 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,119.5 | 1,049.0 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.5 | 426.5 | 2.97× faster |
| ptp | 1,024 elements | 2,374.4 | 796.6 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.0 | 425.0 | 2.98× faster |
| around | 1,024 elements | 1,346.8 | 451.2 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 384.5 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,362.0 | 455.0 | 2.99× faster |
| integer operator.invert | 3 elements, int64 | 380.1 | 126.9 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.0 | 430.5 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,383.5 | 461.5 | 3.00× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,477.2 | 492.1 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,574.0 | 1,523.5 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 2,211.5 | 736.4 | 3.00× faster |
| flatnonzero | 3 elements | 893.8 | 297.2 | 3.01× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,797.0 | 1,260.5 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,252.0 | 415.5 | 3.01× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,378.5 | 457.4 | 3.01× faster |
| integer operator.positive | 3 elements, int64 | 374.3 | 124.1 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,717.0 | 1,231.5 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.5 | 1,245.5 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,297.0 | 429.0 | 3.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.0 | 1,507.5 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,698.5 | 1,223.0 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,593.5 | 1,518.5 | 3.03× faster |
| expm1 | 1,024 elements | 7,433.8 | 2,456.3 | 3.03× faster |
| distance | 1,024 elements | 2,375.0 | 784.6 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,959.5 | 1,306.0 | 3.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.5 | 448.0 | 3.03× faster |
| 3D vector unary plus | pre-existing rows | 379.6 | 125.1 | 3.03× faster |
| in-place left shift | 1,024 elements | 1,212.5 | 399.5 | 3.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,577.5 | 7,105.0 | 3.04× faster |
| operator.matmul | 1,024 elements | 900.5 | 296.5 | 3.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,523.1 | 8,731.1 | 3.04× faster |
| isneginf | 1,024 elements | 1,745.1 | 574.4 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.0 | 402.5 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,692.0 | 1,214.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,934.5 | 1,293.5 | 3.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,346.5 | 442.5 | 3.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,854.1 | 608.2 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,222.5 | 728.8 | 3.05× faster |
| array equiv | 3 elements | 1,465.1 | 480.3 | 3.05× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,484.4 | 486.2 | 3.05× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,654.0 | 4,471.5 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,713.5 | 1,542.0 | 3.06× faster |
| bool | scalar 3 | 256.8 | 84.0 | 3.06× faster |
| inner | 1,024 elements | 872.8 | 285.1 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,549.5 | 1,485.5 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,340.5 | 436.0 | 3.07× faster |
| 2D vector unary plus | pre-existing rows | 385.6 | 125.4 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,326.0 | 431.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,816.0 | 1,239.0 | 3.08× faster |
| eye | 2 × 2 | 1,020.2 | 331.2 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,328.5 | 431.0 | 3.08× faster |
| moveaxis | 1 × 3 | 2,101.0 | 681.4 | 3.08× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,064.4 | 344.4 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,774.0 | 1,220.0 | 3.09× faster |
| Output reuse: clip | 8 × 3, float64 | 1,850.2 | 597.7 | 3.10× faster |
| integer operator.absolute | 3 elements, int64 | 378.0 | 122.1 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,147.0 | 1,015.5 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,924.5 | 7,073.0 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,281.5 | 413.0 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,390.0 | 447.0 | 3.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,417.0 | 6,884.0 | 3.11× faster |
| Output reuse: minimum | 8 × 3, float64 | 664.8 | 213.6 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,633.0 | 1,488.5 | 3.11× faster |
| bool | scalar 1,024 | 256.5 | 82.4 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 868.8 | 279.0 | 3.11× faster |
| all | 1,024 elements | 1,954.4 | 626.9 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,863.0 | 1,239.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,355.5 | 1,717.0 | 3.12× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,284.5 | 411.5 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,157.5 | 7,092.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,544.5 | 1,453.5 | 3.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,435.5 | 1,417.5 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,483.0 | 1,432.5 | 3.13× faster |
| array equal | 3 elements | 1,213.1 | 387.4 | 3.13× faster |
| moveaxis | 16 × 64 | 2,114.9 | 675.1 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,076.0 | 1,618.5 | 3.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,893.0 | 1,238.0 | 3.14× faster |
| diff | 3 elements | 1,705.9 | 542.3 | 3.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,997.0 | 1,268.0 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,032.5 | 1,279.0 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,303.0 | 412.5 | 3.16× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 776.0 | 245.5 | 3.16× faster |
| nanmax | 1,024 elements, finite/NaN | 2,817.6 | 890.4 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,915.0 | 1,236.5 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,583.0 | 1,131.5 | 3.17× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 668.9 | 211.1 | 3.17× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,170.4 | 2,261.6 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,316.5 | 415.0 | 3.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,584.8 | 813.6 | 3.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,776.7 | 872.2 | 3.18× faster |
| Arguments: searchsorted right | 512 elements | 960.2 | 301.6 | 3.18× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,285.0 | 403.5 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,351.0 | 1,680.0 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,013.0 | 1,572.5 | 3.19× faster |
| Output reuse: maximum | 8 × 3, float64 | 677.9 | 212.6 | 3.19× faster |
| full | 1,024 elements | 973.3 | 305.0 | 3.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,533.2 | 1,106.9 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.5 | 417.0 | 3.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,230.6 | 696.6 | 3.20× faster |
| round | 1,024 elements | 1,290.0 | 402.5 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.5 | 412.0 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,322.0 | 412.0 | 3.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,041.5 | 1,258.5 | 3.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 667.7 | 207.9 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,578.4 | 1,113.9 | 3.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,898.4 | 590.0 | 3.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,463.5 | 5,735.0 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.5 | 407.0 | 3.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,392.0 | 1,669.0 | 3.23× faster |
| Array protocol: contains | 1,024 int64 elements | 1,844.6 | 570.7 | 3.23× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,470.7 | 454.9 | 3.23× faster |
| integer operator.positive | 1,024 elements, int64 | 630.0 | 194.6 | 3.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,613.5 | 1,424.0 | 3.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,330.0 | 409.0 | 3.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,821.8 | 866.8 | 3.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,398.0 | 429.0 | 3.26× faster |
| in-place bitwise xor | 1,024 elements | 1,095.0 | 336.0 | 3.26× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,331.5 | 408.0 | 3.26× faster |
| 2D vector negation | pre-existing rows | 377.4 | 115.6 | 3.26× faster |
| Array method: sum | 1,024 elements | 794.1 | 243.1 | 3.27× faster |
| Array method: prod | 3 elements | 688.8 | 210.7 | 3.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,501.8 | 458.9 | 3.27× faster |
| cumsum | 1,024 elements | 3,836.9 | 1,172.1 | 3.27× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,499.2 | 457.9 | 3.27× faster |
| Output reuse: fmin | 8 × 3, float64 | 670.4 | 204.7 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,307.5 | 399.0 | 3.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,479.5 | 451.4 | 3.28× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,575.2 | 3,529.8 | 3.28× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 375.6 | 114.5 | 3.28× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,063.4 | 933.5 | 3.28× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,448.0 | 440.5 | 3.29× faster |
| log10 | 1,024 elements | 9,343.7 | 2,833.0 | 3.30× faster |
| full like | 1,024 elements | 1,145.5 | 347.3 | 3.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,069.5 | 3,652.5 | 3.30× faster |
| trace | 32 × 32 | 1,024.3 | 309.8 | 3.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,806.0 | 1,149.5 | 3.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,170.5 | 956.7 | 3.31× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,076.0 | 5,738.5 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,839.0 | 1,154.0 | 3.33× faster |
| Output reuse: equal | 8 × 3, float64 | 643.2 | 193.2 | 3.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,641.4 | 4,097.2 | 3.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,392.7 | 718.3 | 3.33× faster |
| Arguments: unique equal nan | 512 elements | 11,086.2 | 3,326.6 | 3.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 683.3 | 204.9 | 3.33× faster |
| Arguments: index range | 8 × 3, float64 | 2,138.6 | 640.7 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,709.0 | 1,111.0 | 3.34× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,384.5 | 414.6 | 3.34× faster |
| Output reuse: argmin | 8 × 3, float64 | 885.2 | 264.5 | 3.35× faster |
| isposinf | 1,024 elements | 2,151.5 | 640.6 | 3.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,917.0 | 1,165.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,644.5 | 3,463.0 | 3.36× faster |
| Array protocol: iter | 1,024 int64 elements | 28,863.5 | 8,579.3 | 3.36× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,478.0 | 439.0 | 3.37× faster |
| Output reuse: less equal | 8 × 3, float64 | 651.5 | 193.5 | 3.37× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,417.9 | 420.7 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,126.0 | 334.0 | 3.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,144.0 | 1,229.0 | 3.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 710.6 | 210.3 | 3.38× faster |
| Output reuse: less | 8 × 3, float64 | 644.6 | 190.7 | 3.38× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,261.5 | 371.0 | 3.40× faster |
| take | 3 elements | 857.9 | 251.5 | 3.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 652.3 | 191.1 | 3.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,830.5 | 535.9 | 3.42× faster |
| in-place power | 3 elements | 479.0 | 140.0 | 3.42× faster |
| eye | 32 × 32 | 1,464.1 | 427.6 | 3.42× faster |
| in-place bitwise or | 1,024 elements | 1,140.5 | 333.0 | 3.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 901.5 | 263.2 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,285.5 | 3,586.0 | 3.43× faster |
| Output reuse: greater equal | 8 × 3, float64 | 645.6 | 188.4 | 3.43× faster |
| Output reuse: copysign | 8 × 3, float64 | 647.9 | 189.0 | 3.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,874.0 | 1,419.5 | 3.43× faster |
| Array method: max | 3 elements | 550.1 | 160.1 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,495.0 | 3,339.5 | 3.44× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,572.5 | 5,668.5 | 3.45× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,173.7 | 917.9 | 3.46× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.5 | 231.5 | 3.46× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,586.5 | 1,032.7 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,299.0 | 3,540.5 | 3.47× faster |
| nanmin | 1,024 elements, finite/NaN | 2,807.5 | 807.9 | 3.48× faster |
| Output reuse: greater | 8 × 3, float64 | 670.4 | 192.5 | 3.48× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,806.0 | 5,687.0 | 3.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,493.5 | 6,169.5 | 3.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,873.6 | 537.4 | 3.49× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,397.2 | 400.4 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 20,990.0 | 6,000.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,158.0 | 331.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,926.5 | 1,408.0 | 3.50× faster |
| Output reuse: cos | 512 × 3, float64 | 10,676.5 | 3,040.1 | 3.51× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,071.0 | 1,158.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,679.0 | 3,318.5 | 3.52× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,571.9 | 446.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,627.5 | 1,312.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,272.0 | 3,191.0 | 3.53× faster |
| rollaxis | 1 × 3 | 614.2 | 173.8 | 3.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,967.0 | 1,405.5 | 3.53× faster |
| sin | 1,024 elements | 6,811.5 | 1,925.9 | 3.54× faster |
| trace | 1 × 3 | 1,015.9 | 287.2 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,393.0 | 3,499.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,581.5 | 1,292.0 | 3.55× faster |
| cross | 1,024 × 3 | 22,959.3 | 6,474.3 | 3.55× faster |
| rollaxis | 16 × 64 | 620.3 | 174.7 | 3.55× faster |
| hstack | 1,024 elements | 1,881.2 | 529.7 | 3.55× faster |
| Array method: min | 3 elements | 569.0 | 160.2 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,293.0 | 3,176.0 | 3.56× faster |
| sin out | 512 elements | 4,069.0 | 1,143.8 | 3.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,414.9 | 678.4 | 3.56× faster |
| Array method: any | 3 elements | 1,177.0 | 330.6 | 3.56× faster |
| linspace: endpoint=False | 512 samples | 4,524.5 | 1,270.4 | 3.56× faster |
| intp | scalar 3 | 290.0 | 81.4 | 3.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,570.5 | 7,738.5 | 3.56× faster |
| ix  | 1,024 elements | 1,896.9 | 532.2 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,488.5 | 1,259.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,908.0 | 3,059.5 | 3.57× faster |
| intp | scalar 1,024 | 290.0 | 81.3 | 3.57× faster |
| operator.divmod | 1,024 elements | 10,102.0 | 2,826.7 | 3.57× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,576.3 | 998.3 | 3.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,945.0 | 6,118.5 | 3.59× faster |
| integer divmod | 1,024 elements, int64 | 10,063.1 | 2,805.1 | 3.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,147.8 | 596.4 | 3.60× faster |
| ravel multi index | 3 elements | 951.8 | 263.9 | 3.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,379.0 | 1,762.0 | 3.62× faster |
| int64 | scalar 1,024 | 295.8 | 81.5 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,634.0 | 1,275.0 | 3.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,230.5 | 338.5 | 3.64× faster |
| int64 | scalar 3 | 295.6 | 81.3 | 3.64× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,364.5 | 375.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,298.0 | 1,728.5 | 3.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,143.5 | 588.0 | 3.65× faster |
| Output reuse: sin | 512 × 3, float64 | 10,291.6 | 2,819.8 | 3.65× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,268.0 | 347.0 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,863.5 | 1,056.0 | 3.66× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,184.2 | 322.8 | 3.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,610.0 | 1,529.0 | 3.67× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,600.5 | 5,883.5 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,617.8 | 440.4 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,786.0 | 3,203.5 | 3.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,679.5 | 1,543.0 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,521.0 | 3.68× faster |
| ix  | 3 elements | 1,900.7 | 515.5 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,591.5 | 3,141.5 | 3.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,578.5 | 1,240.0 | 3.69× faster |
| argwhere | 1,024 elements | 5,064.7 | 1,370.6 | 3.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,524.0 | 1,221.5 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,597.0 | 1,238.5 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,939.5 | 1,061.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,717.0 | 3,154.0 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,390.0 | 3,060.5 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,026.5 | 2,962.5 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,627.0 | 1,243.0 | 3.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,590.0 | 1,233.0 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,756.5 | 1,277.5 | 3.72× faster |
| cos | 1,024 elements | 7,554.2 | 2,028.4 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,092.0 | 1,098.0 | 3.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,653.5 | 1,514.0 | 3.73× faster |
| stack | 3 elements | 1,818.7 | 486.7 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,069.5 | 1,356.5 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,200.4 | 321.2 | 3.74× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,926.2 | 513.2 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,735.5 | 2,857.5 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,049.5 | 1,077.5 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,370.5 | 3,556.5 | 3.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,656.5 | 1,235.5 | 3.77× faster |
| Output reuse: tan | 512 × 3, float64 | 11,072.2 | 2,937.5 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,986.0 | 1,312.5 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,504.5 | 3,554.0 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,818.5 | 3,108.5 | 3.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,658.5 | 1,225.0 | 3.80× faster |
| expand dims | 1,024 elements | 1,232.0 | 323.5 | 3.81× faster |
| Arguments: searchsorted right | 8 elements | 920.1 | 241.5 | 3.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,151.5 | 564.0 | 3.81× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,239.0 | 585.5 | 3.82× faster |
| bincount | 1,024 elements | 1,274.3 | 333.2 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,422.5 | 3,501.5 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,971.0 | 2,848.0 | 3.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,904.9 | 3,347.2 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,559.0 | 1,698.5 | 3.86× faster |
| degrees | 1,024 elements | 1,727.5 | 447.2 | 3.86× faster |
| identity | 2 × 2 | 1,368.5 | 353.6 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,416.5 | 3,466.0 | 3.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,562.0 | 1,433.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,218.0 | 313.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,407.5 | 1,644.0 | 3.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,265.5 | 581.0 | 3.90× faster |
| rad2deg | 1,024 elements | 1,747.4 | 447.7 | 3.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,363.5 | 602.0 | 3.93× faster |
| meshgrid | two 32-element vectors | 11,104.0 | 2,826.7 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 2,408.0 | 612.1 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,116.0 | 537.0 | 3.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,510.5 | 637.0 | 3.94× faster |
| expand dims | 3 elements | 1,275.8 | 323.6 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,141.0 | 543.0 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,645.5 | 1,429.5 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 851.8 | 215.5 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,854.5 | 2,745.5 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,132.0 | 1,296.0 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 844.0 | 212.9 | 3.96× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,414.3 | 2,372.8 | 3.97× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,163.0 | 292.8 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 856.0 | 215.5 | 3.97× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,879.0 | 1,479.5 | 3.97× faster |
| clip | 1,024 elements | 2,308.7 | 581.0 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 896.9 | 225.2 | 3.98× faster |
| broadcast shapes | 1,024 elements | 1,100.4 | 275.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,461.5 | 613.5 | 4.01× faster |
| outer | 1,024 elements | 12,404.3 | 3,091.3 | 4.01× faster |
| Output reuse: sum | 512 × 3, float64 | 8,785.7 | 2,188.8 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,595.0 | 3,136.5 | 4.02× faster |
| broadcast shapes | 3 elements | 1,106.8 | 275.6 | 4.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,454.5 | 611.0 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,756.5 | 3,173.5 | 4.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,707.0 | 1,418.0 | 4.02× faster |
| tan | 1,024 elements | 8,109.7 | 2,012.3 | 4.03× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,842.0 | 1,448.0 | 4.03× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,540.5 | 381.5 | 4.04× faster |
| unique: return index | 512 elements | 14,460.9 | 3,577.3 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,593.0 | 3,113.5 | 4.04× faster |
| amin | 1,024 elements | 1,477.2 | 365.0 | 4.05× faster |
| 2D vector addition | indexed row, tuple as right operand | 863.0 | 213.2 | 4.05× faster |
| Output reuse: right shift | 8 × 3, int64 | 752.1 | 185.8 | 4.05× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,334.5 | 576.5 | 4.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,618.3 | 2,374.9 | 4.05× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,533.5 | 625.0 | 4.05× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,355.5 | 581.0 | 4.05× faster |
| full like | 3 elements | 861.7 | 212.5 | 4.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,551.5 | 629.0 | 4.06× faster |
| Array protocol: iter | 3 int64 elements | 572.3 | 140.9 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,467.5 | 606.0 | 4.07× faster |
| linalg.det | 32 × 32 | 9,628.2 | 2,361.2 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,883.5 | 2,666.5 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,454.5 | 601.0 | 4.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,397.5 | 587.0 | 4.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,285.5 | 559.5 | 4.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 890.9 | 217.9 | 4.09× faster |
| full | 3 elements | 696.3 | 170.3 | 4.09× faster |
| Output reuse: left shift | 8 × 3, int64 | 747.7 | 182.7 | 4.09× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,155.1 | 282.2 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,765.0 | 3,117.0 | 4.10× faster |
| ones | 1,024 elements | 1,078.4 | 263.1 | 4.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,091.5 | 1,240.0 | 4.11× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 889.2 | 216.3 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 872.4 | 211.6 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,315.5 | 561.0 | 4.13× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,328.0 | 564.0 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,162.4 | 281.6 | 4.13× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,202.5 | 533.5 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 886.7 | 214.7 | 4.13× faster |
| determinant | 32 × 32 | 9,667.6 | 2,340.2 | 4.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.5 | 585.0 | 4.13× faster |
| radians | 1,024 elements | 1,736.5 | 419.6 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,182.5 | 527.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,282.5 | 550.5 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,262.0 | 544.5 | 4.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,878.2 | 692.7 | 4.16× faster |
| repeat | 3 elements | 843.5 | 203.0 | 4.16× faster |
| identity | 32 × 32 | 1,867.8 | 449.5 | 4.16× faster |
| deg2rad | 1,024 elements | 1,727.6 | 415.1 | 4.16× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 866.9 | 207.6 | 4.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,356.3 | 802.3 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,502.5 | 598.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,434.0 | 581.0 | 4.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,263.5 | 540.0 | 4.19× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,477.5 | 591.0 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,287.5 | 545.5 | 4.19× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,302.5 | 549.0 | 4.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,246.0 | 535.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,431.5 | 579.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,584.0 | 615.0 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,307.0 | 548.5 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,364.0 | 562.0 | 4.21× faster |
| positive | 1,024 elements | 822.3 | 195.4 | 4.21× faster |
| fabs | 1,024 elements | 1,763.9 | 418.7 | 4.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,420.0 | 574.0 | 4.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,381.5 | 564.5 | 4.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,358.5 | 558.5 | 4.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 902.6 | 213.7 | 4.22× faster |
| amax | 1,024 elements | 1,482.4 | 350.3 | 4.23× faster |
| Output reuse: positive | 512 × 3, float64 | 1,255.3 | 296.6 | 4.23× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,294.5 | 541.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,529.5 | 596.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 906.1 | 212.9 | 4.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 913.0 | 214.5 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,309.0 | 541.0 | 4.27× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 916.8 | 214.5 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,517.0 | 588.5 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,216.5 | 516.5 | 4.29× faster |
| broadcast to | 1,024 elements | 2,068.1 | 481.5 | 4.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,697.2 | 627.7 | 4.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,980.0 | 1,389.5 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,268.5 | 526.5 | 4.31× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,433.3 | 1,955.3 | 4.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,380.5 | 319.5 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,409.5 | 326.0 | 4.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,726.8 | 630.4 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,291.5 | 529.5 | 4.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,300.5 | 762.4 | 4.33× faster |
| broadcast to | 3 elements | 2,078.2 | 480.0 | 4.33× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,561.9 | 1,975.8 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,416.0 | 557.0 | 4.34× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,482.5 | 571.5 | 4.34× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,828.2 | 420.6 | 4.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,352.0 | 541.0 | 4.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,517.5 | 579.0 | 4.35× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,044.5 | 5,759.5 | 4.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 922.9 | 211.7 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,214.0 | 507.5 | 4.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,504.0 | 573.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,312.0 | 528.0 | 4.38× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,834.9 | 418.7 | 4.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 948.0 | 215.7 | 4.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,398.0 | 545.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,362.5 | 536.0 | 4.41× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,272.0 | 514.0 | 4.42× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,125.2 | 2,740.9 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,513.0 | 568.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,430.5 | 549.0 | 4.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 951.2 | 214.6 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,326.8 | 750.5 | 4.43× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,514.0 | 567.0 | 4.43× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,778.8 | 400.5 | 4.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,392.5 | 538.5 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,654.5 | 1,044.0 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,281.0 | 511.5 | 4.46× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 871.5 | 195.0 | 4.47× faster |
| vecdot | 3 elements | 673.4 | 150.6 | 4.47× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,807.5 | 6,440.5 | 4.47× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,215.0 | 494.5 | 4.48× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,254.5 | 502.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,224.0 | 495.5 | 4.49× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,893.0 | 6,436.0 | 4.49× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,721.0 | 1,497.0 | 4.49× faster |
| interp | 1,024 elements | 7,276.9 | 1,620.6 | 4.49× faster |
| Array method: any | 1,024 elements | 1,458.1 | 324.7 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,459.0 | 547.5 | 4.49× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,416.5 | 537.5 | 4.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,168.1 | 1,149.3 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,242.0 | 498.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,462.5 | 547.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,348.0 | 521.5 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,328.5 | 1,181.0 | 4.51× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,477.5 | 548.5 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,476.0 | 547.5 | 4.52× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,294.0 | 507.0 | 4.52× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,600.9 | 574.6 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,504.0 | 552.5 | 4.53× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,297.0 | 506.5 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,775.0 | 1,051.5 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,473.0 | 544.5 | 4.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,453.5 | 540.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,562.0 | 563.5 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,472.5 | 543.0 | 4.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,366.0 | 519.0 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,895.5 | 635.0 | 4.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,405.0 | 1,623.2 | 4.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,391.0 | 523.5 | 4.57× faster |
| Output reuse: std | 512 × 3, float64 | 29,365.4 | 6,428.8 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,467.0 | 540.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,367.0 | 518.0 | 4.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 802.5 | 175.0 | 4.59× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,796.0 | 827.5 | 4.59× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,227.0 | 485.0 | 4.59× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,375.0 | 517.0 | 4.59× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,451.0 | 533.5 | 4.59× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 972.0 | 211.5 | 4.60× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,286.5 | 497.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,373.0 | 1,168.0 | 4.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,533.5 | 550.5 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,153.0 | 250.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,478.5 | 1,189.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,388.0 | 518.0 | 4.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,363.6 | 729.2 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,151.0 | 1,114.5 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,913.0 | 630.0 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,574.0 | 556.5 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,423.0 | 523.5 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,393.5 | 516.5 | 4.63× faster |
| where | 3 elements | 791.3 | 170.7 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,264.5 | 488.5 | 4.64× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,302.5 | 496.0 | 4.64× faster |
| interp.unordered | 1,024 elements | 61,384.5 | 13,209.8 | 4.65× faster |
| split | 1,024 elements | 6,195.3 | 1,332.8 | 4.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,971.5 | 1,069.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,284.0 | 491.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,518.0 | 541.0 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,313.5 | 497.0 | 4.65× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,192.1 | 1,114.4 | 4.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,284.0 | 1,132.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,452.5 | 1,168.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,349.0 | 1,146.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,243.5 | 480.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,205.0 | 1,112.5 | 4.68× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 910.5 | 194.5 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,198.5 | 256.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,405.5 | 1,154.0 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,399.0 | 512.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,429.5 | 518.5 | 4.69× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 980.0 | 208.5 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,346.0 | 1,137.0 | 4.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,423.0 | 1,366.0 | 4.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,229.0 | 474.0 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,436.0 | 518.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,199.0 | 1,104.0 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,173.0 | 249.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.5 | 509.5 | 4.71× faster |
| ones like | 1,024 elements | 1,397.1 | 296.4 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,440.0 | 517.5 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,453.0 | 519.5 | 4.72× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,517.0 | 533.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,301.0 | 1,121.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,439.0 | 1,149.5 | 4.73× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,461.5 | 520.0 | 4.73× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,588.2 | 546.6 | 4.74× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,436.5 | 513.5 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,563.5 | 540.0 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,322.5 | 278.5 | 4.75× faster |
| Array protocol: repr | 1,024 int64 elements | 30,118.2 | 6,331.7 | 4.76× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,447.5 | 514.5 | 4.76× faster |
| Output reuse: var | 512 × 3, float64 | 28,392.4 | 5,962.5 | 4.76× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,281.6 | 1,948.2 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,312.5 | 274.5 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,426.0 | 507.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,471.0 | 1,143.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,530.0 | 528.5 | 4.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,741.6 | 572.4 | 4.79× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,105.0 | 439.0 | 4.79× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,457.5 | 6,127.8 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,218.5 | 1,081.0 | 4.83× faster |
| matmul | 3 elements | 779.7 | 161.4 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,399.0 | 496.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,773.5 | 986.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,325.5 | 1,099.5 | 4.84× faster |
| Arguments: std correction | 512 × 3, float64 | 29,641.7 | 6,118.2 | 4.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 981.0 | 202.2 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,494.0 | 513.5 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,018.0 | 1,032.5 | 4.86× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,976.9 | 6,157.4 | 4.87× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,180.0 | 242.0 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,182.5 | 242.5 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,184.0 | 242.0 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 703.3 | 143.7 | 4.89× faster |
| array split | 1,024 elements | 5,681.6 | 1,160.4 | 4.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,495.0 | 509.5 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,139.0 | 232.5 | 4.90× faster |
| Output reuse: mean | 512 × 3, float64 | 11,300.0 | 2,305.4 | 4.90× faster |
| 2D vector addition | existing row, tuple as left operand | 706.9 | 144.2 | 4.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,177.5 | 1,056.0 | 4.90× faster |
| outer | 3 elements | 1,697.1 | 344.9 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,505.5 | 509.0 | 4.92× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 706.4 | 143.4 | 4.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,611.0 | 529.5 | 4.93× faster |
| 2D vector subtraction | existing row, tuple as right operand | 693.0 | 140.4 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,486.5 | 503.0 | 4.94× faster |
| 2D vector addition | existing row, tuple as right operand | 700.7 | 141.6 | 4.95× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,520.5 | 509.0 | 4.95× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,509.0 | 506.0 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,187.0 | 239.0 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,372.5 | 477.5 | 4.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,431.3 | 5,115.5 | 4.97× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,488.0 | 500.0 | 4.98× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,317.0 | 4,877.0 | 4.99× faster |
| Arguments: var correction | 512 × 3, float64 | 28,687.5 | 5,753.0 | 4.99× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,532.3 | 5,709.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,262.0 | 452.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,381.5 | 475.5 | 5.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,942.4 | 5,772.9 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,482.0 | 494.5 | 5.02× faster |
| 3D vector addition | existing row, tuple as left operand | 733.1 | 145.6 | 5.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 691.1 | 137.1 | 5.04× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,490.5 | 492.0 | 5.06× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,413.0 | 476.5 | 5.06× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 739.7 | 145.9 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,426.0 | 477.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,773.0 | 938.0 | 5.09× faster |
| array split | 3 elements | 4,954.1 | 973.0 | 5.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 737.8 | 144.7 | 5.10× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,400.5 | 470.0 | 5.11× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,353.5 | 265.0 | 5.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,506.0 | 1,273.5 | 5.11× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,183.0 | 8,044.5 | 5.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,302.0 | 254.0 | 5.13× faster |
| split | 3 elements | 5,405.2 | 1,054.3 | 5.13× faster |
| 3D vector addition | existing row, tuple as right operand | 739.7 | 144.0 | 5.14× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,282.0 | 249.0 | 5.15× faster |
| Array method: mean | 1,024 elements | 2,276.8 | 442.1 | 5.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 735.1 | 142.2 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,176.0 | 420.0 | 5.18× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 718.5 | 138.6 | 5.18× faster |
| array | 1,024 elements | 29,990.9 | 5,777.4 | 5.19× faster |
| searchsorted | 3 elements | 869.9 | 167.4 | 5.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 744.9 | 143.3 | 5.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,357.0 | 259.8 | 5.22× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,025.5 | 1,150.5 | 5.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 737.8 | 140.6 | 5.25× faster |
| meshgrid | two 3-element vectors | 9,944.2 | 1,892.6 | 5.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,815.0 | 1,103.0 | 5.27× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,299.5 | 436.0 | 5.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,952.0 | 1,128.5 | 5.27× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,292.5 | 434.5 | 5.28× faster |
| Array method: sum | 3 elements | 547.4 | 103.7 | 5.28× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,015.0 | 192.0 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,428.0 | 459.0 | 5.29× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,235.0 | 233.0 | 5.30× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,381.1 | 1,010.8 | 5.32× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,310.0 | 433.5 | 5.33× faster |
| arctan2 | 1,024 elements | 16,631.5 | 3,120.1 | 5.33× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,957.9 | 742.4 | 5.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 772.2 | 144.4 | 5.35× faster |
| integer operator.matmul | 3 elements, int64 | 757.1 | 140.8 | 5.38× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,649.7 | 492.4 | 5.38× faster |
| sinh | 1,024 elements | 13,890.7 | 2,578.2 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,261.5 | 419.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,486.0 | 460.0 | 5.40× faster |
| zeros like: dtype=bool | 8 elements | 1,065.4 | 196.6 | 5.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,400.2 | 442.0 | 5.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,176.5 | 400.5 | 5.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 772.4 | 142.0 | 5.44× faster |
| around | 3 elements | 956.3 | 175.5 | 5.45× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,590.0 | 1,575.3 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,618.0 | 845.5 | 5.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,939.5 | 1,086.0 | 5.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,455.5 | 445.5 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 1,108.4 | 200.9 | 5.52× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,232.0 | 404.5 | 5.52× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,771.5 | 7,360.5 | 5.54× faster |
| zeros like: dtype=int | 8 elements | 1,053.3 | 190.0 | 5.54× faster |
| Array method: all | 3 elements | 961.2 | 173.1 | 5.55× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,343.5 | 422.0 | 5.55× faster |
| argsort | 3 elements, non-monotonic | 1,130.2 | 203.5 | 5.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,308.0 | 415.5 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 1,060.6 | 190.3 | 5.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,151.9 | 561.7 | 5.61× faster |
| Arguments: interp period | 8 elements | 9,241.1 | 1,646.1 | 5.61× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,998.3 | 878.5 | 5.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,083.7 | 3,699.9 | 5.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,338.0 | 410.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,196.0 | 378.5 | 5.80× faster |
| interp.periodic | 3 elements | 8,833.3 | 1,513.0 | 5.84× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,897.2 | 3,405.7 | 5.84× faster |
| zeros like: dtype=int | 512 elements | 1,291.9 | 220.4 | 5.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,603.5 | 611.0 | 5.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,385.3 | 11,385.4 | 5.92× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,044.6 | 3,892.9 | 5.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,280.5 | 384.5 | 5.93× faster |
| zeros like: dtype=float | 512 elements | 1,300.6 | 218.2 | 5.96× faster |
| isclose | 1,024 elements | 16,996.0 | 2,849.5 | 5.96× faster |
| inner | 3 elements | 700.3 | 117.2 | 5.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,638.5 | 608.5 | 5.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,969.1 | 662.6 | 5.99× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,072.3 | 11,337.6 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,879.5 | 811.0 | 6.02× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,860.5 | 474.0 | 6.03× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,613.0 | 597.5 | 6.05× faster |
| operator.matmul | 3 elements | 794.3 | 130.9 | 6.07× faster |
| argmin | 3 elements | 891.6 | 146.8 | 6.07× faster |
| hstack | 3 elements | 1,209.3 | 198.6 | 6.09× faster |
| argmax | 3 elements | 923.7 | 150.9 | 6.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,816.5 | 780.5 | 6.17× faster |
| in-place right shift | 3 elements | 878.5 | 142.0 | 6.19× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,236.9 | 2,940.9 | 6.20× faster |
| in-place bitwise xor | 3 elements | 876.5 | 141.0 | 6.22× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,081.8 | 969.0 | 6.28× faster |
| sum | 1,024 elements | 1,580.8 | 251.7 | 6.28× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,753.2 | 1,552.9 | 6.28× faster |
| Array method: mean | 3 elements | 1,877.8 | 298.8 | 6.28× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,567.9 | 405.6 | 6.33× faster |
| in-place bitwise or | 3 elements | 886.0 | 139.0 | 6.37× faster |
| tile | 1,024 elements | 2,829.3 | 442.2 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,238.0 | 349.4 | 6.41× faster |
| ones like | 3 elements | 1,040.3 | 162.4 | 6.41× faster |
| ptp | 3 elements | 1,955.0 | 304.8 | 6.41× faster |
| 2D vector cross product | pre-existing rows | 452.2 | 70.4 | 6.42× faster |
| in-place bitwise and | 3 elements | 895.5 | 139.0 | 6.44× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,529.0 | 9,527.2 | 6.46× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,807.5 | 5,613.4 | 6.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,324.0 | 1,711.5 | 6.62× faster |
| in-place left shift | 3 elements | 952.0 | 143.5 | 6.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,822.0 | 9,465.9 | 6.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,850.9 | 277.7 | 6.67× faster |
| std | 1,024 elements | 10,932.3 | 1,637.9 | 6.67× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,871.2 | 2,950.3 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,317.0 | 344.0 | 6.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,309.5 | 340.5 | 6.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,835.5 | 418.0 | 6.78× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,250.5 | 331.5 | 6.79× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,771.1 | 258.9 | 6.84× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,267.4 | 185.2 | 6.84× faster |
| round | 3 elements | 910.7 | 132.8 | 6.86× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,161.2 | 606.4 | 6.86× faster |
| Output reuse: sum | 8 × 3, float64 | 1,836.0 | 266.9 | 6.88× faster |
| Output reuse: amin | 512 × 3, float64 | 18,858.1 | 2,732.1 | 6.90× faster |
| zeros like | 1,024 elements | 1,261.4 | 181.7 | 6.94× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,270.8 | 613.6 | 6.96× faster |
| linspace | 1,024 elements | 5,258.4 | 754.6 | 6.97× faster |
| cumsum | 3 elements | 1,285.7 | 183.6 | 7.00× faster |
| ones | 3 elements | 791.5 | 112.7 | 7.02× faster |
| indices | 2 × 2 | 2,219.1 | 315.1 | 7.04× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,517.5 | 357.0 | 7.05× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,322.5 | 328.5 | 7.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,544.0 | 359.5 | 7.08× faster |
| isneginf | 3 elements | 1,204.8 | 170.2 | 7.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,562.5 | 360.5 | 7.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,228.5 | 313.0 | 7.12× faster |
| zeros like | 3 elements | 946.0 | 132.4 | 7.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,042.9 | 4,481.8 | 7.15× faster |
| Arguments: unique options | 512 elements | 31,564.3 | 4,397.1 | 7.18× faster |
| linspace: dtype=int64 | 8 samples | 5,609.9 | 781.3 | 7.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,471.1 | 204.7 | 7.19× faster |
| nansum | 1,024 elements, finite/NaN | 7,299.2 | 1,006.1 | 7.25× faster |
| ravel multi index | 1,024 elements | 6,107.4 | 840.8 | 7.26× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,803.4 | 247.1 | 7.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,430.5 | 329.5 | 7.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,216.5 | 299.5 | 7.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,552.0 | 343.0 | 7.44× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,183.8 | 562.2 | 7.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,713.3 | 629.9 | 7.48× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,419.0 | 323.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,389.5 | 318.5 | 7.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,754.9 | 233.7 | 7.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,230.5 | 295.0 | 7.56× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,807.1 | 1,689.5 | 7.58× faster |
| mean | 1,024 elements | 2,435.5 | 319.2 | 7.63× faster |
| Output reuse: prod | 8 × 3, float64 | 1,827.7 | 238.8 | 7.65× faster |
| Output reuse: amin | 8 × 3, float64 | 2,076.2 | 270.1 | 7.69× faster |
| any | 3 elements | 1,806.7 | 234.4 | 7.71× faster |
| clip | 3 elements | 1,766.7 | 227.4 | 7.77× faster |
| random.uniform | 3 elements | 1,698.2 | 218.0 | 7.79× faster |
| Output reuse: amax | 8 × 3, float64 | 2,076.4 | 264.1 | 7.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,421.5 | 305.5 | 7.93× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,395.9 | 175.7 | 7.94× faster |
| diagflat | 32 elements | 4,201.1 | 526.9 | 7.97× faster |
| 3D vector dot product | pre-existing rows | 547.1 | 68.5 | 7.99× faster |
| Output reuse: any | 8 × 3, float64 | 1,902.3 | 238.1 | 7.99× faster |
| dot | 3 elements | 544.4 | 67.9 | 8.02× faster |
| unique: return index | 8 elements | 4,558.8 | 566.2 | 8.05× faster |
| Output reuse: all | 8 × 3, float64 | 1,950.7 | 241.9 | 8.06× faster |
| 2D vector dot product | pre-existing rows | 549.0 | 67.9 | 8.09× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,182.7 | 2,488.3 | 8.11× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,883.5 | 3,486.0 | 8.29× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,778.8 | 214.0 | 8.31× faster |
| diagflat | 3 elements | 3,698.5 | 436.0 | 8.48× faster |
| Output reuse: amax | 512 × 3, float64 | 18,858.6 | 2,220.6 | 8.49× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,856.0 | 571.2 | 8.50× faster |
| Output reuse: prod | 512 × 3, float64 | 8,534.1 | 988.9 | 8.63× faster |
| prod | 3 elements | 1,304.4 | 150.8 | 8.65× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,611.1 | 184.6 | 8.73× faster |
| linalg.det | 3 × 3 | 2,268.2 | 259.3 | 8.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,769.2 | 545.2 | 8.75× faster |
| determinant | 3 × 3 | 2,310.5 | 261.4 | 8.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,662.7 | 187.8 | 8.85× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,383.0 | 2,951.0 | 8.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,171.1 | 2,252.2 | 8.96× faster |
| any | 1,024 elements | 2,102.3 | 234.0 | 8.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,052.9 | 2,229.3 | 9.00× faster |
| linspace: dtype=float64 | 8 samples | 4,803.9 | 533.0 | 9.01× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,455.2 | 603.0 | 9.05× faster |
| 3D vector squared length | pre-existing rows | 586.5 | 64.8 | 9.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,846.7 | 2,299.1 | 9.07× faster |
| cumprod | 3 elements | 1,285.7 | 140.5 | 9.15× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,776.1 | 520.9 | 9.17× faster |
| squared length | 3 elements | 590.7 | 64.4 | 9.17× faster |
| isposinf | 3 elements | 1,578.0 | 170.4 | 9.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,647.5 | 1,689.0 | 9.26× faster |
| 2D vector squared length | pre-existing rows | 596.3 | 64.2 | 9.29× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,785.2 | 190.0 | 9.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,813.5 | 192.8 | 9.41× faster |
| linspace: dtype=bool | 8 samples | 5,270.1 | 559.3 | 9.42× faster |
| Output reuse: all | 512 × 3, float64 | 8,389.3 | 885.5 | 9.47× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,064.3 | 956.1 | 9.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,933.0 | 1,551.5 | 9.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,980.0 | 1,549.0 | 9.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,303.5 | 1,567.5 | 9.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,236.5 | 1,560.5 | 9.76× faster |
| allclose | 1,024 elements | 18,715.5 | 1,872.0 | 10.00× faster |
| linspace: endpoint=False | 8 samples | 4,005.9 | 398.2 | 10.06× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,949.3 | 193.0 | 10.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,210.5 | 1,492.5 | 10.19× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,865.4 | 279.5 | 10.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,352.3 | 5,882.6 | 10.26× faster |
| linspace: retstep=True | 8 samples | 4,422.5 | 429.2 | 10.30× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,440.6 | 5,858.5 | 10.32× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,294.4 | 5,859.5 | 10.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,023.5 | 5,961.8 | 10.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,683.8 | 251.7 | 10.66× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,930.0 | 274.6 | 10.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,687.1 | 5,923.1 | 10.75× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,415.2 | 5,881.4 | 10.78× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,870.4 | 5,847.3 | 10.92× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,248.6 | 565.2 | 11.06× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,867.3 | 347.2 | 11.14× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,435.9 | 5,648.0 | 11.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,889.3 | 343.9 | 11.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,265.0 | 1,070.0 | 11.46× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,103.2 | 5,589.6 | 11.47× faster |
| amax | 3 elements | 1,263.1 | 108.9 | 11.60× faster |
| amin | 3 elements | 1,270.4 | 109.4 | 11.61× faster |
| mean | 3 elements | 2,101.8 | 180.3 | 11.66× faster |
| sum | 3 elements | 1,302.9 | 111.6 | 11.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,121.5 | 1,035.5 | 11.71× faster |
| tile | 3 elements | 2,264.5 | 192.5 | 11.76× faster |
| nansum | 3 elements, finite/NaN | 3,471.0 | 291.7 | 11.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,999.4 | 1,328.2 | 12.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,172.3 | 5,637.7 | 12.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,559.5 | 1,022.0 | 12.29× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,218.1 | 5,616.2 | 12.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,156.5 | 984.0 | 12.35× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,072.5 | 2,272.0 | 12.36× faster |
| roll | 1,024 elements | 6,168.1 | 495.7 | 12.44× faster |
| Output reuse: any | 512 × 3, float64 | 7,657.5 | 614.6 | 12.46× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,391.9 | 5,831.0 | 12.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,986.0 | 1,017.0 | 12.77× faster |
| argwhere | 3 elements | 1,867.1 | 146.2 | 12.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,317.5 | 1,028.5 | 12.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,374.5 | 2,027.5 | 13.01× faster |
| 3D vector length (norm) | pre-existing rows | 1,039.4 | 79.3 | 13.11× faster |
| linalg.norm | 3 elements | 1,041.6 | 79.1 | 13.17× faster |
| unique: axis=0, return counts | 512 × 2 | 195,987.6 | 14,585.7 | 13.44× faster |
| all | 3 elements | 1,664.1 | 122.5 | 13.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,224.5 | 971.0 | 13.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,953.0 | 362.5 | 13.66× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,990.3 | 217.8 | 13.73× faster |
| random.seed | seed value | 1,377.3 | 99.6 | 13.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,457.0 | 968.0 | 13.90× faster |
| distance | 3 elements | 1,573.1 | 113.1 | 13.91× faster |
| unravel index | 1,024 elements | 15,407.6 | 1,089.4 | 14.14× faster |
| 2D vector length (norm) | pre-existing rows | 1,110.8 | 78.5 | 14.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,787.7 | 19,110.2 | 14.22× faster |
| 2D vector squared distance | pre-existing rows | 1,051.5 | 73.8 | 14.25× faster |
| unique: axis=0, return index | 512 × 2 | 205,543.9 | 14,402.2 | 14.27× faster |
| 2D vector distance | pre-existing rows | 1,582.9 | 110.9 | 14.27× faster |
| normalize | 3 elements | 1,741.5 | 120.1 | 14.50× faster |
| squared distance | 3 elements | 1,042.6 | 71.5 | 14.58× faster |
| 3D vector squared distance | pre-existing rows | 1,055.2 | 72.1 | 14.64× faster |
| Output reuse: mean | 8 × 3, float64 | 3,927.0 | 267.9 | 14.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,779.0 | 326.0 | 14.66× faster |
| 3D vector distance | pre-existing rows | 1,656.0 | 111.3 | 14.88× faster |
| roll | 3 elements | 5,550.1 | 371.3 | 14.95× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,477.7 | 4,046.2 | 15.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,452.5 | 4,043.7 | 15.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,554.4 | 168.0 | 15.20× faster |
| random.randint | 3 elements | 4,145.8 | 270.6 | 15.32× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,417.6 | 3,998.5 | 15.36× faster |
| 3D vector normalization | pre-existing rows | 1,881.3 | 121.7 | 15.46× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,571.3 | 3,975.9 | 15.49× faster |
| 2D vector normalization | pre-existing rows | 1,865.1 | 120.4 | 15.49× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 234,812.7 | 15,120.4 | 15.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,600.5 | 743.5 | 15.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,530.0 | 730.5 | 15.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,511.0 | 723.0 | 15.92× faster |
| linspace | 3 elements | 4,083.9 | 251.4 | 16.24× faster |
| Output reuse: var | 8 × 3, float64 | 9,591.3 | 576.0 | 16.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,432.5 | 685.0 | 16.69× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,222.8 | 190.2 | 16.94× faster |
| Output reuse: std | 8 × 3, float64 | 10,087.3 | 594.2 | 16.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,460.5 | 730.0 | 17.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,556.8 | 264.2 | 17.25× faster |
| nanmax | 3 elements, finite/NaN | 2,355.9 | 134.1 | 17.57× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,723.5 | 837.9 | 17.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,447.5 | 705.0 | 17.66× faster |
| nanmin | 3 elements, finite/NaN | 2,373.3 | 133.9 | 17.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,714.0 | 714.0 | 17.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,574.0 | 687.0 | 18.30× faster |
| unique: return counts | 8 elements | 9,138.2 | 497.4 | 18.37× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,396.2 | 3,069.5 | 19.02× faster |
| Arguments: unique equal nan | 8 elements | 8,711.9 | 457.1 | 19.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,049.0 | 541.0 | 20.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,735.5 | 514.5 | 20.87× faster |
| Array protocol: contains | 3 int64 elements | 1,424.3 | 68.0 | 20.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,086.1 | 476.5 | 21.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,754.0 | 483.5 | 22.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,522.3 | 465.5 | 22.60× faster |
| Arguments: var correction | 8 × 3, float64 | 9,883.1 | 437.2 | 22.61× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,031.8 | 792.8 | 22.74× faster |
| Arguments: unique options | 8 elements | 17,915.6 | 786.2 | 22.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,421.5 | 495.0 | 23.07× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,084.5 | 507.0 | 23.84× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,933.5 | 415.3 | 23.92× faster |
| Arguments: std correction | 8 × 3, float64 | 10,452.0 | 426.7 | 24.49× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,134.0 | 491.0 | 24.71× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,469.0 | 421.0 | 24.87× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,450.4 | 2,163.4 | 26.56× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,837.5 | 521.0 | 26.56× faster |
| isclose | 3 elements | 13,378.6 | 503.3 | 26.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,419.1 | 2,131.5 | 26.94× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,766.0 | 511.0 | 26.94× faster |
| unique | 3 elements | 7,356.0 | 272.1 | 27.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,643.4 | 2,074.6 | 28.27× faster |
| std | 3 elements | 9,197.4 | 285.5 | 32.22× faster |
| allclose | 3 elements | 15,053.0 | 350.4 | 42.96× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,597.2 | 886.6 | 48.05× faster |
| unique: axis=0, return index | 8 × 2 | 33,067.6 | 666.0 | 49.65× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,407.9 | 902.2 | 58.09× faster |
| unique: axis=0, return counts | 8 × 2 | 39,900.9 | 666.2 | 59.89× faster |
| 3D vector cross product | pre-existing rows | 14,665.4 | 127.1 | 115.38× faster |
| cross | 3 elements | 14,904.5 | 127.1 | 117.27× faster |
| Array protocol: repr | 3 int64 elements | 19,463.6 | 101.2 | 192.33× faster |
| coplanar | 4 points | 20,244.1 | 67.7 | 299.03× faster |
| coplanar | 1,024 points | 1,162,672.4 | 1,694.9 | 685.98× faster |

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
