# nvarray full benchmark (x86_64, linux)

**2026-12-16 01:31 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1964/1997**
Median nvarray vs NumPy: **2.63× faster** · Average nvarray vs NumPy: **4.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| bincount **NumPy wins** | 1,024 elements | 1,270.8 | 1,750.0 | 1.38× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,788.5 | 19,805.5 | 1.18× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,782.0 | 19,797.5 | 1.18× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 25,938.0 | 29,405.0 | 1.13× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 1,033.9 | 1,168.8 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,146.0 | 19,282.0 | 1.12× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 17,100.0 | 19,226.0 | 1.12× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 26,175.0 | 29,014.0 | 1.11× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,699.0 | 21,569.5 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,928.5 | 19,576.5 | 1.09× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,930.5 | 19,571.5 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 27,126.5 | 29,567.5 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,870.5 | 21,606.5 | 1.09× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.2 | 90.2 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.2 | 89.9 | 1.08× slower |
| integer maximum **NumPy wins** | 1,024 elements, int64 | 652.9 | 695.4 | 1.07× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 27,557.5 | 29,211.5 | 1.06× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,468.8 | 1,552.2 | 1.06× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,180.1 | 2,298.3 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.2 | 85.9 | 1.05× slower |
| vecdot **NumPy wins** | 1,024 elements | 878.7 | 915.2 | 1.04× slower |
| divmod **NumPy wins** | 1,024 elements | 10,168.6 | 10,567.3 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 85.7 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,310.0 | 18,856.5 | 1.03× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,352.5 | 18,817.5 | 1.03× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 685.4 | 695.4 | 1.01× slower |
| integer multiply **NumPy wins** | 1,024 elements, int64 | 767.3 | 774.7 | 1.01× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 689.2 | 695.8 | 1.01× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 687.2 | 692.4 | 1.01× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 627.2 | 630.8 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,583.1 | 68,758.6 | 1.00× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 696.8 | 697.7 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 46.9 | 46.9 | same speed |
| integer abs | 1,024 elements, int64 | 631.7 | 630.8 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.1 | 47.0 | 1.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,470.6 | 68,724.3 | 1.01× faster |
| pow | 1,024 elements | 16,752.2 | 16,397.3 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 25,130.3 | 24,501.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,675.4 | 22,098.9 | 1.03× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,460.5 | 1,414.4 | 1.03× faster |
| power | 1,024 elements | 16,920.0 | 16,380.9 | 1.03× faster |
| power | 3 elements | 422.0 | 408.4 | 1.03× faster |
| fmin.different | 1,024 elements | 695.4 | 672.1 | 1.03× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,036.5 | 3,898.8 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,660.5 | 17,009.0 | 1.04× faster |
| pow | 3 elements | 421.9 | 405.5 | 1.04× faster |
| Output reuse: log | 8 × 3, float64 | 575.9 | 551.7 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,566.0 | 59,709.0 | 1.05× faster |
| Output reuse: exp | 8 × 3, float64 | 573.8 | 545.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 217.3 | 205.4 | 1.06× faster |
| fmin | 1,024 elements | 752.4 | 710.8 | 1.06× faster |
| integer operator.greater | 1,024 elements, int64 | 733.0 | 690.3 | 1.06× faster |
| trunc | 1,024 elements | 633.5 | 590.1 | 1.07× faster |
| integer operator.less equal | 1,024 elements, int64 | 744.1 | 692.0 | 1.08× faster |
| linalg.norm | 1,024 elements | 1,140.1 | 1,058.4 | 1.08× faster |
| Output reuse: arctan | 8 × 3, float64 | 562.3 | 521.4 | 1.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,275.5 | 26,133.5 | 1.08× faster |
| integer operator.greater equal | 1,024 elements, int64 | 747.0 | 690.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,703.4 | 2,492.1 | 1.08× faster |
| integer operator.less | 1,024 elements, int64 | 743.2 | 683.7 | 1.09× faster |
| integer operator.absolute | 1,024 elements, int64 | 679.9 | 625.3 | 1.09× faster |
| mod | 3 elements | 407.5 | 374.7 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,272.0 | 7,602.0 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,770.1 | 64,095.5 | 1.09× faster |
| unique | 1,024 elements | 10,152.2 | 9,294.7 | 1.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,754.5 | 19,889.0 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 8,422.9 | 7,698.9 | 1.09× faster |
| integer mod | 1,024 elements, int64 | 8,427.3 | 7,702.1 | 1.09× faster |
| normalize | 1,024 elements | 2,710.4 | 2,474.1 | 1.10× faster |
| in-place mod | 1,024 elements | 9,120.5 | 8,320.0 | 1.10× faster |
| Output reuse: arcsin | 8 × 3, float64 | 575.0 | 524.2 | 1.10× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,464.8 | 7,675.6 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,625.5 | 7,803.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 13,935.0 | 12,596.0 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,129.0 | 16,260.0 | 1.11× faster |
| mod | 1,024 elements | 8,135.1 | 7,267.4 | 1.12× faster |
| around.decimals | 1,024 elements | 3,591.4 | 3,208.1 | 1.12× faster |
| Output reuse: expm1 | 8 × 3, float64 | 594.0 | 527.3 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.8 | 123.2 | 1.13× faster |
| floor divide | 1,024 elements | 9,089.0 | 8,063.6 | 1.13× faster |
| Array method: tolist | 3 elements | 127.6 | 113.2 | 1.13× faster |
| Array method: transpose | 1,024 elements | 232.7 | 205.9 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.2 | 123.1 | 1.13× faster |
| remainder | 3 elements | 424.3 | 374.5 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 140.7 | 124.0 | 1.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,977.5 | 3,502.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 140.4 | 123.6 | 1.14× faster |
| Array method: transpose | 3 elements | 235.0 | 206.8 | 1.14× faster |
| round.decimals | 1,024 elements | 3,626.5 | 3,185.9 | 1.14× faster |
| Output reuse: log1p | 8 × 3, float64 | 614.6 | 539.3 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 902.5 | 787.0 | 1.15× faster |
| Output reuse: log2 | 8 × 3, float64 | 605.2 | 527.0 | 1.15× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,498.6 | 2,172.6 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.6 | 151.8 | 1.15× faster |
| Output reuse: trunc | 512 × 3, float64 | 830.7 | 721.8 | 1.15× faster |
| isnan | 1,024 elements | 566.5 | 490.8 | 1.15× faster |
| floor divide | 3 elements | 401.9 | 346.4 | 1.16× faster |
| Array method: tobytes | 3 elements | 107.5 | 92.2 | 1.17× faster |
| fmax | 1,024 elements | 746.4 | 639.2 | 1.17× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 910.5 | 779.0 | 1.17× faster |
| logical and | 1,024 elements | 1,651.1 | 1,412.6 | 1.17× faster |
| maximum | 1,024 elements | 692.7 | 591.9 | 1.17× faster |
| remainder | 1,024 elements | 8,515.0 | 7,267.1 | 1.17× faster |
| signbit | 1,024 elements | 537.6 | 458.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 293.4 | 249.0 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,374.8 | 1,162.8 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 143.1 | 121.0 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,171.5 | 5,210.0 | 1.18× faster |
| trunc | 3 elements | 374.4 | 314.0 | 1.19× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,505.8 | 2,089.6 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,619.7 | 1,350.1 | 1.20× faster |
| Output reuse: isnan | 512 × 3, float64 | 672.8 | 560.3 | 1.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,143.5 | 5,094.5 | 1.21× faster |
| minimum | 1,024 elements | 715.6 | 591.7 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,526.5 | 3,736.5 | 1.21× faster |
| square | 3 elements | 369.7 | 301.4 | 1.23× faster |
| Array method: astype | 1,024 elements | 785.7 | 639.4 | 1.23× faster |
| square | 1,024 elements | 617.6 | 499.2 | 1.24× faster |
| Arguments: take clip | 512 × 3, float64 | 2,419.1 | 1,950.7 | 1.24× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,278.3 | 1,826.4 | 1.25× faster |
| logical xor | 1,024 elements | 1,629.4 | 1,304.8 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 508.2 | 404.6 | 1.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 665.8 | 529.7 | 1.26× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,380.3 | 51,946.8 | 1.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,938.5 | 3,127.5 | 1.26× faster |
| count nonzero | 1,024 elements | 783.3 | 621.6 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,088.1 | 863.4 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 823.1 | 645.2 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,357.2 | 45,530.0 | 1.28× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,617.9 | 9,835.2 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,620.9 | 9,828.7 | 1.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,255.0 | 969.9 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,395.0 | 6,476.5 | 1.30× faster |
| true divide | 1,024 elements | 979.6 | 755.3 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,233.5 | 2,492.5 | 1.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,387.7 | 1,069.5 | 1.30× faster |
| logical not | 1,024 elements | 1,102.3 | 847.2 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,723.0 | 6,686.5 | 1.30× faster |
| divide | 1,024 elements | 980.7 | 750.4 | 1.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,630.5 | 3,503.5 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 450.3 | 340.7 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,770.1 | 9,592.6 | 1.33× faster |
| integer true divide | 1,024 elements, int64 | 2,436.2 | 1,825.2 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.6 | 118.7 | 1.34× faster |
| Output reuse: signbit | 512 × 3, float64 | 658.5 | 492.4 | 1.34× faster |
| integer divide | 1,024 elements, int64 | 2,447.4 | 1,822.5 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.8 | 117.5 | 1.34× faster |
| Array method: reshape | 1,024 elements | 209.0 | 155.6 | 1.34× faster |
| multiply | 1,024 elements | 736.4 | 546.8 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,851.5 | 2,854.0 | 1.35× faster |
| sqrt | 1,024 elements | 1,164.0 | 859.3 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 957.0 | 705.5 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 1,463.3 | 1,077.3 | 1.36× faster |
| in-place power | 1,024 elements | 887.0 | 653.0 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 803.0 | 588.8 | 1.36× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,271.9 | 932.2 | 1.36× faster |
| Arguments: astype dtype | 8 × 3, float64 | 369.7 | 270.8 | 1.37× faster |
| Output reuse: rint | 512 × 3, float64 | 805.5 | 588.1 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 813.2 | 592.0 | 1.37× faster |
| rint | 1,024 elements | 626.9 | 456.1 | 1.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,492.7 | 1,811.9 | 1.38× faster |
| Output reuse: sign | 512 × 3, float64 | 1,761.3 | 1,275.1 | 1.38× faster |
| hypot | 1,024 elements | 9,083.3 | 6,574.2 | 1.38× faster |
| Arguments: take wrap | 8 × 3, float64 | 982.0 | 710.1 | 1.38× faster |
| Output reuse: square | 512 × 3, float64 | 828.7 | 598.3 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,716.5 | 1,239.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,872.0 | 2,788.0 | 1.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,550.2 | 1,113.7 | 1.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,958.0 | 2,834.5 | 1.40× faster |
| squeeze | 1 × 3 | 277.9 | 199.0 | 1.40× faster |
| isfinite | 1,024 elements | 598.7 | 428.6 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 944.5 | 675.0 | 1.40× faster |
| Output reuse: square | 8 × 3, float64 | 436.7 | 311.8 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,551.5 | 15,366.5 | 1.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,869.0 | 2,746.5 | 1.41× faster |
| Arguments: take clip | 8 × 3, float64 | 986.9 | 698.4 | 1.41× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 525.0 | 371.4 | 1.41× faster |
| frombuffer.writable | 3 elements | 234.4 | 165.6 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,911.5 | 2,761.5 | 1.42× faster |
| ceil | 1,024 elements | 609.5 | 429.0 | 1.42× faster |
| frombuffer.writable | 1,024 elements | 235.6 | 165.7 | 1.42× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,608.0 | 1,129.0 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 1,533.9 | 1,076.6 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,288.5 | 5,817.0 | 1.42× faster |
| Output reuse: trunc | 8 × 3, float64 | 442.9 | 310.2 | 1.43× faster |
| sign | 1,024 elements | 1,216.6 | 851.4 | 1.43× faster |
| add | 1,024 elements | 790.7 | 552.2 | 1.43× faster |
| Array method: ravel | 1,024 elements | 140.4 | 97.8 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,604.5 | 3,201.5 | 1.44× faster |
| Array method: ravel | 3 elements | 140.4 | 97.6 | 1.44× faster |
| Array method: prod | 1,024 elements | 1,724.3 | 1,196.6 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 566.2 | 392.8 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,595.5 | 5,949.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 994.0 | 686.5 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,942.0 | 6,175.0 | 1.45× faster |
| floor | 1,024 elements | 610.3 | 420.9 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,818.5 | 2,627.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,690.5 | 3,221.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,989.0 | 2,735.5 | 1.46× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,032.0 | 707.0 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,978.7 | 1,354.2 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,188.0 | 2,175.0 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,789.5 | 14,864.5 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 8,345.0 | 5,684.8 | 1.47× faster |
| zeros | 1,024 elements | 285.0 | 194.1 | 1.47× faster |
| float64 | scalar 1,024 | 133.9 | 91.1 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 767.3 | 521.8 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,776.5 | 14,802.5 | 1.47× faster |
| Arguments: transpose axes | 8 × 3, float64 | 481.1 | 326.4 | 1.47× faster |
| operator.floordiv | 1,024 elements | 8,381.5 | 5,674.6 | 1.48× faster |
| float64 | scalar 3 | 133.9 | 90.5 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,620.0 | 1,094.5 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,480.0 | 15,168.5 | 1.48× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,196.8 | 3,504.4 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,721.7 | 3,184.0 | 1.48× faster |
| iterable | 1,024 elements | 124.2 | 83.7 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,629.5 | 3,116.0 | 1.49× faster |
| Output reuse: cos | 8 × 3, float64 | 572.2 | 384.3 | 1.49× faster |
| Arguments: fromiter count | 512 Python integers | 10,297.6 | 6,914.8 | 1.49× faster |
| Arguments: transpose axes | 512 × 3, float64 | 485.8 | 325.8 | 1.49× faster |
| Array method: all | 1,024 elements | 1,378.0 | 923.9 | 1.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,827.0 | 2,564.5 | 1.49× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,272.5 | 850.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,737.5 | 2,495.5 | 1.50× faster |
| nvarray | 3 elements | 169.7 | 113.2 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,574.5 | 3,051.0 | 1.50× faster |
| iterable | 3 elements | 125.3 | 83.5 | 1.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,404.5 | 6,263.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,394.5 | 927.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,117.0 | 742.0 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,159.0 | 769.7 | 1.51× faster |
| fromiter | 1,024 elements | 19,916.4 | 13,222.6 | 1.51× faster |
| concatenate | 3 elements | 577.2 | 383.1 | 1.51× faster |
| bitwise and | 1,024 elements | 719.1 | 476.9 | 1.51× faster |
| frombuffer | 1,024 elements | 248.5 | 164.6 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,648.0 | 1,089.5 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,344.5 | 2,209.5 | 1.51× faster |
| frombuffer | 3 elements | 250.2 | 165.2 | 1.51× faster |
| array | 3 elements | 319.2 | 210.3 | 1.52× faster |
| integer minimum | 1,024 elements, int64 | 815.0 | 536.7 | 1.52× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,667.0 | 1,097.5 | 1.52× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,652.4 | 16,881.5 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,946.5 | 3,254.0 | 1.52× faster |
| zeros | 3 elements | 169.6 | 111.3 | 1.52× faster |
| Array method: reshape | 3 elements | 210.3 | 137.7 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,926.0 | 2,563.5 | 1.53× faster |
| concatenate | 1,024 elements | 1,024.0 | 668.0 | 1.53× faster |
| Output reuse: tan | 8 × 3, float64 | 594.4 | 387.0 | 1.54× faster |
| bitwise or | 1,024 elements | 722.9 | 470.4 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,406.0 | 3,517.6 | 1.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,747.9 | 16,741.8 | 1.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,448.5 | 2,242.0 | 1.54× faster |
| subtract | 1,024 elements | 843.3 | 548.1 | 1.54× faster |
| atleast 1d | 3 elements | 249.9 | 162.4 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,849.0 | 1,201.0 | 1.54× faster |
| atleast 1d | 1,024 elements | 249.8 | 162.2 | 1.54× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,199.6 | 17,002.4 | 1.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,884.0 | 3,168.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,694.0 | 1,097.5 | 1.54× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,606.5 | 1,040.0 | 1.54× faster |
| Output reuse: floor divide | 8 × 3, float64 | 901.3 | 583.2 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 706.3 | 456.7 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,517.5 | 981.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 385.8 | 248.5 | 1.55× faster |
| integer subtract | 1,024 elements, int64 | 702.3 | 452.3 | 1.55× faster |
| integer negative | 1,024 elements, int64 | 531.2 | 342.0 | 1.55× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,673.5 | 2,359.9 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,001.0 | 3,210.0 | 1.56× faster |
| diagonal | 32 × 32 | 608.6 | 390.2 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,519.5 | 974.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,624.0 | 2,322.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 593.4 | 380.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,458.5 | 930.5 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,463.0 | 931.0 | 1.57× faster |
| sqrt out | 512 elements | 828.6 | 527.1 | 1.57× faster |
| add | 3 elements | 379.6 | 241.4 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,445.5 | 917.0 | 1.58× faster |
| flip | 1,024 elements | 406.4 | 257.8 | 1.58× faster |
| subtract | 3 elements | 378.6 | 239.8 | 1.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,057.9 | 1,936.5 | 1.58× faster |
| flip | 3 elements | 408.1 | 257.8 | 1.58× faster |
| Output reuse: power | 8 × 3, float64 | 1,115.1 | 703.9 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,931.0 | 2,480.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,629.5 | 12,350.5 | 1.59× faster |
| greater | 1,024 elements | 604.4 | 379.8 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,081.5 | 2,564.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,674.0 | 11,091.0 | 1.59× faster |
| negative | 1,024 elements | 545.3 | 341.8 | 1.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.5 | 923.0 | 1.60× faster |
| Output reuse: isfinite | 512 × 3, float64 | 739.2 | 462.4 | 1.60× faster |
| bitwise xor | 1,024 elements | 748.4 | 468.0 | 1.60× faster |
| less | 1,024 elements | 598.5 | 372.8 | 1.61× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 844.2 | 525.5 | 1.61× faster |
| Output reuse: take | 8 × 3, float64 | 1,484.7 | 924.2 | 1.61× faster |
| multiply | 3 elements | 382.8 | 238.2 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,788.5 | 13,540.5 | 1.61× faster |
| empty | 3 elements | 167.5 | 104.0 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,517.0 | 940.0 | 1.61× faster |
| greater equal | 1,024 elements | 622.6 | 385.7 | 1.61× faster |
| in-place floor divide | 1,024 elements | 2,078.0 | 1,287.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,032.5 | 11,776.0 | 1.62× faster |
| integer add | 1,024 elements, int64 | 704.8 | 435.6 | 1.62× faster |
| diagonal | 1 × 3 | 611.5 | 377.1 | 1.62× faster |
| not equal | 1,024 elements | 561.4 | 345.8 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,561.5 | 961.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,486.0 | 914.5 | 1.62× faster |
| arange | 1,024 elements | 690.3 | 424.5 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 890.5 | 546.7 | 1.63× faster |
| less equal | 1,024 elements | 567.0 | 347.9 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,758.5 | 2,304.5 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,798.0 | 12,082.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,290.5 | 11,753.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,576.5 | 958.0 | 1.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 768.4 | 466.5 | 1.65× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,275.5 | 774.0 | 1.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,519.5 | 921.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,568.0 | 2,765.5 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 715.9 | 433.3 | 1.65× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,998.7 | 2,420.1 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 821.8 | 497.1 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,191.5 | 3,139.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,535.0 | 2,737.0 | 1.66× faster |
| indices | 32 × 32 | 3,250.7 | 1,961.7 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 8,875.7 | 5,347.2 | 1.66× faster |
| log | 1,024 elements | 6,104.8 | 3,673.9 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,377.5 | 13,436.0 | 1.67× faster |
| nvarray | 1,024 elements | 291.2 | 174.8 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,513.5 | 908.0 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 775.4 | 465.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,988.5 | 2,391.5 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 737.5 | 442.1 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,212.5 | 3,111.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,738.5 | 12,966.0 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,486.0 | 3,269.5 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,288.5 | 1,358.8 | 1.68× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,344.2 | 1,985.6 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,955.5 | 13,024.5 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,194.9 | 708.8 | 1.69× faster |
| Output reuse: add | 512 × 3, float64 | 1,056.2 | 624.8 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,172.0 | 10,155.0 | 1.69× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 419.5 | 248.0 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,085.5 | 2,414.5 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.0 | 727.5 | 1.69× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,755.2 | 2,215.2 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.5 | 740.0 | 1.70× faster |
| Output reuse: remainder | 8 × 3, float64 | 882.5 | 520.3 | 1.70× faster |
| random.rand | 1,024 elements | 6,072.6 | 3,566.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,627.5 | 10,330.0 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,790.5 | 2,215.5 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 975.5 | 570.0 | 1.71× faster |
| where(condition): 1d | 8 elements | 396.4 | 231.1 | 1.72× faster |
| Output reuse: invert | 512 × 3, int64 | 750.1 | 437.2 | 1.72× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,241.0 | 723.0 | 1.72× faster |
| ndim | 3 elements | 185.1 | 107.8 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,523.5 | 2,630.0 | 1.72× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,184.1 | 688.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,599.5 | 10,785.5 | 1.72× faster |
| equal | 1,024 elements | 622.2 | 360.8 | 1.72× faster |
| fromiter | 3 elements | 539.8 | 312.9 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.0 | 720.5 | 1.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,252.5 | 721.5 | 1.74× faster |
| ndim | 1,024 elements | 185.4 | 106.7 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 747.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,095.0 | 2,354.5 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 8,730.8 | 5,016.8 | 1.74× faster |
| exp | 1,024 elements | 5,970.7 | 3,424.7 | 1.74× faster |
| logical or | 1,024 elements | 1,654.7 | 948.4 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,302.0 | 10,486.5 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,829.5 | 2,767.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 435.0 | 249.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.0 | 714.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,186.0 | 4,678.5 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,249.0 | 2,426.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,599.0 | 2,624.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,914.0 | 5,083.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.0 | 754.0 | 1.75× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,055.8 | 600.6 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,318.5 | 748.5 | 1.76× faster |
| Array method: min | 1,024 elements | 730.8 | 414.8 | 1.76× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.5 | 709.0 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 437.0 | 247.5 | 1.77× faster |
| Output reuse: stack | 512 × 3, float64 | 7,028.2 | 3,980.2 | 1.77× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,866.0 | 2,189.0 | 1.77× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,957.5 | 9,581.5 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,285.5 | 2,419.5 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,822.5 | 2,718.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,587.0 | 2,584.0 | 1.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 920.2 | 518.3 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 440.3 | 247.8 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,821.5 | 2,711.0 | 1.78× faster |
| empty like | 3 elements | 278.0 | 156.3 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,288.0 | 723.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,712.0 | 2,643.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 710.5 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 413.0 | 231.5 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,262.5 | 2,388.5 | 1.78× faster |
| isinf | 1,024 elements | 599.2 | 335.7 | 1.78× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,081.8 | 605.1 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,258.0 | 1,263.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,088.0 | 2,285.0 | 1.79× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.5 | 731.0 | 1.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,926.0 | 2,187.0 | 1.80× faster |
| Array method: max | 1,024 elements | 724.4 | 403.2 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,636.5 | 4,805.0 | 1.80× faster |
| true divide | 3 elements | 374.2 | 208.1 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,709.5 | 2,619.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,123.0 | 4,514.0 | 1.80× faster |
| divide | 3 elements | 374.8 | 208.2 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,733.0 | 2,627.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,047.0 | 2,800.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 517.3 | 286.9 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,360.5 | 2,417.0 | 1.80× faster |
| size | 1,024 elements | 222.3 | 123.2 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 2,587.5 | 1,433.1 | 1.81× faster |
| size | 3 elements | 221.9 | 122.9 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,043.5 | 12,206.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,234.5 | 5,112.5 | 1.81× faster |
| Array protocol: unpickle | 3 int64 elements | 2,839.1 | 1,571.8 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.5 | 727.0 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,045.5 | 578.5 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,333.5 | 1,843.0 | 1.81× faster |
| fmax | 3 elements | 427.8 | 236.5 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,959.0 | 2,187.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,178.0 | 12,249.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,190.5 | 2,866.0 | 1.81× faster |
| Output reuse: logical not | 8 × 3, float64 | 454.1 | 250.7 | 1.81× faster |
| bincount | 3 elements | 348.4 | 192.3 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,852.5 | 2,126.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.8 | 246.4 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,274.0 | 701.5 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,355.5 | 745.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,287.0 | 2,354.5 | 1.82× faster |
| fmin | 3 elements | 428.2 | 235.1 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,155.4 | 634.3 | 1.82× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,262.0 | 691.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,846.0 | 2,652.5 | 1.83× faster |
| fabs | 3 elements | 362.1 | 197.9 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,353.5 | 739.5 | 1.83× faster |
| Output reuse: concatenate | 8 × 3, float64 | 771.9 | 421.7 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,533.0 | 4,661.5 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,117.0 | 2,248.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,033.5 | 564.0 | 1.83× faster |
| copysign | 3 elements | 416.0 | 227.0 | 1.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,227.5 | 669.5 | 1.83× faster |
| arctan2 | 3 elements | 415.3 | 226.4 | 1.83× faster |
| 3D vector subtraction | pre-existing rows | 425.0 | 231.5 | 1.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,342.5 | 729.5 | 1.84× faster |
| sinh | 3 elements | 398.4 | 215.9 | 1.85× faster |
| empty | 1,024 elements | 218.7 | 118.5 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,302.0 | 704.5 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,413.5 | 9,419.0 | 1.85× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 710.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 447.6 | 241.6 | 1.85× faster |
| integer greater | 3 elements, int64 | 376.7 | 203.2 | 1.85× faster |
| atleast 2d | 3 elements | 466.8 | 251.6 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,307.5 | 2,321.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,129.0 | 2,224.5 | 1.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,191.2 | 641.5 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 386.5 | 208.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,358.5 | 731.0 | 1.86× faster |
| var | 1,024 elements | 11,348.8 | 6,103.2 | 1.86× faster |
| atleast 2d | 1,024 elements | 468.5 | 251.9 | 1.86× faster |
| arcsinh | 3 elements | 401.8 | 216.0 | 1.86× faster |
| Array method: copy | 3 elements | 244.2 | 130.9 | 1.87× faster |
| 2D vector subtraction | pre-existing rows | 426.5 | 228.1 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 432.7 | 231.3 | 1.87× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,196.0 | 639.0 | 1.87× faster |
| operator.xor | 1,024 elements | 764.6 | 408.5 | 1.87× faster |
| 3D vector addition | pre-existing rows | 431.5 | 230.5 | 1.87× faster |
| Array method: flatten | 3 elements | 249.2 | 133.1 | 1.87× faster |
| log10 | 3 elements | 400.6 | 213.9 | 1.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,098.5 | 13,931.5 | 1.87× faster |
| invert | 1,024 elements | 605.3 | 322.7 | 1.88× faster |
| integer operator.invert | 1,024 elements, int64 | 628.0 | 334.5 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,216.5 | 2,245.0 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,688.0 | 13,677.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,813.5 | 2,562.5 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,317.0 | 701.0 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 432.0 | 229.9 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,210.0 | 2,237.5 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,329.5 | 706.0 | 1.88× faster |
| integer equal | 3 elements, int64 | 380.3 | 201.8 | 1.88× faster |
| 2D vector addition | pre-existing rows | 432.4 | 229.4 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,327.5 | 704.0 | 1.89× faster |
| integer less | 3 elements, int64 | 381.5 | 202.1 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,193.5 | 1,159.5 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,845.5 | 1,504.0 | 1.89× faster |
| integer operator.add | 1,024 elements, int64 | 800.7 | 423.1 | 1.89× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,021.0 | 539.5 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,334.5 | 705.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.5 | 3,539.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,284.5 | 13,354.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,038.5 | 2,659.0 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,314.5 | 693.5 | 1.90× faster |
| integer less equal | 3 elements, int64 | 382.7 | 201.9 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,430.0 | 1,808.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,863.5 | 2,561.5 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,643.0 | 13,505.0 | 1.90× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,311.0 | 690.0 | 1.90× faster |
| integer not equal | 3 elements, int64 | 381.2 | 200.6 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,912.0 | 2,577.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,623.0 | 1,900.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,366.5 | 3,339.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,577.0 | 2,400.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,575.0 | 1,872.5 | 1.91× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 445.0 | 233.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,470.5 | 768.5 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,765.5 | 2,488.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,883.0 | 2,547.0 | 1.92× faster |
| take | 1,024 elements | 2,299.4 | 1,198.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,038.5 | 2,624.5 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,251.0 | 1,172.0 | 1.92× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 440.0 | 229.0 | 1.92× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,464.7 | 759.6 | 1.93× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,203.5 | 623.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,756.0 | 2,463.0 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,557.8 | 2,358.9 | 1.93× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,032.0 | 534.0 | 1.93× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,372.5 | 710.0 | 1.93× faster |
| integer remainder | 3 elements, int64 | 393.7 | 203.5 | 1.93× faster |
| integer mod | 3 elements, int64 | 394.1 | 203.6 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,540.5 | 3,892.5 | 1.94× faster |
| integer operator.negative | 1,024 elements, int64 | 651.5 | 336.3 | 1.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,354.0 | 12,049.5 | 1.94× faster |
| integer equal | 1,024 elements, int64 | 610.9 | 315.1 | 1.94× faster |
| integer floor divide | 3 elements, int64 | 395.8 | 203.6 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,599.0 | 2,359.5 | 1.95× faster |
| integer not equal | 1,024 elements, int64 | 638.6 | 327.6 | 1.95× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,366.5 | 700.0 | 1.95× faster |
| searchsorted | 1,024 elements | 13,632.9 | 6,970.3 | 1.96× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,045.7 | 534.5 | 1.96× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 720.0 | 368.0 | 1.96× faster |
| log1p | 3 elements | 379.4 | 193.9 | 1.96× faster |
| var | 3 elements | 9,381.2 | 4,794.3 | 1.96× faster |
| bitwise and | 3 elements | 375.5 | 191.8 | 1.96× faster |
| integer divmod | 3 elements, int64 | 944.8 | 482.4 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,954.0 | 12,223.0 | 1.96× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 799.6 | 407.9 | 1.96× faster |
| expm1 | 3 elements | 377.4 | 192.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,552.0 | 2,830.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,356.0 | 3,746.5 | 1.96× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.0 | 576.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 285.4 | 145.1 | 1.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,655.5 | 2,365.5 | 1.97× faster |
| fmin.different | 3 elements | 388.7 | 197.5 | 1.97× faster |
| bitwise or | 3 elements | 375.5 | 190.7 | 1.97× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 716.0 | 363.5 | 1.97× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,062.5 | 538.5 | 1.97× faster |
| operator.divmod | 3 elements | 988.6 | 500.3 | 1.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,551.0 | 2,807.0 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,458.0 | 737.0 | 1.98× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,061.0 | 535.5 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,538.0 | 776.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,201.5 | 2,624.0 | 1.98× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,343.5 | 1,685.0 | 1.98× faster |
| rint | 3 elements | 366.3 | 184.3 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,430.5 | 719.5 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,042.0 | 2,533.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,125.5 | 2,570.5 | 1.99× faster |
| empty like | 1,024 elements | 310.8 | 155.8 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,727.0 | 2,867.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,576.0 | 11,789.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,203.0 | 2,600.5 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,666.5 | 2,831.5 | 2.00× faster |
| abs | 1,024 elements | 588.0 | 293.8 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,205.5 | 602.0 | 2.00× faster |
| integer power | 3 elements, int64 | 379.7 | 189.6 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,350.9 | 13,656.9 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,973.0 | 3,478.5 | 2.00× faster |
| integer pow | 3 elements, int64 | 380.3 | 189.7 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,796.0 | 3,387.5 | 2.01× faster |
| log2 | 3 elements | 375.8 | 187.3 | 2.01× faster |
| arctan | 3 elements | 373.0 | 185.9 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,321.5 | 1,655.0 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,822.5 | 3,398.5 | 2.01× faster |
| column stack | 1,024 elements | 2,664.8 | 1,325.8 | 2.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,039.5 | 1,511.0 | 2.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,696.0 | 2,329.5 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,487.5 | 737.8 | 2.02× faster |
| arcsin | 3 elements | 373.1 | 184.9 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,040.0 | 2,495.5 | 2.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,335.5 | 1,650.0 | 2.02× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,372.5 | 1,667.5 | 2.02× faster |
| logical xor | 3 elements | 387.5 | 191.5 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,392.5 | 2,660.0 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 738.0 | 364.0 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,378.0 | 679.5 | 2.03× faster |
| bitwise invert | 1,024 elements | 606.0 | 298.7 | 2.03× faster |
| exp | 3 elements | 374.0 | 184.3 | 2.03× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,379.0 | 679.0 | 2.03× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,424.5 | 1,686.0 | 2.03× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,195.5 | 588.5 | 2.03× faster |
| bitwise not | 1,024 elements | 605.6 | 298.1 | 2.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,746.0 | 2,826.0 | 2.03× faster |
| integer add | 3 elements, int64 | 372.6 | 183.2 | 2.03× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.0 | 555.5 | 2.03× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,142.5 | 561.5 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,419.0 | 1,680.0 | 2.04× faster |
| deg2rad | 3 elements | 337.5 | 165.7 | 2.04× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,510.5 | 741.5 | 2.04× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,172.5 | 575.0 | 2.04× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 792.4 | 388.4 | 2.04× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,175.5 | 575.5 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,367.0 | 2,626.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,859.5 | 10,690.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,567.5 | 766.5 | 2.05× faster |
| radians | 3 elements | 337.7 | 165.1 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,056.5 | 1,492.5 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,364.5 | 666.0 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,234.5 | 602.5 | 2.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,361.0 | 664.0 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,168.5 | 570.0 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,833.5 | 893.5 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 665.5 | 324.0 | 2.05× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,191.5 | 579.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,149.0 | 1,531.5 | 2.06× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,028.0 | 499.4 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,405.0 | 682.5 | 2.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,165.5 | 565.5 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,944.5 | 11,611.0 | 2.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.0 | 561.0 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,509.5 | 1,701.5 | 2.06× faster |
| where(condition): 2d | 8 × 2 | 683.5 | 330.5 | 2.07× faster |
| cumprod | 1,024 elements | 5,243.6 | 2,534.6 | 2.07× faster |
| integer subtract | 3 elements, int64 | 372.4 | 179.8 | 2.07× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 802.5 | 387.2 | 2.07× faster |
| Array method: astype | 3 elements | 310.0 | 149.5 | 2.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,362.5 | 657.0 | 2.07× faster |
| sin out | 8 elements | 466.9 | 224.9 | 2.08× faster |
| absolute | 1,024 elements | 608.9 | 293.2 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,363.5 | 656.0 | 2.08× faster |
| signbit | 3 elements | 365.5 | 175.8 | 2.08× faster |
| prod | 1,024 elements | 2,380.9 | 1,144.4 | 2.08× faster |
| hypot | 3 elements | 388.0 | 186.2 | 2.08× faster |
| degrees | 3 elements | 337.2 | 161.7 | 2.09× faster |
| integer multiply | 3 elements, int64 | 374.6 | 179.5 | 2.09× faster |
| rad2deg | 3 elements | 337.8 | 161.8 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,301.0 | 1,581.0 | 2.09× faster |
| Output reuse: radians | 8 × 3, float64 | 451.3 | 215.7 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,076.0 | 2,423.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,555.0 | 2,174.0 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,521.5 | 2,157.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,148.0 | 547.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,028.5 | 1,442.5 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,906.5 | 908.0 | 2.10× faster |
| integer operator.greater | 3 elements, int64 | 405.8 | 193.1 | 2.10× faster |
| integer greater equal | 3 elements, int64 | 385.3 | 183.3 | 2.10× faster |
| bitwise xor | 3 elements | 401.4 | 190.8 | 2.10× faster |
| right shift | 3 elements | 399.6 | 189.9 | 2.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,177.5 | 559.5 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,011.0 | 1,430.5 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,623.0 | 10,747.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.5 | 553.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,871.0 | 1,838.0 | 2.11× faster |
| integer operator.subtract | 1,024 elements, int64 | 787.7 | 373.8 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,164.0 | 552.0 | 2.11× faster |
| integer operator.equal | 3 elements, int64 | 409.7 | 193.8 | 2.11× faster |
| Output reuse: greater equal | 512 × 3, float64 | 907.0 | 428.8 | 2.12× faster |
| greater equal | 3 elements | 396.1 | 187.1 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,131.5 | 2,422.5 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,188.5 | 561.0 | 2.12× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,166.0 | 550.0 | 2.12× faster |
| interp.periodic | 1,024 elements | 37,891.8 | 17,872.3 | 2.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,311.0 | 1,561.0 | 2.12× faster |
| copy | 3 elements | 427.0 | 201.3 | 2.12× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,175.5 | 554.0 | 2.12× faster |
| integer operator.less | 3 elements, int64 | 411.8 | 193.9 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,261.5 | 2,006.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.5 | 549.5 | 2.12× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,115.0 | 995.0 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 673.1 | 316.5 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,217.5 | 571.0 | 2.13× faster |
| maximum | 3 elements | 391.9 | 183.7 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 410.5 | 192.4 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,647.0 | 2,176.5 | 2.14× faster |
| integer operator.less equal | 3 elements, int64 | 414.4 | 194.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,257.0 | 10,413.0 | 2.14× faster |
| right shift | 1,024 elements | 818.3 | 382.8 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.0 | 550.0 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,040.5 | 1,421.5 | 2.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,168.0 | 2,415.5 | 2.14× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,579.8 | 5,879.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,545.0 | 2,124.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,193.5 | 1,491.5 | 2.14× faster |
| 3D vector component-wise division | pre-existing rows | 417.1 | 194.8 | 2.14× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,221.5 | 1,971.4 | 2.14× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,459.2 | 681.3 | 2.14× faster |
| less | 3 elements | 395.2 | 184.5 | 2.14× faster |
| not equal | 3 elements | 395.0 | 184.4 | 2.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,391.2 | 649.4 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 857.0 | 400.0 | 2.14× faster |
| random.uniform | 1,024 elements | 7,879.0 | 3,676.3 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,364.0 | 1,569.5 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,388.5 | 10,435.5 | 2.15× faster |
| argmax | 1,024 elements | 1,088.7 | 507.0 | 2.15× faster |
| Output reuse: add | 8 × 3, float64 | 701.8 | 326.7 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,125.0 | 1,918.5 | 2.15× faster |
| integer operator.remainder | 3 elements, int64 | 418.8 | 194.7 | 2.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,524.5 | 2,102.5 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 707.5 | 328.7 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,103.5 | 2,370.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,720.5 | 1,726.5 | 2.15× faster |
| isnan | 3 elements | 376.5 | 174.7 | 2.16× faster |
| isinf | 3 elements | 377.8 | 175.0 | 2.16× faster |
| 2D vector component-wise division | pre-existing rows | 416.1 | 192.7 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,398.0 | 1,572.5 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,959.0 | 1,367.0 | 2.16× faster |
| log | 3 elements | 400.4 | 184.9 | 2.17× faster |
| left shift | 3 elements | 405.8 | 187.3 | 2.17× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,425.1 | 2,501.1 | 2.17× faster |
| Output reuse: greater | 512 × 3, float64 | 926.0 | 426.4 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,277.5 | 1,509.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.5 | 526.5 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 667.5 | 307.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,221.0 | 561.5 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,163.0 | 1,912.0 | 2.18× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,840.0 | 5,427.3 | 2.18× faster |
| logical or | 3 elements | 413.3 | 189.4 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 398.1 | 182.4 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,847.5 | 846.0 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,452.5 | 665.0 | 2.18× faster |
| arange | 3 elements | 366.5 | 167.6 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,689.0 | 2,144.0 | 2.19× faster |
| Array method: copy | 1,024 elements | 414.9 | 189.7 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,707.5 | 1,694.0 | 2.19× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,153.5 | 527.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,858.5 | 2,217.5 | 2.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 48,824.5 | 22,277.0 | 2.19× faster |
| equal | 3 elements | 413.4 | 188.6 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,417.5 | 1,557.0 | 2.19× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.0 | 597.5 | 2.20× faster |
| Arguments: interp period | 512 elements | 16,444.4 | 7,488.9 | 2.20× faster |
| less equal | 3 elements | 393.4 | 178.9 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,104.0 | 8,681.0 | 2.20× faster |
| greater | 3 elements | 407.7 | 185.0 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 819.5 | 371.8 | 2.20× faster |
| arcsinh | 1,024 elements | 17,019.7 | 7,719.3 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 727.1 | 329.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,411.0 | 8,339.5 | 2.21× faster |
| isfinite | 3 elements | 378.2 | 171.3 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,343.0 | 2,415.5 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,231.0 | 555.5 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,287.0 | 580.5 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,265.0 | 569.5 | 2.22× faster |
| left shift | 1,024 elements | 710.0 | 319.4 | 2.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,805.5 | 1,711.0 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,289.5 | 579.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,087.0 | 8,577.5 | 2.23× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,461.6 | 2,451.5 | 2.23× faster |
| Array method: flatten | 1,024 elements | 451.5 | 202.6 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,952.0 | 2,221.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,938.0 | 2,213.5 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,423.0 | 22,599.5 | 2.23× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,706.0 | 764.5 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,934.5 | 2,211.0 | 2.23× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 713.5 | 319.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,280.0 | 2,364.0 | 2.23× faster |
| ceil | 3 elements | 349.4 | 156.4 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,957.5 | 2,216.5 | 2.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,393.0 | 1,516.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 686.0 | 306.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,160.0 | 8,093.0 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,039.0 | 1,797.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,195.0 | 531.0 | 2.25× faster |
| operator.floordiv | 3 elements | 444.0 | 197.2 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,876.0 | 2,163.0 | 2.25× faster |
| Output reuse: subtract | 8 × 3, float64 | 713.3 | 316.2 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,895.0 | 2,167.0 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,381.5 | 1,496.0 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.0 | 578.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 714.1 | 315.5 | 2.26× faster |
| squared distance | 1,024 elements | 1,655.4 | 731.3 | 2.26× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,277.0 | 564.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,600.5 | 8,213.5 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,306.0 | 576.5 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,942.0 | 2,180.5 | 2.27× faster |
| where | 1,024 elements | 1,696.1 | 747.6 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,207.5 | 532.0 | 2.27× faster |
| floor | 3 elements | 349.7 | 153.9 | 2.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,798.5 | 7,824.5 | 2.27× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,296.0 | 1,009.2 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,291.5 | 567.5 | 2.28× faster |
| integer minimum | 3 elements, int64 | 380.7 | 167.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,226.0 | 537.5 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,450.5 | 5,457.0 | 2.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,193.5 | 521.5 | 2.29× faster |
| copysign | 1,024 elements | 1,247.9 | 544.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,177.5 | 1,821.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.0 | 550.5 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,372.0 | 597.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,918.0 | 2,136.5 | 2.30× faster |
| integer maximum | 3 elements, int64 | 382.7 | 166.1 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 411.7 | 178.6 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 792.0 | 343.5 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,291.5 | 560.0 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 867.5 | 376.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,959.0 | 8,216.0 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,287.0 | 557.5 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 805.0 | 348.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,230.0 | 531.5 | 2.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 799.5 | 345.4 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,047.0 | 2,175.5 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,489.5 | 642.0 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,805.5 | 1,208.0 | 2.32× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,980.0 | 852.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,000.5 | 7,737.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,870.5 | 1,662.5 | 2.33× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,495.5 | 11,373.6 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,428.0 | 612.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 877.5 | 376.0 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,458.5 | 624.5 | 2.34× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,473.1 | 630.6 | 2.34× faster |
| tan | 3 elements | 351.0 | 150.1 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,298.0 | 555.0 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,101.0 | 2,181.0 | 2.34× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,218.0 | 1,373.5 | 2.34× faster |
| Output reuse: sign | 8 × 3, float64 | 443.9 | 189.4 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,934.0 | 1,251.5 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,686.5 | 2,425.5 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,374.0 | 586.0 | 2.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,221.0 | 520.0 | 2.35× faster |
| Output reuse: take | 512 × 3, float64 | 3,475.1 | 1,479.1 | 2.35× faster |
| minimum | 3 elements | 417.3 | 177.6 | 2.35× faster |
| logical and | 3 elements | 415.1 | 176.6 | 2.35× faster |
| Array protocol: pickle | 3 int64 elements | 4,097.7 | 1,742.7 | 2.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,646.5 | 699.5 | 2.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,346.5 | 571.5 | 2.36× faster |
| Output reuse: less | 512 × 3, float64 | 901.8 | 382.7 | 2.36× faster |
| Output reuse: less equal | 512 × 3, float64 | 914.1 | 387.9 | 2.36× faster |
| integer operator.bitwise or | 3 elements, int64 | 426.3 | 180.9 | 2.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,074.0 | 1,304.0 | 2.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,163.5 | 1,765.5 | 2.36× faster |
| copy | 1,024 elements | 635.9 | 269.6 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 861.0 | 364.5 | 2.36× faster |
| vstack | 1,024 elements | 2,324.1 | 983.7 | 2.36× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 296.0 | 2.36× faster |
| Output reuse: left shift | 8 × 3, int64 | 801.6 | 338.8 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,943.0 | 820.5 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,748.0 | 2,427.0 | 2.37× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,288.0 | 543.5 | 2.37× faster |
| integer operator.bitwise and | 3 elements, int64 | 430.6 | 181.7 | 2.37× faster |
| divmod | 3 elements | 927.3 | 391.1 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,361.0 | 574.0 | 2.37× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 693.0 | 292.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 905.0 | 381.0 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.5 | 565.5 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,198.5 | 3,448.0 | 2.38× faster |
| all | 1,024 elements | 2,078.9 | 874.1 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,349.0 | 567.0 | 2.38× faster |
| Output reuse: equal | 512 × 3, float64 | 909.7 | 382.3 | 2.38× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,110.5 | 886.3 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,036.0 | 435.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,448.5 | 1,867.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,494.0 | 11,112.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,731.0 | 10,785.5 | 2.39× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,371.9 | 1,413.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 859.0 | 359.0 | 2.39× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 549.0 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 564.0 | 2.39× faster |
| integer pow | 1,024 elements, int64 | 2,404.5 | 1,004.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,642.5 | 11,115.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,944.5 | 10,823.5 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,360.5 | 567.5 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,339.0 | 7,649.0 | 2.40× faster |
| repeat | 1,024 elements | 2,758.1 | 1,149.6 | 2.40× faster |
| Output reuse: not equal | 512 × 3, float64 | 915.4 | 381.2 | 2.40× faster |
| transpose | 1 × 3 | 359.0 | 149.3 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,354.0 | 562.5 | 2.41× faster |
| integer power | 1,024 elements, int64 | 2,404.5 | 998.9 | 2.41× faster |
| integer operator.add | 3 elements, int64 | 423.4 | 175.5 | 2.41× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,396.0 | 578.5 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,441.5 | 2,254.5 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,466.0 | 2,263.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,195.5 | 3,389.5 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,381.5 | 2,223.5 | 2.42× faster |
| transpose | 16 × 64 | 364.3 | 150.4 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,757.0 | 1,551.0 | 2.42× faster |
| integer operator.power | 1,024 elements, int64 | 2,437.3 | 1,006.1 | 2.42× faster |
| cos | 3 elements | 353.0 | 145.7 | 2.42× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,314.5 | 542.5 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,423.0 | 2,237.5 | 2.42× faster |
| Output reuse: floor | 8 × 3, float64 | 437.0 | 180.3 | 2.42× faster |
| operator.right shift | 1,024 elements | 912.1 | 376.0 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 676.0 | 278.5 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,005.0 | 1,237.5 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,263.5 | 518.5 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,361.0 | 558.5 | 2.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,201.5 | 493.0 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,459.0 | 2,239.5 | 2.44× faster |
| count nonzero | 3 elements | 273.7 | 112.2 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,908.0 | 781.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,946.5 | 1,206.0 | 2.44× faster |
| integer operator.subtract | 3 elements, int64 | 420.1 | 171.9 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,007.5 | 1,230.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 839.5 | 343.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,986.0 | 1,628.5 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,886.0 | 1,177.0 | 2.45× faster |
| Output reuse: ceil | 8 × 3, float64 | 441.9 | 180.2 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 425.4 | 173.2 | 2.46× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 923.3 | 375.9 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 756.0 | 307.5 | 2.46× faster |
| Output reuse: sqrt | 8 × 3, float64 | 427.3 | 173.6 | 2.46× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,379.0 | 560.0 | 2.46× faster |
| isscalar | 3 elements | 681.8 | 276.5 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,952.0 | 1,197.0 | 2.47× faster |
| operator.xor | 3 elements | 455.4 | 184.6 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,849.0 | 1,560.0 | 2.47× faster |
| nonzero | 3 elements | 514.4 | 208.4 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,035.0 | 1,229.5 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 766.0 | 310.0 | 2.47× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 692.5 | 280.0 | 2.47× faster |
| sin | 3 elements | 356.7 | 144.2 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 303.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 833.0 | 335.5 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,378.5 | 554.5 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,853.0 | 1,549.5 | 2.49× faster |
| operator.right shift | 3 elements | 458.8 | 184.4 | 2.49× faster |
| unique: return counts | 512 elements | 12,399.8 | 4,982.8 | 2.49× faster |
| operator.left shift | 3 elements | 457.7 | 183.7 | 2.49× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,804.0 | 1,526.0 | 2.49× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,457.0 | 2,189.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 711.0 | 285.0 | 2.49× faster |
| result type | 3 elements | 183.4 | 73.5 | 2.50× faster |
| round.decimals | 3 elements | 2,349.5 | 940.4 | 2.50× faster |
| isscalar | 1,024 elements | 683.1 | 273.3 | 2.50× faster |
| sqrt out | 8 elements | 418.5 | 167.2 | 2.50× faster |
| result type | 1,024 elements | 183.5 | 73.3 | 2.50× faster |
| around.decimals | 3 elements | 2,313.6 | 924.1 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,356.0 | 1,739.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.5 | 543.5 | 2.51× faster |
| Output reuse: rint | 8 × 3, float64 | 441.6 | 176.0 | 2.51× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 589.4 | 234.8 | 2.51× faster |
| arctan | 1,024 elements | 6,192.1 | 2,465.7 | 2.51× faster |
| arccos | 3 elements | 346.7 | 138.0 | 2.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,440.0 | 572.5 | 2.52× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,481.5 | 985.9 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,565.0 | 2,208.5 | 2.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,751.0 | 1,484.5 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,454.5 | 2,158.5 | 2.53× faster |
| arcsin | 1,024 elements | 6,229.4 | 2,461.2 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,267.5 | 9,585.5 | 2.53× faster |
| Output reuse: invert | 8 × 3, int64 | 428.8 | 169.3 | 2.53× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 173.5 | 2.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,962.0 | 3,530.7 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,460.5 | 575.0 | 2.54× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,383.5 | 544.5 | 2.54× faster |
| Output reuse: vecdot | 8 × 3, float64 | 942.8 | 371.0 | 2.54× faster |
| Output reuse: positive | 8 × 3, float64 | 439.3 | 172.8 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,371.0 | 2,111.0 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 893.0 | 350.5 | 2.55× faster |
| log1p | 1,024 elements | 8,353.9 | 3,278.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,125.5 | 3,182.5 | 2.55× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,363.5 | 534.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,388.5 | 1,718.5 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,564.5 | 2,179.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,150.5 | 1,233.0 | 2.56× faster |
| shape | 1,024 elements | 213.1 | 83.0 | 2.57× faster |
| shape | 3 elements | 213.6 | 83.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,472.0 | 571.5 | 2.58× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,414.5 | 1,712.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,133.0 | 1,215.0 | 2.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,412.5 | 547.5 | 2.58× faster |
| isneginf | 1,024 elements | 1,733.6 | 671.7 | 2.58× faster |
| interp.unordered | 3 elements | 793.7 | 307.4 | 2.58× faster |
| diff | 1,024 elements | 2,310.4 | 894.7 | 2.58× faster |
| Output reuse: signbit | 8 × 3, float64 | 431.8 | 167.1 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,553.5 | 9,498.0 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,376.5 | 532.0 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,361.5 | 2,068.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,271.0 | 1,261.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,684.0 | 2,192.0 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,389.0 | 535.5 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,067.5 | 1,568.0 | 2.59× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,411.5 | 544.0 | 2.59× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,035.5 | 6,950.5 | 2.59× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,282.3 | 3,575.6 | 2.60× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,826.9 | 4,168.6 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 917.0 | 353.0 | 2.60× faster |
| in-place right shift | 1,024 elements | 1,389.0 | 534.5 | 2.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,391.5 | 1,689.0 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,460.8 | 561.7 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,454.0 | 558.5 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,699.5 | 2,189.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,479.0 | 567.5 | 2.61× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,392.0 | 534.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,951.5 | 2,666.5 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.5 | 1,760.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,290.5 | 1,260.5 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,412.0 | 540.5 | 2.61× faster |
| reshape | 1,024 elements | 652.4 | 249.3 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,444.0 | 551.5 | 2.62× faster |
| positive | 3 elements | 345.4 | 131.9 | 2.62× faster |
| integer abs | 3 elements, int64 | 339.4 | 129.6 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,421.5 | 1,688.0 | 2.62× faster |
| integer absolute | 3 elements, int64 | 340.8 | 129.8 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,002.5 | 762.5 | 2.63× faster |
| bitwise not | 3 elements | 350.1 | 133.2 | 2.63× faster |
| Output reuse: fabs | 8 × 3, float64 | 450.4 | 171.3 | 2.63× faster |
| log2 | 1,024 elements | 7,435.4 | 2,824.3 | 2.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,448.5 | 1,689.0 | 2.63× faster |
| integer negative | 3 elements, int64 | 359.2 | 136.3 | 2.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,992.5 | 2,653.0 | 2.64× faster |
| interp | 3 elements | 795.7 | 301.7 | 2.64× faster |
| Output reuse: hypot | 8 × 3, float64 | 881.8 | 334.1 | 2.64× faster |
| integer divide | 3 elements, int64 | 846.9 | 320.7 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,968.5 | 9,076.0 | 2.64× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,567.5 | 7,028.5 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.0 | 1,694.5 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,571.0 | 1,728.5 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,426.5 | 1,673.0 | 2.65× faster |
| operator.left shift | 1,024 elements | 827.6 | 312.5 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,438.5 | 1,675.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,039.0 | 9,067.0 | 2.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,178.5 | 1,198.5 | 2.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 441.0 | 166.2 | 2.65× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,331.0 | 8,036.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,468.0 | 2,435.5 | 2.66× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.5 | 151.9 | 2.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,572.5 | 591.5 | 2.66× faster |
| Arguments: tobytes order | 8 × 3, float64 | 407.1 | 153.0 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,454.5 | 1,674.0 | 2.66× faster |
| Output reuse: round | 8 × 3, float64 | 1,016.0 | 381.8 | 2.66× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,475.8 | 553.7 | 2.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,976.4 | 741.5 | 2.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 447.7 | 167.9 | 2.67× faster |
| frombuffer.offset | 1,024 elements | 475.6 | 178.2 | 2.67× faster |
| Output reuse: negative | 8 × 3, float64 | 461.1 | 172.6 | 2.67× faster |
| integer true divide | 3 elements, int64 | 858.1 | 321.0 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,009.5 | 7,108.0 | 2.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,863.2 | 4,808.3 | 2.68× faster |
| frombuffer.offset | 3 elements | 476.8 | 178.2 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,497.0 | 1,680.5 | 2.68× faster |
| invert | 3 elements | 356.6 | 133.2 | 2.68× faster |
| bitwise invert | 3 elements | 357.0 | 133.2 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,464.0 | 545.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,632.0 | 1,723.5 | 2.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,520.0 | 565.5 | 2.69× faster |
| arccos | 1,024 elements | 6,392.1 | 2,374.8 | 2.69× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,039.5 | 7,072.5 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,513.5 | 1,674.5 | 2.70× faster |
| Output reuse: isfinite | 8 × 3, float64 | 457.7 | 169.7 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,459.5 | 541.0 | 2.70× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 598.0 | 221.6 | 2.70× faster |
| integer positive | 3 elements, int64 | 355.1 | 131.5 | 2.70× faster |
| in-place mod | 3 elements | 948.0 | 351.0 | 2.70× faster |
| array equiv | 1,024 elements | 1,847.7 | 684.1 | 2.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,534.0 | 1,676.5 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,435.0 | 530.5 | 2.70× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,477.5 | 545.5 | 2.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,418.5 | 523.5 | 2.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,945.6 | 1,822.7 | 2.71× faster |
| sign | 3 elements | 369.9 | 136.0 | 2.72× faster |
| argwhere | 1,024 elements | 5,162.3 | 1,897.0 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,856.0 | 4,716.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,309.5 | 1,580.0 | 2.73× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,324.0 | 485.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,774.0 | 1,381.5 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,820.0 | 1,397.5 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,824.5 | 1,399.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,487.0 | 1,274.5 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,398.0 | 2,337.0 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,836.0 | 1,399.0 | 2.74× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,337.0 | 1,581.0 | 2.74× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,492.5 | 543.9 | 2.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,431.0 | 521.0 | 2.75× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,241.0 | 9,183.5 | 2.75× faster |
| in-place floor divide | 3 elements | 947.5 | 344.5 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,460.5 | 530.5 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,852.5 | 1,398.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,407.5 | 1,232.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,538.0 | 2,364.5 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,893.5 | 1,407.0 | 2.77× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,847.0 | 8,968.0 | 2.77× faster |
| matmul | 1,024 elements | 908.4 | 327.8 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,460.5 | 527.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,421.0 | 512.5 | 2.77× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,121.5 | 6,891.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,455.5 | 524.5 | 2.78× faster |
| sqrt | 3 elements | 338.0 | 121.8 | 2.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,155.1 | 776.4 | 2.78× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,484.0 | 534.5 | 2.78× faster |
| linspace: dtype=bool | 512 samples | 6,262.7 | 2,249.1 | 2.78× faster |
| broadcast arrays | 1,024 elements | 1,080.1 | 387.7 | 2.79× faster |
| broadcast arrays | 3 elements | 1,077.7 | 386.8 | 2.79× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,576.2 | 3,436.1 | 2.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,459.5 | 523.0 | 2.79× faster |
| linspace: dtype=float64 | 512 samples | 5,573.9 | 1,997.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,413.5 | 1,222.0 | 2.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,455.5 | 520.5 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.5 | 528.0 | 2.80× faster |
| ones | 1,024 elements | 1,068.5 | 381.2 | 2.80× faster |
| logical not | 3 elements | 375.2 | 133.7 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,769.5 | 1,339.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,465.5 | 2,295.5 | 2.82× faster |
| vstack | 3 elements | 1,770.8 | 628.6 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,211.0 | 1,494.5 | 2.82× faster |
| reshape | 3 elements | 651.4 | 231.1 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,627.0 | 2,349.0 | 2.82× faster |
| fliplr | 1,024 elements | 347.8 | 123.2 | 2.82× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,000.5 | 707.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 780.0 | 275.0 | 2.84× faster |
| random.rand | 3 elements | 495.3 | 174.6 | 2.84× faster |
| linspace: dtype=int64 | 512 samples | 7,008.7 | 2,468.8 | 2.84× faster |
| dot | 1,024 elements | 662.6 | 233.3 | 2.84× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,267.4 | 796.3 | 2.85× faster |
| integer operator.true divide | 3 elements, int64 | 872.0 | 305.8 | 2.85× faster |
| stack | 1,024 elements | 2,590.1 | 908.1 | 2.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,555.5 | 1,245.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 803.3 | 281.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,577.0 | 1,250.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,507.0 | 526.5 | 2.86× faster |
| fliplr | 3 elements | 348.2 | 121.6 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,506.5 | 1,573.5 | 2.86× faster |
| nonzero | 1,024 elements | 2,970.6 | 1,037.2 | 2.86× faster |
| diag | 3 elements | 1,014.4 | 354.0 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,538.5 | 1,579.5 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,443.0 | 502.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,444.0 | 2,241.0 | 2.88× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,320.7 | 1,154.2 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,462.0 | 507.0 | 2.88× faster |
| absolute | 3 elements | 352.7 | 122.3 | 2.88× faster |
| abs | 3 elements | 352.3 | 122.1 | 2.89× faster |
| column stack | 3 elements | 1,642.4 | 569.0 | 2.89× faster |
| negative | 3 elements | 352.9 | 122.1 | 2.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,750.5 | 4,404.0 | 2.90× faster |
| 3D vector absolute value | pre-existing rows | 353.8 | 122.1 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,472.0 | 508.0 | 2.90× faster |
| 2D vector absolute value | pre-existing rows | 352.4 | 121.6 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,444.5 | 498.0 | 2.90× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 796.0 | 273.5 | 2.91× faster |
| argmin | 1,024 elements | 1,110.4 | 381.2 | 2.91× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,908.1 | 654.8 | 2.91× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,448.0 | 496.6 | 2.92× faster |
| Output reuse: stack | 8 × 3, float64 | 2,229.3 | 764.0 | 2.92× faster |
| unravel index | 3 elements | 923.3 | 316.1 | 2.92× faster |
| Arguments: index range | 512 × 3, float64 | 27,124.4 | 9,280.9 | 2.92× faster |
| random.randint | 1,024 elements | 11,563.8 | 3,955.3 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,314.0 | 5,231.0 | 2.93× faster |
| diag | 32 elements | 1,315.1 | 448.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,950.5 | 1,345.0 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,474.5 | 502.0 | 2.94× faster |
| in-place bitwise and | 1,024 elements | 1,193.0 | 405.0 | 2.95× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,947.0 | 1,338.5 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,669.0 | 1,581.5 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,556.0 | 527.0 | 2.95× faster |
| isposinf | 1,024 elements | 2,185.9 | 737.9 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,935.9 | 5,037.9 | 2.96× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,663.7 | 897.7 | 2.97× faster |
| array equal | 1,024 elements | 1,659.9 | 559.1 | 2.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,255.1 | 422.2 | 2.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,755.0 | 2,607.5 | 2.97× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,643.5 | 1,225.0 | 2.97× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,067.1 | 4,391.9 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,851.5 | 1,294.5 | 2.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,134.5 | 381.0 | 2.98× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,884.0 | 1,303.5 | 2.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,774.0 | 2,605.5 | 2.98× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,714.6 | 3,254.5 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,475.5 | 494.0 | 2.99× faster |
| ptp | 1,024 elements | 2,382.2 | 796.1 | 2.99× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,785.5 | 4,932.0 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,233.8 | 744.6 | 3.00× faster |
| inner | 1,024 elements | 856.1 | 285.2 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,047.7 | 348.6 | 3.01× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,515.2 | 502.9 | 3.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,246.2 | 743.9 | 3.02× faster |
| distance | 1,024 elements | 2,352.3 | 778.7 | 3.02× faster |
| trace | 32 × 32 | 997.3 | 330.0 | 3.02× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,739.0 | 1,567.0 | 3.02× faster |
| flatnonzero | 1,024 elements | 3,398.3 | 1,123.1 | 3.03× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,048.1 | 676.4 | 3.03× faster |
| operator.divmod | 1,024 elements | 10,159.0 | 3,348.4 | 3.03× faster |
| integer positive | 1,024 elements, int64 | 593.8 | 195.6 | 3.04× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,174.5 | 1,045.2 | 3.04× faster |
| around | 1,024 elements | 1,365.0 | 449.1 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,343.0 | 5,048.0 | 3.04× faster |
| expm1 | 1,024 elements | 7,464.9 | 2,450.4 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,476.0 | 484.5 | 3.05× faster |
| integer divmod | 1,024 elements, int64 | 10,155.3 | 3,333.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,080.0 | 1,337.0 | 3.05× faster |
| bool | scalar 3 | 255.5 | 83.6 | 3.06× faster |
| bool | scalar 1,024 | 255.5 | 83.6 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,435.0 | 469.5 | 3.06× faster |
| moveaxis | 16 × 64 | 2,100.3 | 687.1 | 3.06× faster |
| array equiv | 3 elements | 1,474.4 | 481.7 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,489.0 | 486.0 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,141.5 | 1,351.0 | 3.07× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,948.5 | 634.4 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,720.8 | 4,460.9 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,705.5 | 4,780.0 | 3.08× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,203.5 | 390.0 | 3.09× faster |
| integer operator.negative | 3 elements, int64 | 402.8 | 130.3 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,538.0 | 497.0 | 3.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 883.7 | 285.1 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,052.0 | 1,629.5 | 3.10× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,823.9 | 585.7 | 3.11× faster |
| linspace: retstep=True | 512 samples | 5,301.1 | 1,700.7 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,693.0 | 1,503.0 | 3.12× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,372.5 | 439.5 | 3.12× faster |
| integer operator.invert | 3 elements, int64 | 399.6 | 127.8 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.5 | 1,486.5 | 3.13× faster |
| moveaxis | 1 × 3 | 2,141.2 | 684.1 | 3.13× faster |
| flatnonzero | 3 elements | 916.7 | 292.7 | 3.13× faster |
| integer operator.positive | 3 elements, int64 | 388.2 | 123.7 | 3.14× faster |
| 2D vector unary plus | pre-existing rows | 388.4 | 123.7 | 3.14× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,948.5 | 6,987.0 | 3.14× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,187.5 | 7,042.0 | 3.15× faster |
| integer operator.absolute | 3 elements, int64 | 387.6 | 123.0 | 3.15× faster |
| 3D vector unary plus | pre-existing rows | 390.2 | 123.8 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,020.5 | 1,275.5 | 3.15× faster |
| full like | 1,024 elements | 1,102.0 | 349.5 | 3.15× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,951.8 | 618.7 | 3.15× faster |
| squared length | 1,024 elements | 723.1 | 229.2 | 3.15× faster |
| nanmin | 1,024 elements, finite/NaN | 2,761.1 | 875.0 | 3.16× faster |
| trace | 1 × 3 | 980.6 | 310.2 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,453.0 | 459.5 | 3.16× faster |
| eye | 2 × 2 | 1,050.6 | 331.8 | 3.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,640.5 | 6,832.0 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 1,968.8 | 619.3 | 3.18× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 439.0 | 3.19× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,846.5 | 1,833.1 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 11,162.2 | 3,498.2 | 3.19× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,414.0 | 6,704.5 | 3.19× faster |
| Array protocol: contains | 1,024 int64 elements | 1,821.7 | 570.3 | 3.19× faster |
| full | 1,024 elements | 963.8 | 301.7 | 3.19× faster |
| Output reuse: minimum | 8 × 3, float64 | 719.5 | 225.2 | 3.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,077.0 | 1,275.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,999.5 | 1,561.5 | 3.20× faster |
| Arguments: searchsorted right | 512 elements | 982.4 | 306.5 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,505.0 | 468.5 | 3.21× faster |
| Array method: sum | 1,024 elements | 782.6 | 243.6 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,665.5 | 1,139.0 | 3.22× faster |
| nanmax | 1,024 elements, finite/NaN | 2,860.9 | 888.9 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,445.0 | 448.0 | 3.23× faster |
| array equal | 3 elements | 1,249.1 | 387.1 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,984.0 | 1,233.0 | 3.23× faster |
| Array method: prod | 3 elements | 668.6 | 206.8 | 3.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,618.2 | 3,583.7 | 3.24× faster |
| diff | 3 elements | 1,714.4 | 528.8 | 3.24× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,049.0 | 631.5 | 3.24× faster |
| Output reuse: argmax | 8 × 3, float64 | 907.3 | 278.5 | 3.26× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 377.8 | 115.8 | 3.26× faster |
| Output reuse: maximum | 8 × 3, float64 | 733.8 | 224.9 | 3.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,632.0 | 1,419.5 | 3.26× faster |
| sin | 1,024 elements | 6,852.2 | 2,099.6 | 3.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,756.5 | 1,151.0 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,659.5 | 1,426.0 | 3.27× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,488.8 | 8,103.3 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,615.0 | 1,410.5 | 3.27× faster |
| ones like | 1,024 elements | 1,364.8 | 417.0 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,684.0 | 1,431.0 | 3.27× faster |
| Arguments: index range | 8 × 3, float64 | 2,136.4 | 651.0 | 3.28× faster |
| stack | 3 elements | 1,846.5 | 562.5 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,025.5 | 3,661.5 | 3.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,334.0 | 1,316.5 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,653.0 | 1,412.5 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,481.5 | 449.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,650.5 | 1,408.5 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,883.0 | 1,175.0 | 3.30× faster |
| cumsum | 1,024 elements | 3,859.5 | 1,167.8 | 3.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,694.6 | 815.2 | 3.31× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,408.5 | 426.0 | 3.31× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,978.0 | 598.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,477.0 | 446.5 | 3.31× faster |
| log10 | 1,024 elements | 9,339.0 | 2,812.7 | 3.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,694.5 | 1,413.0 | 3.32× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,206.5 | 363.0 | 3.32× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,344.6 | 2,208.3 | 3.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,691.6 | 4,115.9 | 3.33× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,181.5 | 355.0 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,137.5 | 942.4 | 3.33× faster |
| operator.matmul | 1,024 elements | 982.1 | 294.6 | 3.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,694.1 | 1,104.6 | 3.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,545.1 | 461.8 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,542.0 | 1,356.5 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,667.5 | 3,474.5 | 3.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,684.0 | 1,688.0 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,181.5 | 349.5 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,921.0 | 3,520.0 | 3.39× faster |
| 2D vector negation | pre-existing rows | 394.7 | 116.3 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,151.5 | 3,284.5 | 3.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,710.0 | 1,681.0 | 3.40× faster |
| round | 1,024 elements | 1,365.9 | 400.4 | 3.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,768.3 | 1,104.0 | 3.41× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 725.2 | 212.4 | 3.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 719.8 | 210.7 | 3.42× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,325.3 | 970.0 | 3.43× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,684.0 | 5,732.0 | 3.43× faster |
| take | 3 elements | 845.7 | 245.5 | 3.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,769.0 | 1,672.5 | 3.45× faster |
| Array method: max | 3 elements | 561.8 | 162.8 | 3.45× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,085.5 | 6,109.5 | 3.45× faster |
| sin out | 512 elements | 4,035.4 | 1,168.1 | 3.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,545.5 | 5,364.0 | 3.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,809.5 | 1,680.0 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,240.0 | 1,224.0 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,169.4 | 912.2 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,136.0 | 3,779.0 | 3.48× faster |
| Array method: min | 3 elements | 557.1 | 160.1 | 3.48× faster |
| cos | 1,024 elements | 7,618.3 | 2,188.7 | 3.48× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 730.7 | 209.9 | 3.48× faster |
| expand dims | 3 elements | 1,271.3 | 364.9 | 3.48× faster |
| Output reuse: positive | 512 × 3, float64 | 1,049.5 | 301.1 | 3.49× faster |
| Output reuse: cos | 512 × 3, float64 | 10,725.6 | 3,076.7 | 3.49× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,546.0 | 6,175.5 | 3.49× faster |
| eye | 32 × 32 | 1,479.8 | 422.7 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,593.0 | 3,596.5 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,962.5 | 5,697.0 | 3.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 722.9 | 206.3 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,603.0 | 1,312.5 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,821.5 | 3,654.0 | 3.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,092.9 | 881.1 | 3.51× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,394.5 | 1,816.0 | 3.52× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 726.4 | 206.2 | 3.52× faster |
| where(condition): 2d | 512 × 2 | 5,488.6 | 1,556.3 | 3.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,319.1 | 657.3 | 3.53× faster |
| rollaxis | 1 × 3 | 614.3 | 173.9 | 3.53× faster |
| ix  | 1,024 elements | 1,895.5 | 536.2 | 3.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,554.0 | 5,247.0 | 3.54× faster |
| 3D vector negation | pre-existing rows | 414.4 | 116.7 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,755.0 | 3,308.5 | 3.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,615.5 | 1,580.0 | 3.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,719.9 | 1,045.9 | 3.56× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,887.0 | 6,153.0 | 3.56× faster |
| hstack | 1,024 elements | 1,843.1 | 518.0 | 3.56× faster |
| expand dims | 1,024 elements | 1,296.0 | 364.2 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,658.0 | 3,270.0 | 3.57× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,625.9 | 455.7 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,678.0 | 1,309.0 | 3.57× faster |
| integer operator.positive | 1,024 elements, int64 | 675.6 | 189.0 | 3.57× faster |
| Output reuse: sin | 512 × 3, float64 | 10,373.9 | 2,901.1 | 3.58× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,823.5 | 6,081.5 | 3.59× faster |
| in-place power | 3 elements | 517.0 | 144.0 | 3.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,634.5 | 1,569.0 | 3.59× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,592.3 | 720.0 | 3.60× faster |
| in-place bitwise xor | 1,024 elements | 1,217.5 | 338.0 | 3.60× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,645.9 | 455.6 | 3.61× faster |
| cross | 1,024 × 3 | 23,062.4 | 6,381.6 | 3.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,347.5 | 1,755.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,929.0 | 3,573.5 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,655.0 | 3,774.0 | 3.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,512.0 | 1,798.0 | 3.62× faster |
| in-place bitwise or | 1,024 elements | 1,224.5 | 338.0 | 3.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,478.5 | 682.7 | 3.63× faster |
| rollaxis | 16 × 64 | 633.4 | 174.2 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,432.0 | 3,127.5 | 3.66× faster |
| ix  | 3 elements | 1,890.0 | 516.7 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,277.0 | 3,075.5 | 3.67× faster |
| outer | 1,024 elements | 12,839.3 | 3,501.2 | 3.67× faster |
| linspace: endpoint=False | 512 samples | 4,650.2 | 1,266.1 | 3.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,549.0 | 421.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,494.5 | 3,384.5 | 3.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,760.0 | 1,287.5 | 3.70× faster |
| Output reuse: copysign | 8 × 3, float64 | 697.5 | 188.4 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,345.5 | 633.5 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,724.9 | 1,005.1 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,946.0 | 1,062.0 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,762.0 | 3,165.0 | 3.72× faster |
| Array protocol: iter | 1,024 int64 elements | 29,560.5 | 7,947.9 | 3.72× faster |
| Output reuse: equal | 8 × 3, float64 | 722.6 | 194.2 | 3.72× faster |
| Output reuse: tan | 512 × 3, float64 | 11,300.0 | 3,036.5 | 3.72× faster |
| Output reuse: not equal | 8 × 3, float64 | 731.5 | 196.2 | 3.73× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,712.3 | 2,604.4 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,303.5 | 3,298.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,954.0 | 1,058.0 | 3.74× faster |
| in-place left shift | 1,024 elements | 1,278.5 | 342.0 | 3.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,595.0 | 1,229.0 | 3.74× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,465.5 | 659.0 | 3.74× faster |
| linalg.det | 32 × 32 | 9,535.7 | 2,546.1 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,197.1 | 319.6 | 3.75× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,206.2 | 321.4 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,003.5 | 1,330.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,208.0 | 2,979.5 | 3.76× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,161.0 | 1,106.0 | 3.76× faster |
| intp | scalar 3 | 306.5 | 81.4 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,114.0 | 1,356.0 | 3.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,754.5 | 7,359.0 | 3.77× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,421.0 | 640.5 | 3.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,649.5 | 1,759.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,942.0 | 3,681.5 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,252.5 | 3,234.0 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,731.5 | 3,623.5 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,358.5 | 3,251.5 | 3.80× faster |
| Output reuse: less | 8 × 3, float64 | 729.8 | 191.9 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,784.5 | 1,782.5 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 856.4 | 224.1 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,211.0 | 2,927.0 | 3.83× faster |
| Output reuse: greater equal | 8 × 3, float64 | 724.8 | 189.0 | 3.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,332.5 | 347.0 | 3.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 730.4 | 190.2 | 3.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,722.5 | 1,488.5 | 3.84× faster |
| determinant | 32 × 32 | 9,522.0 | 2,474.6 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,189.5 | 1,087.5 | 3.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,604.0 | 675.0 | 3.86× faster |
| Output reuse: greater | 8 × 3, float64 | 743.5 | 192.6 | 3.86× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 776.5 | 201.0 | 3.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,829.0 | 1,507.0 | 3.87× faster |
| int64 | scalar 1,024 | 311.7 | 80.4 | 3.88× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,117.1 | 288.1 | 3.88× faster |
| Arguments: searchsorted right | 8 elements | 957.0 | 246.6 | 3.88× faster |
| intp | scalar 1,024 | 313.7 | 80.8 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,894.5 | 3,574.5 | 3.89× faster |
| unique: return index | 512 elements | 14,502.8 | 3,728.1 | 3.89× faster |
| int64 | scalar 3 | 316.7 | 81.2 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,483.5 | 636.5 | 3.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 895.0 | 229.1 | 3.91× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,587.5 | 660.5 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,921.5 | 1,511.5 | 3.92× faster |
| meshgrid | two 32-element vectors | 11,708.0 | 2,985.5 | 3.92× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,146.0 | 292.2 | 3.92× faster |
| full like | 3 elements | 843.4 | 214.8 | 3.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,766.0 | 1,463.5 | 3.94× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,453.0 | 621.5 | 3.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,527.0 | 639.5 | 3.95× faster |
| broadcast shapes | 3 elements | 1,172.1 | 296.2 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,204.5 | 3,333.0 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,328.0 | 335.0 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 906.1 | 228.5 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 891.2 | 224.6 | 3.97× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,396.5 | 602.5 | 3.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,590.5 | 1,656.0 | 3.98× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,388.5 | 599.5 | 3.98× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,463.0 | 618.0 | 3.99× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,254.7 | 565.5 | 3.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,486.0 | 623.5 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,134.0 | 1,284.0 | 4.00× faster |
| rad2deg | 1,024 elements | 1,784.6 | 446.0 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 888.0 | 221.7 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,079.5 | 3,264.5 | 4.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,331.5 | 581.5 | 4.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,487.0 | 620.0 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 898.9 | 224.0 | 4.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,449.0 | 610.0 | 4.01× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,154.8 | 287.2 | 4.02× faster |
| full | 3 elements | 676.8 | 168.2 | 4.02× faster |
| amin | 1,024 elements | 1,504.6 | 373.7 | 4.03× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 846.5 | 210.0 | 4.03× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,422.0 | 600.5 | 4.03× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,523.5 | 625.0 | 4.04× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,389.5 | 590.5 | 4.05× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 881.7 | 217.8 | 4.05× faster |
| tan | 1,024 elements | 8,126.9 | 2,006.2 | 4.05× faster |
| where | 3 elements | 803.3 | 198.2 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 895.0 | 220.3 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,353.0 | 3,284.5 | 4.07× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 858.5 | 211.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,478.5 | 609.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,442.5 | 599.5 | 4.07× faster |
| 2D vector addition | indexed row, tuple as right operand | 900.6 | 220.9 | 4.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,228.0 | 546.0 | 4.08× faster |
| Array protocol: iter | 3 int64 elements | 575.4 | 141.0 | 4.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 932.8 | 228.5 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,768.0 | 678.0 | 4.08× faster |
| degrees | 1,024 elements | 1,782.5 | 436.6 | 4.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,581.0 | 632.0 | 4.08× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,334.3 | 3,260.6 | 4.09× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,458.0 | 600.5 | 4.09× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 863.0 | 210.5 | 4.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,378.0 | 580.0 | 4.10× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,313.5 | 563.5 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,345.0 | 3,247.5 | 4.11× faster |
| 3D vector addition | indexed row, tuple as right operand | 921.5 | 222.5 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,431.0 | 586.5 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,600.5 | 2,798.5 | 4.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,383.0 | 574.5 | 4.15× faster |
| identity | 2 × 2 | 1,482.6 | 357.4 | 4.15× faster |
| broadcast shapes | 1,024 elements | 1,139.3 | 274.4 | 4.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,526.5 | 606.5 | 4.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,455.0 | 588.0 | 4.18× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,483.0 | 593.0 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 928.2 | 221.5 | 4.19× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,850.5 | 441.5 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 948.6 | 226.1 | 4.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,306.0 | 311.0 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 931.7 | 221.7 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,477.0 | 588.5 | 4.21× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,463.5 | 585.0 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,386.0 | 566.5 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 961.5 | 227.1 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 920.9 | 216.9 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,617.5 | 615.0 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,523.5 | 592.5 | 4.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,086.9 | 724.3 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,374.0 | 557.0 | 4.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,524.0 | 1,296.0 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,875.7 | 439.5 | 4.27× faster |
| repeat | 3 elements | 839.2 | 196.6 | 4.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,276.5 | 1,235.0 | 4.27× faster |
| identity | 32 × 32 | 1,916.1 | 448.2 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,562.5 | 1,535.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,376.0 | 555.5 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,371.0 | 554.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,337.0 | 1,246.0 | 4.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,537.0 | 592.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,322.5 | 540.5 | 4.30× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,161.0 | 270.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,450.0 | 569.0 | 4.31× faster |
| positive | 1,024 elements | 840.4 | 194.6 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,323.5 | 537.5 | 4.32× faster |
| amax | 1,024 elements | 1,507.8 | 348.3 | 4.33× faster |
| broadcast to | 3 elements | 2,154.8 | 497.7 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,130.5 | 261.0 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,581.0 | 594.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,501.0 | 575.5 | 4.35× faster |
| fabs | 1,024 elements | 1,801.0 | 414.3 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,327.5 | 534.5 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,123.5 | 258.0 | 4.35× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,311.5 | 530.5 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,492.9 | 801.2 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,325.0 | 532.5 | 4.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,338.5 | 535.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,566.5 | 587.0 | 4.37× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 951.5 | 217.5 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,623.5 | 599.5 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,271.5 | 290.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,569.5 | 585.5 | 4.39× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,475.5 | 564.0 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,567.0 | 1,267.5 | 4.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,644.0 | 601.5 | 4.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,911.0 | 661.8 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,430.5 | 552.5 | 4.40× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 946.0 | 215.0 | 4.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,374.0 | 539.5 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,143.5 | 259.5 | 4.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,448.0 | 555.5 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,712.5 | 1,294.0 | 4.41× faster |
| clip | 1,024 elements | 2,507.4 | 566.9 | 4.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,484.4 | 787.5 | 4.42× faster |
| broadcast to | 1,024 elements | 2,165.8 | 489.4 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,601.5 | 587.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,597.5 | 586.0 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,157.0 | 261.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,617.5 | 1,267.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,370.0 | 1,210.5 | 4.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,203.0 | 496.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,386.0 | 1,213.5 | 4.44× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 986.2 | 222.1 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,696.0 | 1,057.0 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,755.5 | 1,069.5 | 4.45× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 883.0 | 198.5 | 4.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,485.5 | 558.5 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,252.5 | 281.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,481.5 | 556.5 | 4.46× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,548.0 | 571.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,574.5 | 1,248.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,707.0 | 1,277.5 | 4.47× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,334.0 | 522.0 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,475.0 | 553.0 | 4.48× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,558.5 | 571.0 | 4.48× faster |
| interp | 1,024 elements | 7,301.2 | 1,628.6 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,331.0 | 519.0 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,345.0 | 522.0 | 4.49× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 683.8 | 152.2 | 4.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,646.5 | 589.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.5 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,431.5 | 540.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,375.5 | 527.5 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,375.0 | 527.0 | 4.51× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,761.0 | 6,379.5 | 4.51× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,507.0 | 555.5 | 4.51× faster |
| 2D vector subtraction | existing row, tuple as left operand | 702.1 | 155.4 | 4.52× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,395.5 | 530.0 | 4.52× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,634.0 | 582.5 | 4.52× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,583.8 | 2,115.7 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,953.0 | 651.0 | 4.54× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,742.5 | 6,335.0 | 4.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,653.5 | 1,244.0 | 4.54× faster |
| array split | 1,024 elements | 5,761.5 | 1,266.1 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,558.0 | 562.0 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,561.5 | 562.5 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,373.0 | 521.0 | 4.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,444.5 | 536.5 | 4.56× faster |
| 2D vector addition | existing row, tuple as left operand | 704.7 | 154.6 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,551.0 | 559.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,483.0 | 543.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,556.0 | 1,215.5 | 4.57× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,187.0 | 2,665.1 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,321.0 | 1,162.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,714.0 | 1,247.5 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,348.0 | 512.5 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,286.5 | 498.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,404.0 | 1,177.5 | 4.59× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,584.0 | 563.0 | 4.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,495.5 | 1,633.1 | 4.59× faster |
| Array method: any | 3 elements | 1,476.1 | 321.4 | 4.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,201.5 | 1,131.5 | 4.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,227.5 | 267.0 | 4.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,869.7 | 624.2 | 4.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,469.7 | 754.4 | 4.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,518.0 | 546.5 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,149.5 | 249.0 | 4.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 703.7 | 152.2 | 4.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,672.5 | 577.5 | 4.63× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,616.0 | 564.0 | 4.64× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,259.0 | 487.0 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as right operand | 698.5 | 150.4 | 4.64× faster |
| Output reuse: radians | 512 × 3, float64 | 2,448.3 | 526.9 | 4.65× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 709.1 | 152.6 | 4.65× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,530.0 | 544.0 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,317.0 | 498.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,408.5 | 1,161.5 | 4.66× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,299.3 | 1,138.0 | 4.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,317.0 | 497.5 | 4.66× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,890.5 | 405.3 | 4.66× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 687.7 | 147.4 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,556.0 | 547.5 | 4.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,319.0 | 1,138.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,128.0 | 241.0 | 4.68× faster |
| Output reuse: std | 512 × 3, float64 | 29,876.2 | 6,381.2 | 4.68× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,515.5 | 536.5 | 4.69× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,516.5 | 536.5 | 4.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,011.6 | 641.2 | 4.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,458.0 | 521.5 | 4.71× faster |
| 2D vector addition | existing row, tuple as right operand | 703.3 | 148.9 | 4.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,906.0 | 5,269.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,465.0 | 1,155.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,225.5 | 259.0 | 4.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,532.0 | 535.0 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,141.5 | 241.0 | 4.74× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 717.2 | 151.4 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,219.0 | 1,101.5 | 4.74× faster |
| ravel multi index | 1,024 elements | 6,028.8 | 1,271.1 | 4.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,505.4 | 738.6 | 4.75× faster |
| interp.unordered | 1,024 elements | 61,793.8 | 13,006.2 | 4.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,072.3 | 856.5 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,339.5 | 492.0 | 4.76× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,029.1 | 2,108.1 | 4.76× faster |
| 3D vector addition | existing row, tuple as left operand | 739.9 | 155.5 | 4.76× faster |
| 3D vector subtraction | existing row, tuple as left operand | 734.7 | 154.3 | 4.76× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,407.0 | 505.5 | 4.76× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,668.5 | 559.0 | 4.77× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,507.0 | 525.0 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,537.0 | 531.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,523.5 | 528.0 | 4.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,671.0 | 558.0 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,010.0 | 1,254.5 | 4.79× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,683.5 | 560.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,422.5 | 505.5 | 4.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,427.5 | 505.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,577.0 | 536.0 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,570.0 | 534.5 | 4.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 738.3 | 152.8 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,865.0 | 1,006.5 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,414.5 | 499.5 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,597.0 | 537.0 | 4.84× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,506.0 | 518.0 | 4.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 741.7 | 153.2 | 4.84× faster |
| Output reuse: sum | 512 × 3, float64 | 8,919.1 | 1,841.8 | 4.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,969.0 | 1,232.0 | 4.84× faster |
| ravel multi index | 3 elements | 1,252.2 | 258.2 | 4.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,108.5 | 1,052.5 | 4.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,211.0 | 249.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,560.5 | 527.0 | 4.86× faster |
| array split | 3 elements | 5,053.7 | 1,040.0 | 4.86× faster |
| split | 3 elements | 5,596.1 | 1,148.6 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,681.5 | 550.0 | 4.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,418.5 | 496.0 | 4.88× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,666.9 | 546.4 | 4.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,626.0 | 538.0 | 4.88× faster |
| split | 1,024 elements | 6,307.4 | 1,290.8 | 4.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,994.0 | 1,020.5 | 4.89× faster |
| matmul | 3 elements | 786.5 | 160.7 | 4.89× faster |
| 3D vector addition | existing row, tuple as right operand | 735.3 | 150.1 | 4.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,531.0 | 515.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as right operand | 732.8 | 148.9 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,483.5 | 503.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,628.5 | 531.5 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 721.8 | 145.9 | 4.95× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,562.5 | 517.0 | 4.96× faster |
| Array method: any | 1,024 elements | 1,631.2 | 328.9 | 4.96× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,709.7 | 546.1 | 4.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,935.0 | 1,195.0 | 4.97× faster |
| zeros like: dtype=bool | 8 elements | 1,028.1 | 206.7 | 4.97× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,607.3 | 1,728.5 | 4.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,558.0 | 513.5 | 4.98× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,409.8 | 1,887.8 | 4.98× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,450.4 | 491.3 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,597.0 | 519.5 | 5.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,452.0 | 6,076.2 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,428.5 | 484.5 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,686.0 | 535.0 | 5.02× faster |
| Arguments: std correction | 512 × 3, float64 | 29,737.8 | 5,912.3 | 5.03× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,387.8 | 3,653.4 | 5.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,931.5 | 5,936.6 | 5.04× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,513.5 | 498.0 | 5.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,954.0 | 5,127.5 | 5.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,637.5 | 520.5 | 5.07× faster |
| radians | 1,024 elements | 1,787.3 | 352.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,403.0 | 473.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,514.5 | 494.0 | 5.09× faster |
| Output reuse: var | 512 × 3, float64 | 28,794.8 | 5,636.9 | 5.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,541.5 | 497.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,357.5 | 460.5 | 5.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,491.5 | 486.0 | 5.13× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,671.5 | 520.5 | 5.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,474.0 | 1,258.0 | 5.15× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,298.0 | 4,683.5 | 5.19× faster |
| Array method: sum | 3 elements | 528.1 | 101.6 | 5.20× faster |
| zeros like: dtype=bool | 512 elements | 1,110.9 | 213.6 | 5.20× faster |
| zeros like: dtype=int | 8 elements | 1,029.1 | 197.1 | 5.22× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,995.5 | 1,144.0 | 5.24× faster |
| vecdot | 3 elements | 811.8 | 154.8 | 5.24× faster |
| arctan2 | 1,024 elements | 16,700.7 | 3,179.9 | 5.25× faster |
| Array method: mean | 1,024 elements | 2,318.1 | 440.9 | 5.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,904.5 | 1,123.0 | 5.26× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,132.3 | 784.9 | 5.26× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,504.5 | 475.5 | 5.27× faster |
| zeros like: dtype=float | 8 elements | 1,044.1 | 198.1 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,840.5 | 918.0 | 5.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,946.7 | 556.9 | 5.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,642.0 | 498.5 | 5.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,861.3 | 5,420.8 | 5.32× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,689.0 | 1,067.9 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,425.5 | 454.5 | 5.34× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,313.9 | 619.3 | 5.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,238.5 | 7,678.0 | 5.37× faster |
| Arguments: var correction | 512 × 3, float64 | 28,974.9 | 5,369.5 | 5.40× faster |
| array | 1,024 elements | 30,255.6 | 5,601.2 | 5.40× faster |
| deg2rad | 1,024 elements | 1,775.9 | 328.6 | 5.40× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,268.3 | 5,402.6 | 5.42× faster |
| sinh | 1,024 elements | 13,891.7 | 2,552.5 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,310.0 | 424.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,493.5 | 457.0 | 5.46× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,753.5 | 504.5 | 5.46× faster |
| zeros like: dtype=float | 512 elements | 1,282.3 | 234.9 | 5.46× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,609.5 | 477.0 | 5.47× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,570.0 | 469.5 | 5.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,432.2 | 260.0 | 5.51× faster |
| Array protocol: repr | 1,024 int64 elements | 30,017.8 | 5,444.2 | 5.51× faster |
| searchsorted | 3 elements | 908.8 | 164.4 | 5.53× faster |
| around | 3 elements | 979.2 | 176.7 | 5.54× faster |
| zeros like: dtype=int | 512 elements | 1,272.2 | 228.2 | 5.57× faster |
| argsort | 3 elements, non-monotonic | 1,125.7 | 201.6 | 5.58× faster |
| Arguments: interp period | 8 elements | 9,564.2 | 1,709.7 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,424.5 | 432.5 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,986.0 | 889.0 | 5.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,435.5 | 433.0 | 5.62× faster |
| meshgrid | two 3-element vectors | 10,853.9 | 1,927.9 | 5.63× faster |
| integer operator.matmul | 3 elements, int64 | 793.9 | 141.0 | 5.63× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,286.8 | 937.7 | 5.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,860.5 | 7,244.0 | 5.64× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,125.7 | 3,722.1 | 5.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,327.5 | 406.0 | 5.73× faster |
| interp.periodic | 3 elements | 8,921.2 | 1,525.6 | 5.85× faster |
| argmax | 3 elements | 877.8 | 148.3 | 5.92× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,844.0 | 11,402.3 | 5.95× faster |
| argmin | 3 elements | 888.8 | 149.3 | 5.95× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,352.9 | 3,921.7 | 5.95× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,447.3 | 1,417.2 | 5.96× faster |
| isclose | 1,024 elements | 16,852.6 | 2,816.7 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,886.0 | 815.0 | 6.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,330.8 | 11,361.4 | 6.01× faster |
| in-place bitwise or | 3 elements | 942.0 | 155.0 | 6.08× faster |
| Array method: all | 3 elements | 1,063.5 | 173.6 | 6.13× faster |
| in-place bitwise xor | 3 elements | 895.0 | 146.0 | 6.13× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,854.8 | 2,090.4 | 6.15× faster |
| 2D vector cross product | pre-existing rows | 444.8 | 71.6 | 6.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,874.5 | 622.5 | 6.22× faster |
| Output reuse: mean | 512 × 3, float64 | 11,545.5 | 1,844.5 | 6.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,059.9 | 3,201.9 | 6.26× faster |
| in-place bitwise and | 3 elements | 911.5 | 145.0 | 6.29× faster |
| in-place left shift | 3 elements | 930.5 | 148.0 | 6.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,859.0 | 611.5 | 6.31× faster |
| ones like | 3 elements | 1,025.5 | 161.9 | 6.33× faster |
| sum | 1,024 elements | 1,602.1 | 252.4 | 6.35× faster |
| hstack | 3 elements | 1,226.6 | 193.2 | 6.35× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,451.2 | 1,015.8 | 6.35× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,620.9 | 9,655.3 | 6.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,387.5 | 686.4 | 6.39× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,634.4 | 411.4 | 6.40× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,803.6 | 5,726.9 | 6.43× faster |
| inner | 3 elements | 748.4 | 116.3 | 6.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,817.5 | 592.0 | 6.45× faster |
| Array method: mean | 3 elements | 1,915.6 | 296.0 | 6.47× faster |
| in-place right shift | 3 elements | 968.0 | 149.0 | 6.50× faster |
| zeros like | 1,024 elements | 1,244.8 | 189.2 | 6.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,686.2 | 9,510.7 | 6.59× faster |
| outer | 3 elements | 2,313.8 | 350.6 | 6.60× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,332.9 | 351.7 | 6.63× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,790.6 | 269.0 | 6.66× faster |
| Output reuse: all | 512 × 3, float64 | 8,355.7 | 1,252.8 | 6.67× faster |
| ptp | 3 elements | 2,033.1 | 303.4 | 6.70× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,703.2 | 252.0 | 6.76× faster |
| linspace | 1,024 elements | 5,168.4 | 761.5 | 6.79× faster |
| Output reuse: sum | 8 × 3, float64 | 1,924.9 | 282.1 | 6.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,460.0 | 650.4 | 6.86× faster |
| indices | 2 × 2 | 2,337.8 | 340.2 | 6.87× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,395.6 | 638.3 | 6.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,737.5 | 1,700.0 | 6.90× faster |
| tile | 1,024 elements | 2,857.1 | 413.6 | 6.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,468.5 | 356.0 | 6.93× faster |
| determinant | 3 × 3 | 2,316.2 | 332.3 | 6.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,588.0 | 370.5 | 6.99× faster |
| ones | 3 elements | 771.2 | 110.0 | 7.01× faster |
| Arguments: unique options | 512 elements | 31,717.4 | 4,523.2 | 7.01× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,251.5 | 4,595.0 | 7.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,489.4 | 637.4 | 7.04× faster |
| linspace: dtype=int64 | 8 samples | 5,641.4 | 800.9 | 7.04× faster |
| std | 1,024 elements | 11,935.1 | 1,694.1 | 7.05× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,283.0 | 324.0 | 7.05× faster |
| operator.matmul | 3 elements | 911.8 | 127.8 | 7.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,623.5 | 2,173.0 | 7.19× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,123.5 | 2,793.7 | 7.20× faster |
| nansum | 1,024 elements, finite/NaN | 7,272.8 | 1,008.7 | 7.21× faster |
| cumsum | 3 elements | 1,321.1 | 183.2 | 7.21× faster |
| isneginf | 3 elements | 1,220.3 | 169.2 | 7.21× faster |
| Output reuse: prod | 8 × 3, float64 | 1,857.3 | 257.1 | 7.22× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,758.4 | 242.8 | 7.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,583.0 | 353.0 | 7.32× faster |
| Output reuse: amin | 8 × 3, float64 | 2,109.9 | 287.9 | 7.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,350.0 | 320.5 | 7.33× faster |
| linalg.det | 3 × 3 | 2,325.2 | 316.3 | 7.35× faster |
| Output reuse: amin | 512 × 3, float64 | 18,883.1 | 2,567.1 | 7.36× faster |
| Output reuse: all | 8 × 3, float64 | 1,933.4 | 262.5 | 7.37× faster |
| round | 3 elements | 983.7 | 133.1 | 7.39× faster |
| zeros like | 3 elements | 917.4 | 124.0 | 7.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,478.0 | 334.5 | 7.41× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,526.2 | 205.0 | 7.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,422.0 | 324.5 | 7.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,443.0 | 326.0 | 7.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,364.0 | 2,050.0 | 7.49× faster |
| Output reuse: amax | 8 × 3, float64 | 2,135.8 | 282.4 | 7.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,201.5 | 422.5 | 7.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,907.0 | 647.4 | 7.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,603.0 | 343.0 | 7.59× faster |
| random.uniform | 3 elements | 1,654.7 | 217.3 | 7.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,431.0 | 319.0 | 7.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,386.5 | 311.0 | 7.67× faster |
| mean | 1,024 elements | 2,500.9 | 323.3 | 7.74× faster |
| diagflat | 32 elements | 4,080.4 | 527.4 | 7.74× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,050.4 | 2,585.6 | 7.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,944.4 | 250.4 | 7.77× faster |
| Output reuse: any | 8 × 3, float64 | 1,963.2 | 251.9 | 7.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,404.5 | 308.0 | 7.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,656.0 | 339.0 | 7.83× faster |
| diagflat | 3 elements | 3,682.2 | 463.4 | 7.95× faster |
| Output reuse: amax | 512 × 3, float64 | 18,905.6 | 2,360.9 | 8.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,363.0 | 294.5 | 8.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,330.7 | 165.5 | 8.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,710.1 | 211.8 | 8.07× faster |
| 2D vector dot product | pre-existing rows | 542.5 | 67.0 | 8.10× faster |
| clip | 3 elements | 1,862.0 | 229.8 | 8.10× faster |
| 3D vector dot product | pre-existing rows | 544.3 | 67.0 | 8.12× faster |
| prod | 3 elements | 1,261.0 | 154.7 | 8.15× faster |
| dot | 3 elements | 549.5 | 66.8 | 8.23× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,016.3 | 604.6 | 8.30× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,637.8 | 1,030.7 | 8.38× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,171.5 | 3,238.5 | 8.39× faster |
| unique: return index | 8 elements | 4,691.0 | 558.2 | 8.40× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,025.5 | 595.0 | 8.45× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,023.7 | 587.6 | 8.55× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,556.4 | 176.8 | 8.80× faster |
| isposinf | 3 elements | 1,538.4 | 173.9 | 8.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,691.1 | 189.4 | 8.93× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,050.0 | 3,244.5 | 8.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,772.7 | 2,315.7 | 8.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,143.3 | 2,244.1 | 8.98× faster |
| linspace: dtype=float64 | 8 samples | 4,794.2 | 528.4 | 9.07× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,198.1 | 2,219.8 | 9.10× faster |
| cumprod | 3 elements | 1,295.8 | 142.3 | 9.11× faster |
| linspace: dtype=bool | 8 samples | 5,237.2 | 572.6 | 9.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,538.5 | 277.5 | 9.15× faster |
| 3D vector squared length | pre-existing rows | 586.7 | 63.1 | 9.30× faster |
| 2D vector squared length | pre-existing rows | 593.1 | 63.2 | 9.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,074.8 | 960.0 | 9.45× faster |
| squared length | 3 elements | 595.1 | 62.7 | 9.49× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,842.5 | 191.8 | 9.61× faster |
| Output reuse: prod | 512 × 3, float64 | 8,675.4 | 887.3 | 9.78× faster |
| any | 3 elements | 2,084.8 | 209.1 | 9.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,365.0 | 1,532.5 | 10.03× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,701.8 | 168.2 | 10.12× faster |
| linspace: endpoint=False | 8 samples | 3,964.3 | 391.0 | 10.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,431.5 | 1,518.5 | 10.16× faster |
| allclose | 1,024 elements | 18,951.7 | 1,862.4 | 10.18× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,943.3 | 188.3 | 10.32× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,063.9 | 290.2 | 10.56× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,700.5 | 5,690.1 | 10.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,082.2 | 286.9 | 10.74× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,812.8 | 5,657.0 | 10.75× faster |
| linspace: retstep=True | 8 samples | 4,506.2 | 417.1 | 10.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,740.4 | 5,669.1 | 10.89× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,208.5 | 5,712.5 | 11.06× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,852.2 | 347.4 | 11.09× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,345.6 | 5,698.5 | 11.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,901.8 | 258.8 | 11.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,853.7 | 5,680.7 | 11.24× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,178.0 | 193.0 | 11.28× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,857.3 | 341.0 | 11.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,387.0 | 1,091.5 | 11.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,114.8 | 5,636.9 | 11.37× faster |
| unravel index | 1,024 elements | 15,564.4 | 1,359.8 | 11.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,750.0 | 1,108.0 | 11.51× faster |
| amax | 3 elements | 1,273.0 | 109.8 | 11.59× faster |
| amin | 3 elements | 1,274.3 | 108.9 | 11.70× faster |
| sum | 3 elements | 1,294.5 | 109.6 | 11.81× faster |
| nansum | 3 elements, finite/NaN | 3,505.7 | 295.6 | 11.86× faster |
| any | 1,024 elements | 2,478.4 | 208.3 | 11.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,973.6 | 1,338.3 | 11.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,151.5 | 1,266.5 | 11.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,890.0 | 1,074.0 | 12.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,099.0 | 1,255.5 | 12.03× faster |
| tile | 3 elements | 2,326.4 | 192.2 | 12.10× faster |
| mean | 3 elements | 2,226.1 | 180.9 | 12.31× faster |
| argwhere | 3 elements | 1,909.6 | 154.1 | 12.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,655.0 | 1,013.5 | 12.49× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,423.7 | 21,597.2 | 12.61× faster |
| roll | 1,024 elements | 6,430.1 | 505.6 | 12.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,764.0 | 1,069.5 | 12.87× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,920.0 | 2,246.5 | 12.87× faster |
| Output reuse: any | 512 × 3, float64 | 7,569.1 | 587.1 | 12.89× faster |
| linalg.norm | 3 elements | 1,012.0 | 78.4 | 12.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,956.0 | 1,078.0 | 12.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,910.6 | 4,841.7 | 12.99× faster |
| 3D vector length (norm) | pre-existing rows | 1,035.7 | 78.7 | 13.16× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,146.5 | 2,062.5 | 13.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,477.0 | 1,022.0 | 13.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,696.9 | 5,641.7 | 13.24× faster |
| 2D vector length (norm) | pre-existing rows | 1,040.2 | 77.9 | 13.35× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,119.7 | 4,793.3 | 13.38× faster |
| unique: axis=0, return counts | 512 × 2 | 195,100.1 | 14,520.2 | 13.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,581.0 | 1,007.0 | 13.49× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,016.8 | 220.6 | 13.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,947.0 | 354.0 | 13.97× faster |
| Output reuse: mean | 8 × 3, float64 | 4,034.0 | 286.6 | 14.08× faster |
| random.seed | seed value | 1,386.9 | 97.4 | 14.24× faster |
| 3D vector distance | pre-existing rows | 1,615.5 | 113.3 | 14.26× faster |
| all | 3 elements | 1,740.7 | 121.2 | 14.36× faster |
| unique: axis=0, return index | 512 × 2 | 205,657.1 | 14,248.2 | 14.43× faster |
| 2D vector distance | pre-existing rows | 1,620.9 | 111.4 | 14.55× faster |
| distance | 3 elements | 1,650.2 | 113.1 | 14.59× faster |
| 3D vector squared distance | pre-existing rows | 1,068.5 | 73.0 | 14.64× faster |
| squared distance | 3 elements | 1,071.6 | 72.9 | 14.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,715.5 | 320.0 | 14.74× faster |
| normalize | 3 elements | 1,798.7 | 120.8 | 14.89× faster |
| 2D vector squared distance | pre-existing rows | 1,085.3 | 72.4 | 14.99× faster |
| roll | 3 elements | 5,774.3 | 384.0 | 15.04× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,575.1 | 169.3 | 15.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,397.6 | 14,868.9 | 15.36× faster |
| random.randint | 3 elements | 4,228.6 | 273.0 | 15.49× faster |
| linspace | 3 elements | 3,953.2 | 253.9 | 15.57× faster |
| 3D vector normalization | pre-existing rows | 1,879.3 | 120.7 | 15.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,052.5 | 771.0 | 15.63× faster |
| 2D vector normalization | pre-existing rows | 1,891.6 | 120.0 | 15.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,054.0 | 757.5 | 15.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,077.0 | 754.0 | 16.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,043.0 | 730.0 | 16.50× faster |
| Output reuse: var | 8 × 3, float64 | 9,962.3 | 597.6 | 16.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,229.0 | 190.2 | 16.98× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,751.7 | 3,619.4 | 17.06× faster |
| Output reuse: std | 8 × 3, float64 | 10,393.4 | 608.2 | 17.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,725.7 | 861.5 | 17.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,235.5 | 3,573.7 | 17.14× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,809.7 | 280.3 | 17.16× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,163.9 | 3,573.9 | 17.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,220.0 | 755.0 | 17.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,243.0 | 756.0 | 17.52× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,456.8 | 3,556.3 | 17.56× faster |
| nanmin | 3 elements, finite/NaN | 2,393.7 | 134.9 | 17.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,012.5 | 719.5 | 18.09× faster |
| unique: return counts | 8 elements | 8,962.8 | 495.2 | 18.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,011.5 | 714.0 | 18.22× faster |
| nanmax | 3 elements, finite/NaN | 2,472.8 | 134.3 | 18.41× faster |
| Arguments: unique equal nan | 8 elements | 8,720.9 | 469.8 | 18.56× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,058.2 | 2,994.3 | 19.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,014.5 | 528.0 | 20.86× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,206.0 | 468.6 | 21.78× faster |
| Array protocol: contains | 3 int64 elements | 1,474.9 | 67.6 | 21.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,973.5 | 496.0 | 22.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,552.0 | 521.5 | 22.15× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,498.5 | 808.7 | 22.87× faster |
| Arguments: unique options | 8 elements | 18,288.5 | 788.9 | 23.18× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,850.5 | 467.6 | 23.20× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,297.5 | 441.2 | 23.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,494.5 | 491.0 | 23.41× faster |
| Arguments: var correction | 8 × 3, float64 | 10,154.0 | 433.6 | 23.42× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,539.0 | 522.0 | 24.02× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,550.5 | 506.0 | 24.80× faster |
| Arguments: std correction | 8 × 3, float64 | 10,724.4 | 426.6 | 25.14× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,817.3 | 419.9 | 25.76× faster |
| unique | 3 elements | 7,075.0 | 268.2 | 26.38× faster |
| isclose | 3 elements | 13,204.7 | 497.8 | 26.53× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,304.7 | 2,140.2 | 27.24× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,473.5 | 519.0 | 27.89× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,038.5 | 2,078.6 | 27.92× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,328.5 | 510.5 | 28.07× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,379.8 | 2,013.4 | 29.49× faster |
| std | 3 elements | 10,143.4 | 288.6 | 35.15× faster |
| allclose | 3 elements | 15,014.1 | 350.1 | 42.89× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,902.4 | 858.7 | 49.96× faster |
| unique: axis=0, return index | 8 × 2 | 32,770.8 | 645.2 | 50.79× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,234.7 | 877.5 | 58.39× faster |
| unique: axis=0, return counts | 8 × 2 | 38,974.5 | 666.6 | 58.47× faster |
| cross | 3 elements | 15,231.4 | 126.6 | 120.31× faster |
| 3D vector cross product | pre-existing rows | 15,322.4 | 126.5 | 121.13× faster |
| Array protocol: repr | 3 int64 elements | 19,678.3 | 102.0 | 192.92× faster |
| coplanar | 4 points | 21,695.2 | 67.2 | 322.85× faster |
| coplanar | 1,024 points | 1,121,985.6 | 1,701.0 | 659.60× faster |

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
