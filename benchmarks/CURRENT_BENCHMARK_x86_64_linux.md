# nvarray full benchmark (x86_64, linux)

**2026-12-16 02:23 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1975/1997**
Median nvarray vs NumPy: **2.72× faster** · Average nvarray vs NumPy: **4.53× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 125.5 | 1.51× slower |
| vecdot **NumPy wins** | 1,024 elements | 744.4 | 1,005.8 | 1.35× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,128.0 | 7,501.0 | 1.22× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,092.0 | 7,451.5 | 1.22× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,962.5 | 20,054.5 | 1.12× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 3,944.0 | 4,270.5 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,617.5 | 21,197.5 | 1.08× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,933.5 | 19,307.5 | 1.08× slower |
| linalg.norm **NumPy wins** | 1,024 elements | 1,170.8 | 1,254.9 | 1.07× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 22,643.7 | 24,121.1 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.0 | 87.2 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,270.5 | 19,261.0 | 1.05× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,783.5 | 20,837.5 | 1.05× slower |
| divmod **NumPy wins** | 1,024 elements | 10,207.4 | 10,553.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.6 | 86.3 | 1.03× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,471.8 | 2,547.9 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,198.0 | 18,723.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 84.5 | 86.8 | 1.03× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 665.6 | 676.6 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.6 | 47.0 | 1.01× slower |
| 2D logical or with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 3,887.5 | 3,892.5 | 1.00× slower |
| normalize **NumPy wins** | 1,024 elements | 2,674.7 | 2,676.8 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 47.3 | 47.1 | 1.00× faster |
| integer maximum | 1,024 elements, int64 | 684.4 | 674.2 | 1.02× faster |
| pow | 1,024 elements | 16,221.0 | 15,830.8 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,091.3 | 24,466.7 | 1.03× faster |
| power | 1,024 elements | 16,947.2 | 16,389.5 | 1.03× faster |
| Output reuse: arctan | 8 × 3, float64 | 526.1 | 508.1 | 1.04× faster |
| fmin | 1,024 elements | 743.7 | 717.9 | 1.04× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,963.9 | 3,824.5 | 1.04× faster |
| fmin.different | 1,024 elements | 701.0 | 675.4 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,645.0 | 16,992.5 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,989.3 | 59,960.7 | 1.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,092.5 | 3,884.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,345.9 | 66,603.8 | 1.06× faster |
| Output reuse: arcsin | 8 × 3, float64 | 543.3 | 510.9 | 1.06× faster |
| maximum | 1,024 elements | 699.7 | 657.3 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 214.9 | 201.6 | 1.07× faster |
| multiply | 1,024 elements | 701.7 | 657.8 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,515.5 | 19,994.5 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,291.5 | 7,698.5 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 138.8 | 128.5 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,231.5 | 26,130.5 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,983.8 | 12,926.5 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.3 | 131.5 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,416.0 | 7,767.5 | 1.08× faster |
| trunc | 1,024 elements | 638.2 | 584.4 | 1.09× faster |
| Array method: tolist | 3 elements | 126.2 | 115.5 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,715.2 | 2,484.5 | 1.09× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,713.6 | 16,206.9 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 8,396.7 | 7,676.3 | 1.09× faster |
| Output reuse: trunc | 512 × 3, float64 | 780.7 | 711.1 | 1.10× faster |
| in-place mod | 1,024 elements | 9,122.0 | 8,305.0 | 1.10× faster |
| power | 3 elements | 422.4 | 384.0 | 1.10× faster |
| pow | 3 elements | 422.4 | 382.6 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,487.8 | 7,673.1 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.7 | 122.5 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,510.1 | 7,659.2 | 1.11× faster |
| unique | 1,024 elements | 10,001.6 | 8,926.3 | 1.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,688.0 | 1,499.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 241.3 | 213.8 | 1.13× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,046.6 | 924.4 | 1.13× faster |
| Array method: transpose | 3 elements | 242.3 | 213.8 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 138.9 | 122.4 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,248.5 | 7,255.5 | 1.14× faster |
| floor divide | 1,024 elements | 8,974.3 | 7,886.8 | 1.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,301.0 | 7,293.5 | 1.14× faster |
| fmax | 1,024 elements | 725.9 | 637.6 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.8 | 119.0 | 1.14× faster |
| mod | 1,024 elements | 8,112.9 | 7,073.1 | 1.15× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 898.5 | 783.0 | 1.15× faster |
| Output reuse: equal | 8 × 3, float64 | 655.0 | 568.7 | 1.15× faster |
| isnan | 1,024 elements | 566.3 | 491.1 | 1.15× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,145.6 | 1,856.9 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 288.2 | 248.4 | 1.16× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 494.5 | 426.2 | 1.16× faster |
| around.decimals | 1,024 elements | 3,518.7 | 3,008.2 | 1.17× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 891.0 | 760.5 | 1.17× faster |
| logical and | 1,024 elements | 1,634.7 | 1,389.2 | 1.18× faster |
| Arguments: bincount weights | 512 elements | 1,012.7 | 858.7 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,590.6 | 1,348.5 | 1.18× faster |
| signbit | 1,024 elements | 538.2 | 456.0 | 1.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 678.7 | 574.0 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,371.3 | 1,158.9 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 178.7 | 151.0 | 1.18× faster |
| Output reuse: isnan | 512 × 3, float64 | 652.1 | 550.1 | 1.19× faster |
| minimum | 1,024 elements | 687.2 | 578.7 | 1.19× faster |
| trunc | 3 elements | 373.2 | 312.5 | 1.19× faster |
| remainder | 1,024 elements | 8,460.3 | 7,072.9 | 1.20× faster |
| round.decimals | 1,024 elements | 3,598.5 | 3,006.2 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.9 | 89.4 | 1.21× faster |
| mod | 3 elements | 421.2 | 347.2 | 1.21× faster |
| remainder | 3 elements | 422.1 | 347.4 | 1.22× faster |
| square | 3 elements | 375.6 | 309.0 | 1.22× faster |
| Array method: astype | 1,024 elements | 788.5 | 648.3 | 1.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 417.8 | 342.0 | 1.22× faster |
| floor divide | 3 elements | 405.9 | 329.2 | 1.23× faster |
| logical xor | 1,024 elements | 1,613.8 | 1,302.7 | 1.24× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,205.1 | 971.5 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,085.2 | 2,486.2 | 1.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,927.0 | 3,155.0 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 792.7 | 634.9 | 1.25× faster |
| Output reuse: invert | 512 × 3, int64 | 675.8 | 540.5 | 1.25× faster |
| Output reuse: signbit | 512 × 3, float64 | 613.8 | 489.7 | 1.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,951.5 | 3,912.0 | 1.27× faster |
| logical not | 1,024 elements | 1,082.4 | 853.4 | 1.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,966.5 | 3,890.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,418.8 | 45,717.0 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,332.2 | 51,052.5 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,553.5 | 9,791.0 | 1.28× faster |
| count nonzero | 1,024 elements | 785.4 | 612.0 | 1.28× faster |
| integer subtract | 1,024 elements, int64 | 714.3 | 555.7 | 1.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 348.3 | 270.3 | 1.29× faster |
| subtract | 1,024 elements | 715.0 | 554.7 | 1.29× faster |
| Array method: all | 1,024 elements | 1,197.2 | 926.4 | 1.29× faster |
| true divide | 1,024 elements | 976.3 | 752.8 | 1.30× faster |
| Output reuse: ceil | 512 × 3, float64 | 777.4 | 598.0 | 1.30× faster |
| Output reuse: rint | 512 × 3, float64 | 759.4 | 581.3 | 1.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,123.0 | 3,156.0 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,340.5 | 1,023.9 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.0 | 118.7 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,658.0 | 3,537.5 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,700.5 | 9,642.1 | 1.32× faster |
| square | 1,024 elements | 634.2 | 480.7 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 403.0 | 305.4 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,615.5 | 4,253.0 | 1.32× faster |
| integer add | 1,024 elements, int64 | 733.4 | 555.4 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,842.8 | 9,723.7 | 1.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,634.5 | 4,262.0 | 1.32× faster |
| Output reuse: trunc | 8 × 3, float64 | 398.2 | 300.5 | 1.33× faster |
| in-place power | 1,024 elements | 871.5 | 657.5 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 782.6 | 590.1 | 1.33× faster |
| Output reuse: floor | 512 × 3, float64 | 780.0 | 587.0 | 1.33× faster |
| Arguments: take clip | 512 × 3, float64 | 2,447.5 | 1,838.7 | 1.33× faster |
| Array method: reshape | 1,024 elements | 209.6 | 157.2 | 1.33× faster |
| divide | 1,024 elements | 1,007.7 | 754.4 | 1.34× faster |
| sign | 1,024 elements | 1,203.7 | 893.6 | 1.35× faster |
| sqrt | 1,024 elements | 1,161.3 | 858.7 | 1.35× faster |
| integer abs | 1,024 elements, int64 | 608.4 | 449.5 | 1.35× faster |
| atleast 1d | 1,024 elements | 242.7 | 179.3 | 1.35× faster |
| rint | 1,024 elements | 616.5 | 455.4 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.4 | 115.5 | 1.35× faster |
| operator.floordiv | 1,024 elements | 8,313.1 | 6,134.6 | 1.36× faster |
| integer operator.subtract | 1,024 elements, int64 | 746.7 | 546.9 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,458.4 | 1,068.0 | 1.37× faster |
| integer floor divide | 1,024 elements, int64 | 8,398.9 | 6,150.2 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 936.0 | 684.0 | 1.37× faster |
| integer absolute | 1,024 elements, int64 | 618.7 | 449.6 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 936.0 | 678.5 | 1.38× faster |
| Output reuse: round | 512 × 3, float64 | 1,420.6 | 1,028.2 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,777.5 | 3,456.0 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,497.2 | 1,081.2 | 1.38× faster |
| Arguments: take clip | 8 × 3, float64 | 995.6 | 715.9 | 1.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 514.1 | 369.3 | 1.39× faster |
| isfinite | 1,024 elements | 604.0 | 432.3 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,599.5 | 1,142.5 | 1.40× faster |
| hypot | 1,024 elements | 9,162.1 | 6,541.0 | 1.40× faster |
| Array method: ravel | 3 elements | 140.9 | 100.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,828.0 | 14,762.5 | 1.41× faster |
| Output reuse: subtract | 512 × 3, float64 | 975.7 | 691.4 | 1.41× faster |
| Array method: ravel | 1,024 elements | 141.0 | 99.9 | 1.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 630.2 | 446.3 | 1.41× faster |
| integer operator.add | 1,024 elements, int64 | 771.7 | 546.0 | 1.41× faster |
| squeeze | 1 × 3 | 286.8 | 202.9 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,025.0 | 721.5 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 725.8 | 510.2 | 1.42× faster |
| Output reuse: cos | 8 × 3, float64 | 535.8 | 376.1 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,700.3 | 1,193.5 | 1.42× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.7 | 379.3 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 24,942.9 | 17,495.9 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 24,923.9 | 17,450.9 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,447.0 | 14,968.5 | 1.43× faster |
| Output reuse: tan | 8 × 3, float64 | 558.9 | 389.4 | 1.44× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 813.8 | 565.9 | 1.44× faster |
| Output reuse: abs | 512 × 3, float64 | 783.5 | 544.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,905.5 | 14,466.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,563.0 | 3,131.5 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 997.5 | 683.0 | 1.46× faster |
| float64 | scalar 3 | 132.1 | 90.4 | 1.46× faster |
| float64 | scalar 1,024 | 132.2 | 90.3 | 1.46× faster |
| integer multiply | 1,024 elements, int64 | 813.7 | 555.1 | 1.47× faster |
| ceil | 1,024 elements | 615.3 | 419.6 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,995.0 | 14,251.5 | 1.47× faster |
| fromiter | 1,024 elements | 19,887.6 | 13,479.9 | 1.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,062.0 | 3,427.0 | 1.48× faster |
| take | 1,024 elements | 2,286.6 | 1,547.7 | 1.48× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,114.0 | 754.0 | 1.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,995.7 | 17,592.5 | 1.48× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,005.5 | 680.1 | 1.48× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,358.0 | 918.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,707.5 | 3,174.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,763.0 | 2,537.0 | 1.48× faster |
| Output reuse: floor divide | 8 × 3, float64 | 856.6 | 577.4 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,725.0 | 3,180.0 | 1.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,386.5 | 2,948.5 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,768.0 | 2,532.5 | 1.49× faster |
| floor | 1,024 elements | 633.0 | 425.3 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,232.5 | 827.0 | 1.49× faster |
| Arguments: fromiter count | 512 Python integers | 10,356.5 | 6,946.2 | 1.49× faster |
| concatenate | 1,024 elements | 1,005.8 | 674.5 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,659.5 | 3,118.5 | 1.49× faster |
| atleast 1d | 3 elements | 243.1 | 162.7 | 1.49× faster |
| Arguments: empty like shape | 8 × 3, float64 | 385.0 | 256.6 | 1.50× faster |
| iterable | 3 elements | 124.1 | 82.7 | 1.50× faster |
| invert | 1,024 elements | 579.3 | 386.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,198.0 | 5,459.0 | 1.50× faster |
| bitwise not | 1,024 elements | 580.2 | 385.9 | 1.50× faster |
| Array method: reshape | 3 elements | 209.6 | 139.4 | 1.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,222.5 | 3,459.5 | 1.51× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,551.0 | 1,026.5 | 1.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,815.5 | 2,524.0 | 1.51× faster |
| bitwise invert | 1,024 elements | 583.7 | 385.7 | 1.51× faster |
| integer divide | 1,024 elements, int64 | 2,364.8 | 1,559.9 | 1.52× faster |
| Output reuse: power | 8 × 3, float64 | 1,050.4 | 691.1 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 681.6 | 448.3 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,372.5 | 1,559.5 | 1.52× faster |
| sqrt out | 512 elements | 793.6 | 521.6 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 566.4 | 370.8 | 1.53× faster |
| iterable | 1,024 elements | 126.6 | 82.7 | 1.53× faster |
| integer operator.invert | 1,024 elements, int64 | 585.4 | 382.1 | 1.53× faster |
| frombuffer.writable | 1,024 elements | 252.1 | 164.0 | 1.54× faster |
| negative | 1,024 elements | 589.0 | 383.1 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,248.5 | 5,361.0 | 1.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,078.5 | 3,298.7 | 1.54× faster |
| zeros | 1,024 elements | 284.3 | 184.2 | 1.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,416.5 | 2,212.5 | 1.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 851.4 | 550.4 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,847.0 | 1,191.5 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,933.0 | 2,534.5 | 1.55× faster |
| Arguments: bincount weights | 8 elements | 499.6 | 321.8 | 1.55× faster |
| equal | 1,024 elements | 570.6 | 367.3 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,865.0 | 2,486.5 | 1.55× faster |
| frombuffer.writable | 3 elements | 254.5 | 163.7 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.3 | 298.7 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.0 | 297.3 | 1.57× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 715.1 | 455.9 | 1.57× faster |
| var | 1,024 elements | 9,920.7 | 6,324.6 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,187.5 | 2,031.5 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,438.5 | 3,465.3 | 1.57× faster |
| greater equal | 1,024 elements | 561.7 | 357.7 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 706.9 | 449.2 | 1.57× faster |
| frombuffer | 1,024 elements | 253.9 | 161.3 | 1.57× faster |
| concatenate | 3 elements | 584.5 | 370.2 | 1.58× faster |
| arange | 1,024 elements | 672.9 | 425.5 | 1.58× faster |
| multiply | 3 elements | 381.5 | 240.7 | 1.58× faster |
| zeros | 3 elements | 169.1 | 106.6 | 1.59× faster |
| add | 3 elements | 383.7 | 241.5 | 1.59× faster |
| subtract | 3 elements | 380.8 | 239.5 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,082.4 | 679.9 | 1.59× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,174.4 | 1,991.2 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,223.5 | 2,016.0 | 1.60× faster |
| less equal | 1,024 elements | 562.2 | 351.6 | 1.60× faster |
| flip | 1,024 elements | 412.4 | 257.6 | 1.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,480.9 | 1,548.8 | 1.60× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,742.4 | 2,957.1 | 1.60× faster |
| frombuffer | 3 elements | 258.4 | 161.0 | 1.60× faster |
| flip | 3 elements | 414.6 | 258.2 | 1.61× faster |
| nvarray | 3 elements | 169.0 | 105.2 | 1.61× faster |
| empty | 3 elements | 167.1 | 104.0 | 1.61× faster |
| not equal | 1,024 elements | 565.7 | 352.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 519.1 | 322.8 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,589.0 | 2,231.0 | 1.61× faster |
| Arguments: fromiter count | 8 Python integers | 699.7 | 434.7 | 1.61× faster |
| integer negative | 1,024 elements, int64 | 535.2 | 332.3 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,421.5 | 13,290.5 | 1.61× faster |
| add | 1,024 elements | 790.0 | 489.3 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,065.5 | 2,516.0 | 1.62× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,187.1 | 1,348.2 | 1.62× faster |
| Output reuse: remainder | 8 × 3, float64 | 821.4 | 505.7 | 1.62× faster |
| bitwise xor | 1,024 elements | 737.7 | 453.8 | 1.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,127.6 | 692.6 | 1.63× faster |
| in-place floor divide | 1,024 elements | 2,106.0 | 1,291.5 | 1.63× faster |
| log | 1,024 elements | 6,066.3 | 3,719.6 | 1.63× faster |
| bitwise or | 1,024 elements | 714.1 | 436.2 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,761.5 | 13,273.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,673.5 | 2,240.0 | 1.64× faster |
| bitwise and | 1,024 elements | 721.6 | 439.1 | 1.64× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 707.1 | 429.9 | 1.64× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 445.9 | 270.8 | 1.65× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,692.8 | 2,242.6 | 1.65× faster |
| operator.xor | 1,024 elements | 733.1 | 444.1 | 1.65× faster |
| greater | 1,024 elements | 587.2 | 355.4 | 1.65× faster |
| Output reuse: add | 512 × 3, float64 | 983.4 | 594.3 | 1.65× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,266.0 | 764.5 | 1.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,121.9 | 676.8 | 1.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,696.0 | 3,434.5 | 1.66× faster |
| where(condition): 1d | 8 elements | 372.8 | 224.6 | 1.66× faster |
| Output reuse: exp | 8 × 3, float64 | 519.4 | 312.2 | 1.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,789.5 | 3,478.5 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,624.5 | 5,173.0 | 1.67× faster |
| indices | 32 × 32 | 3,160.8 | 1,890.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,416.0 | 5,021.5 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,895.0 | 2,919.0 | 1.68× faster |
| ndim | 1,024 elements | 180.0 | 107.3 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 8,828.1 | 5,256.3 | 1.68× faster |
| Output reuse: multiply | 512 × 3, float64 | 989.8 | 589.1 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,871.0 | 5,276.0 | 1.68× faster |
| ndim | 3 elements | 180.0 | 107.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,385.0 | 4,977.0 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,179.5 | 10,186.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,709.0 | 11,080.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,372.5 | 812.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,414.5 | 10,881.5 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,230.0 | 12,532.0 | 1.69× faster |
| diagonal | 1 × 3 | 614.4 | 362.6 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,102.0 | 11,261.5 | 1.70× faster |
| var | 3 elements | 8,349.3 | 4,916.9 | 1.70× faster |
| fromiter | 3 elements | 533.1 | 313.8 | 1.70× faster |
| random.rand | 1,024 elements | 6,171.4 | 3,631.1 | 1.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,149.8 | 1,850.6 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,541.5 | 903.0 | 1.71× faster |
| array | 3 elements | 318.8 | 186.7 | 1.71× faster |
| logical or | 1,024 elements | 1,619.8 | 946.8 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,972.0 | 2,897.5 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,240.0 | 2,466.5 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,519.4 | 1,465.4 | 1.72× faster |
| diagonal | 32 × 32 | 620.7 | 360.8 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,788.5 | 2,774.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,870.0 | 12,651.5 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,067.5 | 2,352.5 | 1.73× faster |
| less | 1,024 elements | 608.4 | 351.6 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,703.9 | 1,562.4 | 1.73× faster |
| divide | 3 elements | 369.1 | 212.6 | 1.74× faster |
| Output reuse: negative | 512 × 3, float64 | 770.5 | 443.7 | 1.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,257.5 | 1,875.5 | 1.74× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,563.5 | 900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,905.0 | 2,823.0 | 1.74× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 667.0 | 383.5 | 1.74× faster |
| empty like | 3 elements | 280.3 | 161.0 | 1.74× faster |
| copysign | 3 elements | 401.0 | 230.2 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,980.5 | 12,038.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,556.5 | 10,644.0 | 1.74× faster |
| exp | 1,024 elements | 6,022.7 | 3,435.1 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 407.5 | 231.5 | 1.76× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 686.0 | 389.0 | 1.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 443.8 | 251.6 | 1.76× faster |
| isinf | 1,024 elements | 592.8 | 335.3 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,094.5 | 2,314.0 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,611.5 | 3,171.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 443.7 | 250.7 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,383.5 | 12,076.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,618.0 | 913.5 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,646.0 | 3,183.0 | 1.77× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,245.6 | 702.2 | 1.77× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 966.5 | 544.5 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 436.5 | 245.9 | 1.78× faster |
| Output reuse: exp | 512 × 3, float64 | 8,662.9 | 4,877.6 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,565.5 | 9,315.0 | 1.78× faster |
| true divide | 3 elements | 369.2 | 207.3 | 1.78× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,933.5 | 9,507.0 | 1.78× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,257.5 | 705.5 | 1.78× faster |
| size | 3 elements | 218.0 | 122.2 | 1.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,496.5 | 2,516.5 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,454.5 | 812.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 997.8 | 555.7 | 1.80× faster |
| integer operator.negative | 1,024 elements, int64 | 590.2 | 328.6 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,127.1 | 627.4 | 1.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,897.4 | 1,054.4 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,626.0 | 902.5 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,027.5 | 2,233.0 | 1.80× faster |
| empty | 1,024 elements | 217.2 | 120.4 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,597.5 | 9,752.5 | 1.80× faster |
| column stack | 1,024 elements | 2,599.2 | 1,438.1 | 1.81× faster |
| bincount | 3 elements | 355.0 | 196.3 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,604.5 | 2,545.0 | 1.81× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,252.5 | 1,243.5 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,811.5 | 999.0 | 1.81× faster |
| fmin | 3 elements | 432.5 | 238.3 | 1.81× faster |
| 3D vector component-wise multiplication | pre-existing rows | 411.1 | 226.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,814.5 | 9,799.5 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,283.5 | 704.5 | 1.82× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 395.5 | 217.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 547.8 | 299.7 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 403.0 | 220.0 | 1.83× faster |
| 2D vector component-wise multiplication | pre-existing rows | 410.9 | 224.3 | 1.83× faster |
| 3D vector subtraction | pre-existing rows | 408.9 | 223.2 | 1.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,639.5 | 1,985.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 698.0 | 380.0 | 1.84× faster |
| Array method: max | 1,024 elements | 737.8 | 401.6 | 1.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,255.0 | 683.0 | 1.84× faster |
| size | 1,024 elements | 223.9 | 121.8 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,555.5 | 3,019.5 | 1.84× faster |
| 2D vector subtraction | pre-existing rows | 408.1 | 221.8 | 1.84× faster |
| 3D vector addition | pre-existing rows | 413.7 | 224.8 | 1.84× faster |
| fabs | 3 elements | 362.4 | 196.7 | 1.84× faster |
| integer less | 1,024 elements, int64 | 673.9 | 365.5 | 1.84× faster |
| integer less equal | 1,024 elements, int64 | 676.8 | 366.9 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,811.0 | 4,770.5 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,094.0 | 1,675.0 | 1.85× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,201.5 | 1,191.5 | 1.85× faster |
| fmax | 3 elements | 438.1 | 237.0 | 1.85× faster |
| integer greater | 1,024 elements, int64 | 677.3 | 366.3 | 1.85× faster |
| Array method: min | 1,024 elements | 739.1 | 399.7 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,613.5 | 2,492.5 | 1.85× faster |
| integer greater equal | 1,024 elements, int64 | 681.2 | 367.9 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,843.5 | 4,772.5 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,401.0 | 756.0 | 1.85× faster |
| Output reuse: log1p | 8 × 3, float64 | 577.8 | 311.5 | 1.85× faster |
| 2D vector addition | pre-existing rows | 415.0 | 223.3 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,179.5 | 2,248.5 | 1.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,395.5 | 750.5 | 1.86× faster |
| atleast 2d | 3 elements | 466.2 | 250.5 | 1.86× faster |
| atleast 2d | 1,024 elements | 466.2 | 250.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,750.5 | 2,552.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,236.5 | 2,273.5 | 1.86× faster |
| arcsinh | 3 elements | 403.1 | 216.2 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,772.5 | 2,559.5 | 1.86× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 410.5 | 220.0 | 1.87× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 411.5 | 220.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,820.5 | 2,042.5 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,383.5 | 9,278.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,763.0 | 2,541.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,860.0 | 2,591.5 | 1.88× faster |
| Arguments: tobytes order | 512 × 3, float64 | 958.7 | 511.0 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 392.3 | 209.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,749.5 | 9,449.5 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,386.5 | 2,334.5 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,833.0 | 975.5 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,002.5 | 533.5 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,614.0 | 11,486.5 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,492.0 | 2,915.0 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,423.0 | 755.0 | 1.88× faster |
| sinh | 3 elements | 398.6 | 211.4 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,207.0 | 639.5 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,483.0 | 785.5 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,504.0 | 796.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,976.5 | 2,630.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,519.1 | 2,387.1 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,826.0 | 2,020.5 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,754.5 | 2,508.0 | 1.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,045.5 | 551.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,141.5 | 2,710.0 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,819.0 | 1,485.5 | 1.90× faster |
| exp | 3 elements | 373.7 | 196.7 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,441.0 | 3,900.5 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,443.0 | 755.5 | 1.91× faster |
| interp.periodic | 1,024 elements | 37,768.8 | 19,750.5 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,235.5 | 11,097.5 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,544.5 | 2,373.5 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,114.0 | 2,668.5 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,130.5 | 589.5 | 1.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,452.0 | 757.0 | 1.92× faster |
| Array method: copy | 3 elements | 242.6 | 126.4 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,933.5 | 2,569.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,214.5 | 3,755.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,074.0 | 2,641.0 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,528.5 | 795.5 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,244.5 | 1,168.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,927.5 | 2,043.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,381.5 | 2,279.5 | 1.92× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,312.0 | 682.0 | 1.92× faster |
| Array method: flatten | 3 elements | 248.3 | 129.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,010.5 | 2,603.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,197.0 | 11,526.5 | 1.93× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,461.0 | 758.5 | 1.93× faster |
| Output reuse: expm1 | 8 × 3, float64 | 563.6 | 292.5 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,919.5 | 1,515.0 | 1.93× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 991.5 | 514.5 | 1.93× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,032.0 | 535.5 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,905.5 | 2,023.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,137.5 | 2,658.5 | 1.93× faster |
| integer divmod | 3 elements, int64 | 919.4 | 475.2 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,878.0 | 2,003.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,921.5 | 2,542.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,136.5 | 2,650.0 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,848.0 | 1,984.5 | 1.94× faster |
| Output reuse: concatenate | 8 × 3, float64 | 774.5 | 399.2 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,344.0 | 1,721.0 | 1.94× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,355.5 | 697.5 | 1.94× faster |
| rint | 3 elements | 360.0 | 185.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,412.0 | 2,267.0 | 1.95× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 428.5 | 220.0 | 1.95× faster |
| fmin.different | 3 elements | 390.8 | 200.6 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,503.0 | 2,820.0 | 1.95× faster |
| integer equal | 1,024 elements, int64 | 602.3 | 308.6 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,299.0 | 665.5 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,548.5 | 2,326.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,015.5 | 2,053.0 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,996.0 | 2,552.0 | 1.96× faster |
| nvarray | 1,024 elements | 327.9 | 167.4 | 1.96× faster |
| integer operator.less | 1,024 elements, int64 | 706.4 | 360.6 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,236.0 | 630.5 | 1.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,020.5 | 520.5 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,453.5 | 2,781.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,323.5 | 1,692.5 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,427.0 | 2,253.5 | 1.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,022.0 | 2,044.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,766.5 | 3,437.5 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,756.5 | 3,431.5 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,448.7 | 735.6 | 1.97× faster |
| integer operator.greater | 1,024 elements, int64 | 706.7 | 358.5 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,168.0 | 592.5 | 1.97× faster |
| Output reuse: radians | 8 × 3, float64 | 417.5 | 211.4 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,854.5 | 11,063.5 | 1.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,183.5 | 1,611.5 | 1.98× faster |
| integer operator.less equal | 1,024 elements, int64 | 710.3 | 359.5 | 1.98× faster |
| abs | 1,024 elements | 589.5 | 298.3 | 1.98× faster |
| empty like | 1,024 elements | 313.8 | 158.7 | 1.98× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.5 | 733.5 | 1.98× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,785.5 | 1,913.5 | 1.98× faster |
| integer operator.greater equal | 1,024 elements, int64 | 711.9 | 359.8 | 1.98× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,512.0 | 764.0 | 1.98× faster |
| expm1 | 3 elements | 376.5 | 190.2 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,043.0 | 1,536.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,932.5 | 3,495.5 | 1.98× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,022.5 | 2,026.5 | 1.98× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,461.5 | 735.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,356.5 | 2,692.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 288.7 | 144.8 | 1.99× faster |
| bitwise xor | 3 elements | 377.4 | 189.2 | 1.99× faster |
| right shift | 3 elements | 378.0 | 189.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,604.5 | 804.0 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 638.8 | 320.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,893.5 | 12,463.0 | 2.00× faster |
| log10 | 3 elements | 384.7 | 192.3 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.5 | 324.0 | 2.01× faster |
| integer greater equal | 3 elements, int64 | 378.3 | 188.4 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,187.0 | 2,579.0 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,087.5 | 3,522.5 | 2.01× faster |
| where(condition): 2d | 8 × 2 | 661.2 | 328.6 | 2.01× faster |
| log1p | 3 elements | 384.5 | 191.0 | 2.01× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,432.6 | 2,696.5 | 2.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.0 | 534.5 | 2.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 841.5 | 417.5 | 2.02× faster |
| operator.divmod | 3 elements | 1,009.5 | 499.5 | 2.02× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.5 | 585.0 | 2.02× faster |
| integer not equal | 1,024 elements, int64 | 627.8 | 310.5 | 2.02× faster |
| Output reuse: log10 | 8 × 3, float64 | 606.4 | 299.9 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,832.5 | 1,400.5 | 2.02× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,063.5 | 525.5 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,442.3 | 2,688.1 | 2.02× faster |
| logical xor | 3 elements | 382.0 | 188.6 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,918.0 | 3,413.5 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 645.5 | 318.5 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,119.5 | 1,536.5 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,096.5 | 1,524.5 | 2.03× faster |
| cumprod | 1,024 elements | 5,158.4 | 2,535.9 | 2.03× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,163.0 | 571.5 | 2.03× faster |
| integer equal | 3 elements, int64 | 377.2 | 185.3 | 2.04× faster |
| right shift | 1,024 elements | 762.4 | 374.5 | 2.04× faster |
| integer less equal | 3 elements, int64 | 376.9 | 185.1 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,424.5 | 698.6 | 2.04× faster |
| absolute | 1,024 elements | 609.7 | 299.0 | 2.04× faster |
| integer not equal | 3 elements, int64 | 376.7 | 184.5 | 2.04× faster |
| arctan | 3 elements | 374.5 | 183.4 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,827.5 | 3,832.5 | 2.04× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.5 | 590.5 | 2.05× faster |
| Arguments: interp period | 512 elements | 16,373.7 | 7,998.7 | 2.05× faster |
| prod | 1,024 elements | 2,337.8 | 1,141.8 | 2.05× faster |
| integer less | 3 elements, int64 | 379.4 | 185.3 | 2.05× faster |
| left shift | 3 elements | 381.0 | 185.9 | 2.05× faster |
| log | 3 elements | 374.2 | 182.5 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,285.5 | 12,322.0 | 2.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,481.5 | 11,928.0 | 2.05× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 793.7 | 386.2 | 2.06× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 749.9 | 364.8 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,095.0 | 1,505.5 | 2.06× faster |
| log2 | 3 elements | 379.7 | 184.6 | 2.06× faster |
| integer greater | 3 elements, int64 | 380.5 | 184.9 | 2.06× faster |
| arctan2 | 3 elements | 418.2 | 203.2 | 2.06× faster |
| arcsin | 3 elements | 374.4 | 181.7 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,323.4 | 1,126.5 | 2.06× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,025.5 | 982.0 | 2.06× faster |
| less equal | 3 elements | 390.1 | 188.8 | 2.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,035.0 | 1,468.0 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,678.0 | 810.5 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,819.0 | 11,016.0 | 2.07× faster |
| greater equal | 3 elements | 388.7 | 187.6 | 2.07× faster |
| random.uniform | 1,024 elements | 7,783.1 | 3,754.8 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 398.3 | 191.8 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,188.5 | 8,276.5 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,131.5 | 544.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,787.5 | 859.5 | 2.08× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 754.8 | 362.8 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 397.2 | 190.9 | 2.08× faster |
| Output reuse: greater | 512 × 3, float64 | 869.1 | 417.4 | 2.08× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,137.0 | 546.0 | 2.08× faster |
| equal | 3 elements | 393.1 | 188.7 | 2.08× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 998.8 | 479.4 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 719.0 | 345.0 | 2.08× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,141.5 | 547.0 | 2.09× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 659.0 | 315.5 | 2.09× faster |
| logical or | 3 elements | 387.1 | 185.3 | 2.09× faster |
| degrees | 3 elements | 338.8 | 162.0 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,173.5 | 561.0 | 2.09× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 755.4 | 361.0 | 2.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.5 | 520.5 | 2.09× faster |
| left shift | 1,024 elements | 694.8 | 331.7 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,330.5 | 635.0 | 2.10× faster |
| Output reuse: add | 8 × 3, float64 | 659.0 | 314.0 | 2.10× faster |
| arange | 3 elements | 354.1 | 168.7 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 706.5 | 336.5 | 2.10× faster |
| rad2deg | 3 elements | 337.4 | 160.7 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,145.5 | 545.5 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 397.6 | 189.3 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,177.5 | 560.5 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 656.0 | 312.1 | 2.10× faster |
| radians | 3 elements | 337.6 | 160.4 | 2.10× faster |
| Output reuse: subtract | 8 × 3, float64 | 653.1 | 309.9 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,437.5 | 2,580.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,168.0 | 554.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,007.5 | 11,849.5 | 2.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,067.0 | 505.5 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,164.5 | 1,499.0 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,158.5 | 548.5 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,408.2 | 666.7 | 2.11× faster |
| bitwise or | 3 elements | 375.8 | 177.9 | 2.11× faster |
| signbit | 3 elements | 364.1 | 172.2 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 711.5 | 336.5 | 2.11× faster |
| deg2rad | 3 elements | 338.1 | 159.8 | 2.12× faster |
| integer operator.equal | 1,024 elements, int64 | 632.2 | 298.8 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,167.0 | 1,496.5 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,254.5 | 1,536.5 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,583.0 | 1,691.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,192.0 | 562.5 | 2.12× faster |
| integer multiply | 3 elements, int64 | 376.4 | 177.2 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,594.5 | 8,750.5 | 2.12× faster |
| integer subtract | 3 elements, int64 | 375.3 | 176.6 | 2.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,917.0 | 2,313.6 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,911.0 | 1,369.5 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,928.5 | 2,316.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,238.0 | 10,917.5 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,542.0 | 8,705.5 | 2.13× faster |
| integer mod | 3 elements, int64 | 396.0 | 185.9 | 2.13× faster |
| integer add | 3 elements, int64 | 377.1 | 176.9 | 2.13× faster |
| Array method: astype | 3 elements | 309.2 | 145.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,259.5 | 1,528.5 | 2.13× faster |
| integer remainder | 3 elements, int64 | 396.4 | 185.8 | 2.13× faster |
| greater | 3 elements | 398.7 | 186.7 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,776.0 | 3,636.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,189.5 | 556.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,683.0 | 8,731.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.0 | 559.5 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,251.5 | 1,516.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,704.0 | 8,716.0 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 555.1 | 258.4 | 2.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.5 | 513.5 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,312.0 | 1,538.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,580.0 | 2,126.5 | 2.15× faster |
| not equal | 3 elements | 396.4 | 183.9 | 2.16× faster |
| copy | 3 elements | 427.3 | 198.1 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,950.5 | 8,307.0 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,708.0 | 10,506.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,175.0 | 543.5 | 2.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,384.0 | 639.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,009.0 | 8,298.5 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,344.5 | 619.5 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,141.0 | 1,446.5 | 2.17× faster |
| argmax | 1,024 elements | 1,122.5 | 515.4 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,834.5 | 2.18× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,747.3 | 6,300.8 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 876.5 | 401.0 | 2.19× faster |
| arcsinh | 1,024 elements | 17,012.4 | 7,767.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,308.0 | 1,965.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,719.0 | 1,696.5 | 2.19× faster |
| isnan | 3 elements | 377.4 | 172.1 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,760.5 | 1,711.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,249.5 | 568.5 | 2.20× faster |
| sin out | 8 elements | 474.9 | 215.9 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 49,994.5 | 22,722.5 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,211.5 | 8,264.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,084.5 | 11,382.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,314.0 | 1,503.0 | 2.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,277.5 | 5,565.5 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 892.5 | 404.5 | 2.21× faster |
| integer power | 3 elements, int64 | 377.3 | 171.0 | 2.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,083.0 | 490.5 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 408.3 | 184.9 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,836.0 | 2,188.5 | 2.21× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.0 | 574.0 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,147.5 | 519.0 | 2.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,894.0 | 1,759.5 | 2.21× faster |
| bitwise and | 3 elements | 377.5 | 170.5 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.5 | 563.0 | 2.22× faster |
| isinf | 3 elements | 379.4 | 170.8 | 2.22× faster |
| Output reuse: equal | 512 × 3, float64 | 830.6 | 373.9 | 2.22× faster |
| integer pow | 3 elements, int64 | 376.1 | 169.2 | 2.22× faster |
| Array method: copy | 1,024 elements | 425.3 | 191.3 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,223.0 | 550.0 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.0 | 549.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,363.0 | 10,938.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,708.0 | 2,113.0 | 2.23× faster |
| copysign | 1,024 elements | 1,247.0 | 559.6 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,272.5 | 1,468.5 | 2.23× faster |
| searchsorted | 1,024 elements | 13,702.3 | 6,146.9 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,482.0 | 22,641.0 | 2.23× faster |
| less | 3 elements | 417.4 | 187.2 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,352.5 | 606.5 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,686.0 | 2,100.5 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,632.5 | 2,076.5 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 4,016.9 | 1,800.4 | 2.23× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,827.6 | 12,913.2 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,196.0 | 1,878.5 | 2.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,024.0 | 1,353.5 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 424.7 | 189.9 | 2.24× faster |
| isfinite | 3 elements | 381.7 | 170.5 | 2.24× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,048.3 | 914.8 | 2.24× faster |
| operator.right shift | 3 elements | 407.6 | 181.9 | 2.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 842.4 | 375.8 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.5 | 547.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,430.0 | 10,390.5 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,795.5 | 1,239.5 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,245.0 | 552.0 | 2.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,241.5 | 550.0 | 2.26× faster |
| Output reuse: not equal | 512 × 3, float64 | 848.1 | 375.6 | 2.26× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,139.0 | 946.5 | 2.26× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,069.0 | 473.0 | 2.26× faster |
| Output reuse: less | 512 × 3, float64 | 847.0 | 374.3 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.5 | 1,966.5 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 865.0 | 382.0 | 2.26× faster |
| Array method: flatten | 1,024 elements | 437.7 | 193.1 | 2.27× faster |
| operator.xor | 3 elements | 410.1 | 180.9 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,351.5 | 596.0 | 2.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.0 | 2,022.0 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 871.5 | 384.0 | 2.27× faster |
| full | 1,024 elements | 956.7 | 421.4 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 888.5 | 391.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,304.5 | 1,894.0 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 405.1 | 178.2 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,881.0 | 2,147.0 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 405.1 | 178.1 | 2.27× faster |
| integer operator.not equal | 1,024 elements, int64 | 685.8 | 301.5 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,135.5 | 499.0 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,259.5 | 553.0 | 2.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,172.9 | 1,392.6 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,652.5 | 11,256.5 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,830.5 | 802.0 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 406.9 | 178.0 | 2.29× faster |
| operator.right shift | 1,024 elements | 803.4 | 351.2 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,839.5 | 1,676.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,485.5 | 1,957.5 | 2.29× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,303.6 | 5,802.1 | 2.29× faster |
| all | 1,024 elements | 2,001.4 | 872.6 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 407.3 | 177.5 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,886.5 | 3,434.5 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 410.6 | 178.8 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.0 | 552.5 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,273.0 | 1,425.0 | 2.30× faster |
| operator.left shift | 3 elements | 413.0 | 179.8 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 409.7 | 178.3 | 2.30× faster |
| floor | 3 elements | 350.5 | 152.5 | 2.30× faster |
| Output reuse: floor | 8 × 3, float64 | 397.5 | 172.8 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 485.0 | 2.30× faster |
| Output reuse: rint | 8 × 3, float64 | 385.8 | 167.6 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,169.0 | 507.0 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,254.5 | 544.0 | 2.31× faster |
| Output reuse: sign | 8 × 3, float64 | 415.7 | 180.2 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,051.0 | 2,189.0 | 2.31× faster |
| ceil | 3 elements | 349.7 | 151.5 | 2.31× faster |
| squared distance | 1,024 elements | 1,659.7 | 718.1 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,191.5 | 1,813.5 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,818.5 | 1,218.0 | 2.31× faster |
| hypot | 3 elements | 392.8 | 169.4 | 2.32× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,133.5 | 1,350.0 | 2.32× faster |
| divmod | 3 elements | 904.2 | 389.2 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,210.5 | 1,381.5 | 2.32× faster |
| Arguments: tobytes order | 8 × 3, float64 | 378.0 | 162.4 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 406.9 | 174.8 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,952.0 | 1,697.0 | 2.33× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,012.0 | 1,721.0 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,519.4 | 11,361.6 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,774.5 | 2,042.5 | 2.34× faster |
| operator.floordiv | 3 elements | 429.4 | 183.6 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,229.0 | 10,781.0 | 2.34× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.5 | 467.0 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.5 | 533.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 834.5 | 355.5 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 1,872.0 | 2.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,232.5 | 524.5 | 2.35× faster |
| vstack | 1,024 elements | 2,306.2 | 981.2 | 2.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,645.5 | 699.0 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,045.0 | 1,717.5 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,923.0 | 1,241.0 | 2.36× faster |
| where | 1,024 elements | 1,718.5 | 729.4 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,283.5 | 544.5 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,105.0 | 2,165.5 | 2.36× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,032.5 | 1,709.2 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 658.5 | 279.0 | 2.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,255.5 | 531.5 | 2.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,664.5 | 2.36× faster |
| transpose | 16 × 64 | 365.4 | 154.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.5 | 1,858.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 875.0 | 369.5 | 2.37× faster |
| Output reuse: sqrt | 8 × 3, float64 | 393.3 | 165.9 | 2.37× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 691.5 | 291.5 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,813.0 | 2,026.5 | 2.38× faster |
| copy | 1,024 elements | 646.7 | 271.8 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,999.0 | 1,680.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,260.5 | 529.5 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,351.5 | 9,804.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,799.5 | 2,013.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,832.5 | 1,187.5 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,310.0 | 548.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 819.5 | 343.0 | 2.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,366.0 | 571.5 | 2.39× faster |
| diff | 1,024 elements | 2,109.0 | 882.2 | 2.39× faster |
| tan | 3 elements | 352.1 | 147.2 | 2.39× faster |
| cos | 3 elements | 353.1 | 147.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 824.5 | 344.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 666.5 | 277.5 | 2.40× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,430.4 | 1,011.7 | 2.40× faster |
| integer operator.multiply | 3 elements, int64 | 406.0 | 169.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,535.5 | 9,371.0 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,886.0 | 7,431.0 | 2.41× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,150.4 | 477.9 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,946.0 | 3,293.5 | 2.41× faster |
| integer operator.subtract | 3 elements, int64 | 406.1 | 168.3 | 2.41× faster |
| Output reuse: negative | 8 × 3, float64 | 396.7 | 164.2 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,073.5 | 1,685.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 408.2 | 168.8 | 2.42× faster |
| sin | 3 elements | 354.1 | 146.2 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.5 | 527.5 | 2.42× faster |
| Output reuse: invert | 8 × 3, int64 | 391.9 | 161.6 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,720.0 | 9,778.5 | 2.43× faster |
| arccos | 3 elements | 348.2 | 143.5 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,325.5 | 546.0 | 2.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,818.0 | 748.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,302.5 | 2,593.0 | 2.43× faster |
| minimum | 3 elements | 394.8 | 162.4 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,245.0 | 512.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,012.0 | 1,238.5 | 2.43× faster |
| shape | 3 elements | 203.0 | 83.4 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 852.0 | 349.5 | 2.44× faster |
| logical and | 3 elements | 381.6 | 156.5 | 2.44× faster |
| maximum | 3 elements | 393.8 | 161.5 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,875.0 | 1,588.5 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,899.5 | 9,382.5 | 2.44× faster |
| Output reuse: abs | 8 × 3, float64 | 408.8 | 167.3 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,266.5 | 518.0 | 2.44× faster |
| operator.left shift | 1,024 elements | 737.1 | 301.4 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,952.0 | 1,207.0 | 2.45× faster |
| full like | 1,024 elements | 1,131.4 | 462.4 | 2.45× faster |
| random.randint | 1,024 elements | 11,597.7 | 4,725.8 | 2.45× faster |
| arctan | 1,024 elements | 6,205.5 | 2,527.8 | 2.45× faster |
| log1p | 1,024 elements | 8,347.9 | 3,400.5 | 2.45× faster |
| integer power | 1,024 elements, int64 | 2,402.9 | 978.8 | 2.45× faster |
| sqrt out | 8 elements | 387.9 | 158.0 | 2.46× faster |
| integer pow | 1,024 elements, int64 | 2,401.9 | 977.5 | 2.46× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 663.5 | 270.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,154.5 | 3,313.5 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 399.0 | 161.8 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,018.0 | 5,278.5 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,002.0 | 1,622.0 | 2.47× faster |
| shape | 1,024 elements | 203.8 | 82.5 | 2.47× faster |
| arcsin | 1,024 elements | 6,177.6 | 2,500.7 | 2.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,716.0 | 694.5 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,617.5 | 1,464.0 | 2.47× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,343.5 | 542.5 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,387.0 | 560.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,929.5 | 1,989.0 | 2.48× faster |
| Output reuse: signbit | 8 × 3, float64 | 393.1 | 158.6 | 2.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 568.5 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,228.0 | 495.0 | 2.48× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,320.8 | 532.4 | 2.48× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,999.0 | 805.5 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,373.0 | 552.5 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 677.5 | 272.5 | 2.49× faster |
| integer operator.power | 1,024 elements, int64 | 2,414.0 | 970.4 | 2.49× faster |
| Output reuse: hypot | 8 × 3, float64 | 815.6 | 327.8 | 2.49× faster |
| nonzero | 3 elements | 515.9 | 206.9 | 2.49× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,359.5 | 545.0 | 2.49× faster |
| unique: return counts | 512 elements | 12,005.3 | 4,811.8 | 2.49× faster |
| result type | 1,024 elements | 183.4 | 73.5 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,561.5 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,978.0 | 1,991.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 406.1 | 162.4 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,383.0 | 1,751.5 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,788.0 | 1,513.5 | 2.50× faster |
| isscalar | 3 elements | 679.6 | 271.3 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,343.0 | 535.5 | 2.51× faster |
| unravel index | 3 elements | 776.9 | 309.7 | 2.51× faster |
| transpose | 1 × 3 | 369.6 | 147.3 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 869.0 | 346.0 | 2.51× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 924.9 | 368.2 | 2.51× faster |
| isscalar | 1,024 elements | 682.2 | 271.4 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 412.6 | 163.8 | 2.52× faster |
| reshape | 1,024 elements | 622.8 | 246.9 | 2.52× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,318.0 | 522.5 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,090.0 | 431.5 | 2.53× faster |
| result type | 3 elements | 183.4 | 72.6 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,330.0 | 526.0 | 2.53× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,908.2 | 3,520.7 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,367.5 | 1,724.0 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,361.5 | 1,721.0 | 2.53× faster |
| Output reuse: fabs | 8 × 3, float64 | 416.6 | 163.9 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,374.0 | 540.5 | 2.54× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,315.0 | 517.0 | 2.54× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 662.0 | 260.0 | 2.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,014.5 | 7,075.0 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,447.0 | 568.0 | 2.55× faster |
| Output reuse: isfinite | 8 × 3, float64 | 411.7 | 161.6 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,296.5 | 508.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,375.5 | 538.5 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,357.5 | 1,704.5 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,444.5 | 565.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,870.5 | 1,122.5 | 2.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,443.0 | 1,736.5 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,048.5 | 409.5 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,390.0 | 2,105.0 | 2.56× faster |
| log2 | 1,024 elements | 7,390.7 | 2,878.7 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,323.5 | 515.5 | 2.57× faster |
| Output reuse: isnan | 8 × 3, float64 | 408.5 | 159.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,421.5 | 553.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,369.0 | 532.5 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,988.5 | 1,160.5 | 2.58× faster |
| in-place mod | 3 elements | 949.0 | 368.5 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.5 | 420.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,135.0 | 1,216.5 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.5 | 416.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 884.5 | 342.5 | 2.58× faster |
| round.decimals | 3 elements | 2,249.2 | 870.8 | 2.58× faster |
| logical not | 3 elements | 347.2 | 134.4 | 2.58× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 767.5 | 297.0 | 2.58× faster |
| in-place right shift | 1,024 elements | 1,362.5 | 527.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,657.5 | 1,414.5 | 2.59× faster |
| bitwise invert | 3 elements | 341.1 | 131.6 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,175.5 | 1,224.5 | 2.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,372.0 | 529.0 | 2.59× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,067.5 | 411.5 | 2.59× faster |
| Output reuse: isinf | 8 × 3, float64 | 412.9 | 159.1 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,371.5 | 2,067.5 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,261.5 | 9,720.0 | 2.60× faster |
| Output reuse: vecdot | 8 × 3, float64 | 967.9 | 372.4 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,078.0 | 1,184.0 | 2.60× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,219.0 | 8,161.5 | 2.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,936.5 | 9,588.5 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.5 | 523.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,060.5 | 1,560.0 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,262.5 | 485.0 | 2.60× faster |
| isneginf | 1,024 elements | 1,749.3 | 672.0 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 1,488.0 | 2.60× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,976.5 | 7,286.5 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,304.0 | 500.5 | 2.61× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,930.8 | 740.3 | 2.61× faster |
| invert | 3 elements | 340.3 | 130.3 | 2.61× faster |
| around.decimals | 3 elements | 2,246.9 | 860.1 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,106.0 | 423.0 | 2.61× faster |
| bitwise not | 3 elements | 341.0 | 130.3 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,295.5 | 495.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,157.5 | 1,588.0 | 2.62× faster |
| dot | 1,024 elements | 610.4 | 232.8 | 2.62× faster |
| sign | 3 elements | 353.2 | 134.7 | 2.62× faster |
| Output reuse: sign | 512 × 3, float64 | 1,628.9 | 621.0 | 2.62× faster |
| integer positive | 3 elements, int64 | 343.4 | 130.9 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,334.0 | 2,030.5 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,939.5 | 6,439.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,509.5 | 2,092.0 | 2.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,699.0 | 7,099.5 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,324.5 | 502.5 | 2.64× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.5 | 404.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,372.5 | 2,036.5 | 2.64× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,343.0 | 509.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,635.5 | 2,135.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,853.0 | 1,838.5 | 2.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,875.5 | 6,390.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,613.0 | 2,124.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,518.0 | 2,088.0 | 2.64× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 814.0 | 308.0 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,081.5 | 409.0 | 2.64× faster |
| Output reuse: round | 8 × 3, float64 | 968.9 | 366.1 | 2.65× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,226.6 | 3,484.8 | 2.65× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,280.0 | 4,634.9 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 499.0 | 2.65× faster |
| positive | 3 elements | 345.0 | 130.1 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,069.5 | 403.0 | 2.65× faster |
| interp | 3 elements | 803.2 | 302.0 | 2.66× faster |
| integer minimum | 3 elements, int64 | 384.1 | 144.3 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,348.0 | 1,257.5 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,406.0 | 527.5 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,646.0 | 1,367.5 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,078.5 | 404.5 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.5 | 487.5 | 2.67× faster |
| integer absolute | 3 elements, int64 | 342.0 | 128.1 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.5 | 478.5 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,043.5 | 390.5 | 2.67× faster |
| repeat | 1,024 elements | 2,912.9 | 1,088.9 | 2.68× faster |
| array equiv | 1,024 elements | 1,882.1 | 703.1 | 2.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,213.4 | 453.1 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,323.0 | 2,360.5 | 2.68× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,421.5 | 530.5 | 2.68× faster |
| integer negative | 3 elements, int64 | 365.0 | 136.1 | 2.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,563.0 | 6,920.0 | 2.68× faster |
| integer maximum | 3 elements, int64 | 383.9 | 143.0 | 2.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,823.4 | 4,027.3 | 2.69× faster |
| count nonzero | 3 elements | 269.7 | 100.1 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,729.0 | 2,123.0 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,717.5 | 2,118.5 | 2.70× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,862.7 | 4,762.9 | 2.70× faster |
| integer abs | 3 elements, int64 | 344.4 | 127.4 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.5 | 405.0 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,270.5 | 469.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,352.0 | 499.5 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 398.7 | 147.3 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,058.5 | 391.0 | 2.71× faster |
| matmul | 1,024 elements | 886.5 | 327.2 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,183.0 | 1,174.0 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.0 | 401.5 | 2.71× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,033.3 | 748.7 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,326.5 | 1,223.5 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 478.0 | 2.72× faster |
| in-place floor divide | 3 elements | 945.5 | 346.0 | 2.73× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,269.0 | 829.8 | 2.73× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,398.5 | 511.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,347.5 | 1,222.5 | 2.74× faster |
| frombuffer.offset | 3 elements | 489.6 | 178.8 | 2.74× faster |
| argwhere | 1,024 elements | 5,153.3 | 1,878.0 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,964.5 | 1,080.0 | 2.74× faster |
| frombuffer.offset | 1,024 elements | 488.9 | 178.0 | 2.75× faster |
| column stack | 3 elements | 1,608.0 | 585.3 | 2.75× faster |
| interp.unordered | 3 elements | 850.3 | 309.5 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,371.0 | 499.0 | 2.75× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,462.8 | 532.1 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,376.5 | 500.5 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,053.0 | 382.5 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,385.0 | 502.5 | 2.76× faster |
| arccos | 1,024 elements | 6,340.9 | 2,299.4 | 2.76× faster |
| nonzero | 1,024 elements | 2,945.9 | 1,066.7 | 2.76× faster |
| integer operator.invert | 3 elements, int64 | 360.8 | 130.6 | 2.76× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,990.0 | 6,147.5 | 2.76× faster |
| reshape | 3 elements | 633.4 | 229.0 | 2.77× faster |
| integer divide | 3 elements, int64 | 824.5 | 297.8 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,271.0 | 459.0 | 2.77× faster |
| squared length | 1,024 elements | 629.7 | 227.4 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,040.5 | 375.5 | 2.77× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,938.5 | 6,110.5 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,363.5 | 491.5 | 2.77× faster |
| sort | 3 elements, non-monotonic | 776.7 | 279.8 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,081.5 | 389.5 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,268.0 | 455.5 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,201.5 | 430.5 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,311.0 | 469.5 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,291.0 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,373.5 | 491.5 | 2.79× faster |
| diag | 3 elements | 985.0 | 352.4 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,491.5 | 1,248.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,564.0 | 2,344.5 | 2.80× faster |
| integer true divide | 3 elements, int64 | 833.7 | 297.6 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,323.5 | 1,542.5 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,353.0 | 482.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,496.5 | 2,315.5 | 2.81× faster |
| Output reuse: tan | 512 × 3, float64 | 11,096.8 | 3,952.4 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,056.5 | 376.0 | 2.81× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,156.5 | 411.5 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,265.0 | 1,515.5 | 2.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,116.5 | 6,792.5 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,969.5 | 4,604.0 | 2.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,156.5 | 410.5 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,358.5 | 1,546.5 | 2.82× faster |
| vstack | 3 elements | 1,796.0 | 636.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,252.5 | 2,210.5 | 2.83× faster |
| stack | 1,024 elements | 2,491.6 | 879.3 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,523.5 | 1,595.5 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,233.5 | 435.0 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,060.5 | 1,079.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,272.5 | 448.5 | 2.84× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 567.5 | 200.0 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,411.0 | 1,554.0 | 2.84× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,419.1 | 499.7 | 2.84× faster |
| array equal | 1,024 elements | 1,647.6 | 579.8 | 2.84× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,514.8 | 3,343.2 | 2.85× faster |
| sqrt | 3 elements | 338.8 | 119.0 | 2.85× faster |
| array equiv | 3 elements | 1,446.8 | 506.9 | 2.85× faster |
| Arguments: unique equal nan | 512 elements | 10,839.9 | 3,789.6 | 2.86× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,538.6 | 537.0 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.5 | 379.5 | 2.87× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,034.5 | 709.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,335.5 | 1,510.5 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,442.0 | 1,545.5 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,518.5 | 1,572.0 | 2.87× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,559.8 | 542.2 | 2.88× faster |
| abs | 3 elements | 353.9 | 122.9 | 2.88× faster |
| negative | 3 elements | 356.0 | 123.5 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,273.0 | 441.5 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,181.0 | 409.5 | 2.88× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,407.5 | 487.5 | 2.89× faster |
| absolute | 3 elements | 354.1 | 122.3 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,346.0 | 464.5 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,246.5 | 430.0 | 2.90× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,367.5 | 471.5 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,222.5 | 421.5 | 2.90× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,559.2 | 882.2 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,288.0 | 443.5 | 2.90× faster |
| inner | 1,024 elements | 827.8 | 284.9 | 2.91× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,908.6 | 656.7 | 2.91× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,190.5 | 409.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,370.0 | 1,503.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,494.5 | 1,545.5 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,298.0 | 446.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,359.5 | 467.0 | 2.91× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.5 | 448.0 | 2.91× faster |
| random.rand | 3 elements | 502.6 | 172.6 | 2.91× faster |
| 3D vector absolute value | pre-existing rows | 356.0 | 122.2 | 2.91× faster |
| 2D vector absolute value | pre-existing rows | 353.1 | 121.2 | 2.91× faster |
| fliplr | 1,024 elements | 350.5 | 120.2 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,276.0 | 437.5 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,231.0 | 422.0 | 2.92× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,040.9 | 356.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,542.0 | 1,211.0 | 2.92× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,268.0 | 3,165.3 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,563.0 | 2,239.5 | 2.93× faster |
| argmin | 1,024 elements | 1,120.1 | 382.2 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,504.5 | 1,195.0 | 2.93× faster |
| integer operator.positive | 3 elements, int64 | 364.1 | 124.1 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,648.0 | 1,581.5 | 2.94× faster |
| operator.matmul | 1,024 elements | 867.2 | 295.0 | 2.94× faster |
| flatnonzero | 1,024 elements | 3,395.8 | 1,152.6 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 362.1 | 122.9 | 2.95× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,180.5 | 2,436.6 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,645.5 | 1,235.5 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,037.0 | 1,368.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.5 | 410.0 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,305.5 | 442.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,269.0 | 429.5 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,463.5 | 1,509.5 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.5 | 412.0 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,264.0 | 427.0 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,182.6 | 736.2 | 2.96× faster |
| 2D vector unary plus | pre-existing rows | 367.7 | 124.0 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,584.0 | 1,882.5 | 2.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,714.0 | 2,598.0 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.5 | 423.0 | 2.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,733.5 | 2,596.5 | 2.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,667.0 | 5,259.0 | 2.98× faster |
| expm1 | 1,024 elements | 7,445.4 | 2,499.2 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,899.5 | 1,308.5 | 2.98× faster |
| diag | 32 elements | 1,355.0 | 454.3 | 2.98× faster |
| integer positive | 1,024 elements, int64 | 587.4 | 196.9 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,992.0 | 5,017.0 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,693.0 | 1,235.5 | 2.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,056.0 | 1,355.5 | 2.99× faster |
| ptp | 1,024 elements | 2,361.5 | 789.1 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.0 | 411.0 | 2.99× faster |
| isposinf | 1,024 elements | 2,194.7 | 733.3 | 2.99× faster |
| 3D vector unary plus | pre-existing rows | 371.0 | 123.9 | 2.99× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,561.5 | 1,189.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,231.0 | 1,411.5 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,276.0 | 425.5 | 3.00× faster |
| eye | 2 × 2 | 1,013.3 | 337.1 | 3.01× faster |
| integer operator.true divide | 3 elements, int64 | 854.6 | 284.0 | 3.01× faster |
| broadcast arrays | 3 elements | 1,070.3 | 355.5 | 3.01× faster |
| integer divmod | 1,024 elements, int64 | 10,000.6 | 3,316.2 | 3.02× faster |
| fliplr | 3 elements | 363.7 | 120.6 | 3.02× faster |
| linspace: dtype=bool | 512 samples | 5,920.6 | 1,963.2 | 3.02× faster |
| broadcast arrays | 1,024 elements | 1,072.8 | 355.7 | 3.02× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,312.0 | 434.5 | 3.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,858.4 | 614.4 | 3.02× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,683.0 | 1,216.5 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,368.0 | 451.5 | 3.03× faster |
| linspace: dtype=float64 | 512 samples | 5,347.9 | 1,763.9 | 3.03× faster |
| operator.divmod | 1,024 elements | 10,085.7 | 3,326.5 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,315.0 | 433.0 | 3.04× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,322.0 | 435.0 | 3.04× faster |
| Output reuse: radians | 512 × 3, float64 | 2,411.6 | 793.3 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,277.0 | 420.0 | 3.04× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,595.0 | 1,181.0 | 3.04× faster |
| flatnonzero | 3 elements | 897.4 | 294.6 | 3.05× faster |
| diff | 3 elements | 1,697.2 | 555.5 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,317.5 | 1,736.5 | 3.06× faster |
| in-place power | 3 elements | 484.0 | 158.0 | 3.06× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,640.2 | 4,452.0 | 3.06× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,586.0 | 8,638.4 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,740.0 | 1,214.0 | 3.08× faster |
| linspace: dtype=int64 | 512 samples | 6,739.1 | 2,186.6 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,269.0 | 411.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,785.0 | 1,549.0 | 3.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,859.7 | 4,808.4 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,052.0 | 1,310.5 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,764.0 | 1,216.5 | 3.09× faster |
| nanmin | 1,024 elements, finite/NaN | 2,764.6 | 892.7 | 3.10× faster |
| bool | scalar 1,024 | 255.2 | 82.4 | 3.10× faster |
| bool | scalar 3 | 255.6 | 82.5 | 3.10× faster |
| around | 1,024 elements | 1,371.6 | 442.2 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,037.0 | 1,298.5 | 3.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,406.6 | 452.1 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,326.0 | 1,711.5 | 3.11× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,960.5 | 7,049.0 | 3.12× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,585.5 | 5,000.0 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,339.0 | 429.5 | 3.12× faster |
| nanmax | 1,024 elements, finite/NaN | 2,764.4 | 886.0 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 1,903.0 | 609.9 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 22,792.5 | 7,300.0 | 3.12× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,800.0 | 4,739.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,451.0 | 1,425.0 | 3.12× faster |
| Array method: prod | 3 elements | 655.2 | 209.4 | 3.13× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,827.5 | 1,223.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,362.0 | 3,624.0 | 3.14× faster |
| Output reuse: argmin | 8 × 3, float64 | 888.2 | 283.1 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,628.0 | 1,472.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,712.5 | 1,498.5 | 3.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,831.4 | 900.1 | 3.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 688.3 | 218.5 | 3.15× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,868.1 | 592.9 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,978.5 | 1,580.0 | 3.15× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,249.5 | 396.5 | 3.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 661.7 | 209.9 | 3.15× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,515.4 | 480.6 | 3.15× faster |
| Arguments: searchsorted right | 512 elements | 939.0 | 297.7 | 3.15× faster |
| round | 1,024 elements | 1,281.7 | 406.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,296.5 | 410.5 | 3.16× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,175.5 | 372.0 | 3.16× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,981.1 | 943.0 | 3.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,216.5 | 7,015.5 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,088.5 | 1,285.5 | 3.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,384.0 | 1,690.5 | 3.18× faster |
| distance | 1,024 elements | 2,433.6 | 763.0 | 3.19× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,843.5 | 6,843.0 | 3.19× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 674.2 | 211.1 | 3.19× faster |
| integer operator.negative | 3 elements, int64 | 403.5 | 126.3 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,669.0 | 1,144.5 | 3.21× faster |
| eye | 32 × 32 | 1,411.1 | 439.5 | 3.21× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,230.2 | 693.6 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,211.5 | 1,619.0 | 3.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,613.9 | 810.9 | 3.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,103.6 | 962.1 | 3.23× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 376.7 | 116.6 | 3.23× faster |
| deg2rad | 1,024 elements | 1,744.3 | 538.5 | 3.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 686.5 | 211.9 | 3.24× faster |
| Output reuse: stack | 8 × 3, float64 | 2,233.5 | 689.4 | 3.24× faster |
| Arguments: index range | 8 × 3, float64 | 2,049.8 | 630.9 | 3.25× faster |
| log10 | 1,024 elements | 9,343.0 | 2,875.5 | 3.25× faster |
| Output reuse: copysign | 8 × 3, float64 | 649.0 | 199.7 | 3.25× faster |
| radians | 1,024 elements | 1,748.8 | 538.1 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,625.5 | 1,114.0 | 3.25× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,330.4 | 715.7 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,107.0 | 1,257.5 | 3.27× faster |
| Output reuse: not equal | 8 × 3, float64 | 675.1 | 206.1 | 3.28× faster |
| moveaxis | 1 × 3 | 2,062.7 | 629.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,294.5 | 3,443.5 | 3.28× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,865.5 | 1,178.0 | 3.28× faster |
| trace | 32 × 32 | 1,010.5 | 307.9 | 3.28× faster |
| Output reuse: less | 8 × 3, float64 | 672.4 | 204.1 | 3.29× faster |
| cumsum | 1,024 elements | 3,849.9 | 1,167.9 | 3.30× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,888.3 | 572.8 | 3.30× faster |
| integer operator.positive | 1,024 elements, int64 | 613.5 | 186.1 | 3.30× faster |
| Output reuse: less equal | 8 × 3, float64 | 658.8 | 199.8 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,521.0 | 3,490.0 | 3.30× faster |
| Arguments: index range | 512 × 3, float64 | 30,343.4 | 9,191.6 | 3.30× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,561.6 | 472.9 | 3.30× faster |
| moveaxis | 16 × 64 | 2,072.8 | 626.9 | 3.31× faster |
| 3D vector negation | pre-existing rows | 378.0 | 114.3 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,998.5 | 1,209.0 | 3.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,893.1 | 874.4 | 3.31× faster |
| Array protocol: contains | 1,024 int64 elements | 1,808.9 | 546.5 | 3.31× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,436.0 | 5,565.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,016.5 | 1,212.0 | 3.31× faster |
| Array method: sum | 1,024 elements | 809.5 | 244.2 | 3.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 673.7 | 202.9 | 3.32× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,231.5 | 370.5 | 3.32× faster |
| 2D vector negation | pre-existing rows | 378.6 | 113.8 | 3.33× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,502.4 | 449.7 | 3.34× faster |
| Output reuse: argmax | 8 × 3, float64 | 890.4 | 266.2 | 3.34× faster |
| in-place left shift | 1,024 elements | 1,229.0 | 367.0 | 3.35× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,566.3 | 3,446.1 | 3.36× faster |
| array equal | 3 elements | 1,287.3 | 383.0 | 3.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,804.9 | 536.7 | 3.36× faster |
| Output reuse: greater | 8 × 3, float64 | 683.5 | 203.2 | 3.36× faster |
| in-place bitwise xor | 1,024 elements | 1,183.0 | 351.0 | 3.37× faster |
| Output reuse: maximum | 8 × 3, float64 | 677.7 | 201.0 | 3.37× faster |
| take | 3 elements | 828.3 | 245.2 | 3.38× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,421.6 | 420.8 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,729.0 | 3,163.0 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,228.5 | 1,246.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,856.5 | 1,136.0 | 3.39× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,148.8 | 632.3 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,454.0 | 3,664.0 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,633.3 | 4,007.5 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,364.0 | 3,632.5 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,385.5 | 3,343.0 | 3.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,710.5 | 1,382.5 | 3.41× faster |
| in-place bitwise or | 1,024 elements | 1,199.5 | 351.5 | 3.41× faster |
| Array protocol: iter | 1,024 int64 elements | 29,002.5 | 8,485.0 | 3.42× faster |
| ravel multi index | 3 elements | 951.6 | 277.5 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,278.5 | 3,580.5 | 3.43× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,466.5 | 427.0 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,538.4 | 1,029.7 | 3.44× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,408.4 | 409.4 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,644.5 | 1,348.0 | 3.45× faster |
| hstack | 1,024 elements | 1,899.3 | 551.0 | 3.45× faster |
| Array method: any | 3 elements | 1,124.4 | 326.1 | 3.45× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,433.0 | 415.5 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,641.5 | 3,656.0 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,235.5 | 1,222.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,846.0 | 3,128.0 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,747.0 | 1,368.5 | 3.47× faster |
| ix  | 1,024 elements | 1,862.5 | 536.6 | 3.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,819.0 | 1,387.5 | 3.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,884.0 | 1,405.0 | 3.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,588.1 | 1,031.6 | 3.48× faster |
| where(condition): 2d | 512 × 2 | 5,515.9 | 1,584.9 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,361.0 | 3,258.0 | 3.49× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,183.9 | 339.2 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,557.0 | 1,305.5 | 3.49× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,410.1 | 403.9 | 3.49× faster |
| rollaxis | 16 × 64 | 613.5 | 175.3 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,658.0 | 5,614.0 | 3.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,051.5 | 6,009.0 | 3.50× faster |
| cross | 1,024 × 3 | 22,730.2 | 6,487.7 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,212.5 | 346.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,660.5 | 1,328.0 | 3.51× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,200.6 | 911.9 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,487.5 | 1,277.5 | 3.51× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,165.0 | 899.8 | 3.52× faster |
| Output reuse: positive | 512 × 3, float64 | 1,026.1 | 291.6 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,641.0 | 3,023.5 | 3.52× faster |
| trace | 1 × 3 | 1,010.9 | 287.2 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,591.0 | 3,289.5 | 3.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,720.6 | 1,054.5 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,640.0 | 1,315.0 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,468.5 | 3,241.0 | 3.54× faster |
| linspace: retstep=True | 512 samples | 5,060.4 | 1,429.4 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,847.5 | 5,606.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,887.5 | 1,098.0 | 3.54× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,420.7 | 683.1 | 3.54× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,244.0 | 351.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,776.5 | 3,037.0 | 3.55× faster |
| linspace: endpoint=False | 512 samples | 4,459.7 | 1,255.6 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,843.0 | 3,325.0 | 3.56× faster |
| intp | scalar 3 | 288.9 | 81.1 | 3.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,449.0 | 6,021.0 | 3.56× faster |
| int64 | scalar 3 | 288.9 | 81.0 | 3.57× faster |
| rollaxis | 1 × 3 | 618.5 | 173.3 | 3.57× faster |
| stack | 3 elements | 1,748.0 | 489.4 | 3.57× faster |
| intp | scalar 1,024 | 290.9 | 81.3 | 3.58× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,517.0 | 423.5 | 3.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,599.0 | 1,561.0 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,760.0 | 7,730.0 | 3.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,048.5 | 5,304.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,398.5 | 3,170.5 | 3.60× faster |
| sin out | 512 elements | 4,018.9 | 1,117.7 | 3.60× faster |
| Output reuse: cos | 512 × 3, float64 | 10,666.7 | 2,963.8 | 3.60× faster |
| ix  | 3 elements | 1,865.4 | 518.1 | 3.60× faster |
| rad2deg | 1,024 elements | 1,743.8 | 484.3 | 3.60× faster |
| sin | 1,024 elements | 6,790.7 | 1,885.6 | 3.60× faster |
| degrees | 1,024 elements | 1,740.4 | 483.0 | 3.60× faster |
| int64 | scalar 1,024 | 290.8 | 80.7 | 3.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,043.0 | 6,115.5 | 3.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,540.0 | 1,812.0 | 3.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,539.5 | 1,254.5 | 3.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,640.5 | 1,557.5 | 3.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,086.5 | 576.0 | 3.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,542.5 | 1,250.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,411.5 | 3,681.0 | 3.64× faster |
| Output reuse: greater equal | 8 × 3, float64 | 671.9 | 184.3 | 3.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,612.5 | 1,539.0 | 3.65× faster |
| Array method: min | 3 elements | 581.9 | 159.5 | 3.65× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,937.5 | 529.8 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,327.5 | 3,643.5 | 3.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,502.0 | 3.66× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,316.5 | 358.5 | 3.67× faster |
| Arguments: searchsorted right | 8 elements | 897.6 | 244.3 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,921.5 | 3,240.5 | 3.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,472.0 | 1,758.0 | 3.68× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,181.2 | 320.2 | 3.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,577.1 | 427.1 | 3.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,327.5 | 358.0 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,580.5 | 1,234.0 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,567.5 | 1,230.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,663.5 | 1,255.5 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,325.5 | 3,581.5 | 3.72× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,783.0 | 5,845.0 | 3.73× faster |
| cos | 1,024 elements | 7,600.2 | 2,039.0 | 3.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,558.5 | 1,220.5 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,044.0 | 1,348.5 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,401.0 | 3,582.0 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,568.5 | 1,221.0 | 3.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 844.8 | 225.3 | 3.75× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,169.1 | 577.8 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,659.0 | 1,507.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,096.5 | 1,356.5 | 3.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,686.0 | 1,510.0 | 3.77× faster |
| Array method: max | 3 elements | 602.7 | 159.7 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,882.5 | 1,028.0 | 3.78× faster |
| Output reuse: sin | 512 × 3, float64 | 10,357.4 | 2,734.2 | 3.79× faster |
| identity | 2 × 2 | 1,366.8 | 360.2 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,720.9 | 980.4 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 842.8 | 221.8 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,872.5 | 1,017.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,301.5 | 339.5 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,946.0 | 2,849.5 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 856.8 | 222.3 | 3.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,870.5 | 1,522.5 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,670.5 | 1,211.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,665.5 | 3,278.5 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,509.5 | 649.5 | 3.86× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 804.0 | 208.0 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 867.9 | 224.5 | 3.87× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,171.0 | 302.8 | 3.87× faster |
| outer | 1,024 elements | 12,037.8 | 3,107.3 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,444.5 | 3,205.5 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,241.0 | 319.0 | 3.89× faster |
| expand dims | 1,024 elements | 1,255.9 | 322.1 | 3.90× faster |
| 2D vector addition | indexed row, tuple as right operand | 864.3 | 221.3 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 863.0 | 220.8 | 3.91× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,157.5 | 296.1 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,513.5 | 1,664.5 | 3.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,251.0 | 575.0 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 882.8 | 225.3 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,349.5 | 1,620.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,953.5 | 2,794.0 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 877.8 | 223.4 | 3.93× faster |
| expand dims | 3 elements | 1,265.5 | 322.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 682.9 | 173.4 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 870.8 | 221.1 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 860.4 | 218.2 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 886.4 | 224.4 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,115.0 | 1,041.0 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,107.5 | 1,039.0 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,613.5 | 3,179.5 | 3.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,292.5 | 577.5 | 3.97× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,835.5 | 1,468.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,352.5 | 591.5 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,784.0 | 3,212.0 | 3.98× faster |
| 3D vector addition | indexed row, tuple as left operand | 900.7 | 226.3 | 3.98× faster |
| 2D vector addition | existing row, tuple as right operand | 683.5 | 171.3 | 3.99× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 855.9 | 214.5 | 3.99× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,412.5 | 604.5 | 3.99× faster |
| broadcast shapes | 3 elements | 1,092.1 | 273.5 | 3.99× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,690.8 | 422.2 | 4.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 890.9 | 221.8 | 4.02× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,015.5 | 1,497.0 | 4.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 678.4 | 168.6 | 4.02× faster |
| broadcast shapes | 1,024 elements | 1,101.7 | 273.7 | 4.03× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,561.5 | 635.0 | 4.03× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,185.5 | 541.0 | 4.04× faster |
| ones | 1,024 elements | 1,057.2 | 261.4 | 4.04× faster |
| Array protocol: iter | 3 int64 elements | 573.9 | 141.8 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,136.5 | 280.7 | 4.05× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,126.0 | 278.0 | 4.05× faster |
| identity | 32 × 32 | 1,811.1 | 447.1 | 4.05× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,392.5 | 590.5 | 4.05× faster |
| Output reuse: sum | 512 × 3, float64 | 8,888.3 | 2,193.2 | 4.05× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,146.0 | 282.5 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 898.9 | 221.5 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,283.0 | 316.0 | 4.06× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,203.0 | 541.5 | 4.07× faster |
| linalg.det | 32 × 32 | 9,593.6 | 2,347.3 | 4.09× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,266.0 | 553.0 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 889.6 | 216.6 | 4.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,118.0 | 272.0 | 4.11× faster |
| bincount | 1,024 elements | 1,281.6 | 310.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,138.5 | 275.0 | 4.14× faster |
| tan | 1,024 elements | 8,135.3 | 1,964.8 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,434.5 | 587.5 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,222.5 | 1,260.0 | 4.14× faster |
| full like | 3 elements | 871.5 | 210.2 | 4.15× faster |
| vecdot | 3 elements | 669.0 | 161.0 | 4.16× faster |
| full | 3 elements | 699.7 | 168.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,601.5 | 624.5 | 4.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,453.0 | 588.5 | 4.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,499.5 | 599.5 | 4.17× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 859.0 | 206.0 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,509.5 | 601.5 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 715.0 | 171.1 | 4.18× faster |
| clip | 1,024 elements | 2,345.7 | 560.2 | 4.19× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,153.0 | 275.0 | 4.19× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 885.0 | 211.0 | 4.19× faster |
| determinant | 32 × 32 | 9,584.2 | 2,285.0 | 4.19× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,151.5 | 274.5 | 4.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,901.3 | 690.9 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,490.5 | 593.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,491.5 | 593.0 | 4.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,154.0 | 274.5 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 691.0 | 164.3 | 4.21× faster |
| amax | 1,024 elements | 1,463.6 | 348.0 | 4.21× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,257.0 | 298.5 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,441.5 | 579.5 | 4.21× faster |
| amin | 1,024 elements | 1,458.6 | 345.6 | 4.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,329.5 | 551.0 | 4.23× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,399.5 | 567.5 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,829.7 | 432.7 | 4.23× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,657.3 | 2,043.8 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,529.5 | 597.0 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,368.0 | 558.5 | 4.24× faster |
| fabs | 1,024 elements | 1,758.6 | 414.4 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,368.0 | 558.0 | 4.24× faster |
| meshgrid | two 32-element vectors | 11,131.2 | 2,622.5 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,121.0 | 264.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,470.5 | 581.5 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,842.7 | 433.2 | 4.25× faster |
| Output reuse: right shift | 8 × 3, int64 | 757.2 | 178.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,536.0 | 595.5 | 4.26× faster |
| repeat | 3 elements | 837.9 | 196.6 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,021.5 | 6,336.0 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,150.0 | 269.5 | 4.27× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,373.0 | 555.5 | 4.27× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,388.5 | 559.0 | 4.27× faster |
| positive | 1,024 elements | 819.2 | 191.6 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,285.5 | 533.0 | 4.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,809.8 | 654.5 | 4.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,964.0 | 1,388.5 | 4.30× faster |
| Array method: any | 1,024 elements | 1,370.6 | 319.0 | 4.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,520.5 | 586.5 | 4.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 581.5 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,347.5 | 546.0 | 4.30× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 890.0 | 207.0 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,350.0 | 6,355.5 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,067.5 | 1,177.5 | 4.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,245.0 | 521.5 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 723.3 | 168.0 | 4.31× faster |
| Output reuse: std | 512 × 3, float64 | 28,882.5 | 6,702.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,291.5 | 1,227.5 | 4.31× faster |
| 3D vector addition | existing row, tuple as right operand | 741.3 | 171.8 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,315.0 | 1,231.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,402.5 | 556.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,137.0 | 494.5 | 4.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,364.0 | 547.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,467.0 | 569.5 | 4.33× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,449.1 | 1,948.6 | 4.34× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,494.5 | 574.5 | 4.34× faster |
| Output reuse: left shift | 8 × 3, int64 | 761.4 | 175.3 | 4.34× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,506.5 | 577.0 | 4.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,593.0 | 596.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,253.5 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,595.5 | 596.0 | 4.35× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,246.0 | 286.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,348.5 | 539.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,367.5 | 543.0 | 4.36× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,312.6 | 2,365.0 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.5 | 550.0 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,404.0 | 550.0 | 4.37× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,568.9 | 5,848.5 | 4.37× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 741.6 | 169.6 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,457.5 | 562.0 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,661.3 | 1,749.7 | 4.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,885.0 | 658.0 | 4.38× faster |
| broadcast to | 3 elements | 2,018.7 | 460.2 | 4.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,539.5 | 578.5 | 4.39× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,702.0 | 1,525.5 | 4.39× faster |
| Output reuse: var | 512 × 3, float64 | 27,775.4 | 6,315.6 | 4.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,765.7 | 628.1 | 4.40× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,393.0 | 543.0 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,296.5 | 521.0 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,403.5 | 545.0 | 4.41× faster |
| interp.unordered | 1,024 elements | 61,426.6 | 13,928.4 | 4.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,576.0 | 584.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,557.5 | 579.5 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,374.0 | 537.5 | 4.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,407.6 | 544.2 | 4.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,318.1 | 749.7 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,227.5 | 503.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,360.5 | 1,210.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,532.5 | 1,248.0 | 4.43× faster |
| where | 3 elements | 780.7 | 176.1 | 4.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 856.0 | 193.0 | 4.44× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 689.3 | 155.3 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,421.2 | 770.6 | 4.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,338.5 | 750.2 | 4.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,179.0 | 489.5 | 4.45× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,449.0 | 549.5 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,404.0 | 538.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,284.0 | 1,183.5 | 4.46× faster |
| 2D vector subtraction | existing row, tuple as left operand | 687.5 | 153.9 | 4.47× faster |
| interp | 1,024 elements | 7,287.6 | 1,624.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,143.0 | 1,145.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,320.5 | 516.5 | 4.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,729.0 | 1,052.0 | 4.50× faster |
| broadcast to | 1,024 elements | 2,068.5 | 459.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,395.0 | 1,192.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,254.0 | 1,160.5 | 4.53× faster |
| ones like | 1,024 elements | 1,336.0 | 294.7 | 4.53× faster |
| 2D vector addition | existing row, tuple as left operand | 714.8 | 157.5 | 4.54× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 697.5 | 153.6 | 4.54× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,471.0 | 544.0 | 4.54× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,476.9 | 6,479.6 | 4.55× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,843.4 | 2,378.8 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,324.0 | 509.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,292.5 | 502.5 | 4.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,282.5 | 1,157.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,675.5 | 1,024.0 | 4.57× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,157.8 | 1,129.6 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,521.5 | 551.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,488.0 | 1,199.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,196.0 | 1,133.5 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,310.5 | 504.0 | 4.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,483.5 | 541.5 | 4.59× faster |
| 3D vector subtraction | existing row, tuple as left operand | 717.9 | 156.4 | 4.59× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,329.5 | 506.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,305.5 | 1,153.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,474.5 | 1,189.5 | 4.60× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,143.0 | 2,633.8 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,484.0 | 538.5 | 4.61× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,388.5 | 517.0 | 4.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,366.0 | 512.0 | 4.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,722.0 | 1,021.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,406.5 | 520.5 | 4.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,502.5 | 541.0 | 4.63× faster |
| Array protocol: repr | 1,024 int64 elements | 29,360.6 | 6,344.2 | 4.63× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 972.5 | 210.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,539.0 | 1,195.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,269.5 | 489.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,441.5 | 1,173.0 | 4.64× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,519.4 | 3,129.1 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,421.5 | 521.5 | 4.64× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,471.7 | 6,119.0 | 4.65× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,018.2 | 1,076.9 | 4.66× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,571.2 | 551.6 | 4.66× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 721.0 | 154.6 | 4.66× faster |
| split | 1,024 elements | 6,148.6 | 1,314.8 | 4.68× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,792.4 | 810.6 | 4.68× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,380.5 | 508.0 | 4.69× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 725.9 | 154.8 | 4.69× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,591.5 | 552.5 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,510.5 | 1,387.0 | 4.69× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,032.0 | 431.8 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,369.5 | 503.5 | 4.71× faster |
| Output reuse: stack | 512 × 3, float64 | 6,964.7 | 1,478.3 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,243.5 | 476.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,504.0 | 530.5 | 4.72× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,510.5 | 531.5 | 4.72× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,677.5 | 6,071.0 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,348.5 | 496.5 | 4.73× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,604.2 | 550.4 | 4.73× faster |
| array split | 1,024 elements | 5,660.3 | 1,195.7 | 4.73× faster |
| 3D vector addition | existing row, tuple as left operand | 747.5 | 157.6 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,928.5 | 617.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,040.0 | 1,060.5 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,393.0 | 503.5 | 4.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,763.8 | 580.7 | 4.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,743.0 | 6,035.0 | 4.76× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,443.5 | 512.5 | 4.77× faster |
| ravel multi index | 1,024 elements | 6,044.0 | 1,267.6 | 4.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,459.0 | 515.0 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,416.5 | 506.0 | 4.78× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,301.0 | 481.5 | 4.78× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,593.5 | 542.5 | 4.78× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 938.0 | 196.0 | 4.79× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,303.3 | 272.3 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,468.0 | 514.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,592.0 | 540.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,456.0 | 511.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,414.5 | 502.0 | 4.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,452.0 | 509.5 | 4.81× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,358.0 | 489.5 | 4.82× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,336.0 | 484.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,389.0 | 495.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,553.5 | 529.0 | 4.83× faster |
| Output reuse: mean | 512 × 3, float64 | 11,165.3 | 2,311.4 | 4.83× faster |
| array split | 3 elements | 4,820.1 | 997.2 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,397.0 | 494.5 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,624.5 | 540.5 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,475.0 | 509.5 | 4.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,111.5 | 1,052.0 | 4.86× faster |
| unique: return index | 512 elements | 14,479.2 | 2,979.9 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,463.5 | 507.0 | 4.86× faster |
| outer | 3 elements | 1,672.1 | 343.8 | 4.86× faster |
| matmul | 3 elements | 780.5 | 160.4 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,598.5 | 534.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,519.0 | 517.5 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,518.0 | 517.0 | 4.87× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,281.5 | 468.0 | 4.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,450.4 | 707.3 | 4.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,572.5 | 527.0 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,396.5 | 490.5 | 4.89× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,705.9 | 6,068.6 | 4.90× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,461.5 | 500.5 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,496.5 | 507.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,559.5 | 519.5 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,301.5 | 465.0 | 4.95× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 990.5 | 200.0 | 4.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,461.5 | 497.0 | 4.95× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,474.5 | 499.5 | 4.95× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,648.0 | 534.5 | 4.95× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,486.5 | 501.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,594.5 | 521.5 | 4.98× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,234.0 | 4,843.0 | 5.00× faster |
| Arguments: std correction | 512 × 3, float64 | 32,267.3 | 6,446.2 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,645.5 | 528.5 | 5.01× faster |
| split | 3 elements | 5,479.9 | 1,086.9 | 5.04× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,495.0 | 493.5 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,499.0 | 491.5 | 5.08× faster |
| Array method: mean | 1,024 elements | 2,206.4 | 433.5 | 5.09× faster |
| linspace | 1,024 elements | 5,095.4 | 1,000.8 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,878.5 | 956.0 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,203.0 | 1,018.5 | 5.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,524.5 | 494.0 | 5.11× faster |
| Arguments: std dtype | 512 × 3, float64 | 33,062.2 | 6,464.3 | 5.11× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,734.8 | 1,902.5 | 5.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,699.5 | 912.5 | 5.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,956.5 | 1,156.5 | 5.15× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,470.5 | 1,251.5 | 5.17× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,854.0 | 4,805.5 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,573.0 | 495.5 | 5.19× faster |
| zeros like: dtype=bool | 8 elements | 1,043.1 | 200.7 | 5.20× faster |
| Arguments: var correction | 512 × 3, float64 | 31,716.7 | 6,090.4 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,587.0 | 496.5 | 5.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,475.5 | 474.5 | 5.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,360.0 | 452.0 | 5.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,316.0 | 441.0 | 5.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,870.5 | 1,116.0 | 5.26× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,431.5 | 462.0 | 5.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 10,215.0 | 1,927.9 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,039.0 | 1,138.5 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,457.0 | 462.0 | 5.32× faster |
| arctan2 | 1,024 elements | 16,736.8 | 3,144.8 | 5.32× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,350.5 | 441.5 | 5.32× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,633.9 | 493.8 | 5.33× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,972.7 | 744.7 | 5.33× faster |
| Arguments: interp period | 8 elements | 9,317.0 | 1,743.8 | 5.34× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,552.5 | 477.5 | 5.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,472.5 | 462.5 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,614.5 | 489.0 | 5.35× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,166.5 | 591.6 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,939.0 | 1,108.0 | 5.36× faster |
| in-place right shift | 3 elements | 874.5 | 163.0 | 5.37× faster |
| meshgrid | two 3-element vectors | 10,304.9 | 1,920.6 | 5.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,339.2 | 994.8 | 5.37× faster |
| sinh | 1,024 elements | 14,162.6 | 2,614.0 | 5.42× faster |
| array | 1,024 elements | 30,327.1 | 5,540.3 | 5.47× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,019.5 | 4,745.5 | 5.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,214.5 | 4,773.0 | 5.49× faster |
| Array method: sum | 3 elements | 572.1 | 104.1 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,373.0 | 431.5 | 5.50× faster |
| searchsorted | 3 elements | 886.6 | 161.2 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,341.5 | 425.5 | 5.50× faster |
| argmin | 3 elements | 887.3 | 160.7 | 5.52× faster |
| in-place bitwise xor | 3 elements | 883.5 | 160.0 | 5.52× faster |
| Array method: all | 3 elements | 953.1 | 172.6 | 5.52× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 42,645.0 | 7,721.0 | 5.52× faster |
| integer operator.matmul | 3 elements, int64 | 775.6 | 140.4 | 5.52× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,426.0 | 438.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,967.5 | 896.0 | 5.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 459.5 | 5.55× faster |
| argsort | 3 elements, non-monotonic | 1,124.0 | 202.3 | 5.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,322.5 | 417.5 | 5.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,509.5 | 450.5 | 5.57× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,389.0 | 428.5 | 5.58× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,546.5 | 456.5 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,297.0 | 411.5 | 5.58× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,827.5 | 7,288.0 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 1,049.5 | 187.0 | 5.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,774.4 | 1,562.3 | 5.62× faster |
| zeros like: dtype=float | 8 elements | 1,051.4 | 187.2 | 5.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,255.5 | 401.5 | 5.62× faster |
| in-place left shift | 3 elements | 900.0 | 160.0 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 1,117.0 | 198.5 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,709.5 | 835.5 | 5.64× faster |
| around | 3 elements | 993.5 | 175.9 | 5.65× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,035.3 | 886.2 | 5.68× faster |
| in-place bitwise and | 3 elements | 892.5 | 156.0 | 5.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,426.0 | 423.5 | 5.73× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,264.0 | 394.0 | 5.75× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,089.8 | 3,663.6 | 5.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,301.0 | 399.0 | 5.77× faster |
| interp.periodic | 3 elements | 8,693.0 | 1,505.7 | 5.77× faster |
| zeros like: dtype=float | 512 elements | 1,278.7 | 218.8 | 5.84× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,231.0 | 11,483.4 | 5.85× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,867.6 | 488.4 | 5.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,313.0 | 393.5 | 5.88× faster |
| zeros like: dtype=int | 512 elements | 1,268.3 | 215.0 | 5.90× faster |
| in-place bitwise or | 3 elements | 894.0 | 151.5 | 5.90× faster |
| isclose | 1,024 elements | 16,656.0 | 2,815.8 | 5.92× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,890.4 | 3,866.3 | 5.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,284.9 | 385.8 | 5.92× faster |
| argmax | 3 elements | 895.9 | 150.6 | 5.95× faster |
| operator.matmul | 3 elements | 771.6 | 129.7 | 5.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,697.0 | 621.0 | 5.95× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,844.1 | 3,296.2 | 6.02× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,116.9 | 11,288.0 | 6.03× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,592.5 | 589.0 | 6.10× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,362.9 | 2,993.7 | 6.13× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,626.5 | 428.0 | 6.14× faster |
| inner | 3 elements | 739.2 | 120.3 | 6.14× faster |
| hstack | 3 elements | 1,202.2 | 194.9 | 6.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,291.0 | 3,246.8 | 6.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,010.2 | 961.6 | 6.25× faster |
| 2D vector cross product | pre-existing rows | 445.6 | 71.0 | 6.28× faster |
| sum | 1,024 elements | 1,580.5 | 251.6 | 6.28× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,780.9 | 281.9 | 6.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,766.8 | 5,813.0 | 6.32× faster |
| std | 1,024 elements | 10,465.9 | 1,654.7 | 6.32× faster |
| ones like | 3 elements | 1,046.7 | 164.4 | 6.37× faster |
| Output reuse: take | 512 × 3, float64 | 3,586.6 | 562.4 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,661.0 | 572.5 | 6.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,070.4 | 633.4 | 6.43× faster |
| ptp | 3 elements | 1,958.8 | 303.5 | 6.45× faster |
| Array method: mean | 3 elements | 1,940.1 | 299.1 | 6.49× faster |
| tile | 1,024 elements | 2,783.0 | 428.6 | 6.49× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 62,033.2 | 9,525.1 | 6.51× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,944.7 | 1,369.1 | 6.53× faster |
| round | 3 elements | 862.6 | 131.3 | 6.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,792.8 | 9,441.2 | 6.65× faster |
| zeros like | 1,024 elements | 1,248.9 | 184.3 | 6.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,200.5 | 614.5 | 6.84× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,045.2 | 579.7 | 6.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,854.9 | 265.6 | 6.98× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,795.6 | 255.7 | 7.02× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,336.5 | 329.5 | 7.09× faster |
| Output reuse: amin | 512 × 3, float64 | 18,926.0 | 2,667.2 | 7.10× faster |
| isneginf | 3 elements | 1,212.1 | 170.1 | 7.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,285.5 | 320.5 | 7.13× faster |
| indices | 2 × 2 | 2,230.2 | 312.7 | 7.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,629.5 | 228.2 | 7.14× faster |
| cumsum | 3 elements | 1,303.3 | 182.5 | 7.14× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,084.8 | 571.8 | 7.14× faster |
| ones | 3 elements | 782.2 | 108.3 | 7.22× faster |
| linspace: dtype=int64 | 8 samples | 5,501.0 | 758.2 | 7.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,677.9 | 230.9 | 7.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,997.0 | 410.5 | 7.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,496.0 | 1,566.0 | 7.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,465.5 | 335.5 | 7.35× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,694.7 | 1,719.5 | 7.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,341.5 | 317.0 | 7.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,430.5 | 328.5 | 7.40× faster |
| Output reuse: prod | 8 × 3, float64 | 1,796.2 | 242.3 | 7.41× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,609.5 | 348.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,587.5 | 345.0 | 7.50× faster |
| random.uniform | 3 elements | 1,641.9 | 218.7 | 7.51× faster |
| Output reuse: amin | 8 × 3, float64 | 2,064.1 | 271.0 | 7.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,632.8 | 476.1 | 7.63× faster |
| 3D vector dot product | pre-existing rows | 518.5 | 67.8 | 7.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,596.6 | 595.9 | 7.71× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,547.6 | 200.5 | 7.72× faster |
| Output reuse: amax | 8 × 3, float64 | 2,055.9 | 265.7 | 7.74× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,515.0 | 324.0 | 7.76× faster |
| mean | 1,024 elements | 2,488.1 | 320.4 | 7.77× faster |
| Output reuse: all | 8 × 3, float64 | 1,886.1 | 241.3 | 7.82× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,622.1 | 207.5 | 7.82× faster |
| Arguments: unique options | 512 elements | 30,249.6 | 3,852.1 | 7.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,324.0 | 295.0 | 7.88× faster |
| diagflat | 32 elements | 4,210.6 | 533.2 | 7.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,567.3 | 198.1 | 7.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,402.7 | 3,968.5 | 7.91× faster |
| nansum | 1,024 elements, finite/NaN | 6,981.1 | 878.0 | 7.95× faster |
| dot | 3 elements | 539.4 | 67.8 | 7.96× faster |
| clip | 3 elements | 1,782.1 | 223.7 | 7.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,209.0 | 277.0 | 7.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,403.5 | 301.0 | 7.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,441.5 | 305.5 | 7.99× faster |
| Output reuse: any | 8 × 3, float64 | 1,886.4 | 235.3 | 8.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,259.3 | 156.9 | 8.03× faster |
| Output reuse: take | 8 × 3, float64 | 1,563.4 | 194.7 | 8.03× faster |
| any | 3 elements | 1,720.5 | 213.1 | 8.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,468.0 | 303.5 | 8.13× faster |
| zeros like | 3 elements | 946.3 | 116.0 | 8.16× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,305.5 | 3,224.0 | 8.16× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,727.3 | 576.0 | 8.21× faster |
| 2D vector dot product | pre-existing rows | 556.2 | 67.7 | 8.22× faster |
| unique: return index | 8 elements | 4,621.8 | 556.8 | 8.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,279.5 | 274.0 | 8.32× faster |
| diagflat | 3 elements | 3,603.0 | 432.9 | 8.32× faster |
| Output reuse: amax | 512 × 3, float64 | 18,964.8 | 2,273.4 | 8.34× faster |
| prod | 3 elements | 1,246.1 | 148.7 | 8.38× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,451.9 | 172.0 | 8.44× faster |
| linspace: dtype=float64 | 8 samples | 4,655.1 | 550.4 | 8.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,445.0 | 289.0 | 8.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,599.0 | 543.0 | 8.47× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,436.3 | 630.2 | 8.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,729.5 | 3,312.0 | 8.67× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,821.1 | 2,270.8 | 8.73× faster |
| determinant | 3 × 3 | 2,294.5 | 261.4 | 8.78× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,720.7 | 2,239.1 | 8.81× faster |
| squared length | 3 elements | 559.4 | 63.4 | 8.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,419.0 | 2,314.2 | 8.82× faster |
| linalg.det | 3 × 3 | 2,311.4 | 260.9 | 8.86× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,764.5 | 2,225.8 | 8.88× faster |
| cumprod | 3 elements | 1,225.7 | 136.2 | 9.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,820.5 | 534.5 | 9.02× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,775.5 | 196.4 | 9.04× faster |
| isposinf | 3 elements | 1,524.2 | 167.6 | 9.09× faster |
| 2D vector squared length | pre-existing rows | 578.8 | 63.3 | 9.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,595.5 | 1,682.5 | 9.27× faster |
| 3D vector squared length | pre-existing rows | 588.9 | 63.3 | 9.30× faster |
| linspace: dtype=bool | 8 samples | 5,024.5 | 540.0 | 9.30× faster |
| Output reuse: all | 512 × 3, float64 | 8,293.9 | 883.8 | 9.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,233.5 | 1,584.0 | 9.62× faster |
| Output reuse: prod | 512 × 3, float64 | 8,657.4 | 898.5 | 9.64× faster |
| any | 1,024 elements | 2,070.1 | 213.6 | 9.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,261.5 | 1,566.0 | 9.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,187.5 | 1,558.0 | 9.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,176.5 | 1,554.0 | 9.77× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,750.1 | 6,526.7 | 9.77× faster |
| linspace: endpoint=False | 8 samples | 3,850.7 | 387.5 | 9.94× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,720.2 | 6,470.5 | 10.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,796.7 | 179.4 | 10.02× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,925.5 | 191.1 | 10.08× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,730.1 | 270.4 | 10.10× faster |
| Output reuse: any | 512 × 3, float64 | 7,459.7 | 732.7 | 10.18× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,144.2 | 596.7 | 10.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,653.7 | 160.1 | 10.33× faster |
| allclose | 1,024 elements | 18,777.6 | 1,812.3 | 10.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,280.7 | 6,536.4 | 10.45× faster |
| linspace: retstep=True | 8 samples | 4,336.6 | 415.0 | 10.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,294.0 | 1,460.5 | 10.47× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,951.9 | 279.9 | 10.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,872.8 | 5,759.9 | 10.57× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,931.1 | 5,752.6 | 10.59× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,992.3 | 6,486.8 | 10.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,381.0 | 5,728.5 | 10.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,909.4 | 269.5 | 10.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,253.7 | 5,803.0 | 10.90× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,454.6 | 5,784.4 | 10.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,782.7 | 5,754.2 | 11.08× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,846.4 | 5,730.3 | 11.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,911.7 | 345.5 | 11.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,917.6 | 345.7 | 11.33× faster |
| unravel index | 1,024 elements | 15,410.8 | 1,357.1 | 11.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,356.0 | 2,312.5 | 11.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,280.0 | 1,074.5 | 11.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,420.0 | 2,485.5 | 11.43× faster |
| amax | 3 elements | 1,231.2 | 106.3 | 11.58× faster |
| sum | 3 elements | 1,296.5 | 111.3 | 11.65× faster |
| amin | 3 elements | 1,233.0 | 105.8 | 11.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,370.0 | 1,046.5 | 11.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,488.3 | 1,308.6 | 11.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,190.5 | 1,029.5 | 11.84× faster |
| tile | 3 elements | 2,273.8 | 189.7 | 11.99× faster |
| roll | 1,024 elements | 6,200.8 | 517.3 | 11.99× faster |
| nansum | 3 elements, finite/NaN | 3,466.9 | 289.1 | 11.99× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,145.5 | 1,000.5 | 12.14× faster |
| mean | 3 elements | 2,186.6 | 179.6 | 12.17× faster |
| argwhere | 3 elements | 1,852.2 | 148.2 | 12.50× faster |
| linalg.norm | 3 elements | 1,039.0 | 82.4 | 12.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,220.5 | 1,036.5 | 12.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,265.5 | 1,035.0 | 12.82× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,045.3 | 5,694.7 | 12.83× faster |
| 3D vector length (norm) | pre-existing rows | 1,057.8 | 82.2 | 12.87× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,441.0 | 20,913.7 | 12.98× faster |
| 2D vector length (norm) | pre-existing rows | 1,088.9 | 81.4 | 13.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,219.5 | 983.0 | 13.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,298.0 | 987.0 | 13.47× faster |
| unique: axis=0, return counts | 512 × 2 | 196,076.8 | 14,499.8 | 13.52× faster |
| all | 3 elements | 1,651.0 | 121.1 | 13.63× faster |
| random.seed | seed value | 1,406.7 | 101.7 | 13.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,966.5 | 212.5 | 13.96× faster |
| Output reuse: mean | 8 × 3, float64 | 3,834.9 | 270.2 | 14.19× faster |
| unique: axis=0, return index | 512 × 2 | 204,401.3 | 14,303.1 | 14.29× faster |
| squared distance | 3 elements | 1,042.1 | 72.3 | 14.41× faster |
| 3D vector squared distance | pre-existing rows | 1,045.6 | 72.2 | 14.48× faster |
| 3D vector distance | pre-existing rows | 1,617.5 | 111.4 | 14.52× faster |
| distance | 3 elements | 1,629.2 | 111.4 | 14.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,603.5 | 314.0 | 14.66× faster |
| 2D vector squared distance | pre-existing rows | 1,046.0 | 71.3 | 14.67× faster |
| 2D vector distance | pre-existing rows | 1,616.3 | 110.1 | 14.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,893.0 | 331.5 | 14.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,471.4 | 166.5 | 14.84× faster |
| roll | 3 elements | 5,549.1 | 364.3 | 15.23× faster |
| random.randint | 3 elements | 4,271.8 | 277.5 | 15.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,232.6 | 14,751.0 | 15.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,748.5 | 758.5 | 15.49× faster |
| normalize | 3 elements | 1,833.1 | 117.3 | 15.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,584.5 | 734.0 | 15.78× faster |
| linspace | 3 elements | 4,037.3 | 252.6 | 15.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,814.0 | 735.5 | 16.06× faster |
| 3D vector normalization | pre-existing rows | 1,915.3 | 118.5 | 16.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,633.5 | 710.5 | 16.37× faster |
| Output reuse: var | 8 × 3, float64 | 9,560.0 | 580.7 | 16.46× faster |
| 2D vector normalization | pre-existing rows | 1,901.2 | 115.4 | 16.47× faster |
| nanmin | 3 elements, finite/NaN | 2,317.9 | 135.6 | 17.09× faster |
| Output reuse: std | 8 × 3, float64 | 9,984.1 | 582.2 | 17.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,445.0 | 725.0 | 17.17× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,179.2 | 184.9 | 17.19× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,485.5 | 3,566.3 | 17.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,630.5 | 729.5 | 17.31× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,350.4 | 3,511.3 | 17.47× faster |
| nanmax | 3 elements, finite/NaN | 2,350.5 | 134.5 | 17.48× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,462.7 | 821.5 | 17.61× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,466.0 | 3,484.6 | 17.64× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,576.5 | 259.4 | 17.64× faster |
| unique: return counts | 8 elements | 8,787.1 | 491.7 | 17.87× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,282.6 | 3,484.3 | 17.88× faster |
| Arguments: unique equal nan | 8 elements | 8,367.8 | 467.8 | 17.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,395.5 | 676.5 | 18.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,628.0 | 686.0 | 18.41× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,945.7 | 507.8 | 19.59× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,230.1 | 2,838.9 | 20.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,219.5 | 529.0 | 21.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,795.5 | 504.5 | 21.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,540.5 | 490.0 | 21.51× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,423.1 | 484.3 | 21.52× faster |
| Arguments: var correction | 8 × 3, float64 | 9,722.1 | 450.9 | 21.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,507.4 | 795.4 | 22.01× faster |
| Arguments: std correction | 8 × 3, float64 | 10,259.1 | 464.3 | 22.10× faster |
| Array protocol: contains | 3 int64 elements | 1,432.5 | 63.6 | 22.52× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,351.3 | 443.4 | 23.35× faster |
| Arguments: unique options | 8 elements | 17,511.3 | 748.8 | 23.39× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,766.7 | 416.2 | 23.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 11,997.5 | 508.5 | 23.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,137.5 | 472.0 | 23.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,082.0 | 488.5 | 24.73× faster |
| unique | 3 elements | 6,980.0 | 269.5 | 25.90× faster |
| isclose | 3 elements | 13,373.4 | 503.7 | 26.55× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,792.0 | 512.5 | 26.91× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,600.5 | 504.0 | 26.99× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,440.4 | 2,026.9 | 28.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,519.5 | 1,992.1 | 29.38× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,793.8 | 1,937.9 | 30.34× faster |
| std | 3 elements | 8,942.6 | 283.1 | 31.59× faster |
| allclose | 3 elements | 15,259.1 | 349.1 | 43.71× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,260.8 | 909.3 | 45.38× faster |
| unique: axis=0, return index | 8 × 2 | 31,750.5 | 674.5 | 47.07× faster |
| unique: axis=0, return counts | 8 × 2 | 38,070.6 | 691.8 | 55.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,449.6 | 900.8 | 56.01× faster |
| 3D vector cross product | pre-existing rows | 14,556.9 | 126.2 | 115.35× faster |
| cross | 3 elements | 14,729.4 | 124.2 | 118.59× faster |
| Array protocol: repr | 3 int64 elements | 18,883.0 | 106.4 | 177.47× faster |
| coplanar | 4 points | 19,975.7 | 67.5 | 295.94× faster |
| coplanar | 1,024 points | 1,080,860.1 | 2,326.0 | 464.69× faster |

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
